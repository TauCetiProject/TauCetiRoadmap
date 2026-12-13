# Roadmap: tame reduction symbols and primitive radicals of elliptic curves

**Summary.** Which primes survive division of `c₄³ − c₆² = 1728Δ` by
the common factor of the three terms? On a minimal equation over a
discrete valuation ring with perfect residue field of characteristic
different from 2 and 3, the valuations of `c₄` and `Δ` determine the full
reduction symbol. The symbol determines the order of the common factor.
When `c₄ c₆ ≠ 0` it also bounds the prime's contribution to the radical
after division.

For an elliptic curve over `ℚ` take a globally minimal integral equation
and put `H = max(|c₄|³, c₆², 1728|Δ|)`. For each of the nine bad reduction
classes `T` let `R_T` be the product of the primes `p ≥ 5` in that class.
Assuming rational `abc`, for each `ε > 0` prove

    H ≤ C_ε ∏_T R_T^(g_T + (1 + ε/6) t_T).

The constant is uniform in the curve. The integers `g_T` and `t_T` come
from the local table below. In particular, type `I₀*` contributes exponent
six for every `ε`, while `Iₙ*` for `n > 0` contributes `12 + ε`.

The [EllipticCurves](../EllipticCurves/README.md) roadmap supplies minimal
models, Tate's algorithm and the rational `abc` statement. Mathlib supplies
discrete valuations, prime factorization and radicals.

Layer 1 identifies the local table with the output of Tate's algorithm.
Layer 2 builds the products and proves the primitive radical divisibility.
Layer 3 gives the conditional height estimate.

## Conventions

Locally, let `R` be a discrete valuation ring with fraction field `K`
and perfect residue field. Assume that 2 and 3 are units in `R`.
Normalize the additive valuation by `v(π) = 1` for a uniformizer `π`.
Set `v(0) = ∞` and put `x = v(c₄)`, `y = v(c₆)` and `d = v(Δ)`.
Use `TauCeti.ReductionSymbol` with the full indices of the two infinite
families.

Globally, let `E/ℚ` be elliptic. For a globally minimal integral equation
`W₀` for `E`, put

    A = |c₄|³,    B = c₆²,    D = 1728|Δ|,
    G = gcd(A, B),            H = max(A, B, D).

All five quantities are natural numbers. The signed identity gives
`G ∣ D` and `D > 0`, hence `G > 0`. Use natural-number factorization only
on positive inputs. Divisibility tests also apply to zero. At `p ≥ 5`
the local ring is `ℤ_(p)` and `d = v_p(|Δ|) = v_p(D)`. The classes
`I₊` and `I₊*` group the positive indices of each family. Real powers
in the bound have positive bases.

[Suggested.lean](Suggested.lean) gives signatures in
`TauCetiRoadmap.TameSzpiro`. Its global statements quantify over `W₀`
with `W₀.baseChange ℚ = reducedMinimalModel E`. Obtain such an equation
using the integrality of the reduced minimal model. Transport the results
to any globally minimal integral equation by invariance under changes
between minimal equations.

## Layer 1: the local table

### 1.1 Numerical tests and exponents

For a symbol `s`, require both `d = d_s` and the indicated condition on
`x`. In both indexed rows `n > 0`. The last column gives the stopping
step in [S, IV §9].

| Symbol | `d_s` | Condition on `x` | `g_s` | `t_s` | Step |
| --- | ---: | --- | ---: | ---: | ---: |
| `I₀` | `0` | none | 0 | 0 | 1 |
| `Iₙ` | `n` | `x = 0` | 0 | 6 | 2 |
| `II` | `2` | `x ≥ 1` | 2 | 4 | 3 |
| `III` | `3` | `x ≥ 1` | 3 | 3 | 4 |
| `IV` | `4` | `x ≥ 1` | 4 | 2 | 5 |
| `I₀*` | `6` | `x ≥ 1` | 6 | 0 | 6 |
| `Iₙ*` | `n + 6` | `1 ≤ x ≤ 2` | 6 | 6 | 7 |
| `IV*` | `8` | `x ≥ 3` | 8 | 4 | 8 |
| `III*` | `9` | `x ≥ 3` | 9 | 3 | 9 |
| `II*` | `10` | `x ≥ 3` | 10 | 2 | 10 |

