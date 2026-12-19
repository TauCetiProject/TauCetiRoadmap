# Roadmap: truncated counting and the abc conjecture

**Summary.** The abc conjecture of Masser and Oesterlé bounds `max(|a|, |b|, |c|)` by
`C_ε · rad(abc)^(1+ε)` for coprime integers `a + b = c`, where `rad(n)` is the product of the
distinct primes dividing `n`. Seen on the projective line, it compares the height of a rational
point with a *truncated counting function*: the sum of `log p` over the primes at which the point
meets a fixed finite set of points, each prime counted once. This roadmap builds the elementary
consequences of that reading which pass through Belyi polynomials. The conjecture is never
asserted: it is a hypothesis, or one side of an equivalence, in every statement that involves it.

For a binary form `F` with integer coefficients, of degree `r`, and coprime integers `s, t`, write
`h(s, t) = log max(|s|, |t|)` and `N_F(s, t) = log rad F(s, t)`.

- *Langevin's theorem.* The abc conjecture holds if and only if, for every form `F` without
  repeated factors over `ℚ` and every `ε > 0`, there is a constant `C` with
  `(r − 2 − ε) h(s, t) ≤ N_F(s, t) + C` at all coprime `(s, t)` with `F(s, t) ≠ 0`. For
  `F = XY(X + Y)` this inequality is the abc conjecture itself.
- *The Brownawell–Masser example.* For `n ≥ 2` and `ε < 1 − 1/n`, the analogous truncated
  inequality, with `(1 − ε)` times the height, for the
  `n + 2` hyperplanes `y₀ = 0, …, yₙ = 0, y₀ + ⋯ + yₙ = 0` of `ℙⁿ` fails at points outside
  any given finite union of hyperplanes.
- *Roth's inequality with a type.* If every coprime triple of nonzero integers obeys
  `log max(|a|, |b|, |c|) ≤ log rad(abc) + ψ(log max(|a|, |b|, |c|))` for a nondecreasing `ψ`,
  then for every algebraic `β ∈ ℂ`, finite set `S` of primes and points `α_p ∈ ℚ̄_p`
  algebraic over `ℚ`, there are constants `d` and `K` with
  `λ_∞(s/t, β) + Σ_(p ∈ S) λ_p(s/t, α_p) ≤ 2 h(s, t) + ψ(d h(s, t)) + K` at every reduced
  fraction `s/t` other than `β` and the `α_p`, where `λ_v(x, γ) = max(0, −log |x − γ|_v)`.

Two facts about Belyi polynomials carry the proofs of Langevin's theorem and of Roth's
inequality with a type: such a polynomial attains the Mason–Stothers bound with equality, and
its homogenization turns every separable form into integral abc triples whose radical is
controlled by the form. The roadmap builds on Tau Ceti's statement of the abc conjecture, on the
polynomial Belyi maps of BelyiMaps and the comparison of heights under forms of
HeightsRationalPointsAndObstructions, both implemented in Tau Ceti, and on Mathlib's heights of
rational points and algebraic closures of `ℚ_p`.

Layer 1 builds the Belyi polynomials and their integral triples. Layer 2 defines the truncated
counting function of a form, proves the equivalences around it and gives the Brownawell–Masser
example. Layer 3 treats error functions for the abc conjecture and the type of algebraic
points at finitely many places of `ℚ`.

## Conventions

- A *form of degree `r`* is a homogeneous polynomial `F ∈ ℤ[X, Y]` of degree `r`, with
  `X = X₀`, `Y = X₁` in Lean's `MvPolynomial (Fin 2) ℤ`, for `r ≥ 0`. It is *squarefree over `ℚ`*
  when its image in `ℚ[X, Y]` is squarefree: no irreducible factor of positive degree is
  repeated. Its integer content is unrestricted, and the zero form is never squarefree.
- Points of `ℙ¹(ℚ)` are coprime pairs of integers `(s, t)`, the pairs `±(s, t)` giving the same
  point. The *height* is `h(s, t) = log max(|s|, |t|)`; for a coprime pair it is Mathlib's
  logarithmic height of `(s, t)` and it is `≥ 0`, since `(0, 0)` is not coprime.
- `rad(n)` for an integer `n` is Mathlib's `UniqueFactorizationMonoid.radical` of `|n|` in `ℕ`:
  the product of the distinct primes dividing `n`. Its junk value is `rad(0) = 1`, and
  `rad(±1) = 1`; so `log rad(n) ≥ 0` for every integer `n`.
- For a form `F` and integers `s, t`, `N_F(s, t) = log rad F(s, t)`, the *truncated counting
  function*. Every statement about it assumes `F(s, t) ≠ 0`; the value `0` at `F(s, t) = 0` is
  junk.
- The abc conjecture is Tau Ceti's `TauCeti.AbcConjecture`: for every `ε > 0` there is `C` with
  `max(|a|, |b|, |c|) ≤ C · rad(abc)^(1+ε)` for all integers `a, b` coprime and `c = a + b`,
  zero allowed. Applied to `(1, 0, 1)` it forces `C ≥ 1`.
