# Roadmap: robust stability of polynomial families

**Summary.** A polynomial is Hurwitz stable when all its roots lie in the open left half-plane.
When its coefficients are known only to lie in given intervals, one asks whether every polynomial
of the whole family is stable. The family is infinite, yet the classical answer reduces the
question to finitely many polynomials. This roadmap builds that theory for real and complex
polynomials whose coefficients vary in a box.

The first main theorem is Kharitonov's theorem. Fix `n ≥ 1` and intervals `[lo k, hi k]` for the
coefficients of `1, X, …, Xⁿ`, and suppose the interval of the coefficient of `Xⁿ` is not `{0}`;
it may contain `0`, so the degree may drop inside the family. Then every real polynomial of
degree at most `n` with coefficients in these intervals is Hurwitz stable exactly when four
explicit vertices of the box are, the Kharitonov polynomials, whose coefficients follow the
patterns `lo lo hi hi`, `lo hi hi lo`, `hi lo lo hi`, `hi hi lo lo` from the constant term up.
For complex coefficients whose real and imaginary parts vary in intervals, and whose box of
leading coefficients does not contain `0`, eight vertices suffice.

The proofs rest on three facts about the imaginary axis. The boundary crossing theorem says that
along a continuous path of polynomials starting at a stable one, whose top coefficient vanishes
at most at the end, stability can only be lost through a root on the imaginary axis. The values
`p(iω)` of the members of a real interval family, for fixed `ω ≥ 0`, fill a rectangle whose
corners are the values of the Kharitonov polynomials. And for a stable `p` of degree at least
one, the real and imaginary parts `h, g` of `ω ↦ p(iω)` have positive Wronskian `h g' - h' g` on
the whole real line. Since the Wronskian is bilinear, these facts together rule out a member of
the family with a root on the imaginary axis.

The roadmap also proves the segment lemma, which decides the stability of all convex
combinations of two stable real polynomials whose leading coefficients have the same sign by a
condition on their values on the imaginary axis, and the two tube lemmas of the Hermite–Biehler
theory: if `(h, g₁)` and `(h, g₂)` are positive pairs and `g` lies between `g₁` and `g₂` on the
half-line `x ≤ 0`, then `(h, g)` is a positive pair, and dually in the first entry.

It builds on RouthHurwitzAndStablePolynomials, from which it takes Hurwitz stability, Stodola's
condition, positive pairs and the Hermite–Biehler theorem, and on the continuity of polynomial
roots in Tau Ceti; the Wronskian is Mathlib's.

Layer 1 treats stability along paths, the polynomials on the imaginary axis with their
Wronskian, and the segment lemma. Layer 2 treats real interval families: the rectangle, the tube
lemmas and Kharitonov's theorem. Layer 3 treats complex interval families.

## Conventions

Polynomials are indexed from the constant term: `p.coeff k` is the coefficient of `X ^ k`. This
is the opposite of the convention `a₀ Xⁿ + ⋯ + aₙ` of RouthHurwitzAndStablePolynomials; the
patterns of the Kharitonov polynomials are read from the constant term up.

`IsHurwitzStable p` for `p : ℝ[X]` and `IsPositivePair h g` are the definitions of
RouthHurwitzAndStablePolynomials 1.1 and 3.1, copied verbatim. `IsComplexHurwitzStable p` for
`p : ℂ[X]` says that every root has negative real part; `IsHurwitzStable p` unfolds to
`IsComplexHurwitzStable (p.map (algebraMap ℝ ℂ))`. In both, a nonzero constant is stable and
the zero polynomial is not.

A real polynomial `p` is evaluated on the imaginary axis through its complexification:
`P(ω) = (p.map (algebraMap ℝ ℂ)).eval (ω * I)` for real `ω`. For `p : ℂ[X]`, `axisRe p` and
`axisIm p` are the real polynomials with `p(ω i) = axisRe p (ω) + axisIm p (ω) i` for real `ω`.
The Wronskian of `h, g : ℝ[X]` is Mathlib's `Polynomial.wronskian h g = h g' - h' g`.

A box is given by bounds `lo hi : ℕ → ℝ` (or `ℕ → ℂ`, read componentwise) and a degree bound
`n`; only `lo k` and `hi k` with `k ≤ n` matter. The interval family consists of the polynomials
of degree at most `n` whose coefficient of `X ^ k` lies in `[lo k, hi k]` for every `k ≤ n`. The
theorems of Layers 2 and 3 other than convexity assume `lo k ≤ hi k` for `k ≤ n`; when this
fails for some `k`, the family is empty. For `S ⊆ {0, 1, 2, 3}`, `boxVertex n lo hi S` takes the
upper bound at the positions `k ≤ n` with `k % 4 ∈ S` and the lower bound at the others.

## Layer 1: stability along paths and on the imaginary axis

### 1.1 The boundary crossing theorem

Define `IsComplexHurwitzStable (p : ℂ[X])`: every complex root of `p` has negative real part.

Let `p t` for real `t` be complex polynomials, with `natDegree (p t) ≤ n` for `t ∈ [a, b]`, each
coefficient `t ↦ (p t).coeff k` (`k ≤ n`) continuous on `[a, b]`, and `(p t).coeff n ≠ 0` for
`t ∈ [a, b)`. Prove that if `p a` is Hurwitz stable, then either every `p t` with `t ∈ [a, b]` is
Hurwitz stable, or some `p t` with `a < t ≤ b` has a root `ω i` with `ω` real:
`forall_isComplexHurwitzStable_or_exists_isRoot`. (SW Lemma 2; BCK Theorem 1.4 for constant
degree.)

Route. Work on the subtype `B = [a, b]`, where the coefficients are continuous. Suppose some
`p τ`, `τ ∈ [a, b]`, is not stable; then `a < b`, since `p a` is stable. Let `T` be the set of
such `τ` and `t* = inf T`, so `t* ≤ τ ≤ b`.