The three numerical columns are `tameDiscriminantOrder`, `tameGcdOrder`
and `tameRadicalWeight`. The predicate `tameC₄Test` uses only the thresholds
one and three. In `tameValuationTest` the threshold `k` means `k ≤ x`.
In `tameInvariantTest` the input is `|c₄|` and the threshold means
`p^k ∣ |c₄|`.

The table after (4) in [H, §2, p. 2] gives `d_s`, `g_s` and an upper
bound for `s_p` whose sixfold multiple is `t_s`. For the bad classes the
weights in [H, §1, table before Theorem 1] are `w_T = g_T + t_T` and
`u_T = t_T/6`. The tests here eliminate `y` from the local classification.

Prove the constructor equations and pairwise disjointness of the tests
for fixed inputs. Show `g_s ≤ d_s`, with strict inequality precisely on
the positive indexed rows. Show that `g_s + t_s` is zero for `I₀`, six
for the unstarred bad symbols and `I₀*`, and twelve otherwise. Prove that
`d_s + 1` minus the component count is zero for `I₀`, one for `Iₙ` with
`n > 0`, and two on the additive rows.

*Needs:* Tau Ceti reduction symbols, component counts and algorithmic Ogg exponents.

*Check:* For `p = 5` and `d = 8`, the inputs `|c₄| = 1, 25, 0` give
`x = 0, 2, ∞` and select `I₈, I₂*, IV*` respectively.

### 1.2 Agreement with Tate's algorithm

Let `W` be an integral equation minimal over `R` with elliptic generic
fibre. For every symbol `s` prove

    (W.baseChange K).reductionSymbol R = s  ↔  tameValuationTest s x d.

For the resulting symbol prove

    min(3x, 2y) = g_s.

Tau Ceti gives the algorithmic Ogg exponent as zero at good reduction,
one at multiplicative reduction and at least two at additive reduction.
When 2 and 3 are units in `R`, prove that the exponent at additive
reduction is exactly two. With `m_s` the component count, this follows
from `d = d_s` and `d_s + 1 − m_s = 2` in §1.1. None of these statements
requires `R` to be complete.

Start with the terminal equations of [T] and [S, IV §9, Steps 1–10],
in the order of the last column of §1.1. At Steps 1 and 2,
`IsTateTerminal.addVal_Δ_eq` gives `d = n` for `Iₙ`, including `I₀`.
For `n > 0`, `IsTateTerminal.hasMultiplicativeReduction_iff` gives
multiplicative reduction, so `c₄` is a unit and `x = 0`. On every
additive row, `IsTateTerminal.dvd_c₄` gives `x ≥ 1`. These results
hold without assuming that 2 and 3 are units.

For Steps 3–10, use the unit hypotheses to derive `d = d_s` on each
additive row. At Step 6 use the nonzero discriminant of the residual
cubic. At Step 7 treat the odd and even stages separately. In each
case use the last nondivisibility test to obtain `d = n + 6` and show
`x = 2`. At Steps 8–10 prove `x ≥ 3`. For the additive normal forms
compare [DD, Theorem 1 and Proposition 2] over a complete ring.

Changes between minimal equations scale `c₄, c₆, Δ` by units. Transport
the tests back along these changes. Existence of a terminal equation
gives exhaustiveness on minimal inputs, and disjointness gives the
converse. For a short equation `Y² = X³ + a₄X + a₆` one has
`c₄ = −48a₄` and `c₆ = −864a₆`. Thus the valuations here are those of
the two short coefficients in [GOT, §2.1, Cases 1–10] over `ℚ` at
`p ≥ 5`. The test here eliminates the explicit conditions on `y`
from [H, §2, p. 2] while retaining the index `n`.