- For a triple `a + b = c`, `H(a, b, c) = log max(|a|, |b|, |c|)`.
- The *critical values* of `q ∈ K[x]` in a field `L ⊇ K` are the values of `q` at the roots of
  `q′` in `L` (Tau Ceti's `Polynomial.criticalValues`). For a constant `q` there are none.
- `L(P)` is the sum of the absolute values of the coefficients of an integer polynomial `P`; for
  a form `P` of degree `e`, `|P(s, t)| ≤ L(P) max(|s|, |t|)^e`.
- For `α ∈ ℂ` and a rational `x`, `λ_∞(x, α) = max(0, −log |x − α|)`. For a prime `p`, `ℚ̄_p`
  is Mathlib's `PadicAlgCl p`, an algebraic closure of `ℚ_p` whose norm `|·|_p` extends the
  `p`-adic norm, so `|p|_p = 1/p`; for `α ∈ ℚ̄_p`, `λ_p(x, α) = max(0, −log |x − α|_p)`. These
  are the closeness of `x` to `α` at `∞` and at `p` (van Frankenhuysen, §2.2, p. 49, where
  `v_p(x) = −ord_p(x) log p`, and p. 55). At `x = α` Lean's `log 0 = 0` makes either one `0`,
  and statements exclude `x = α` where it matters.

## Layer 1: Belyi polynomials and their integral triples

### 1.1 Belyi polynomials attain the Mason–Stothers bound

Let `K` be a field of characteristic `0` and `q ∈ K[x]` of degree `d ≥ 1` whose critical values
in an algebraic closure `K̄` lie in `{0, 1}`. Then `q(q − 1)` has exactly `d + 1` distinct roots
in `K̄`: the radical of `q(q − 1)` in `K[x]` has degree `d + 1` (`natDegree_radical_mul_sub_one`;
van Frankenhuysen, (6.9) p. 62, in the polynomial case; Billerey, Lemme 1.6, for rational
functions). Mason–Stothers (Mathlib's `Polynomial.abc`, applied to `q`, `1 − q`, `−1`) gives the
lower bound `d + 1` for every nonconstant `q`; the critical-value hypothesis gives equality.

*Needs:* Tau Ceti `Polynomial.criticalValues`; Mathlib
`Polynomial.derivative_rootMultiplicity_of_root`, `UniqueFactorizationMonoid.radical`,
`IsAlgClosed.splits`.

**Checks.**
- `q = (27/4) x²(1 − x)`, degree `3`: its critical points are `0` and `2/3`, with values `0`
  and `1`; `q − 1 = −(1/4)(3x − 2)²(3x + 1)`, so the distinct roots of `q(q − 1)` are
  `0, 1, 2/3, −1/3`, four of them.
- `q = x`: no critical points; `x(x − 1)` has two distinct roots.
- Negative control (critical values): `q = x³ − 3x` has critical values `−2` and `2`. Its roots
  `0, ±√3` and the three roots of `x³ − 3x − 1` (discriminant `81 > 0`, distinct and real) give
  six distinct roots, not four.
- Negative control (degree): a constant `q` has no critical points, so the hypothesis on
  critical values holds, but `q(q − 1)` is constant and its radical has degree `0`, not `1`.

*Route (proved here).* Work in `K̄`. Since `K` has characteristic `0` and `d ≥ 1`, `q′` is a
nonzero polynomial of degree `d − 1` and splits in `K̄`, so the multiplicities of its roots add
up to `d − 1`. The roots of `q` and of `q − 1` are disjoint. If `β` is a root of `q` of
multiplicity `m`, it is a root of `q′` of multiplicity `m − 1`; the same holds for the roots of
`q − 1`, whose derivative is `q′`. Every root `γ` of `q′` has `q(γ)` among the critical values,
so `q(γ) ∈ {0, 1}`: `γ` is a root of `q` or of `q − 1`. Writing `n₀` and `n₁` for the numbers
of distinct roots of `q` and of `q − 1`, and summing over them,
`d − 1 = (d − n₀) + (d − n₁)`, so `n₀ + n₁ = d + 1`. In characteristic `0` the radical of
`q(q − 1)` is the product of its distinct monic irreducible factors, each separable, with no
common root; so its degree is the number of distinct roots of `q(q − 1)` in `K̄`, which is
`n₀ + n₁`.

### 1.2 The Belyi triple of a separable form

Let `F` be a form of degree `r`, squarefree over `ℚ`. There are an integer `d ≥ 1`, forms `A`
and `B` of degree `d`, a nonzero integer `D` and a nonzero form `G` of degree `d + 2 − r`, with
`r ≤ d + 2`, such that `A + B = D Y^d`, `A(1, 0) ≠ 0`, and for all integers `s, t`, the radical
`rad(A(s, t) B(s, t) D t)` divides `F(s, t) G(s, t)` (`exists_belyiTriple`; Billerey, Prop. 1.7,
Lemme 1.9 and the degree count of §1.4; Langevin, Théorème 8). The forms `A` and `B` have no
common zero in `ℚ̄² ∖ {0}`: a common zero has `Y = 0`, and then `A(X, 0) = A(1, 0) X^d = 0`
forces `X = 0`.

*Needs:* §1.1; Tau Ceti
`TauCeti.exists_polynomial_aeval_mem_criticalValues_subset`; Mathlib
`MvPolynomial.IsHomogeneous`, `UniqueFactorizationMonoid.radical`, `Polynomial.IsPrimitive`.

**Checks.**
- `F = XY(X + Y)`, `r = 3`: the roots of `F(x, 1) = x(x + 1)` are `0` and `−1`, and `q = −x`
  sends them to `0` and `1`, with no critical point. Then `d = 1`, `D = 1`, `A = −X`,
  `B = X + Y`, `A + B = Y`, and `G = 1` of degree `0 = d + 2 − r`: `rad(−s (s + t) t)` divides
  `s t (s + t)`.
- `F = X² − 2Y²`, `r = 2`: `q = 1 − x²/2` sends `±√2` to `0` and has the single critical value
  `q(0) = 1`. With `P = 2 − x²`, `D = 2`: `A = 2Y² − X²`, `B = X²`, `A + B = 2Y²`; the distinct
  irreducible factors of `A B Y` are `2Y² − X²`, `X`, `Y`, of total degree `4 = d + 2`, and
  `G = 2XY` has degree `2 = d + 2 − r`.
- `F = 1`, `r = 0`: `q = x` gives `A = X`, `B = Y − X`, `D = 1`, and `G = XY(Y − X)` of degree
  `3 = d + 2`.

*Route (proved here).*
1. Let `f(x) = F(x, 1)` and let `S` be its set of roots in `ℚ̄`, finite and integral over `ℚ`
   (empty when `f` is constant). Tau Ceti's polynomial Belyification gives a nonconstant
   `q ∈ ℚ[x]` with `q(S) ⊆ {0, 1}` and all its critical values, in every field of
   characteristic `0`, in `{0, 1}`. Let `d = deg q ≥ 1`.
2. Write `q = P/D` with `P ∈ ℤ[x]` of degree `d` and `D` a positive integer. Put
   `A(X, Y) = Y^d P(X/Y)` and `B = D Y^d − A = −Y^d (P − D)(X/Y)`. Both are forms of degree `d`,
   since `P` and `P − D` have degree `d`, and `A(1, 0)` is the leading coefficient of `P`.
3. By §1.1 over `ℚ`, `q(q − 1) = P(P − D)/D²` has `d + 1` distinct roots in `ℚ̄`. Let
   `m₁, …, m_k ∈ ℤ[x]` be primitive irreducible polynomials, pairwise non-associate, one for
   each irreducible factor of `P(P − D)` over `ℚ`; their degrees add up to `d + 1`. Let `M_j`
   be the homogenization `Y^(deg m_j) m_j(X/Y)` and `M₀ = Y`. Homogenization is multiplicative
   for polynomials, so `A · B · D Y^d = c′ ∏_j M_j^(e_j)` for a nonzero integer `c′` and
   exponents `e_j ≥ 1`; the `M_j`, `0 ≤ j ≤ k`, are pairwise non-associate primitive irreducible
   forms of total degree `d + 2`.
4. Write `F = c_F F₀` with `c_F` the content and `F₀` primitive. As `F` is squarefree over `ℚ`,
   Gauss's lemma makes `F₀` a product of pairwise non-associate primitive irreducible forms
   `φ_i` of positive degree. If `φ_i = ±Y` it is `±M₀`. Otherwise `φ_i(x, 1)` has degree
   `deg φ_i` and is irreducible over `ℚ` (a factorization over `ℚ` would homogenize to one of
   `φ_i`); it divides `f`, so it has a root `β ∈ S`, and `q(β) ∈ {0, 1}` makes `β` a root of
   `P(P − D)`. So `φ_i(x, 1)` divides `P(P − D)` and is associate to one `m_j`, and `φ_i = ±M_j`.
   Distinct `φ_i` give distinct `j`. Hence `r = Σ deg φ_i ≤ d + 2`, and the product `G₀` of the
   `M_j` not of this form has degree `d + 2 − r` with `F₀ G₀` equal, up to
   sign, to the product of all the `M_j`, `0 ≤ j ≤ k`.
5. Put `G = c′ G₀`, a nonzero form of degree `d + 2 − r`, so that
   `F(s, t) G(s, t) = ±c_F c′ ∏_j M_j(s, t)`. Let `p` be a prime dividing `A(s, t) B(s, t) D t`.
   As `d ≥ 1`, `p` divides `A(s, t) B(s, t) D t^d = c′ ∏_j M_j(s, t)^(e_j)`, so `p` divides `c′`
   or some `M_j(s, t)`, and in both cases `F(s, t) G(s, t)`. A product of distinct primes each
   dividing an integer `m` divides `m`; this is the claim, trivially so when `m = 0`. When
   `A(s, t) B(s, t) D t = 0` the radical is `1`.

### Examples

The Check of §1.2 with `r = 3` gives the triple `(−s, s + t, t)`, with which the route of §2.3
reduces to that of §2.2 (Layer 2 examples); the Check with `r = 2` gives the triples of the Layer 3
example for `β = √2`.

### Dependencies

§1.1 uses Tau Ceti and Mathlib only. §1.2 uses §1.1 and Tau Ceti's polynomial Belyification.

## Layer 2: truncated counting functions of binary forms

### 2.1 The truncated counting function and the Form-abc inequality

Define `truncatedCounting F s t = log rad F(s, t)`, the function `N_F(s, t)` of the Conventions,
and the proposition `FormAbcInequality F r`: for every `ε > 0` there is a real `C` such that
`(r − 2 − ε) h(s, t) ≤ N_F(s, t) + C` for all coprime integers `s, t` with `F(s, t) ≠ 0`.
`N_F(s, t)` adds `log p` once for each prime `p` dividing `F(s, t)`. For `F = XY(X + Y)` it is
Vojta's truncated counting function `N⁽¹⁾(D, x)`, for `S = {∞}`, of the sum `D` of the three
coordinate lines of `ℙ²` at the point `x = [s : t : −(s + t)]` (Vojta, pp. 190–191), and
`r − 2 = 1` is the degree of the canonical sheaf twisted by `D` on that line. (Definitions.)

*Needs:* Mathlib `UniqueFactorizationMonoid.radical`, `MvPolynomial.eval`.

**Checks.**
- `F = XY(X + Y)` at `(1, 8)`: `F = 72`, `N_F = log 6`, `h = log 8`; at `(2, 3)`: `F = 30`,
  `N_F = log 30`, `h = log 3`.
- `F = XY(X + Y)` at `(1, 63)`: `F = 63 · 64 = 2⁶ · 3² · 7`, `N_F = log 42 < h = log 63`.
- `F = X² − 2Y²` at the solutions `(3, 2)`, `(17, 12)`, `(99, 70)` of `s² − 2t² = 1`:
  `N_F = log rad(1) = 0`.

### 2.2 The abc conjecture is the three-point truncated inequality

The abc conjecture holds if and only if `FormAbcInequality (XY(X + Y)) 3` holds
(`abcConjecture_iff_formAbcInequality_three`; Vojta, Conjecture 22.6 and the computation on
pp. 190–191; Elkies, *The ABC's of number theory*, §6.4, p. 67).

*Needs:* §2.1; Tau Ceti `TauCeti.AbcConjecture`.

**Checks.**
- At `(s, t) = (1, 63)` the inequality asks `(1 − ε) log 63 ≤ log 42 + C`, and at the triple
  `1 + 63 = 64` the abc conjecture asks `64 ≤ C · 42^(1+ε)`.

*Route (proved here).* Forward: let `ε > 0` and take `C₁ ≥ 1` from the abc conjecture at `ε`.
For coprime `s, t` with `st(s + t) ≠ 0`, the triple `(s, t, s + t)` has `rad(abc) = rad F(s, t)`,
so `h(s, t) ≤ H(s, t, s + t) ≤ log C₁ + (1 + ε) N_F(s, t)`. As `h ≥ 0` and
`(1 − ε)(1 + ε) ≤ 1`, `(1 − ε) h ≤ h/(1 + ε) ≤ N_F + log C₁`. Backward: let `ε > 0`, put
`ε₀ = ε/(1 + ε)`, and take `C₀` from the hypothesis at `ε₀`, so that `1/(1 − ε₀) = 1 + ε`. Let
`a, b` be coprime and `c = a + b`. If `abc = 0`, coprimality makes the other two entries `±1`
and `max(|a|, |b|, |c|) ≤ 1 ≤ rad(abc)^(1+ε)`. Otherwise `(s, t) = (a, b)` is coprime with
`F(a, b) = abc ≠ 0`, so `log max(|a|, |b|) ≤ (1 + ε)(log rad(abc) + C₀)`, and
`max(|a|, |b|, |c|) ≤ 2 max(|a|, |b|)`. The constant `max(1, 2 e^((1+ε) C₀))` works.

### 2.3 Langevin's theorem

The abc conjecture holds if and only if `FormAbcInequality F r` holds for every form `F` of
degree `r` squarefree over `ℚ`, for every `r` (`abcConjecture_iff_forall_formAbcInequality`;
Billerey, Proposition 1.2 with its proof in §§1.1–1.4; Langevin, §§2 and 4, states the
variants (Form-abc) and (abGén.) and sketches the proof). For `r ≤ 2` the inequality holds
with `C = 0` for every form; the content is `r ≥ 3`.

*Needs:* §§1.2, 2.1, 2.2; Tau Ceti `TauCeti.AbcConjecture`,
`Height.exists_logHeight_eval_ge_of_zeroLocus`; Mathlib `Rat.logHeight_eq_max_abs_of_gcd_eq_one`,
`Height.mulHeight_smul_eq_mulHeight`.

**Checks.**
- Sharpness at `r = 2`: for `F = X² − 2Y²` the points `(3, 2)`, `(17, 12)`, `(99, 70)`, … of the
  Pell equation have `N_F = 0` and unbounded `h`, so `(r − 2 + δ) h ≤ N_F + C` fails for every
  `δ > 0` and `C`, while `FormAbcInequality F 2` holds.
- Negative control (squarefree): `F = X²Y` is a form of degree `3` with a repeated factor. At
  the coprime points `(1, 2^k)`, `F = 2^k`, `N_F = log 2` and `h = k log 2`, so
  `(1 − ε) k log 2 ≤ log 2 + C` fails for large `k` whenever `ε < 1`:
  `FormAbcInequality (X²Y) 3` is false.

*Route (proved here).* Backward: `XY(X + Y)` has degree `3` and is squarefree over `ℚ`, its three
linear factors being pairwise non-associate; apply §2.2. Forward: assume the abc conjecture and
fix `F`, `r` and `ε > 0`. If `r ≤ 2`, then `(r − 2 − ε) h ≤ 0 ≤ N_F`, so `C = 0` works. Let
`r ≥ 3` and take `d, A, B, D, G` from §1.2; put `δ = ε/(d + 2)` and take `C₁ ≥ 1` from the abc
conjecture at `δ`.
1. *Exceptional points.* The coprime pairs with `A(s, t) B(s, t) t G(s, t) = 0` are finitely
   many: `t = 0` gives `±(1, 0)`, and for `t ≠ 0`, `s/t` is a root of the nonzero polynomial
   `A(x, 1) B(x, 1) G(x, 1)`. On them `h` and `N_F` (where `F(s, t) ≠ 0`) take finitely many
   values, which the final constant covers.
2. *The triple.* Otherwise let `g = gcd(A(s, t), B(s, t)) > 0` and `a = A(s, t)/g`,
   `b = B(s, t)/g`, `c = a + b = D t^d/g`: coprime and nonzero.
3. *Height from below.* Over `ℚ` the forms `A, B` of degree `d` have no common zero in
   `ℚ̄² ∖ {0}` (§1.2), so Tau Ceti's comparison gives `K₀` with
   `d · logHeight(s, t) ≤ logHeight(A(s, t), B(s, t)) + K₀`. Scaling by `1/g` does not change the
   height, and for coprime integer pairs the height is `log max`, so
   `d h(s, t) − K₀ ≤ log max(|a|, |b|) ≤ H(a, b, c)`.
4. *Radical from above.* `rad(abc)` divides `rad(A(s, t) B(s, t) D t)`, which divides
   `F(s, t) G(s, t) ≠ 0` (§1.2). Being squarefree, it divides `rad(F(s, t) G(s, t))`, which is
   at most `rad F(s, t) · |G(s, t)| ≤ rad F(s, t) · L(G) max(|s|, |t|)^(d+2−r)`. So
   `log rad(abc) ≤ N_F + (d + 2 − r) h + log L(G)`.
5. *Combine.* The abc conjecture at `δ` gives
   `d h − K₀ ≤ log C₁ + (1 + δ)(N_F + (d + 2 − r) h + log L(G))`. Since
   `N_F ≤ log |F(s, t)| ≤ r h + log L(F)`, `(1 + δ) N_F ≤ N_F + δ (r h + log L(F))`. Collecting
   the terms in `h`: `(d − (1 + δ)(d + 2 − r) − δ r) h = (r − 2 − δ(d + 2)) h = (r − 2 − ε) h`,
   which is at most `N_F` plus a constant depending on `F` and `ε` only.

### 2.4 The Brownawell–Masser example

Let `n ≥ 2`, `ε < 1 − 1/n`, `C ∈ ℝ`, and let `H` be a finite set of nonzero integer vectors
`ℓ ∈ ℤ^(n+1)`. There is `a ∈ ℤ^(n+1)` with `gcd(a₀, …, aₙ) = 1`, `ℓ · a ≠ 0` for every `ℓ ∈ H`,
`(∏ a_i)(Σ a_i) ≠ 0`, and
`log rad((∏ a_i)(Σ a_i)) < (1 − ε) log max(|a₀|, …, |aₙ|, |Σ a_i|) − C`
(`exists_truncatedHyperplaneInequality_fails`; Vojta, Example 22.8, pp. 191–192, after
Brownawell and Masser, p. 430). With `a_(n+1) = −Σ a_i`, the left side is the truncated count of
the point `[a₀ : ⋯ : aₙ]` of `ℙⁿ(ℚ)` along the `n + 2` hyperplanes `y_i = 0` and
`y₀ + ⋯ + yₙ = 0`, and `log max(|a₀|, …, |a_(n+1)|)` differs from its height by at most
`log(n + 1)`: the inequality (22.7) of Vojta's notes fails for every `C` outside every finite
union of hyperplanes.

*Needs:* Mathlib `UniqueFactorizationMonoid.radical`, `Nat.choose_pos`,
`Polynomial.card_roots'`.

**Checks.**
- `n = 2`, `v = 7`: `a = (1, 14, 49)`, `Σ a_i = 64`, `rad(1 · 14 · 49 · 64) = 14`, and
  `log 14 ≈ 2.639 < log 64 ≈ 4.159`. The point `[1 : 14 : 49]` lies on the conic
  `y₁² = 4 y₀ y₂` (`196 = 4 · 49`), the image of `ℙ¹` that carries the points
  of the route.
- For `n = 1` and `ε > 0` the inequality along the three points `y₀ = 0`, `y₁ = 0`,
  `y₀ + y₁ = 0` is the abc conjecture (§2.2), and the bound of the route,
  `log rad < (r + 1) log 2` against a height `r log 2`, gives no violation: the route needs
  `(1 − ε) n > 1`, which for `n = 1` means `ε < 0`.

*Route (proved here).* For `r ≥ 1` let `v = 2^r − 1` and `a_i = C(n, i) v^i` for `0 ≤ i ≤ n`,
the image of `[1 : v]` under `[x₀ : x₁] ↦ [C(n, i) x₀^(n−i) x₁^i]`. Then `Σ a_i = (1 + v)^n =
2^(rn)`, `a₀ = 1` makes the gcd `1`, and every `a_i ≠ 0`. Every prime dividing
`(∏ a_i)(Σ a_i)` divides `B_n = ∏_i C(n, i)`, `v` or `2`, so
`rad((∏ a_i)(Σ a_i)) ≤ 2 B_n v < 2 B_n 2^r`, while the maximum is at least `2^(rn)`.
As `1 − ε > 1/n > 0`, the right side is at least `(1 − ε) n r log 2 − C`, and
`(1 − ε) n r log 2 − C − log(2 B_n) − r log 2 = ((1 − ε) n − 1) r log 2 − C − log(2 B_n)`,
which is positive for large `r` since `(1 − ε) n > 1`. For `ℓ ∈ H`,
`ℓ · a = Σ_i ℓ_i C(n, i) v^i` is the value at `v` of a nonzero polynomial of degree at most
`n`, since `ℓ ≠ 0` and the binomial coefficients are nonzero; it has at most `n` roots.
The values `2^r − 1` are distinct for distinct `r`, so all large `r` avoid the roots
of these finitely many polynomials.

### Examples

For `F = XY(X + Y)`, the triple of §1.2 is `(−s, s + t, t)` and the route of §2.3 reduces to the
route of §2.2 with `d = 1`.

### Dependencies

§2.1 uses Mathlib only. §2.2 uses §2.1 and Tau Ceti's abc conjecture. §2.3 uses §§1.2, 2.1,
2.2 and Tau Ceti's height comparison. §2.4 uses Mathlib only.

## Layer 3: error functions and the type of an algebraic number

### 3.1 The abc conjecture with an error function

For `ψ : ℝ → ℝ`, define `AbcConjectureWithError ψ`: every triple of nonzero integers `a, b`
coprime and `c = a + b` satisfies `H(a, b, c) ≤ log rad(abc) + ψ(H(a, b, c))`. The abc conjecture
holds if and only if `AbcConjectureWithError ψ` holds for some nondecreasing `ψ` with
`ψ(h)/h → 0` as `h → ∞` (`abcConjecture_iff_exists_abcConjectureWithError`; van Frankenhuysen,
§2.4, (2.6), p. 52, where `ψ(h)` is the minimum of `εh + K(ε)` over `ε > 0`).

*Needs:* Tau Ceti `TauCeti.AbcConjecture`; Mathlib `UniqueFactorizationMonoid.radical`.

**Checks.**
- `ψ(h) = 2h` satisfies the error inequality for every triple, since `log rad(abc) ≥ 0`, but
  `ψ(h)/h = 2`: the limit clause carries the content.
- No constant `ψ` works: for `1 + (2^r − 1) = 2^r` with `r = 6`, `63 = 3² · 7` and
  `H − log rad = log(64/42) ≈ 0.421`; with `r = 18`, `2^18 − 1 = 3³ · 7 · 19 · 73` and
  `H − log rad = log(262144/58254) ≈ 1.504`. For `r = 2 · 3^(k−1)`, `3^k` divides `2^r − 1`
  (Mathlib's `Int.emultiplicity_pow_sub_pow` at `p = 3`, `4^(3^(k−1)) − 1`), so
  `H − log rad ≥ (k − 1) log 3 − log 2` is unbounded (Elkies, Exercises 6.4.5–6.4.6).

*Route (proved here).* Backward: given `ψ` and `ε ∈ (0, 1)`, pick `h₀` with `ψ(h) ≤ εh` for
`h ≥ h₀`. Every triple with `H ≥ h₀` has `(1 − ε) H ≤ log rad(abc)`; the triples with `H < h₀`
have bounded entries and are finitely many; triples with a zero entry have
`max(|a|, |b|, |c|) ≤ 1`. So `max(|a|, |b|, |c|) ≤ C rad(abc)^(1/(1−ε))` for a constant `C ≥ 1`,
and `1/(1 − ε)` runs through all exponents `> 1`. Forward: for `n ≥ 1` take `C_n ≥ 1` from the
abc conjecture at `1/n` and put `K_n = log C_n ≥ 0`. For a nonzero coprime triple,
`log rad(abc) ≤ log |abc| ≤ 3H`, so `H − log rad(abc) ≤ K_n + (1/n) log rad(abc) ≤ K_n + 3H/n`.
Let `ψ(h)` be the infimum over `n ≥ 1` of `3h/n + K_n`. Each term is nondecreasing in `h`, so `ψ` is
nondecreasing; the infimum exists because each term is at least `min(3h, 0)`. The triple
inequality holds term by term, hence for `ψ`. For `h > 0`, `0 ≤ ψ(h)/h ≤ 3/n + K_n/h` for each
`n`, so `ψ(h)/h → 0`.

### 3.2 Distance to a root and the value of a form

Let `m ∈ ℤ[x]` be nonzero of degree `e`. For integers `s` and `t ≠ 0`, `t^e m(s/t)` is the
value at `(s, t)` of the homogenization of `m`, an integer.

- *At infinity.* If `α ∈ ℂ` and `m(α) = 0`, there is `K` such that for all integers `s` and
  `t ≠ 0`, `log |t^e m(s/t)| ≤ e log max(|s|, |t|) − λ_∞(s/t, α) + K`
  (`exists_log_norm_homogenized_le`; van Frankenhuysen, Lemma 6.2 (i), p. 64).
- *At a prime.* Define `padicCloseness p x α = λ_p(x, α)` for a prime `p`, a rational `x` and
  `α ∈ ℚ̄_p`. If `α ∈ ℚ̄_p` and `m(α) = 0`, there is `K` such that for all integers `s` and
  `t ≠ 0`, `log |t^e m(s/t)|_p ≤ −λ_p(s/t, α) + K` (`exists_log_norm_homogenized_le_padic`;
  van Frankenhuysen, Lemma 6.2 (ii), p. 64).

The source states both for the minimal polynomial and coprime `s, t`; neither restriction is
used by the proofs.

*Needs:* Mathlib `Polynomial.eval`, `IsCompact.exists_bound_of_continuousOn`, `PadicAlgCl`,
`PadicAlgCl.isNonarchimedean`, `PadicAlgCl.norm_extends`, `Padic.eq_padicNorm`,
`Padic.norm_int_le_one`.

**Checks.**
- `α = √2`, `m = x² − 2`, `(s, t) = (3, 2)`: the left side is `log |9 − 8| = 0`,
  `λ_∞ = −log(3/2 − √2) ≈ 2.4559` and `2 log 3 ≈ 2.1972`, so `K ≥ 0.258` is forced.
- At `s/t = α` (rational `α = 1/2`, `m = 2x − 1`, `(s, t) = (1, 2)`) both `log |0|` and
  `λ_∞(α, α)` take the junk value `0`, and the inequality holds for `K ≥ 0`.
- `p = 7`, `m = x² − 2`, `α ∈ ℚ̄₇` the square root of `2` in `ℚ₇` with `α ≡ 3 (mod 7)`,
  `(s, t) = (3, 1)`: `|9 − 2|₇ = 1/7`, so the left side is `−log 7`. As
  `(3 − α)(3 + α) = 7` and `3 + α ≡ 6 (mod 7)` is a unit, `|3 − α|₇ = 1/7` and
  `λ₇(3, α) = log 7`: the two sides agree at `K = 0`.

*Route at infinity (proved here).* Put `x = s/t`; then `|t| ≥ 1` and
`h = log max(|s|, |t|) ≥ log |t| ≥ 0`. If `|x − α| ≥ 1`, then `λ_∞ = 0` and
`|t^e m(x)| ≤ L(m) max(|s|, |t|)^e`. If `|x − α| < 1`, write `m = (x − α) P(x)` in `ℂ[x]`; on
the disc `|z| ≤ |α| + 1` the continuous `|P|` is bounded by some `M`. When `m(x) ≠ 0`,
`log |t^e m(x)| = e log |t| + log |x − α| + log |P(x)| ≤ e h − λ_∞(x, α) + log max(M, 1)`. When
`m(x) = 0` the left side is `0`: either `x = α` and `λ_∞ = 0`, or `x` is another root `γ` of
`m` and `λ_∞ ≤ Λ`, the largest `max(0, −log |γ − α|)` over the roots `γ ≠ α`. The constant
`K = max(log L(m), log max(M, 1), Λ)` works in all cases.

*Route at a prime (proved here).* Put `x = s/t` and `n = t^e m(x)`, an integer, so
`|n|_p ≤ 1`, and `|t|_p ≤ 1`, also when `p` divides `t`. If `|x − α|_p ≥ 1`, then `λ_p = 0`
and `log |n|_p ≤ 0`, also when `n = 0`, where the left side is `log 0 = 0`. If
`|x − α|_p < 1`, then `|x|_p ≤ max(|α|_p, 1) = R` by the ultrametric inequality. Write
`m = (x − α) P(x)` in `ℚ̄_p[x]` and let `M ≥ 1` bound `|P_i|_p R^i` for every coefficient
`P_i` of `P`; the ultrametric inequality gives `|P(z)|_p ≤ M` for `|z|_p ≤ R`. When
`m(x) ≠ 0`, `log |n|_p = e log |t|_p + log |x − α|_p + log |P(x)|_p ≤ −λ_p(x, α) + log M`.
When `m(x) = 0`, `n = 0` and the left side is `0`: either `x = α` and `λ_p = 0`, or `x` is
another rational root `γ` of `m` and `λ_p ≤ Λ_p`, the largest `λ_p(γ, α)` over the rational
roots `γ ≠ α` of `m`. The constant `K = max(log M, Λ_p)` works in all cases.

### 3.3 Roth's inequality with a type

Let `ψ` be nondecreasing with `AbcConjectureWithError ψ`. Let `β ∈ ℂ` be algebraic over `ℚ`,
let `S` be a finite set of primes, and for each `p ∈ S` let `α_p ∈ ℚ̄_p` be algebraic over
`ℚ`. There are an integer `d` and a real `K` such that
`λ_∞(s/t, β) + Σ_(p ∈ S) λ_p(s/t, α_p) ≤ 2 h(s, t) + ψ(d h(s, t)) + K` for all coprime
`s, t` with `t > 0`, `s/t ≠ β` and `s/t ≠ α_p` for every `p ∈ S`
(`exists_type_of_abcConjectureWithError`; van Frankenhuysen, Theorem 4.3, p. 56, with the
proof of §6.4, pp. 61–63). The case `S = ∅` is the inequality at the place at infinity alone.
Taking `ψ` from §3.1 gives, under the abc conjecture, the bound `(2 + ε) h + K_ε` for the
left side for every `ε > 0`: Roth's theorem with finitely many places (van Frankenhuysen,
Theorem 4.2, p. 56), which Tau Ceti proves unconditionally for real `β` and `S = ∅`.

Theorem 4.3 is the same inequality, with the same closeness, normalisation and height, stated
for every rational `x` (its closeness is infinite at `x = β` or `x = α_p`), and with three
differences. Its hypothesis (2.6) bounds `max(H − log rad(abc), 0)` by `ψ(H)`, which implies
`AbcConjectureWithError ψ`, and its `ψ` is introduced (p. 52) as the minimum over `ε > 0` of
the nondecreasing functions `εh + K(ε)`, so it is nondecreasing. Its set of places need not
contain the place at infinity, a case covered here by a non-real `β`, since every closeness is
`≥ 0`. It allows the point `∞` at a place, which is not stated here (Scope).

*Needs:* §§1.2, 3.1, 3.2; Tau Ceti `Height.exists_logHeight_eval_ge_of_zeroLocus`; Mathlib
`Rat.logHeight_eq_max_abs_of_gcd_eq_one`, `Height.mulHeight_smul_eq_mulHeight`, `minpoly`,
`PadicAlgCl`.

**Checks.**
- `β = √2`, `S = ∅`: the convergents `3/2`, `7/5`, `17/12` have `λ_∞ ≈ 2.456, 4.254, 6.010`
  against `2h ≈ 2.197, 3.892, 5.666`; the difference stays bounded, as Liouville's inequality
  for a quadratic number already shows.
- `β = √2`, `S = {7}`, `α₇` the square root of `2` in `ℚ₇` with `α₇ ≡ 3 (mod 7)`. Write
  `(3 + √2)^k = s_k + t_k √2`, so `s_k² − 2 t_k² = 7^k`: `(3, 1)`, `(11, 6)`, `(45, 29)`, ….
  In `ℚ₇`, `s_k − t_k α₇ = (3 − α₇)^k` has valuation `k`, and `7` divides neither `s_k` nor
  `t_k`, so `λ₇ = k log 7`, while `|s_k/t_k − √2| = 7^k/(t_k(s_k + t_k √2))`. For `k ≥ 2`
  the left side is `log(t_k(s_k + t_k √2))`; its excess over `2h = 2 log s_k` is
  `≈ −0.034, 0.208, 0.297` at `k = 2, 3, 4` and tends to `log √2 ≈ 0.347`, while `λ_∞` alone
  is `2h − k log 7 + O(1)`: the `p`-adic terms, weighted by `log p`, carry the left side up to
  `2h`.

*Route (proved here).* For `γ` algebraic over `ℚ`, in `ℂ` or in some `ℚ̄_p`, let `m_γ ∈ ℤ[x]`
be its minimal polynomial over `ℚ` made primitive with positive leading coefficient. Let `m` be
the product of the distinct polynomials among `m_β` and the `m_(α_p)`, `p ∈ S`, of degree
`e ≥ 1` (two points with the same minimal polynomial give one factor). Its factors are
irreducible and pairwise non-associate, so `m` is squarefree over `ℚ`; `m(β) = 0` in `ℂ` and
`m(α_p) = 0` in `ℚ̄_p` for every `p ∈ S`. Let `F = Y^e m(X/Y)`, a form of degree `e`,
squarefree over `ℚ` with `F(1, 0) ≠ 0`. Take `d₀, A, B, D, G` from §1.2 for `F`; `G` has
degree `d₀ + 2 − e`. Write `x = s/t`.
1. *Exceptional points.* The coprime `(s, t)` with `t > 0` and `A(s, t) B(s, t) G(s, t) = 0`
   are finitely many. Off them, `F(s, t) = t^e m(x) ≠ 0`: a rational root of `m` is the root
   of a linear factor `m_γ`, so it equals `γ`, which is `β` or some `α_p` with `p ∈ S`, and
   these are excluded.
2. *The triple and its height.* As in §2.3, steps 2–3, `a = A(s, t)/g`, `b = B(s, t)/g`,
   `c = D t^(d₀)/g` is a nonzero coprime triple with `d₀ h − K₀ ≤ H(a, b, c)`; and
   `H(a, b, c) ≤ d₀ h + K₁` with `K₁ = log max(L(A), L(B), |D|) ≥ 0`.
3. *Radical.* Put `n = F(s, t) G(s, t) ≠ 0`. As in §2.3, step 4, `rad(abc) ≤ rad(n)`. For a
   nonzero integer `n`, `rad(n) ≤ |n| ∏_(p ∈ S) p |n|_p`: indeed `rad(n)/|n|` is the product
   of `p^(1 − v_p(n))` over the primes `p` dividing `n`, each factor with `p ∉ S` is at most
   `1`, and each `p ∈ S` not dividing `n` contributes `p |n|_p = p ≥ 1` on the right. (At
   `n = 0` this fails, as `rad(0) = 1`.) So `log rad(abc)` is at most
   `log |F(s, t)| + log |G(s, t)| + Σ_(p ∈ S) (log p + log |F(s, t)|_p + log |G(s, t)|_p)`.
   §3.2 at infinity for `m` and `β` gives `log |F(s, t)| ≤ e h − λ_∞(x, β) + K_∞`; §3.2 at `p`
   for `m` and `α_p` gives `log |F(s, t)|_p ≤ −λ_p(x, α_p) + K_p`; and
   `|G(s, t)| ≤ L(G) max(|s|, |t|)^(d₀+2−e)`, `|G(s, t)|_p ≤ 1`. Hence
   `log rad(abc) ≤ (d₀ + 2) h − λ_∞(x, β) − Σ_(p ∈ S) λ_p(x, α_p) + K₂`, with
   `K₂ = K_∞ + log L(G) + Σ_(p ∈ S) (log p + K_p)`.
4. *Error function.* `AbcConjectureWithError ψ` and monotonicity give
   `H(a, b, c) ≤ log rad(abc) + ψ(d₀ h + K₁)`, so with step 2 the left side of the claim is at
   most `2h + ψ(d₀ h + K₁) + K₀ + K₂`.
5. *The constant `d`.* Put `d = d₀ + 1`. When `h ≥ K₁`, `d₀ h + K₁ ≤ d h`, so
   `ψ(d₀ h + K₁) ≤ ψ(d h)`. The coprime pairs with `t > 0` and `h < K₁` are finitely many, as
   are the exceptional points; on these the left side takes finitely many values, and
   `ψ(d h) ≥ ψ(0)` since `h ≥ 0`. Enlarging the constant to cover them gives `K`. So `d`
   depends only on `β` and the `α_p`, through `F` and §1.2, and `K` also on `ψ`.

### Examples

For `β = √2`, `F = X² − 2Y²` and the triple of §1.2 is `A = 2Y² − X²`, `B = X²`, `D = 2`, so the
abc triples of the route are `(2t² − s², s², 2t²)` divided by their gcd. The same triples serve
for `S = {7}` and the `7`-adic square root of `2`, which has the same minimal polynomial.

### Dependencies

§3.1 uses Tau Ceti's abc conjecture. §3.2 uses Mathlib only. §3.3 uses §§1.2, 3.1, 3.2 and
Tau Ceti's height comparison.

## Scope and ownership

**Owned here.** The equality case of Mason–Stothers for Belyi polynomials (§1.1); the Belyi
triple of a separable form (§1.2); the truncated counting function of a binary form and the
Form-abc inequality (§2.1); the three-point equivalence (§2.2); Langevin's theorem (§2.3); the
Brownawell–Masser example (§2.4); the abc conjecture with an error function (§3.1); the
`p`-adic closeness and the distance lemmas at infinity and at a prime (§3.2); Roth's inequality
with a type at finitely many places (§3.3).

**Stated elsewhere and used.** The abc conjecture, its form for positive integers and its
finiteness form are Tau Ceti's `TauCeti.AbcConjecture`, `TauCeti.abcConjecture_iff_nat` and
`TauCeti.abcConjecture_iff_forall_finite`; this roadmap assumes or derives the conjecture, and
never asserts it. Polynomial Belyification is BelyiMaps §10.3, implemented in Tau Ceti as
`TauCeti.exists_polynomial_aeval_mem_criticalValues_subset`. The comparison
`h(f(x)) = d h(x) + O(1)` for forms without common zeros is HeightsRationalPointsAndObstructions
§0.15, implemented in Tau Ceti as `Height.exists_logHeight_eval_ge_of_zeroLocus` and its
companions. The Mason–Stothers inequality is Mathlib's `Polynomial.abc`, restated with roots by
PolynomialRemainderSequencesAndResultants §5.1. Roth's theorem for real algebraic numbers is
Tau Ceti's `IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg`.

**Not treated here.** Vojta's general conjecture, in its untruncated form, is stated by
HeightsRationalPointsAndObstructions §6.5. The Frey curve and the passage between the abc and Szpiro
conjectures belong to EllipticCurves, Layer 8, and to Tau Ceti. Mordell's conjecture is stated
unconditionally by HeightsRationalPointsAndObstructions §§4.6 and 6.4; its deduction from the abc
conjecture over number fields needs heights on curves and the abc conjecture over number fields,
neither of which is stated here. Theorem 4.3 of van Frankenhuysen also allows the point `∞` at a
place. The change of variable `x ↦ 1/(x − c)`, for an integer `c` different from the rational points
among `β` and the `α_p`, sends `∞` to `0`, sends reduced fractions other than `c` to reduced
fractions, and changes the height and each closeness by bounded amounts; so those cases follow from
§3.3 with a larger `d`, and are not stated separately.

**Prior formalization.** A search of public Lean repositories found no formalization of the
targets here. Neighbouring work, none of it a dependency: the explicit forms of the abc
conjecture and the sharpness of the exponent `1` in google-deepmind/formal-papers (PaperLib,
Apache-2.0), `PaperLib/NumberTheory/Diophantine/ExplicitAbc.lean`,
`not_explicitAbcConjectureWithExponent_of_le_one`, at commit
`6fbdced1be1cb1154052f19f5ca64052e32dc819`; the deduction of a weak Hall conjecture from the abc
conjecture in google-deepmind/formal-papers-2026 (Apache-2.0),
`arxiv/2609.35252/Papers/arxiv_2609_35252/AbcSzpiro.lean`, `weakHallConjecture_of_abcConjecture`,
at commit `704d409a167f1834d9c4b31e8c03bba27373ed83`.

## Exact supplier contracts

### From Mathlib

- `Polynomial.derivative_rootMultiplicity_of_root`
  (`Mathlib/Algebra/Polynomial/FieldDivision.lean`): in characteristic `0`, a root `t` of `p`
  has multiplicity `rootMultiplicity t p − 1` in `p′`. Used in §1.1.
- `UniqueFactorizationMonoid.radical` and `UniqueFactorizationMonoid.radical_dvd_self`
  (`Mathlib/RingTheory/Radical/Basic.lean`): the radical divides its argument; on `ℕ`,
  `radical 0 = 1`. Used in §§1.1–3.3.
- `Rat.logHeight_eq_max_abs_of_gcd_eq_one` (`Mathlib/NumberTheory/Height/NumberField.lean`): for
  a finite nonempty index type and an integer tuple of gcd `1`, the logarithmic height of the
  tuple in `ℚ` is `log` of the largest absolute value. Used in §§2.3, 3.3.
- `Height.mulHeight_smul_eq_mulHeight` (`Mathlib/NumberTheory/Height/Basic.lean`): scaling a
  tuple by a nonzero scalar does not change its height. Used in §§2.3, 3.3.
- `Int.emultiplicity_pow_sub_pow` (`Mathlib/NumberTheory/Multiplicity.lean`): lifting the
  exponent at an odd prime. Used in a Check of §3.1.
- `PadicAlgCl`, `PadicAlgCl.norm_extends` and `PadicAlgCl.isNonarchimedean`
  (`Mathlib/NumberTheory/Padics/Complex.lean`): for `[Fact p.Prime]`, an algebraic closure of
  `ℚ_p` with a norm extending the norm of `ℚ_p`, and that norm is ultrametric. Used in §§3.2,
  3.3.
- `Padic.eq_padicNorm` and `Padic.norm_int_le_one`
  (`Mathlib/NumberTheory/Padics/PadicNumbers.lean`): the norm of a rational in `ℚ_p` is its
  `p`-adic norm, and integers have norm at most `1`. Used in §3.2.

### From Tau Ceti

- `TauCeti.AbcConjecture` (`TauCeti/NumberTheory/AbcConjecture.lean`): the abc conjecture, with
  the radical of `|abc|` in `ℕ` and zero entries allowed. Used in §§2.2, 2.3, 3.1.
- `Polynomial.criticalValues` (`TauCeti/Algebra/Polynomial/CriticalValues.lean`): the values
  `q(x)` at the roots `x` of `q′` in a domain `S`. Used in §1.1.
- `TauCeti.exists_polynomial_aeval_mem_criticalValues_subset`
  (`TauCeti/Algebra/Polynomial/Belyi.lean`): for a finite set `S` of elements of a field `K`
  with `Algebra ℚ K`, each integral over `ℚ`, there is `q ∈ ℚ[x]` with `0 < q.natDegree`,
  `q(S) ⊆ {0, 1}` and `q.criticalValues L ⊆ {0, 1}` for every field `L` with `Algebra ℚ L`. Used
  in §1.2.
- `Height.exists_logHeight_eval_ge_of_zeroLocus`
  (`TauCeti/NumberTheory/Height/ProjectiveForms.lean`): over a field with admissible absolute
  values, for finitely many forms of degree `d` with no common zero in
  `AlgebraicClosure K` other than `0` on the zero set of `S` (here `S = ∅`), there is `C ≥ 0`
  with `d · logHeight x ≤ logHeight (F(x)) + C`. Used in §§2.3, 3.3.

### From TauCetiRoadmap.BelyiMaps

- §10.3, polynomial Belyification over `ℚ`: every finite `S ⊂ ℙ¹(ℚ̄)` containing `∞` is sent
  into `{0, 1, ∞}` by a nonconstant `q ∈ ℚ[x]` whose branch values lie in `{0, 1, ∞}`. Used in
  §1.2 only through its Tau Ceti implementation above, which the *Needs:* line names.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

- §0.15, morphisms to projective space: forms of degree `d` without common zero give
  `h(f(x)) = d h(x) + O(1)`. Used in §§2.3, 3.3 only through its Tau Ceti implementation
  `Height.exists_logHeight_eval_ge_of_zeroLocus` above, which the *Needs:* lines name.

## References

- N. Billerey, with the help of M. Pégourié-Gonnard, *Une forme générale de la conjecture abc*,
  note, 6 August 2009, Proposition 1.2,
  Proposition 1.7, Lemmes 1.6, 1.8, 1.9;
  [author's page](https://lmbp.uca.fr/~billerey/Miscellaneous/abc_formes_homogenes.pdf).
- W. D. Brownawell and D. W. Masser, *Vanishing sums in function fields*, Math. Proc. Cambridge
  Philos. Soc. 100 (1986), 427–434, p. 430; cited after Vojta, Example 22.8.
- N. D. Elkies, *The ABC's of number theory*, The Harvard College Mathematics Review 1 (2007),
  57–76, §6.4 and Exercises 6.4.5–6.4.6;
  [Harvard DASH](https://dash.harvard.edu/handle/1/2793857).
- M. Langevin, *Imbrications entre le théorème de Mason, la descente de Belyi et les différentes
  formes de la conjecture (abc)*, J. Théor. Nombres Bordeaux 11 (1999), 91–109, §2 and §4,
  Théorème 8; [Numdam](https://www.numdam.org/item/JTNB_1999__11_1_91_0).
- M. van Frankenhuysen, *The ABC conjecture implies Roth's theorem and Mordell's conjecture*,
  Matemática Contemporânea 16 (1999), 45–72, §§2.2, 2.4, Theorems 4.2–4.3, §6.4, Lemma 6.2;
  [journal archive](https://mat.unb.br/~matcont/16_4.pdf).
- P. Vojta, *Diophantine approximation and Nevanlinna theory*, in *Arithmetic Geometry*
  (Cetraro, 2007), Lecture Notes in Mathematics 2009, Springer, 2011, Definition 22.4,
  Conjectures 22.5–22.6, Example 22.8, pp. 189–192;
  [author's copy](https://math.berkeley.edu/~vojta/cime/cime.pdf).