1. Near `a` every `p t` is stable. On `[a, b)` the degree of `p t` is exactly `n`. Let `ε > 0` be
   less than the distance of every root of `p a` from the imaginary axis (any `ε` if `p a` has no
   root). By Tau Ceti's `Polynomial.eventually_rel_roots_norm_sub_lt` at `a`, for `t` near `a` the
   roots of `p t` are matched, with multiplicity, with roots of `p a` at distance less than `ε`;
   so they have negative real parts. Hence `t* > a`, and `p t` is stable for `a ≤ t < t*`.
2. No root of `p t*` lies in the open right half-plane. If `p t* = 0`, every number is a root of
   it and the second alternative holds with `t = t*`. Otherwise, if `z` were a root with
   `Re z > 0`, Tau Ceti's `TauCeti.eventually_exists_isRoot_norm_sub_lt` (degree at most `n`,
   `p t* ≠ 0`) gives, for `t ∈ [a, t*)` close to `t*`, a root `w` of `p t` with
   `‖z - w‖ < Re z`, so `Re w > 0`, against step 1.
3. Some root of `p t*` has `Re ≥ 0`. If `t* ∈ T` (in particular if `t* = b`, since then
   `T = {b}`), this is the failure of stability. Otherwise `t* < b` and there are `t_k ∈ T` with
   `t_k → t*`. Near `t*` the degree is `n`, and `Polynomial.eventually_rel_roots_norm_sub_lt` at
   `t*` matches the roots of `p t_k` with those of `p t*` within any `ε > 0` for large `k`. Each
   `p t_k` has a root `w_k` with `Re w_k ≥ 0`, matched with a root `z_k` of `p t*` with
   `Re z_k > -ε`. As `p t*` has finitely many roots, one of them has `Re z > -ε` for arbitrarily
   small `ε`, so `Re z ≥ 0`. (If `n = 0`, `p t*` has no root, so the `p t_k` would be nonzero
   constants without roots, hence stable: this case does not occur.)
4. By steps 2 and 3, `p t*` has a root `z` with `Re z = 0`, that is `z = ω i` with `ω = Im z`, and
   `a < t* ≤ b`.

**Checks.**

- The degree may drop only at `t = b`. For `p t = 1 + ((2t - 1)² - 1) X` on `[0, 1]` (SW
  Example 2), `p 0 = p 1 = 1` are stable and `p t (ω i) = 1 + ((2t - 1)² - 1) ω i ≠ 0` for all
  real `ω`, but for `0 < t < 1` the only root `1 / (1 - (2t - 1)²) ≥ 1` is positive. Here the
  coefficient of `X` vanishes at `t = 0`, which the hypothesis forbids.
- `p t = 1 - t` with `n = 0` on `[0, 1]`: the second alternative holds at `t = 1`, where `p 1 = 0`
  has every `ω i` as a root.

*Needs:* Tau Ceti `Polynomial.eventually_rel_roots_norm_sub_lt`,
`TauCeti.eventually_exists_isRoot_norm_sub_lt`.

### 1.2 The imaginary axis and the Wronskian

Define, for `p : ℂ[X]`, `axisRe p = ∑ₖ Re(c_k iᵏ) Xᵏ` and `axisIm p = ∑ₖ Im(c_k iᵏ) Xᵏ` with
`c_k = p.coeff k`, as real polynomials (through `Polynomial.sum`). Prove
`p.eval (ω * I) = axisRe p (ω) + axisIm p (ω) i` for real `ω`: `eval_ofReal_mul_I`.

Prove that if `p` is complex Hurwitz stable with `natDegree p ≥ 1`, then
`wronskian (axisRe p) (axisIm p)` is positive at every real point:
`wronskian_axisRe_axisIm_pos`. (SW Lemma 4, for polynomials with roots in the open upper
half-plane; the rotation is proved here. Also BCK Lemma 2.8, (2.44) with (2.47): the phase of
`p(ω i)` increases strictly, its derivative being the Wronskian divided by `|p(ω i)|²`; the degree
hypothesis is implicit there.)

Route. The identity is termwise: `c_k (ω i)ᵏ = ωᵏ (c_k iᵏ)`. For the Wronskian, put
`h = axisRe p`, `g = axisIm p` and `f = p.comp (C I * X)`, so that `f = h + i g` as complex
polynomials (coefficientwise, by the identity) and `f(x) = p(x i)`. If `f(w) = 0` then `w i` is a
root of `p`, so `Re(w i) = -Im w < 0`: every root of `f` lies in the open upper half-plane, and
no real `x` is a root. The leading coefficient of `f` is `c_n iⁿ ≠ 0`, so `f` has degree
`n ≥ 1` and splits over `ℂ`. By Mathlib's `Polynomial.Splits.eval_eq_prod_roots` and
`Polynomial.Splits.eval_derivative`, for real `x`, `f'(x) / f(x) = ∑ 1 / (x - w)` over the roots
`w` of `f` with multiplicity, and `Im (1 / (x - w)) = Im w / ‖x - w‖² > 0`. For real `x`,
`h(x)`, `g(x)`, `h'(x)`, `g'(x)` are real, `f(x) = h(x) + g(x) i` and `f'(x) = h'(x) + g'(x) i`,
so `Im (conj (f x) * f' x) = h(x) g'(x) - h'(x) g(x)`, the Wronskian at `x`. It equals
`‖f x‖² Im (f'(x) / f(x)) > 0`.

**Checks.**

- `p = X + 1`: `axisRe p = 1`, `axisIm p = X`, Wronskian `1 · 1 - 0 · X = 1 > 0`.
- `p = 1` is stable of degree zero; its Wronskian is `0`: the degree hypothesis is needed.
- `p = X - 1` is not stable: `axisRe p = -1`, `axisIm p = X`, Wronskian `-1 < 0`.

*Needs:* Mathlib `Polynomial.wronskian`, `Polynomial.Splits.eval_eq_prod_roots`,
`Polynomial.Splits.eval_derivative`, `IsAlgClosed.splits`.

### 1.3 The segment lemma