For the common factor, the identity and the fact that `1728` is a unit give

    min(3x, 2y) = min(3x, d).

The rows `IV` and `I₀*` require `x ≥ 2`, and `II*` requires `x ≥ 4`.
Indeed, if `3x < d`, then `2y = 3x`. This rules out `x = 1` in the
first two rows and `x = 3` in the third by parity. Include `c₄ = 0`
and `c₆ = 0` using the extended valuation.

Specialize to an integer equation minimal at a prime `p ≥ 5`. Show that
`k ≤ v(c₄)` over `ℤ_(p)` is equivalent to `p^k ∣ |c₄|` over `ℕ`, and that
the local order of `Δ` is `W₀.Δ.natAbs.factorization p`. Deduce the equivalence
with `tameInvariantTest` and `v_p(G) = g_s` for `G = invariantGcd W₀`.
For the reduced minimal model, `symbolAt E p hp` uses the height-one
prime `(p)` and invariance under the rational change of variables from `E`.

*Needs:* §1.1, Tau Ceti terminal conditions and invariance of the reduction symbol, Mathlib discrete valuations, localizations and Weierstrass invariants.

*Check:* At `p = 5`, the curves `Y² = X³ + 5²` and `Y² = X³ + 5⁴` both
have `c₄ = 0`. Their discriminant orders are four and eight, giving `IV`
and `IV*` with gcd orders four and eight. The curve `Y² = X³ + 25X`
has `c₆ = 0`, `d = 6`, symbol `I₀*` and `v₅(G) = 6`. All three are
minimal at five because their discriminant orders are below twelve.

## Layer 2: prime products

### 2.1 Class radicals and the common factor

Form the products of [H, §1, p. 1] by filtering the prime factors of
`|Δ|` by `p ≥ 5` and the nine bad rows of §1.1. Group indices as in the
conventions. For each row `T` take the product `R_T` of the resulting primes.
Prove the membership test, positivity, squarefreeness, pairwise coprimality
and independence of the minimal equation. Show that the product over
the rows is the radical of `|Δ|` with its factors at two and three removed.

For factors in a commutative monoid, `tameProduct` multiplies `f(p,s)`
over these primes, using the actual symbol `s` at each `p`. Prove that
this product equals the product over `T` of the products over prime
divisors of `R_T`. Taking the factor `p^g_s` or `p^t_s` gives

    U = ∏_T R_T^g_T,    P = ∏_T R_T^t_T.

Use the local gcd orders of §1.2 to prove

    G = 2^(v₂(G)) 3^(v₃(G)) U,    v₂(G) ≤ 21,    v₃(G) ≤ 16.

The small-prime argument after the table in [H, §2, p. 2] bounds both
orders by 21. For the stated refinement at three, use global minimality
in the form

    u⁴ ∣ 27c₄  and  u⁶ ∣ 54c₆  ⟹  u ∣ 6.

Taking `u = 4` rules out `2⁸ ∣ c₄` and `2¹¹ ∣ c₆` simultaneously.
Taking `u = 9` rules out `3⁵ ∣ c₄` and `3⁹ ∣ c₆` simultaneously.

*Needs:* §1.2, Tau Ceti global minimal models and the scaling divisibility theorem, Mathlib natural number factorization and finite products.

*Check:* For `Y² = X³ + 25X`, the only tame bad prime is five. The
products are `U = 5⁶` and `P = 1`. An empty class contributes one.

### 2.2 The primitive radical

Assume `AB ≠ 0`. Prove that the signed triple

    (c₆²/G, 1728Δ/G, c₄³/G)

consists of nonzero integers with coprime first two entries and sum of
the first two equal to the third. Its radical and maximum absolute entry are

    R = rad((A/G)(B/G)(D/G)),    M = H/G.