Prove: let `p, q` be real Hurwitz stable polynomials with `0 < lc p · lc q`. Every
`(1 - s) p + s q` with `s ∈ [0, 1]` is Hurwitz stable exactly when there is no `ω > 0` such that,
with `P = p(ω i)` and `Q = q(ω i)`,
`Re P Im Q - Re Q Im P = 0`, `Re P Re Q ≤ 0` and `Im P Im Q ≤ 0`:
`forall_isHurwitzStable_segment_iff`. (BCK Lemmas 2.3 and 2.4, there for `p, q` of equal degree;
the general case is proved here.)

Route. Write `δ_s = (1 - s) p + s q`; evaluation at `ω i` is linear, so
`δ_s(ω i) = (1 - s) P + s Q`.

- If some `ω > 0` satisfies the three conditions, some `δ_s` has the root `ω i` and is not
  stable. If `(Re P, Re Q) ≠ (0, 0)`, then `Re P ≠ Re Q` (else `Re P² ≤ 0`), and
  `s = Re P / (Re P - Re Q)` lies in `[0, 1]` because `Re P Re Q ≤ 0`; the real part of
  `(1 - s) P + s Q` vanishes by the choice of `s`, and its imaginary part equals
  `(Re P Im Q - Re Q Im P) / (Re P - Re Q) = 0`. If `Re P = Re Q = 0` and
  `(Im P, Im Q) ≠ (0, 0)`, take `s = Im P / (Im P - Im Q) ∈ [0, 1]` in the same way. If
  `P = Q = 0`, take `s = 0`.