At every prime put `a = v_p(A)`, `b = v_p(B)`, `e = v_p(D)` and
`g = min(a,b)`. Prove `g = v_p(G) ≤ e`. If `g < e`, then `a = b = g`.
Show `r = v_p(R)` is zero when `a = b = e = g` and one otherwise.
The local exponent `s_p` in [H, §2, (3)] satisfies
`6s_p = 6r + 5g − 2a − 3b` in this notation. At `p ≥ 5` prove

    6r + 5g ≤ 2a + 3b + t_s.

Use `3 ∣ a`, `2 ∣ b` and §1.2, as in `tame_primitive_radical_bound`.
At two and three use the same inequality with six in place of `t_s`.
Compare the prime exponents to obtain the integral divisibility
`primitive_radical_pow_six_dvd`, then bound each quotient by `M` to
recover the numerical estimate of [H, §2, (3) and the table after (4)].

    R⁶ ∣ 6⁶ (A/G)² (B/G)³ P,    R⁶ ≤ 6⁶ M⁵ P.

*Needs:* §1.2, §2.1, Mathlib integer coprimality, radicals and prime factorizations, and Lean core integer gcd.

*Check:* For `(a,b,e) = (6,6,6)`, division removes the entire prime from
the triple. For `(6,6,8)` the prime survives and `t_s = 6` at a tame
prime. Taking the radical before division would fail the first case.

## Layer 3: the weighted height estimate

### 3.1 Absorption and the uniform bound

For `ε > 0` set `η = ε/(36 + 5ε)`. Suppose `K ≥ 1` bounds the maximum
absolute entry of every nonzero coprime integer triple `a + b = c` by
`K rad(|abc|)^(1 + η)`. Prove the following bound for every `E/ℚ` as
above, with the constant from [H, §2, (4) and the end of §2].

    H ≤ 6^(27 + ε) K^(6/(1 − 5η)) U P^(1 + ε/6).

When `AB ≠ 0`, combine `M ≤ K R^(1 + η)` with §2.2. Raise to the
sixth power and cancel the positive factor `M^(5(1 + η))`. Use
`1 − 5η > 0` and `6(1 + η)/(1 − 5η) = 6 + ε`, then multiply by
`G ≤ 6²¹ U`. When `AB = 0`, prove `H = G = D` directly and apply §2.1.

Deduce `tame_height_bound` from `TauCeti.AbcConjecture` by increasing
the supplied constant to at least one. Regroup the prime factors as in
§2.1 to obtain the estimate in the summary, [H, Theorem 1, (2)]. Derive
the bound with `|Δ|` on the left as a corollary.

Qualitative `abc` suffices here. For an explicit constant, [H, §2]
cites the proposed bound in [O, Theorem A]. A bound on positive triples
applies to the signed triple in §2.2 by moving terms across the equality
and taking absolute values. This preserves the radical and makes the
largest absolute entry the sum of the other two.

*Needs:* §§2.1–2.2, Tau Ceti rational abc, Mathlib real powers and finite products.

*Check:* At `ε = 6` the input exponent is `1 + 1/11` and the power
of `P` is two. The exponents of `I₀*` and `I₁*` are six and eighteen
respectively.

## Scope and ownership

[EllipticCurves](../EllipticCurves/README.md) supplies Tate's algorithm
and the algorithmic conductor in Layer 4, minimal equations in Layer 4.5a,
and the Szpiro and `abc` statements and their implications in Layer 8.
The new targets identify the tame valuation tests with the algorithm's
output, retain the separate prime products, and give the conditional
upper estimate of [H, §§1–2]. The three-term height here includes
`1728|Δ|`. The two-term height in the existing implication lies between
`H/2` and `H` by the signed identity.

The effective Szpiro statement in [AA] uses `KodairaSymbol.componentCount`.
The reduction in [CH] uses local conductor bounds to pass from the
rational `abc` statement in [AA] to its modified Szpiro bound. For
semistable equations, [SA] shows that the common factor divides `1728`.
In §2.1 additive primes can also divide the common factor. The products
`U` and `P` track their contributions to the gcd and the primitive
radical separately.

Geometric fibre classification, Artin conductors, a proof of `abc`,
necessity of the weights, endpoint obstructions and optimization of the
multiplier lie outside these targets.

## Exact supplier contracts

### From Lean core

- `Int.gcd_ediv_gcd_ediv_gcd` in `Init.Data.Int.Gcd` gives coprimality
  after division by the gcd.

### From Mathlib

- `WeierstrassCurve.c_relation`, `WeierstrassCurve.IsMinimal` and
  the invariant formulas for `WeierstrassCurve.VariableChange` supply
  the signed identity, minimality and scaling laws.
- `WeierstrassCurve.integralModel` and `WeierstrassCurve.baseChange_integralModel_eq`
  recover an integral equation from an integrality instance.
- `IsDiscreteValuationRing.addVal`, `addVal_le_iff_dvd` and
  `Localization.AtPrime` relate the normalized valuation to divisibility.
  `IsDedekindDomain.HeightOneSpectrum.ofPrime` constructs the place `(p)`
  from `Ideal.prime_span_singleton_iff` and `Nat.prime_iff_prime_int`.
- `Nat.factorization_gcd`, `Nat.factorization_mul`,
  `Nat.factorization_le_iff_dvd`, `Nat.primeFactors` and
  `UniqueFactorizationMonoid.radical` supply the arithmetic of the products.