- Conversely, suppose some `δ_s` is not stable. Replacing `p, q` by `-p, -q` changes neither the
  stability of any `δ_s` nor the three conditions, so let `lc p > 0` and `lc q > 0`. By
  RouthHurwitzAndStablePolynomials 1.1 (Stodola's condition) all coefficients of `p` and `q` up
  to their degrees are positive. By the symmetry `s ↦ 1 - s`, let `N = natDegree p ≥ natDegree q`.
  The coefficient of `X ^ N` in `δ_s` is `(1 - s) lc p + s q_N` with `q_N ≥ 0`, nonzero for
  `s < 1`. Apply 1.1 to the complexified `δ_s` on `[0, 1]` (degree at most `N`, coefficients
  affine in `s`): some `δ_s` has a root `ω i`. Here `ω ≠ 0`, since
  `δ_s(0) = (1 - s) p(0) + s q(0) > 0`; and as `δ_s` is real, `-ω i` is a root as well, so take
  `ω > 0`. From `(1 - s) P + s Q = 0` with `(1 - s, s) ≠ (0, 0)` the determinant
  `Re P Im Q - Re Q Im P` vanishes; for `0 < s < 1`, `Re P = -s Re Q / (1 - s)` gives
  `Re P Re Q ≤ 0` and likewise `Im P Im Q ≤ 0`; for `s = 0` or `s = 1`, `P = 0` or `Q = 0`.

**Checks.**

- BCK Example 2.5: `p = X³ + 4X² + 3X + 1`, `q = X³ + 6X² + 4X + 2` are stable (`4 · 3 > 1`,
  `6 · 4 > 2`). With `ω² = u`, `Re P Im Q - Re Q Im P = ω ((1 - 4u)(4 - u) - (2 - 6u)(3 - u))`,
  and `(1 - 4u)(4 - u) - (2 - 6u)(3 - u) = -2u² + 3u - 2` has negative discriminant, so the
  determinant vanishes at no `ω > 0` and the whole segment is stable.
- The sign hypothesis is needed: `p = X + 1` and `q = -X - 2` are stable, `δ_(1/3) = X / 3` has the
  root `0`, and `Re P Im Q - Re Q Im P = -ω + 2ω = ω ≠ 0` for every `ω > 0`.
- Degrees may differ: `p = X + 1`, `q = 1`; `δ_s = (1 - s) X + 1` is stable for every `s`, and
  `Re P Im Q - Re Q Im P = 0 - ω = -ω ≠ 0` for `ω > 0`.

*Needs:* 1.1; RouthHurwitzAndStablePolynomials 1.1 (Stodola's condition).

### Examples

- For `p = X² + X + 1`, `axisRe p = 1 - X²`, `axisIm p = X`, and the Wronskian is
  `(1 - x²) · 1 - (-2x) · x = 1 + x²`.

### Dependencies

1.1 uses Tau Ceti's continuity of roots. 1.2 uses Mathlib's splitting over `ℂ` and Wronskian.
1.3 uses 1.1 and RouthHurwitzAndStablePolynomials 1.1.

## Layer 2: real interval families

### 2.1 Interval families and Kharitonov polynomials

Define `intervalFamily n lo hi`, the real polynomials of degree at most `n` whose coefficient of
`X ^ k` lies in `[lo k, hi k]` for every `k ≤ n`; `boxVertex n lo hi S`; and
`kharitonov n lo hi : Fin 4 → ℝ[X]`, the vertices with `S = {2, 3}`, `{1, 2}`, `{0, 3}`,
`{0, 1}`, written `K₁, K₂, K₃, K₄`. From the constant term up their coefficients follow the
patterns `lo lo hi hi`, `lo hi hi lo`, `hi lo lo hi`, `hi hi lo lo`, repeated. BCK (5.2) numbers
them in the same way; SW (2) lists them in the order `K₁, K₃, K₄, K₂`.

Prove that the family is convex, `convex_intervalFamily`, and that if `lo k ≤ hi k` for `k ≤ n`
then every `boxVertex n lo hi S` belongs to it, `boxVertex_mem_intervalFamily`. (Proved here.)

Route. The polynomials of degree at most `n` form a submodule, and the coefficient conditions are
preserved by convex combinations. The coefficient of `X ^ k` of a vertex is `hi k` or `lo k` for
`k ≤ n` and `0` beyond.

**Checks.**

- The four patterns realise every choice of bounds at two consecutive positions: at residues
  `(m, m + 1)` modulo four, `K₁, …, K₄` take `(lo, lo), (lo, hi), (hi, lo), (hi, hi)` for `m = 0`,
  and the four choices also occur for `m = 1, 2, 3`. Positions at distance two get opposite
  choices, so `K₁` and `K₂` agree at even positions, as do `K₃` and `K₄`, and `K₁, K₃` and
  `K₂, K₄` agree at odd positions.

*Needs:* Mathlib `Convex`, `Polynomial.degreeLE`.

### 2.2 The Kharitonov rectangle

Prove: if `lo k ≤ hi k` for `k ≤ n` and `ω ≥ 0`, the set of values `p(ω i)`, `p` in the family,
is the rectangle `[Re K₁(ω i), Re K₄(ω i)] ×ℂ [Im K₁(ω i), Im K₄(ω i)]`:
`image_eval_intervalFamily`. (SW Corollary 2, stated there when the Kharitonov polynomials are
stable and `hi n > 0`; its termwise comparison needs only `lo k ≤ hi k`. BCK §5.2, (5.9)–(5.10)
and Figure 5.3.)

Route. For `p` with coefficients `a_k`, `Re p(ω i) = a₀ - a₂ ω² + a₄ ω⁴ - ⋯` and
`Im p(ω i) = a₁ ω - a₃ ω³ + a₅ ω⁵ - ⋯`. As `ωᵏ ≥ 0`, each term is smallest when `a_k = lo k` at
the positions with sign `+` (`k % 4 = 0` in the real part, `k % 4 = 1` in the imaginary part) and
`a_k = hi k` at the others, which is `K₁`, and largest at `K₄`; this gives the inclusion.
Conversely, let `x + y i` lie in the rectangle and choose `θ, φ ∈ [0, 1]` with
`x = (1 - θ) Re K₁(ω i) + θ Re K₄(ω i)` and `y = (1 - φ) Im K₁(ω i) + φ Im K₄(ω i)`. The
polynomial whose even coefficients are those of `(1 - θ) K₁ + θ K₄` and whose odd coefficients
are those of `(1 - φ) K₁ + φ K₄` belongs to the family, and its value at `ω i` is `x + y i`,
since the real part involves only even and the imaginary part only odd coefficients.

**Checks.**

- The corners: `K₂(ω i)` has the real part of `K₁(ω i)` and the imaginary part of `K₄(ω i)`;
  `K₃(ω i)` the real part of `K₄(ω i)` and the imaginary part of `K₁(ω i)`.
- `ω ≥ 0` is needed: for `n = 1`, `lo = (0, 0)`, `hi = (0, 1)` and `ω = -1`, `K₁ = 0` and
  `K₄ = X`, so `Im K₁(-i) = 0 > -1 = Im K₄(-i)` and the rectangle is empty, while `p = X` in the
  family has `p(-i) = -i`.
- `lo k ≤ hi k` is needed: for `n = 1`, `lo = (0, 1)`, `hi = (1, 0)` and `ω = 0`, the family is
  empty, while `K₁(0) = 0` and `K₄(0) = 1` give the rectangle `[0, 1] ×ℂ [0, 0]`.

*Needs:* 2.1; Mathlib `Complex.mem_reProdIm`.

### 2.3 The tube lemmas

Prove: if `(h, g₁)` and `(h, g₂)` are positive pairs and `g₁(x) ≤ g(x) ≤ g₂(x)` for every
`x ≤ 0`, then `(h, g)` is a positive pair: `isPositivePair_of_le_of_le_right`. Dually, if
`(h₁, g)` and `(h₂, g)` are positive pairs and `h₁(x) ≤ h(x) ≤ h₂(x)` for every `x ≤ 0`, then
`(h, g)` is a positive pair: `isPositivePair_of_le_of_le_left`. (BCK Lemmas 5.1 and 5.2, stated
there for stable polynomials of equal degree through the Hermite–Biehler theorem; the
positive-pair form without degree hypotheses is proved here.)

Route. First, unpack a positive pair `(h, g)` with `a = natDegree h`, `b = natDegree g`,
`N = a + b`. The points assigned to `h` are distinct roots of the nonzero `h`, so their number
`⌈N/2⌉` is at most `a`; likewise `⌊N/2⌋ ≤ b`. Hence `a = b` or `a = b + 1`, and these points are
all the roots of `h` and of `g`, real, simple and negative. Writing `s` for the common sign of the
leading coefficients, `g` has no root at or above the largest root of `h`, so `g` has sign `s` on
`[x₁, ∞)`, and at the `k`-th largest root `x_k` of `h` its sign is `s (-1)^(k-1)`.

Second, a squeeze bound. If `u ≤ v ≤ w` on `(-∞, 0]` for real polynomials, then
`natDegree v ≤ max (natDegree u) (natDegree w)`: otherwise `v - u` and `w - v` are nonnegative on
`(-∞, 0]` and have the same degree and opposite leading coefficients, which is impossible as
`x → -∞`. Moreover, for `m` at least the degrees of `u` and `w`, the coefficient of `X ^ m` of
`v` lies between those of `u` and `w`, by dividing by `x ^ m` and letting `x → -∞`.

Right lemma. Let `x₁ > ⋯ > x_a` be the roots of `h` and `s` the sign of `lc h`.

- If `a = 0`, then `g₁, g₂` have degree `0` and sign `s`, `g` has degree `0` by the squeeze
  bound, and `g(0)` lies between `g₁(0)` and `g₂(0)`: `(h, g)` is a positive pair with `N = 0`.
- If `a ≥ 1`, `g(x_k)` lies between `g₁(x_k)` and `g₂(x_k)`, both of sign `s (-1)^(k-1)`, so
  `g(x_k)` has that sign; by the intermediate value theorem `g` has a root in each
  `(x_(k+1), x_k)`, `a - 1` roots. By the squeeze bound `natDegree g ≤ a`, and the coefficient
  `c` of `X ^ a` in `g` lies between those of `g₁, g₂`, each `0` or of sign `s`; so `c = 0` or
  `c` has sign `s`. If `c = 0`, `g` has exactly the `a - 1` roots found and degree `a - 1`, and
  its leading coefficient has the sign `s` of `g(x₁)`. If `c ≠ 0`, `g` has degree `a`, its sign
  near `-∞` is `s (-1)^a` while `g(x_a)` has sign `s (-1)^(a-1)`, so it has one more root below
  `x_a`. In both cases the roots of `h` and `g` alternate, all negative, the largest being `x₁`,
  and the leading coefficients have the same sign.

Left lemma. Let `y₁ > ⋯ > y_b` be the roots of `g` and `s` the sign of `lc g`. Each `hᵢ` has all
its roots negative, so `hᵢ(0)` has sign `s`, and `hᵢ(y_k)` has sign `s (-1)^k`. Hence `h(0)` and
the `h(y_k)` have these signs, and `h` has a root in `(y₁, 0)` and in each `(y_(k+1), y_k)`: `b`
roots (none if `b = 0`). By the squeeze bound `natDegree h ≤ b + 1`, and the coefficient of
`X ^ (b+1)` is `0` or of sign `s`. If it is `0`, `h` has degree `b`, exactly these roots, and
leading coefficient of the sign `s` of `h(0)`. Otherwise `h` has degree `b + 1`, sign
`s (-1)^(b+1)` near `-∞` against `s (-1)^b` at `y_b` (at `0` if `b = 0`), hence one more root
below `y_b`. In both cases `(h, g)` is a positive pair.

**Checks.**

- Degrees may differ: `h = X + 1`, `g₁ = X + 2`, `g₂ = 2` are positive pairs with `h` (points
  `-2 < -1`, and `-1` alone), `X + 2 ≤ 2` on `(-∞, 0]`, and `g = X / 2 + 2`, between them, gives
  the positive pair with points `-4 < -1`.
- The whole half-line `x ≤ 0` is needed: `h = X + 1`, `g₁ = 1`, `g₂ = 3` are positive pairs
  with `h`, and `g = (X² + 4X + 5) / 2` takes values in `[1, 5/2]` on `[-1, 0]` but `g(-5) = 5`;
  `g` has no real root, so `(h, g)` is not a positive pair.

*Needs:* RouthHurwitzAndStablePolynomials 3.1 (the definition of positive pairs); Mathlib
`intermediate_value_Icc`, `Polynomial.card_roots'` (a nonzero polynomial has at most its degree
of roots), `Polynomial.isEquivalent_atBot_lead` and `Polynomial.eventually_atBot_not_isRoot` (the
sign near `-∞`, for the squeeze bound and the root below the smallest one found).

### 2.4 Kharitonov's theorem with a degree drop

Prove: let `n ≥ 1`, `lo k ≤ hi k` for every `k ≤ n`, and `lo n ≠ 0` or `hi n ≠ 0`. Every member
of `intervalFamily n lo hi` is Hurwitz stable exactly when `K₁, K₂, K₃, K₄` are:
`forall_mem_intervalFamily_isHurwitzStable_iff`. (SW Theorem 1, which allows `0 ∈ [lo n, hi n]`;
BCK Theorem 5.1 for `0 ∉ [lo n, hi n]`.)

Route. The Kharitonov polynomials belong to the family (2.1), which gives one direction.
Conversely let the four be stable.

1. Normalisation. If `hi n ≤ 0`, then `lo n < 0`; replace `(lo, hi)` by `(-hi, -lo)`. This negates
   the family, maps `K_j` to `-K_(5-j)` (the patterns of `K_j` and `K_(5-j)` are complementary),
   and preserves stability, which depends only on the roots. So let `hi n > 0`.
2. Signs (SW Corollary 1, completed here). Every `K_j` is nonzero with degree at most `n`. By the
   Check of 2.1, at positions `(n - 1, n)` the four take all four choices of bounds. The two with
   `hi n` at position `n` have degree `n` and positive leading coefficient, so by
   RouthHurwitzAndStablePolynomials 1.1 (Stodola's condition) all their coefficients are
   positive, among them both `lo (n-1)` and `hi (n-1)`. If `lo n < 0`, the two with `lo n` would
   have negative leading coefficient, and Stodola's condition applied to their negatives would
   make their coefficients at `n - 1`, again `lo (n-1)` and `hi (n-1)`, negative; so `lo n ≥ 0`.
   If `lo n = 0`, the two with `lo n` have positive coefficient at `n - 1`, hence degree `n - 1`
   and positive leading coefficient. So every `K_j` has positive leading coefficient and degree
   `n` or `n - 1`, and by Stodola's condition all its coefficients up to its degree are positive.
   Every position `k ≤ n - 1` carries `lo k` in two of the `K_j`, so `lo k > 0` for `k < n`.
3. A crossing. Suppose `p` in the family is not stable. Let `K` be a Kharitonov polynomial with
   `hi n` at position `n`, and `p_t = (1 - t) K + t p`. The coefficient of `X ^ n` is
   `(1 - t) hi n + t p.coeff n ≥ (1 - t) hi n > 0` for `t < 1`, the coefficients are affine in
   `t`, and every `p_t` lies in the family (2.1). Apply 1.1 to the complexified `p_t` on
   `[0, 1]`: some `p_t` has a root `ω i`; since `p_t` is real, `-ω i` is a root too, so take
   `ω ≥ 0`.
4. The Wronskian. Put `h₋ = axisRe K₁`, `h₊ = axisRe K₄`, `g₋ = axisIm K₁`, `g₊ = axisIm K₄` (of
   the complexifications). By the Check of 2.1, `K₁, K₂, K₃, K₄` have axis parts `(h₋, g₋)`,
   `(h₋, g₊)`, `(h₊, g₋)`, `(h₊, g₊)`. By 2.2, `0 = p_t(ω i)` lies in the rectangle, so there are
   `θ, φ ∈ [0, 1]` with `H(ω) = 0` and `G(ω) = 0` for `H = (1 - θ) h₋ + θ h₊` and
   `G = (1 - φ) g₋ + φ g₊`. Then `wronskian H G` vanishes at `ω`, and by bilinearity
   (`Polynomial.wronskianBilin`) it is the combination of the Wronskians of the axis parts of
   `K₁, …, K₄` with weights `(1 - θ)(1 - φ)`, `(1 - θ) φ`, `θ (1 - φ)`, `θ φ`, which are
   nonnegative with sum `1`. If every `K_j` has degree at least one, 1.2 makes all four
   Wronskians positive at `ω`, a contradiction.
5. A constant `K_j`. By step 2 this happens only for `n = 1` and `lo 1 = 0`; then `K₁ = lo 0` and
   `K₃ = hi 0` are constants and `g₋ = 0`, while `K₂, K₄` have degree one. The Wronskian of
   `H, G` at `ω` is `φ` times a positive number, so `φ = 0` and `G = 0`. Then
   `0 = H(ω) = (1 - θ) lo 0 + θ hi 0 ≥ lo 0 > 0`, a contradiction.

**Checks.**

- SW Example 1, with a degree drop: `n = 4`, `[lo k, hi k] = [10, 21], [46, 50], [38, 40], [6, 12],
  [0, 1]` for `k = 0, …, 4`. Then `K₁ = 12X³ + 40X² + 46X + 10`, `K₂ = 6X³ + 40X² + 50X + 10`,
  `K₃ = X⁴ + 12X³ + 38X² + 46X + 21`, `K₄ = X⁴ + 6X³ + 38X² + 50X + 21`. By the criteria of
  RouthHurwitzAndStablePolynomials 2.4, where `a₀` is the leading coefficient, the cubics are
  stable (`a₀ a₃ < a₁ a₂`: `12 · 10 < 40 · 46`, `6 · 10 < 40 · 50`) and so are the quartics
  (`a₀ a₃² + a₁² a₄ < a₁ a₂ a₃`: `46² + 12² · 21 = 5140 < 20976` and
  `50² + 6² · 21 = 3256 < 11400`). So every member is stable, including the cubics with
  coefficient `0` of `X⁴`.
- `n ≥ 1` is needed: for `n = 0`, `lo 0 = -1`, `hi 0 = 1`, the Kharitonov polynomials are the
  stable constants `-1` and `1`, while the family contains the zero polynomial.
- `lo n ≠ 0` or `hi n ≠ 0` is needed: for `n = 1`, `[lo 0, hi 0] = [-1, 1]` and
  `lo 1 = hi 1 = 0`, the Kharitonov polynomials are `-1, -1, 1, 1`, while the family contains `0`.

*Needs:* 1.1, 1.2, 2.1, 2.2; RouthHurwitzAndStablePolynomials 1.1 (Stodola's condition).

### Examples

- For `n = 2` and bounds `[1, 2]` for every coefficient, `K₁ = 2X² + X + 1`,
  `K₂ = 2X² + 2X + 1`, `K₃ = X² + X + 2`, `K₄ = X² + 2X + 2`: all have positive coefficients and
  degree two, hence are stable, and so is every quadratic with coefficients in `[1, 2]`.

### Dependencies

2.1 uses only Mathlib. 2.2 uses 2.1. 2.3 uses the definition of positive pairs from
RouthHurwitzAndStablePolynomials. 2.4 uses 1.1, 1.2, 2.1, 2.2 and Stodola's condition.

## Layer 3: complex interval families

### 3.1 Complex boxes and their rectangles

Define `complexIntervalFamily n lo hi` for `lo hi : ℕ → ℂ`: the complex polynomials of degree at
most `n` whose coefficient of `X ^ k` has real part in `[(lo k).re, (hi k).re]` and imaginary
part in `[(lo k).im, (hi k).im]` for every `k ≤ n`; `complexBoxVertex n lo hi S T`, taking the
upper real bound at `k % 4 ∈ S` and the upper imaginary bound at `k % 4 ∈ T`; and the positive and
negative Kharitonov polynomials `K₁⁺, …, K₄⁺` and `K₁⁻, …, K₄⁻` (`complexKharitonovPos`,
`complexKharitonovNeg`) with `(S, T)` equal to

| | `K₁` | `K₂` | `K₃` | `K₄` |
|---|---|---|---|---|
| `+` | `{2,3}, {1,2}` | `{1,2}, {0,1}` | `{0,3}, {2,3}` | `{0,1}, {0,3}` |
| `-` | `{1,2}, {2,3}` | `{2,3}, {0,3}` | `{0,1}, {1,2}` | `{0,3}, {0,1}` |

These are BCK (5.17)–(5.18). Prove that the family is convex, `convex_complexIntervalFamily`, and
that if the bounds are ordered every `complexBoxVertex n lo hi S T` belongs to it,
`complexBoxVertex_mem_complexIntervalFamily` (as in 2.1). Prove: if the bounds are ordered
(`(lo k).re ≤ (hi k).re` and `(lo k).im ≤ (hi k).im` for `k ≤ n`), then for `ω ≥ 0` the values
`p(ω i)` of the members fill the rectangle with lower-left corner `K₁⁺(ω i)` and upper-right corner
`K₄⁺(ω i)`, `image_eval_complexIntervalFamily_of_nonneg`, and for `ω ≤ 0` the rectangle with
corners `K₁⁻(ω i)` and `K₄⁻(ω i)`, `image_eval_complexIntervalFamily_of_nonpos`. (BCK
(5.19)–(5.20); the proof is written here.)

Route. Convexity and membership of the vertices are the argument of 2.1, applied to the real and
imaginary parts of the coefficients. For the rectangles, write `c_k = a_k + b_k i`. Then
`c_k (ω i)ᵏ = ωᵏ c_k iᵏ`, where `Re (c_k iᵏ)` is `a_k, -b_k, -a_k, b_k` and `Im (c_k iᵏ)` is
`b_k, a_k, -b_k, -a_k` for `k % 4 = 0, 1, 2, 3`. So the real part of `p(ω i)` involves `a_k` for
even `k` and `b_k` for odd `k`, the imaginary part the others, each with a sign fixed by `k % 4`
and, for odd `k`, by the sign of `ω`. Minimising termwise gives `K₁^±` and maximising gives `K₄^±`;
reading the table at `k % 4 = 0, 1, 2, 3` confirms it (for `ω ≥ 0` the real part is least with
`a₀ = lo`, `b₁ = hi`, `a₂ = hi`, `b₃ = lo` and the imaginary part with `b₀ = lo`, `a₁ = lo`,
`b₂ = hi`, `a₃ = hi`). The reverse inclusion is the construction of 2.2: one convex weight for the
coefficient parts entering the real part, another for those entering the imaginary part. At `ω = 0`
both forms hold.

**Checks.**

- In the table, `K₂^±` has the real part of `K₁^±` and the imaginary part of `K₄^±` on the axis,
  and `K₃^±` the reverse: for `K₁⁺` and `K₂⁺`, the parts entering the real part are `a_k` at even
  `k` (patterns `{2,3}` and `{1,2}` agree at `0` and `2`) and `b_k` at odd `k` (patterns
  `{1,2}` and `{0,1}` agree at `1` and `3`).
- With real bounds (`(lo k).im = (hi k).im = 0`) the positive and negative polynomials reduce to
  `K₁, K₂, K₃, K₄` of 2.1 and `K₂, K₁, K₄, K₃`.

*Needs:* 2.1 (the same argument); Mathlib `Convex`, `Complex.mem_reProdIm`.

### 3.2 Kharitonov's theorem for complex interval families

Prove: if the bounds are ordered and the box of leading coefficients does not contain `0`
(not all of `(lo n).re ≤ 0 ≤ (hi n).re` and `(lo n).im ≤ 0 ≤ (hi n).im`), every member of the
complex interval family is Hurwitz stable exactly when the eight Kharitonov polynomials are:
`forall_mem_complexIntervalFamily_isComplexHurwitzStable_iff`. (BCK Theorem 5.2; its proof there
is sketched through the complex Hermite–Biehler theorem, and the route below is written here
after the Wronskian argument of SW §4.)

Route. The eight belong to the family (3.1). Conversely, let them be stable. If `n = 0`, every
member is a constant in a box not containing `0`, hence stable. Let `n ≥ 1`. Every member, and
every Kharitonov polynomial, has its leading coefficient in the leading box, so degree exactly
`n ≥ 1`. Suppose `p` in the family is not stable, and let `p_t = (1 - t) K₁⁺ + t p`; its
coefficient of `X ^ n` lies in the convex leading box, hence is nonzero, and `p_t` lies in the
family, which is convex (3.1). By 1.1 some `p_t` has a root `ω i`. If `ω ≥ 0`, use 3.1 with the
positive polynomials, otherwise with the negative ones: as in step 4 of 2.4 there are
`θ, φ ∈ [0, 1]` such that the corresponding combinations `H` of the real axis parts and `G` of the
imaginary axis parts vanish at `ω`, and the Wronskian of `H, G` at `ω` is a convex combination of
the Wronskians of the axis parts of the four polynomials, each positive by 1.2. This is a
contradiction.

**Checks.**

- The negative polynomials are needed: `n = 1`, `lo = (-2 - 2i, -2)`, `hi = (-1 - 2i, -2 + i)`.
  A degree-one `c₀ + c₁ X` is stable exactly when `Re (c₀ conj c₁) > 0`. The positive polynomials
  are `(-2 - 2i) + (-2 + i) X` (twice) and `(-1 - 2i) - 2X` (twice), with values `2` and `2`; the
  negative ones include `(-1 - 2i) + (-2 + i) X`, with value `0`: its root is `-i`.
- With real bounds this is Kharitonov's theorem of 2.4 for a family of constant degree.

*Needs:* 1.1, 1.2, 3.1.

### Examples

- For `n = 1`, `lo = (1, 1)` and `hi = (2, 2)` (real bounds), the eight polynomials are the
  `a + bX` with `a, b ∈ {1, 2}`, all stable, and so is every `a + bX` with `a, b ∈ [1, 2]`.

### Dependencies

3.1 uses the arguments of 2.1 and 2.2. 3.2 uses 1.1, 1.2 and 3.1.

## Scope and ownership

Owned here: complex Hurwitz stability, the boundary crossing theorem with a degree drop at the
endpoint, the axis parts of a complex polynomial and the positivity of their Wronskian, the
segment lemma, real and complex interval families with their Kharitonov polynomials and
rectangles, the two tube lemmas for positive pairs, Kharitonov's theorem with a degree drop, and
the eight-polynomial theorem for complex families.

RouthHurwitzAndStablePolynomials owns Hurwitz stability of real polynomials, Stodola's condition,
positive pairs and the Hermite–Biehler theorem; its definitions are copied here and its
statements are cited. Through its Hermite–Biehler theorem the tube lemmas of 2.3 become BCK's
Lemmas 5.1 and 5.2 for stable polynomials of degree at least one. The continuity of polynomial
roots is Tau Ceti's (`TauCeti/Analysis/Polynomial/ContinuityOfRoots/`). Tau Ceti's current main
branch, past the pin, has Hermite–Biehler entire functions in de Branges' sense
(`TauCeti.IsHermiteBiehler`), a different notion that this roadmap does not use.

The zero exclusion principle (BCK Theorem 1.6), that a path-connected family of constant degree
containing a stable member is stable exactly when no member vanishes on the imaginary axis, is
1.1 applied along paths and is not stated separately.

Not treated: the edge theorem for polytopes of polynomials (BCK Theorem 6.1), the vertex lemma
and convex directions (BCK §§2.5–2.6), Schur stability of interval and polytopic families (BCK
§5.8), the net phase increase of a Hurwitz polynomial along the imaginary axis and the
frequency-plot criterion (BCK Property 1.2 and Lemma 1.1; 1.2 is the pointwise form of the phase
increase, BCK Lemma 2.8), the complex
Hermite–Biehler theorem (BCK Theorem 1.8), the extremal and gain-margin properties of the
Kharitonov polynomials (BCK §5.5), and complex interval families with a degree drop.

Prior formalization. A search of public Lean repositories and of the web found no formalization
of Kharitonov's theorem, of interval families or of the boundary crossing theorem. The
google-deepmind repository `formal-papers`, in its library PaperLib (commit `91adefe`,
Apache-2.0), proves the Wronskian positivity of 1.2 for complex Hurwitz stable polynomials
(`wronskian_rot_eval_pos` in the namespace `Polynomial.IsComplexHurwitzStable`, file
`PaperLib/Analysis/Complex/FrankRouthHurwitz/HermiteBiehler.lean`), in terms of its rotated parts
`Polynomial.rotRealPart` and `Polynomial.rotImagPartNeg` and its `interlacingWronskian`, and the
complex Hermite–Biehler theorem (`Polynomial.isComplexHurwitzStable_iff_hermiteBiehler`, same
file). PerAlexandersson's `RealRooted` (commit `06b251a`, Apache-2.0) proves a real form of the
Wronskian positivity in its rotated parity parts, under its degree-shape hypotheses
(`RealRooted.IsStrictlyHurwitzStable.wronskian_rotatedParts_pos_of_evenShape` and
`…_of_oddShape`, `RealRooted/ClassicalHurwitzMatrix/Stability/Routh.lean`). Neither is a
dependency of Tau Ceti, so 1.2 is stated here. Relation to PaperLib: its
`Polynomial.IsComplexHurwitzStable` carries a conjunct `P ≠ 0` and uses `eval`, where ours, like
the real predicate of RouthHurwitzAndStablePolynomials, quantifies over roots; its imaginary part
is negated (`P(i X) = F - i G`), ours is not; our axis parts are sums over the support
(`Polynomial.sum`) and our Wronskian is Mathlib's `Polynomial.wronskian`, where its
`interlacingWronskian F G = F' G - F G'` is its negative; with the negated imaginary part the
two positivity statements agree.

## Exact supplier contracts

Pins: Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Tau Ceti
`2fd255d997f47c0b5d834ee416c7015d55444ce5`.

### From Mathlib

- `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_add_left`
  (`Mathlib/RingTheory/Polynomial/Wronskian.lean`): `wronskian a b = a b' - a' b`, bilinear
  (1.2, 2.4, 3.2).
- `Polynomial.Splits.eval_eq_prod_roots`, `Polynomial.Splits.eval_derivative`,
  `IsAlgClosed.splits`: values and derivatives of a split polynomial through its roots (1.2).
- `Complex.reProdIm` (`s ×ℂ t`), `Complex.mem_reProdIm` (2.2, 3.1).
- `Convex`, `Polynomial.degreeLE` (2.1, 3.1); `intermediate_value_Icc` (2.3).
- `Polynomial.card_roots'`, `Polynomial.isEquivalent_atBot_lead`,
  `Polynomial.eventually_atBot_not_isRoot`: at most `natDegree p` roots; `p(x)` is equivalent to
  its leading term and nonzero as `x → -∞` (2.3).

### From Tau Ceti

- `Polynomial.eventually_rel_roots_norm_sub_lt`
  (`TauCeti/Analysis/Polynomial/ContinuityOfRoots/Basic.lean`): for polynomials `F x` over an
  algebraically closed normed field with coefficients continuous at `x₀` and degree eventually
  equal to `d`, the roots of `F x` are eventually matched with multiplicity with those of `F x₀`
  within any `ε > 0` (1.1).
- `TauCeti.eventually_exists_isRoot_norm_sub_lt`
  (`TauCeti/Analysis/Polynomial/ContinuityOfRoots/Approximation.lean`): with coefficients
  continuous at `x₀`, degree eventually at most `d` and `F x₀ ≠ 0`, every root of `F x₀` is
  eventually within `ε` of a root of `F x` (1.1).

### From TauCetiRoadmap.RouthHurwitzAndStablePolynomials

- 1.1 `IsHurwitzStable`, definition copied byte for byte: every complex root of
  `p.map (algebraMap ℝ ℂ)` has negative real part.
- 1.1 `coeff_pos_of_isHurwitzStable`: a Hurwitz stable `p` with positive leading coefficient has
  `0 < p.coeff k` for every `k ≤ natDegree p` (1.3, 2.4).
- 2.4 `cubic_isHurwitzStable_iff`, `quartic_isHurwitzStable_iff`: for `a₀ > 0`,
  `a₀ X³ + a₁ X² + a₂ X + a₃` is Hurwitz stable exactly when `0 < a₁`, `0 < a₃` and
  `a₀ a₃ < a₁ a₂`, and `a₀ X⁴ + ⋯ + a₄` exactly when `0 < a₁`, `0 < a₂`, `0 < a₄` and
  `a₀ a₃² + a₁² a₄ < a₁ a₂ a₃` (Checks of 2.4 only).
- 3.1 `IsPositivePair`, definition copied byte for byte (2.3).
- 3.2 `TauCetiRoadmap.RouthHurwitzAndStablePolynomials.isHurwitzStable_iff_isPositivePair`
  (the Hermite–Biehler theorem): for `natDegree p ≥ 1`, `p` is Hurwitz stable exactly when
  `(p.contract 2, p.divX.contract 2)` is a positive pair (Scope, relating 2.3 to BCK).

## References

- [BCK] S. P. Bhattacharyya, H. Chapellat, L. H. Keel, *Robust Control: The Parametric Approach*,
  Prentice Hall, 1995; chapters at https://people.engr.tamu.edu/spb/books/robustcontrol/
  (`chapter01.pdf`, `chapter02.pdf`, `chapter05.pdf`, `chapter06.pdf`).
- [SW] A. Stefan, A. Welters, J. Elsinger, Kharitonov's theorem with degree drop: a Wronskian
  approach, arXiv:2502.14754v1, https://arxiv.org/abs/2502.14754v1.