- `Finset.prod`, `Real.rpow_le_rpow` and `Real.rpow_mul` supply the
  finite products and real exponent arithmetic.

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.EllipticCurve.TateAlgorithm.Reduction.Symbol`
  supplies `TauCeti.ReductionSymbol`, `componentCount` and
  `algorithmicOggExponent`.
- `Terminal` supplies `WeierstrassCurve.IsTateTerminal`,
  `WeierstrassCurve.IsTateTerminal.addVal_Δ_eq` and
  `WeierstrassCurve.IsTateTerminal.dvd_c₄`. The `Reduction.Type` module
  supplies `WeierstrassCurve.IsTateTerminal.hasMultiplicativeReduction_iff`.
- `Reduction.Curve` supplies `reductionSymbol_eq_iff`,
  `exists_isTateTerminal_reductionSymbol` and `reductionSymbol_smul`.
  For the Ogg exponent use `natCast_algorithmicOggExponent`,
  `algorithmicOggExponent_eq_zero_iff`, `algorithmicOggExponent_eq_one_iff`
  and `two_le_algorithmicOggExponent_iff`.
- `WeierstrassCurve.reducedMinimalModel`,
  `isReducedMinimal_reducedMinimalModel` and `IsGlobalMinimal.isIntegral`
  give the global model and its integrality. `IsGlobalMinimal.isMinimal`
  gives minimality at each prime, and `IsGlobalMinimal.dvd_six_of_pow_dvd`
  gives the small-prime estimate.
- `TauCeti.RingTheory.Radical.NatInt` supplies
  `Nat.factorization_radical_apply` for the primitive radical.
- `TauCeti.NumberTheory.AbcConjecture` supplies `TauCeti.AbcConjecture`
  and `TauCeti.abcConjecture_iff`. The comparison point is
  `TauCeti.AbcConjecture.algorithmicModifiedSzpiroConjecture` in
  `TauCeti.AlgebraicGeometry.EllipticCurve.Szpiro`.

## References

- [H] Adam Henriksson, [*Sharp Szpiro exponents by Kodaira type for rational elliptic curves*](https://doi.org/10.5281/zenodo.25138674),
  [Zenodo v2](https://zenodo.org/records/25138674), 12 December 2026.
  See Theorem 1, equation (2) on p. 1, the local table and (3)–(4) on p. 2,
  and the zero-invariant case on pp. 2–3. The preprint credits GPT-6.3
  Astra for the main AI contributions to the proof.
  The author's [Lean formalization](https://github.com/ad-he-nx/szpiro-lean/tree/eba29debc1e21d5da491bc52f6c55ba9ee77b11e)
  ([CC BY 4.0](https://github.com/ad-he-nx/szpiro-lean/blob/eba29debc1e21d5da491bc52f6c55ba9ee77b11e/LICENSE))
  uses [arithmetic tests](https://github.com/ad-he-nx/szpiro-lean/blob/eba29debc1e21d5da491bc52f6c55ba9ee77b11e/Solution.lean#L3074-L3086)
  grouping the positive indices. Here §1.2 relates the indexed tests
  to Tau Ceti's output.
- [DD] T. Dokchitser and V. Dokchitser,
  [*A remark on Tate's algorithm and Kodaira types*](https://www.impan.pl/shop/en/publication/transaction/download/product/82291),
  Acta Arithmetica 160 (2013), 95–100, Theorem 1 and Proposition 2,
  proofs in §§1–2.
- [GOT] M. Griffin, K. Ono and W.-L. Tsai,
  [*Tamagawa products of elliptic curves over ℚ*](https://doi.org/10.1093/qmath/haab042),
  Quarterly Journal of Mathematics 72 (2021), 1517–1543,
  [§2.1, Cases 1–10](https://arxiv.org/pdf/2105.03513#page=5).
- [AA] L. Alpöge and a collaborator,
  [Lean statement archive](https://alpo.ge/statements_only.tar.gz),
  7 December 2026. See the [component count and conductor](https://github.com/cghart/alpoge-statements-audit/blob/806f5356a815ddc7129f8642623032f2be81c4a2/StatementsOnly/SzpiroConjecture.lean#L105-L157)
  and the [effective statement](https://github.com/cghart/alpoge-statements-audit/blob/806f5356a815ddc7129f8642623032f2be81c4a2/StatementsOnly/SzpiroConjecture.lean#L181-L187)
  in the copy of `SzpiroConjecture.lean` in [CH].
- [CH] Chris Hart and contributors, [*Tate’s Algorithm and the Rational abc ⇒ Szpiro Reduction*](https://github.com/cghart/alpoge-statements-audit/blob/806f5356a815ddc7129f8642623032f2be81c4a2/Reductions/Curves/TateAlgorithm.lean#L2036-L2069),
  9 December 2026. See also the [local conductor bounds](https://github.com/cghart/alpoge-statements-audit/blob/806f5356a815ddc7129f8642623032f2be81c4a2/Reductions/Curves/TateAlgorithm.lean#L1217-L1250).
- [SA] `wwwourstudio/SzpiroABC`, [*abc ⇒ modified Szpiro (Oesterlé)*](https://github.com/wwwourstudio/SzpiroABC/blob/58bda512222ea2409bec9866139fcc3c58958d2b/SzpiroABC/AbcToModSzpiro.lean#L197-L258),
  9 December 2026. See `common_dvd_1728` and `abc_implies_modifiedSzpiro`.
- [O] OpenAI, [*The abc conjecture*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf),
  11 December 2026 edition, [released 12 December 2026](https://github.com/openai/math/blob/main/history.md#december-12-2026),
  [Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L128-L137).
  The Lean sources give the
  [qualitative inequality](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean#L46-L48)
  and an [explicit multiplicative bound](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Effective/Main.lean#L56-L59)
  for positive triples.
- [T] J. Tate, *Algorithm for determining the type of a singular fibre in
  an elliptic pencil*, Lecture Notes in Mathematics 476 (1975), 33–52.
- [S] J. H. Silverman, *Advanced Topics in the Arithmetic of Elliptic
  Curves*, Springer, 1994, Chapter IV, §9, Steps 1–10.
