# Roadmap: Eulerian posets and the cd-index

**Summary.** A finite graded poset with a least element `0̂` and a greatest element `1̂` is
*Eulerian* when its Möbius function is `μ(s, t) = (−1)^(ρ(t) − ρ(s))` for all `s ≤ t`, where `ρ`
is the rank function. Boolean algebras and the face lattices of convex polytopes and of regular
cell decompositions of spheres are Eulerian. This roadmap builds the enumerative theory of these
posets on top of Mathlib's incidence algebra; the results are in Stanley's *Enumerative
Combinatorics*, volume 1, cited by locator below.

The headline theorems are these.

- *Zeta polynomial reciprocity.* The number `Z(P, m)` of multichains `0̂ = t₀ ≤ ⋯ ≤ t_m = 1̂` is
  a polynomial in `m`. Its value at `−m` is `μ^m(0̂, 1̂)`, and if `P` is Eulerian of rank `n` then
  `Z(P, −x) = (−1)^n Z(P, x)`. When every proper lower interval is a boolean algebra this gives the
  classical Dehn–Sommerville equations for the numbers of elements of each rank.
- *Symmetry of the toric h-vector.* Stanley's toric h-polynomial of an Eulerian poset of rank
  `n + 1` has degree at most `n` and palindromic coefficients `h_i = h_(n−i)`.
- *The cd-index (Bayer–Klapper, with Stanley's proof).* For an Eulerian poset the noncommutative
  generating function `Ψ_P(a, b)` of its flag h-vector is a polynomial in `c = a + b` and
  `d = ab + ba`, and this polynomial is unique. Consequently the flag h-vector is invariant under
  complementation of rank sets.
- *Bayer–Billera dimension.* For `n ≥ 1` the flag h-vectors of all Eulerian posets of rank `n`
  span a space of dimension the Fibonacci number `F_n`.

The posets are finite throughout; Möbius and zeta functions are those of Mathlib's incidence
algebra.

## How to read the build

- **Layer 1** counts chains and multichains and defines the zeta polynomial of a finite poset,
  identifying its values at `m` and `−m` with the powers of the zeta and Möbius functions, and
  defines the flag f- and h-vectors of a bounded graded poset.
- **Layer 2** defines Eulerian posets and proves zeta polynomial reciprocity, the Dehn–Sommerville
  equations, the complementation theorem for Möbius functions of subposets, and the symmetry of
  the toric h-vector; it also treats Möbius functions of subposets of any bounded poset and
  simplicial posets.
- **Layer 3** defines the ab-index, proves the existence and
  uniqueness of the cd-index, the complementation symmetry of the flag h-vector, and the
  dimensions of the linear and affine spans of flag h-vectors.

## Conventions

- `P` is a finite partial order with decidable equality and Mathlib's `LocallyFiniteOrder`
  instance. `IncidenceAlgebra.zeta` and `IncidenceAlgebra.mu` are Mathlib's zeta and Möbius
  functions; `ζ^m` and `μ^m` are powers in the incidence algebra, and `ζ^0 = μ^0 = 1` is the
  delta function.
- A *chain of length `k`* from `a` to `b` is `a = t₀ < t₁ < ⋯ < t_k = b`, counted as its set of
  elements: a chain of `P` (a set of pairwise comparable elements) with `k + 1` elements that
  contains `a` and `b` and lies in the interval `[a, b]`; `c_k(a, b)` is their number. For
  `k = 0` this is `1` if `a = b` and `0` otherwise. An *`m`-step multichain* from `a`
  to `b` is `a = t₀ ≤ ⋯ ≤ t_m = b`. For `m = 0` there is one multichain if `a = b` and none
  otherwise.
- `(x choose k)` is the binomial polynomial `x (x − 1) ⋯ (x − k + 1) / k!`, Mathlib's
  `Ring.choose X k` in `ℚ[X]`.
- *Graded and bounded.* Section 1.2 and Layers 2 and 3 add a `BoundedOrder` and a `GradeMinOrder ℕ`
  instance: the grade `ρ` raises by one along every cover and `ρ(0̂) = 0`. Then every maximal chain
  has `ρ(1̂)` steps, and `n = ρ(1̂)` is the *rank* of `P`. An element of grade `n` is `1̂`.
- *Eulerian.* `μ(s, t) = (−1)^(ρ(t) − ρ(s))` for all `s ≤ t` (in `ℤ`). The one-element poset is
  Eulerian of rank `0`; the two-element chain is Eulerian of rank `1`; the three-element chain is
  not Eulerian, since `μ(0̂, 1̂) = 0`. Every interval of an Eulerian poset is Eulerian.
- `B_d` is the boolean algebra of subsets of a `d`-element set, graded by cardinality; it is
  Eulerian ([EC1, (3.18)]).
- *Flag vectors.* `α(S)` and `β(S)` are the flag f- and h-vectors of 1.2.
- *Words.* Noncommutative polynomials are `FreeAlgebra ℚ (Fin 2)`. In the ab-world the letters
  are `a = ι 0` and `b = ι 1`; in the cd-world `c = ι 0` and `d = ι 1`. For `S ⊆ [n − 1]` the word
  `u_S = e_1 ⋯ e_(n−1)` has `e_i = b` for `i ∈ S` and `e_i = a` otherwise; for `n ≤ 1` it is the
  empty word `1`. The *ab-index* is `Ψ_P = ∑_{S ⊆ [n − 1]} β(S) u_S`. The substitution `σ` is the
  algebra map with `σ(c) = a + b` and `σ(d) = ab + ba`.
- *Weights.* A cd-word has weight `#c + 2·#d`. The cd-words of weight `w` are counted by the
  Fibonacci number `F_(w+1)` (Mathlib's `Nat.fib`, `F_1 = F_2 = 1`): weights `0, 1, 2, 3` give
  `1, 1, 2, 3` words (`1`; `c`; `cc, d`; `ccc, cd, dc`).

## Layer 1: chains and the zeta polynomial

### 1.1 Values of the zeta polynomial

For `a, b` in a finite poset `P` define the zeta polynomial of the pair by
`Z(a, b; x) = ∑_{k < #P} c_k(a, b) (x choose k)`. For every natural `m`:

- `Z(a, b; m)` is the number of `m`-step multichains from `a` to `b`, and equals `ζ^m(a, b)`;
- `Z(a, b; −m) = μ^m(a, b)`.

For `m = 1` the second identity is Philip Hall's theorem `μ(a, b) = c_0 − c_1 + c_2 − ⋯`. For
bounded `P` and `a = 0̂`, `b = 1̂` the polynomial `Z(0̂, 1̂; x)` is the zeta polynomial `Z(P, x)`
of [EC1, §3.12].

*Route.* (Proved here, after [EC1, Prop. 3.8.5 and Prop. 3.12.1].) Write `η = ζ − 1`, so
`η(s, t) = 1` for `s < t` and `0` otherwise. Removing the last step of a chain gives
`η^(k+1)(a, b) = ∑_{a ≤ x < b} η^k(a, x)`, and the same recursion holds for `c_(k+1)(a, b)`, with
`η^0(a, b) = c_0(a, b) = [a = b]`; hence `η^k(a, b) = c_k(a, b)` for all `k`. A chain of length
`k` has `k + 1` distinct elements, so `η^k = 0` for `k ≥ #P`. Since `1` and `η` commute, the
binomial theorem gives `ζ^m = (1 + η)^m = ∑_k (m choose k) η^k`, and evaluating at `(a, b)` gives
`ζ^m(a, b) = Z(a, b; m)`; here evaluation of `(X choose k)` at a rational `r` gives
`(r choose k)`, because `k! (X choose k)` is the falling factorial `X (X − 1) ⋯ (X − k + 1)`. The product formula of the incidence algebra writes `ζ^m(a, b)` as the
sum over `t₁, …, t_(m−1)` of `ζ(a, t₁) ζ(t₁, t₂) ⋯ ζ(t_(m−1), b)`, which counts the `m`-step
multichains. Next, put `S = ∑_{k < #P} (−m choose k) η^k`. The Chu–Vandermonde identity in the
binomial ring `ℚ` gives `∑_{i + j = k} (m choose i) (−m choose j) = (0 choose k)`, which is `1`
for `k = 0` and `0` for `k ≥ 1`. Multiplying out `ζ^m S` and using `η^k = 0` for `k ≥ #P`
therefore gives `ζ^m S = 1`. Mathlib's `mu_mul_zeta` says `μ ζ = 1`, so `μ^m ζ^m = 1` by
induction on `m`, and `S = μ^m ζ^m S = μ^m`. Evaluating at `(a, b)` gives
`μ^m(a, b) = Z(a, b; −m)`.

*Needs:* Mathlib `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.mu_mul_zeta`,
`IncidenceAlgebra.mul_apply`, `Commute.add_pow`, `Ring.choose`, `Ring.choose_natCast`,
`Ring.descPochhammer_eq_factorial_smul_choose`, `Ring.add_choose_eq`, `Ring.choose_zero_pos`.

**Checks.**

- `B_d`: `Z(B_d, m) = m^d` ([EC1, Example 3.12.2]); for `B_3` the values at `m = 0, 1, 2, 3, 4`
  are `0, 1, 8, 27, 64`, and `Z(B_3, −1) = −1 = μ_(B_3)(0̂, 1̂)`.
- The three-element chain `0̂ < t < 1̂`: `c_1 = 1`, `c_2 = 1`, so `Z(m) = m + (m choose 2)`, with
  values `0, 1, 3, 6, 10` at `m = 0, …, 4`, and `Z(−1) = −1 + 1 = 0 = μ(0̂, 1̂)`.
- `a ≰ b`: every `c_k(a, b)` vanishes, so `Z(a, b; x) = 0`, and indeed there are no multichains
  and `ζ^m(a, b) = μ^m(a, b) = 0` for `m ≥ 1`.

### 1.2 Flag vectors

Let `P` be finite, bounded and graded of rank `n`. For a finite set `S` of naturals, `α(S)` is
the number of chains of `P` (sets of pairwise comparable elements) whose set of grades is exactly
`S`, and `β(S) = ∑_{T ⊆ S} (−1)^(#(S \ T)) α(T)`. Prove `α(∅) = β(∅) = 1` and that `α(S) = 0`
when `S` has an element larger than `n`. These are Stanley's flag f- and flag h-vectors
([EC1, §3.13]); their description by maximal chains of rank-selected subposets is
LabelledPosetsAndRankSelection §3.1.

*Needs:* Mathlib `GradeMinOrder`, `grade`, `IsChain`, `Finset.image`, `Nat.card`.

**Checks.**

- `B_2`: `α({1}) = 2`, `β({1}) = 1`; the three-element chain: `α({1}) = 1`, `β({1}) = 0`.
- The two-element chain (rank `1`): `α({2}) = 0` and `β({2}) = −1`, so `β` does not vanish
  outside `[n − 1]` without the extension by zero used in 3.4.

### Examples

- The one-element poset: `c_0 = 1`, `Z = 1`, and `ζ^m = μ^m = 1` at the only pair.

### Dependencies

Mathlib only; 1.2 uses Mathlib's gradings.

## Layer 2: Eulerian posets

Throughout this layer `P` is finite, bounded and graded, of rank `n = ρ(1̂)`.

### 2.1 Reciprocity of the zeta polynomial

If `P` is Eulerian of rank `n`, then `Z(P, −x) = (−1)^n Z(P, x)` as polynomials.

*Route.* ([EC1, Prop. 3.16.1].) By 1.1, `Z(P, −m) = μ^m(0̂, 1̂)`, which by the product formula is
the sum over the `m`-step multichains `0̂ = t₀ ≤ ⋯ ≤ t_m = 1̂` of
`μ(t₀, t₁) ⋯ μ(t_(m−1), t_m)`. For an Eulerian poset each product is
`(−1)^(ρ(t₁) − ρ(t₀) + ⋯ + ρ(t_m) − ρ(t_(m−1))) = (−1)^n`, so by 1.1 again
`Z(P, −m) = (−1)^n Z(P, m)` for every natural `m`. Two polynomials over `ℚ` that agree at
infinitely many points are equal.

*Needs:* 1.1; Mathlib `IncidenceAlgebra.mul_apply`, `Polynomial.eq_of_infinite_eval_eq`.

**Checks.**

- `B_d`: `Z(B_d, x) = x^d` and `(−x)^d = (−1)^d x^d`.
- Hypothesis: the three-element chain has rank `2` and `Z(−1) = 0`, while `(−1)^2 Z(1) = 1`; the
  chain is not Eulerian.

### 2.2 The Dehn–Sommerville equations

Let `P` be Eulerian of rank `n`, and suppose that every lower interval `[0̂, t]` with `t ≠ 1̂` is
isomorphic to the boolean algebra `B_(ρ(t))`. Let `W_i` be the number of elements of rank `i`.
Then, as polynomials over `ℤ`,
`∑_{i < n} W_i (x − 1)^i = ∑_{i < n} (−1)^(n − 1 − i) W_i x^i`.

*Route.* ([EC1, Prop. 3.16.2, (3.72), (3.73)].) For natural `m`, split the `(m + 1)`-step
multichains `0̂ = t₀ ≤ ⋯ ≤ t_(m+1) = 1̂` according to `t = t_m`. Those with `t = 1̂` are the
`m`-step multichains followed by a repeated `1̂`. The others consist of an `m`-step multichain from
`0̂` to `t` inside `[0̂, t]`, followed by `t ≤ 1̂`. Hence
`Z(P, m + 1) − Z(P, m) = ∑_{t ≠ 1̂} ζ^m(0̂, t)`. The value `ζ^m(0̂, t)` counts multichains, so it
depends only on the isomorphism type of `[0̂, t]`, and for `B_d` it is `m^d`: given a multichain
`∅ = S₀ ⊆ ⋯ ⊆ S_m = [d]`, each element `s` determines the least `i ≥ 1` with `s ∈ S_i`, and this
is a bijection with the maps `[d] → [m]` ([EC1, Example 3.12.2]). Therefore
`Z(P, m + 1) − Z(P, m) = ∑_{i < n} W_i m^i` for all natural `m` (at `m = 0` both sides are `1`
if `n ≥ 1` and `0` if `n = 0`), and so `Z(P, x + 1) − Z(P, x) = ∑_{i < n} W_i x^i` as
polynomials. For `n = 0` both sides of the claim are `0`; let `n ≥ 1`. Substituting `x ↦ −x` and
using 2.1 twice, `Z(P, −x + 1) − Z(P, −x) = (−1)^n (Z(P, x − 1) − Z(P, x))`, that is,
`∑_{i < n} W_i (−x)^i = (−1)^(n−1) ∑_{i < n} W_i (x − 1)^i`. Multiplying by `(−1)^(n−1)` gives
the claim.

*Needs:* 1.1, 2.1; Mathlib `Polynomial.eq_of_infinite_eval_eq`.

**Checks.**

- The boundary of the octahedron, face poset with `0̂` and `1̂` adjoined: rank `4`,
  `W = (1, 6, 12, 8)`. The identity holds; its coefficients give Stanley's two equations for
  `n = 4`: `W_1 − W_2 + W_3 = 2` and `2W_2 − 3W_3 = 0`.
- `B_n`: `W_i = (n choose i)` and both sides equal `x^n − (x − 1)^n`.
- Hypothesis: the face lattice of the 3-cube is Eulerian of rank `4` with `W = (1, 8, 12, 6)`, but
  a square face gives a lower interval with four atoms, not a boolean algebra. The difference of
  the two sides is `6x² − 6x ≠ 0`.

### 2.3 Complementation of subposets

Let `P` be Eulerian of rank `n ≥ 1`, let `Q ⊆ P` contain `0̂` and `1̂`, and let
`Q' = (P \ Q) ∪ {0̂, 1̂}`, both with the induced order. Then
`μ_Q(0̂, 1̂) = (−1)^(n − 1) μ_(Q')(0̂, 1̂)`. (The Lean statement writes the sign as
`(−1)^(n + 1)`, which is the same for `n ≥ 1`.)

*Route.* ([EC1, Lemma 3.16.4 and Prop. 3.16.5]; [EC1] obtains Lemma 3.16.4 by iterating
Lemma 3.16.3 and only indicates the proof; here Lemma 3.16.4 is proved directly from Hall's
theorem.) Write `ℓ(E)` for the length of a chain `E`. By 1.1 with `m = 1`, applied to the finite
poset `Q`, `μ_Q(0̂, 1̂) = ∑ (−1)^(ℓ(E))` over the chains `E` of `P` from `0̂` to `1̂` whose interior
elements all lie in `Q` (Hall's theorem).
*Lemma:* `μ_Q(0̂, 1̂) = ∑_D (−1)^(#D) ∏_j μ_P(d_(j−1), d_j)`,
the sum over the sets `D` of interior elements of `P` (neither `0̂` nor `1̂`) that form a chain
in `P \ Q`, where `0̂ = d₀ < d₁ < ⋯ < d_(#D+1) = 1̂` lists `D ∪ {0̂, 1̂}`. Proof: expand each
factor by Hall's theorem in `P`, `μ_P(d_(j−1), d_j) = ∑ (−1)^(ℓ(E_j))` over the chains `E_j` from
`d_(j−1)` to `d_j`. Concatenating the `E_j` gives a chain `E` from `0̂` to `1̂` through `D`, with
`ℓ(E) = ∑ ℓ(E_j)`, and every pair `(E, D)` with `D` a subset of the interior elements of `E` in
`P \ Q` arises once. So the right side is `∑_E (−1)^(ℓ(E)) ∑_{D ⊆ R(E)} (−1)^(#D)`, where `R(E)`
is the set of interior elements of `E` outside `Q`. The inner sum is `1` if `R(E) = ∅` and `0`
otherwise, so the right side is Hall's sum for `Q`. Now let `P` be Eulerian: every product
`∏_j μ_P(d_(j−1), d_j)` equals `(−1)^n`, so `μ_Q(0̂, 1̂) = (−1)^n ∑_D (−1)^(#D)`. The sets `D` are
exactly the interior element sets of the chains of `Q'` from `0̂` to `1̂`, of length `#D + 1`, so
Hall's theorem in `Q'` gives `∑_D (−1)^(#D) = −μ_(Q')(0̂, 1̂)`. Hence
`μ_Q(0̂, 1̂) = (−1)^(n+1) μ_(Q')(0̂, 1̂)`. The hypothesis `n ≥ 1` makes `0̂ ≠ 1̂`, so that `0̂` and
`1̂` are distinct ends of every chain used.

*Needs:* 1.1.

**Checks.**

- `B_3`, `Q = {∅, {1}, {2}, [3]}`: `μ_Q(0̂, 1̂) = 1`. `Q' = {∅, {3}, {1,2}, {1,3}, {2,3}, [3]}`:
  `μ(∅, {3}) = −1`, `μ(∅, {1,2}) = −1`, `μ(∅, {1,3}) = μ(∅, {2,3}) = 0`, so
  `μ_(Q')(0̂, 1̂) = 1`, and `1 = (−1)^2 · 1`.
- `Q = {0̂, 1̂}`: `μ_Q(0̂, 1̂) = −1` and `Q' = P` with `μ_P(0̂, 1̂) = (−1)^n`.
- Hypothesis `n ≥ 1`: in the one-element poset `Q = Q' = {0̂}`, both Möbius values are `1`, and
  `1 ≠ (−1)^1 · 1`.

### 2.4 Symmetry of the toric h-vector

Define polynomials `f(t), g(t) ∈ ℤ[x]` for the lower intervals `[0̂, t]` by recursion on `t`:
`f(0̂) = g(0̂) = 1`; if `ρ(t) = r + 1 ≥ 1`, then `f(t) = ∑_{s < t} g(s) (x − 1)^(r − ρ(s))`, and
`g(t)` is the part of degree at most `⌊r/2⌋` of `(1 − x) f(t)`, that is,
`g(t) = h_0 + (h_1 − h_0) x + ⋯ + (h_m − h_(m−1)) x^m` with `f(t) = ∑ h_i x^i` and `m = ⌊r/2⌋`.
The *toric h-polynomial* of `P` is `f(1̂)`.

If `P` is Eulerian of rank `n + 1`, then `f(1̂)` has degree at most `n` and its coefficients
satisfy `h_i = h_(n − i)` for `0 ≤ i ≤ n`. (For rank `0` the Lean statement reads `n = 0` and
`f(1̂) = 1`, where it holds trivially.)

*Route.* (After [EC1, Thm. 3.16.9], with the bottom element treated separately.) In [EC1] the
proof applies Möbius inversion to `g + y f` on all lower intervals and uses (3.79) for every
`Q < 1̂`; at the one-element interval both fail, since there `g + y f = 1 + (x − 1) = x`, while
the inversion needs `1` and `x^0 g(1/x) = 1` (in rank `1` the printed (3.78) would give
`x(1 − x) + x ≠ 1`). The theorem is unaffected: the route below sets `F(0̂) = 1`. By induction on rank;
every lower interval of `P` is Eulerian. Degree: `deg g(s) ≤ ⌊(ρ(s) − 1)/2⌋ ≤ ρ(s)` for
`s ≠ 0̂` and `g(0̂) = 1`, so each summand of `f(t)` has degree at most `r`. Put `y = x − 1` and, for
`t ∈ P`, `F(t) = g(t) + y f(t)` if `t ≠ 0̂` and `F(0̂) = 1`. From the definition,
`F(t) = ∑_{s ≤ t} g(s) y^(ρ(t) − ρ(s))` for every `t` (for `t = 0̂` both sides are `1`). In the
field `ℚ(x)`, multiply by `y^(−ρ(t))` and apply Möbius inversion on the lower intervals
(Mathlib's `moebius_inversion_bot`): `g(t) y^(−ρ(t)) = ∑_{s ≤ t} F(s) y^(−ρ(s)) μ(s, t)`. Since
`P` is Eulerian, `g(t) = ∑_{s ≤ t} F(s) (−y)^(ρ(t) − ρ(s))`. Next, for `s ≠ 0̂` with
`ρ(s) = r' + 1` and `f(s) = a_0 + ⋯ + a_(r') x^(r')` symmetric (`a_i = a_(r'−i)`, the induction
hypothesis for `s < 1̂`), one has `F(s) = x^(ρ(s)) g(s, 1/x)`: with `k = ⌊r'/2⌋`, the coefficient
of `x^j` in `g(s) + y f(s) = g(s) − (1 − x) f(s)` is `0` for `j ≤ k` and `a_(j−1) − a_j` for
`j > k`. The coefficient of `x^j` in `x^(ρ(s)) g(s, 1/x)` is `a_i − a_(i−1)` for `j = r' + 1 − i`
with `i ≤ k`, and `0` otherwise. By the symmetry `a_i − a_(i−1) = a_(j−1) − a_j`, and the only
`j` with `k < j < r' + 1 − k` is `j = k + 1` for odd `r'`, where `a_k − a_(k+1) = 0`. For `s = 0̂`,
`F(0̂) = 1 = x^0 g(0̂, 1/x)`. Apply the inversion formula at `t = 1̂`, move the term `s = 1̂` to the
left and divide by `−y`:
`f(1̂) = ∑_{s < 1̂} x^(ρ(s)) g(s, 1/x) (−y)^(n − ρ(s))`. The right side is `x^n f(1̂, 1/x)`, since
`x^n (1/x − 1)^(n − ρ(s)) = x^(ρ(s)) (1 − x)^(n − ρ(s))`. With the degree bound this is the
symmetry `h_i = h_(n−i)`.

*Needs:* Mathlib `IncidenceAlgebra.moebius_inversion_bot`, `Polynomial.coeff`,
`Polynomial.natDegree`.

**Checks.**

- `B_d`, `d ≥ 1`: `f = 1 + x + ⋯ + x^(d−1)` and `g(B_k) = 1` for all `k` ([EC1, Example
  3.16.8]); for `B_4`, `f = 1 + x + x² + x³`.
- The polygon `Q_m` (`m ≥ 2` vertices and `m` edges, each edge above two vertices and each vertex
  below two edges, with `0̂` and `1̂`; rank `3`): `g(vertex) = 1`, `f(edge) = 1 + x`,
  `g(edge) = 1`, and `f(1̂) = (x − 1)² + m(x − 1) + m = 1 + (m − 2)x + x²`.
- Octahedron boundary: `f = 1 + 3x + 3x² + x³`; 3-cube: `f = 1 + 5x + 5x² + x³`.
- Hypothesis: the three-element chain gives `f(1̂) = g(0̂)(x − 1) + g(t) = x`, with `h_0 = 0` and
  `h_1 = 1`.

### 2.5 Möbius functions of subposets

In this section `P` is finite and bounded, not necessarily graded, with `0̂ ≠ 1̂`. Let `Q ⊆ P`
contain `0̂` and `1̂`, with the induced order. Prove [EC1, Lemma 3.16.4]:
`μ_Q(0̂, 1̂) = ∑_D (−1)^(#D) ∏_j μ_P(d_(j−1), d_j)`, the sum over the chains `D` of elements of
`P \ Q`, where `0̂ = d₀ < d₁ < ⋯ < d_(#D+1) = 1̂` lists `D ∪ {0̂, 1̂}`; and its case
`Q = P \ {t}` [EC1, Lemma 3.16.3]: for `t ∉ {0̂, 1̂}`,
`μ_(P \ {t})(0̂, 1̂) = μ_P(0̂, 1̂) − μ_P(0̂, t) μ_P(t, 1̂)`.

*Route.* As the *Lemma* in the route of 2.3, which does not use the Eulerian hypothesis.

*Needs:* 1.1.

**Checks.**

- `B_2`, `t` an atom: `P \ {t}` is a three-element chain, `0 = 1 − (−1)(−1)`.
- `Q = P`: only `D = ∅` occurs and the formula reads `μ_P(0̂, 1̂) = μ_P(0̂, 1̂)`.

### 2.6 Simplicial posets

In this section `P` is finite with a least element `0̂`, not necessarily bounded or graded. `P` is
*simplicial* when every lower interval `[0̂, t]` is order-isomorphic to `Finset (Fin k)` for some
`k`; then `k` is determined by `t`, and `W_i` is the number of `t` with `[0̂, t] ≃o Finset (Fin i)`.
Prove that for every natural `m` the number of monotone maps `Fin m → P` is `∑_i W_i m^i`
([EC1, Prop. 3.16.2], counting form), and that `t ↦ k` is a `GradeMinOrder ℕ` grading.

*Route.* Prepending `0̂`, a monotone map `Fin m → P` is an `m`-step multichain from `0̂` to some
`t`, counted by `ζ^m(0̂, t)`, which is `m^k` on `B_k` (as in the route of 2.2).

*Needs:* 1.1.

**Checks.**

- `B_2`: `W = (1, 2, 1)` and `1 + 2m + m²` is `4` at `m = 1`.
- The digon complex (`0̂`, two atoms `a, b`, two elements above both): `W = (1, 2, 2)`, and
  `1 + 2m + 2m²` is `5 = #P` at `m = 1`.
- Hypothesis: the three-element chain is not simplicial (its top interval is a chain of three
  elements). Its `W = (1, 1)` gives `1 + m`, while it has `3` monotone maps from `Fin 1`.

### Examples

- The two-element chain (rank `1`, `n = 0`): `f(1̂) = g(0̂) = 1`.

### Dependencies

Layer 1 (1.1, for 2.1–2.3, 2.5 and 2.6); Mathlib `IncidenceAlgebra` and `moebius_inversion_bot`
(2.4).

## Layer 3: flag vectors and the cd-index

Throughout this layer `P` is finite, bounded and graded, of rank `n`.

### 3.1 Existence of the cd-index

If `P` is Eulerian, there is a noncommutative polynomial `Φ_P(c, d)` with
`Ψ_P(a, b) = Φ_P(a + b, ab + ba)`.

*Route.* ([EC1, Thm. 3.17.1].) For `n = 0`, `Ψ_P = 1 = σ(1)`; let `n ≥ 1`. Step 1: from `α(S) = ∑_{T ⊆ S} β(T)` (inclusion–exclusion
inverting the definition of `β`) and `u_T(a + b, b) = ∑_{S ⊇ T} u_S` one gets
`Ψ_P(a + b, b) = ∑_S α(S) u_S`. Grouping by chains, this is the sum over the chains
`0̂ = t₀ < t₁ < ⋯ < t_k = 1̂` of `a^(ρ(t₀,t₁) − 1) b a^(ρ(t₁,t₂) − 1) b ⋯ a^(ρ(t_(k−1),t_k) − 1)`,
where `ρ(s, t) = ρ(t) − ρ(s)`. Applying the algebra automorphism `a ↦ a − b`, `b ↦ b`:
`Ψ_P = ∑ (a − b)^(ρ(t₀,t₁) − 1) b (a − b)^(ρ(t₁,t₂) − 1) b ⋯ (a − b)^(ρ(t_(k−1),t_k) − 1)` (3.80).
The same holds for every interval `[s, u]` with `s < u`, with `Ψ_[s,u]` its ab-index. Step 2: splitting by the
last interior element gives, for `s < u`,
`Ψ_[s,u] = (a − b)^(ρ(s,u) − 1) + ∑_{s < t < u} Ψ_[s,t] b (a − b)^(ρ(t,u) − 1)` (3.81), hence
`Ψ_[s,u] a = (a − b)^(ρ(s,u)) + ∑_{s < t ≤ u} Ψ_[s,t] b (a − b)^(ρ(t,u))` (3.82). Step 3: in the
incidence algebra of `P` with coefficients in `ℚ⟨a, b⟩`, let `F(s, t) = Ψ_[s,t] a`,
`G(s, t) = Ψ_[s,t] b` for `s < t`, `F(t, t) = G(t, t) = 1`, and `H(s, t) = (a − b)^(ρ(s,t))`; then
(3.82) says `F = G H`. Since `H(s, t) H(t, u) = H(s, u)` and the scalars `μ(s, t)` are central,
`H⁻¹(s, t) = μ(s, t) H(s, t) = (−1)^(ρ(s,t)) (a − b)^(ρ(s,t))`. Writing out `G = F H⁻¹`, moving
`Ψ_[s,u] a` to the left and cancelling the right factor `b − a` (the free algebra has no zero
divisors) gives
`Ψ_[s,u] = −(−1)^(ρ(s,u)) (a − b)^(ρ(s,u) − 1)` minus the sum over `s < t < u` of
`Ψ_[s,t] a (−1)^(ρ(t,u)) (a − b)^(ρ(t,u) − 1)` (3.83). Step 4: adding (3.81) and (3.83) gives `2Ψ_[s,u]` as
the free term below plus a sum over `s < t < u` of `Ψ_[s,t]` times a right factor, and `2` is
invertible in `ℚ`. With `k = ρ(t, u)`, that right factor is
`(b − (−1)^k a)(a − b)^(k−1)`, which is `c (c² − 2d)^((k−1)/2)` for `k` odd and
`−(c² − 2d)^(k/2)` for `k` even, because `(a − b)² = c² − 2d`; the free term is
`2 (c² − 2d)^((ρ(s,u)−1)/2)` for `ρ(s, u)` odd and `0` for it even. By induction on `ρ(s, u)`
(base `ρ = 1`, where `Ψ = 1`) every `Ψ_[s,u]`, and so `Ψ_P`, lies in the subalgebra generated by
`c` and `d`, which is the image of `σ`.

*Needs:* 1.2; Mathlib `IncidenceAlgebra` (over the noncommutative ring `FreeAlgebra ℚ (Fin 2)`),
`IncidenceAlgebra.mu_mul_zeta`, `IncidenceAlgebra.zeta_mul_mu`, `FreeAlgebra.lift`, `FreeAlgebra.instNoZeroDivisors`, `Algebra.adjoin`.

**Checks.**

- `B_2`: `α(∅) = 1`, `α({1}) = 2`, so `β({1}) = 1`, `Ψ = a + b = c`.
- `B_3`: `Φ = c² + d`; `B_4`: `Φ = c³ + 2cd + 2dc`.
- `Q_m`: `α({1}) = α({2}) = m`, `α({1,2}) = 2m`, so `β = (1, m − 1, m − 1, 1)` on
  `∅, {1}, {2}, {1,2}` and `Ψ = aa + (m − 1)(ab + ba) + bb = c² + (m − 2)d`.
- The cell decomposition of the 2-sphere obtained from the boundary of a tetrahedron by doubling
  one edge (4 vertices, 7 edges, 4 triangles and 1 digon), face poset with `0̂` and `1̂`: flag
  f-vector `α(1) = 4`, `α(2) = 7`, `α(3) = 5`, `α(1,2) = α(1,3) = α(2,3) = 14`, `α(1,2,3) = 28`,
  and `Φ = c³ + 3cd + 2dc`, as in [EC1, after Thm. 3.17.1].
- Octahedron boundary: `Φ = c³ + 6cd + 4dc`; 3-cube: `Φ = c³ + 4cd + 6dc`.
- Hypothesis: the three-element chain has `Ψ = a`, and the only cd-polynomials of degree one in
  `a, b` are the multiples of `c = a + b`.

### 3.2 Uniqueness of the cd-index

The substitution `σ : c ↦ a + b, d ↦ ab + ba` is injective. In particular the polynomial of 3.1
is unique; it is the *cd-index* `Φ_P`.

*Route.* (Proved here.) The linear change of generators `a ↦ a − b`, `b ↦ b` is an automorphism
of the free algebra; after it, `σ(c) = a` and `σ(d) = (a − b) b + b (a − b) = ab + ba − 2b²`.
Grade the free algebra by the number of letters `b`. For a cd-word `w` with `k` letters `d`, `σ(w)`
has `b`-degree at most `2k`, and its component of `b`-degree `2k` is `(−2)^k τ(w)`, where `τ(w)`
is the ab-word obtained by `c ↦ a`, `d ↦ bb`. The map `τ` is injective on words: in `τ(w)` the
letters `b` occur in runs of even length, and `w` is recovered by reading each `a` as `c` and each
`bb` as `d`. Given `Φ ≠ 0`, let `k` be the largest number of letters `d` in a word of `Φ`; the
component of `b`-degree `2k` of `σ(Φ)` is `(−2)^k ∑ λ_w τ(w)` over the words of `Φ` with `k`
letters `d`, which is nonzero because the `τ(w)` are distinct basis words and `(−2)^k ≠ 0`.

*Needs:* Mathlib `FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`; Tau Ceti
`TauCeti.basisFreeMonoid_apply`.

**Checks.**

- Weight `2`: `σ(cc) = aa + ab + ba + bb` and `σ(d) = ab + ba` are linearly independent.
- The naive leading-word argument with `c ↦ a`, `d ↦ ab` does not work: `ab` occurs in both
  `σ(d)` and `σ(cc)`.

### 3.3 Complementation symmetry of the flag h-vector

If `P` is Eulerian of rank `n` and `S ⊆ [n − 1]`, then `β([n − 1] \ S) = β(S)`.

*Route.* ([EC1, Cor. 3.16.6], via the argument after the proof of Thm. 3.17.1.) Let `ω` be the
algebra automorphism exchanging `a` and `b`. It fixes `a + b` and `ab + ba`, so `ω ∘ σ = σ`, and
by 3.1 `ω(Ψ_P) = Ψ_P`. Since `ω(u_S) = u_([n−1] \ S)`,
`∑_S β(S) u_([n−1] \ S) = ∑_S β(S) u_S`. The words `u_S`, `S ⊆ [n − 1]`, are distinct elements of
the free-monoid basis, so the coefficients agree.

*Needs:* 3.1; Mathlib `FreeAlgebra.basisFreeMonoid`; Tau Ceti `TauCeti.basisFreeMonoid_apply`.

**Checks.**

- `Q_m`: `β({1}) = β({2}) = m − 1` and `β(∅) = β({1,2}) = 1`.
- `B_3`: `β({1}) = β({2}) = 2`, the numbers of permutations of `[3]` with descent set `{1}` and
  `{2}`.
- Hypothesis: the three-element chain has `β(∅) = 1` and `β({1}) = 0`.

### 3.4 The dimension of the span of flag h-vectors

For `n ≥ 1`, regard the flag h-vector of an Eulerian poset of rank `n` as the function on finite
sets of naturals equal to `β(S)` for `S ⊆ [n − 1]` and `0` otherwise. The linear span over `ℚ` of
these functions, over all Eulerian posets of rank `n`, has dimension `F_n`.

*Route.* (After [EC1, Thm. 3.17.2], with the joins and the linear algebra written out.) The map
sending the function to `∑_{S ⊆ [n−1]} β(S) u_S` is linear and injective (the `u_S` are distinct
basis words), so it suffices to compute the dimension of the span `V` of the `Ψ_P`.

*Upper bound.* `Ψ_P` is homogeneous of degree `n − 1` in `a, b`, and `σ` maps the cd-words of
weight `w` to homogeneous polynomials of degree `w`. Taking the weight-`(n − 1)` part of the `Φ`
of 3.1 shows `Ψ_P ∈ σ(C_(n−1))`, where `C_w` is the span of the cd-words of weight `w`. These
words are counted by `F_n` (the words of weight `w ≥ 2` start with `c` followed by a word of
weight `w − 1`, or with `d` followed by one of weight `w − 2`). So `dim V ≤ F_n`.

*Joins.* For bounded graded `P, Q` of ranks `p, q ≥ 1`, the join `P ∗ Q` is `P \ {1̂}` followed by
`Q \ {0̂}`, every element of the first part below every element of the second, graded by `ρ_P` on
the first part and `p − 1 + ρ_Q` on the second; its rank is `p + q − 1`. A chain of `P ∗ Q` with
grade set `S ⊆ [p + q − 2]` is a chain of `P` with grade set `S ∩ [p − 1]` followed by a chain of
`Q` with grade set `{i − p + 1 : i ∈ S, i ≥ p}`, and every such pair forms a chain. Hence the
flag f-vector is multiplicative and `Ψ_(P∗Q)(a + b, b) = Ψ_P(a + b, b) Ψ_Q(a + b, b)`; applying the
automorphism `a ↦ a − b` gives `Ψ_(P∗Q) = Ψ_P Ψ_Q`. *The join of Eulerian posets is Eulerian.*
By 1.1 (`m = 1`) and the count of chains by grade sets, for a bounded graded `R` of rank `N ≥ 1`
(so that `0̂ ≠ 1̂` are the distinct ends of every chain in Hall's sum), `μ_R(0̂, 1̂) = ∑_T (−1)^(#T + 1) α_R(T) = (−1)^N β_R([N − 1])`, the coefficient of `b^(N−1)` in
`Ψ_R` times `(−1)^N`. An interval `[x, z]` of `P ∗ Q` lies in `P`, lies in `Q`, or is the join
`[x, 1̂] ∗ [0̂, z]` of an interval of `P` and one of `Q`, both Eulerian, of ranks `p' ≥ 1` and
`q' ≥ 1`. In the last case the coefficient of `b^(p'+q'−2)` in the product of the two ab-indices
is the product of the coefficients of `b^(p'−1)` and `b^(q'−1)`, so
`μ(x, z) = (−1)^(p'+q'−1) (−1)^(p') μ(x, 1̂) (−1)^(q') μ(0̂, z) = (−1)^(p'+q'−1)`.

*Lower bound.* The boolean algebra `B_2` has `Φ = c` and the polygon `Q_m` (`m ≥ 2`, Eulerian:
its intervals of length two have two middle elements, and `μ(0̂, 1̂) = −(1 − m + m) = −1`) has
`Φ = c² + (m − 2)d` (Checks of 3.1). For a cd-word `w = e_1 ⋯ e_r` of weight `n − 1` with `k`
letters `d`, let `P_w(m)` be the join of the two-element chain with the posets `B_2` for
`e_i = c` and `Q_m` for `e_i = d`; it is Eulerian of rank `n` and, by 3.2 and the product formula,
`Φ_(P_w(m)) = h_1 ⋯ h_r` with `h_i = c` or `c² + (m − 2)d`. Expanding in `s = m − 2`,
`Φ_(P_w(m)) = ∑_{j ≤ k} s^j X_j` with `X_k = w`. The values `s = 0, 1, …, k` give a Vandermonde
system, so `w` lies in the span of the `Φ_(P_w(m))`. Hence the span of all `Φ_P` contains `C_(n−1)`,
and `V ⊇ σ(C_(n−1))`, which has dimension `F_n` because `σ` is injective (3.2). For `n = 1` the
only word is `1` and `P_1` is the two-element chain.

*Needs:* 1.1, 3.1, 3.2; Mathlib `Nat.fib`, `Submodule.span`, `Module.finrank`,
`Matrix.det_vandermonde`.

**Checks.**

- `n = 3`: the flag h-vectors of `Q_2` and `Q_3` are `(1, 1, 1, 1)` and `(1, 2, 2, 1)` on
  `∅, {1}, {2}, {1,2}`; they span a space of dimension `2 = F_3`, the space of functions with
  `β(∅) = β({1,2})` and `β({1}) = β({2})`.
- `n = 1, …, 5`: the posets `P_w(m)`, `m = 2, …, n + 1`, give spans of dimension `1, 1, 2, 3, 5`.

### 3.5 The affine span of flag h-vectors

For `n ≥ 1`, with the flag h-vectors extended by zero as in 3.4, the affine span over `ℚ` of the
flag h-vectors of the Eulerian posets of rank `n` has dimension `F_n − 1` (the `Module.finrank`
of its `AffineSubspace.direction`) ([EC1, Thm. 3.17.2]).

*Route.* Every flag h-vector has `β(∅) = 1`, so the set lies in an affine hyperplane not through
`0`; for such a set the linear span is the span of the affine span and has one more dimension.
Apply 3.4.

*Needs:* 3.4; Mathlib `affineSpan`, `AffineSubspace.direction`, `Module.finrank`.

**Checks.**

- `n = 2`: an Eulerian poset of rank `2` has exactly two atoms, so the only flag h-vector is
  `(1, 1)` on `∅, {1}`: dimension `0 = F_2 − 1`.
- `n = 3`: the vectors `(1, m − 1, m − 1, 1)` lie on a line, dimension `1 = F_3 − 1`; the linear
  span has dimension `2`, so the affine statement is not the linear one.

### Examples

- The join `B_2 ∗ Q_3` is Eulerian of rank `4`, with `Φ = c (c² + d) = c³ + cd`.

### Dependencies

Layer 1 (1.2 for all sections, 1.1 for 3.4); Mathlib `FreeAlgebra`, `IncidenceAlgebra`; Tau Ceti
`TauCeti.basisFreeMonoid_apply`.

## Scope and ownership

- Mathlib owns the incidence algebra, `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mu`, Möbius
  inversion and `IncidenceAlgebra.eulerChar`. Mathlib's `LTSeries` are strictly increasing
  sequences with a length, but neither Mathlib nor Tau Ceti counts the chains of a given length
  between two elements, and neither has zeta polynomials, Eulerian posets, flag vectors or the
  cd-index. The count here is over chain sets (`Finset`s), the same carrier as the flag
  f-vector, so that both counts are cardinalities of finite sets of subsets of `P`. Tau Ceti
  supplies the word form of the free-monoid basis of a free algebra.
- *Peck orders and Gaussian unimodality* works on finite orders graded by Mathlib's
  `GradeOrder ℕ` (here the stronger `GradeMinOrder ℕ`) but treats rank numbers, Sperner properties
  and sl₂ structures; it has no flag vectors, rank selection or Möbius functions. *Symmetric
  functions* (Layer 5) owns quasisymmetric functions and P-partitions, and
  LabelledPosetsAndRankSelection (Layer 2) the order polynomials of P-partitions; the quasisymmetric
  generating function of a graded poset and the cd-index of Eulerian posets through quasisymmetric
  functions are not treated here. *Tutte polynomial and arrangements* uses Mathlib's Möbius function
  of intersection posets.
- Not treated here: the face lattices of
  polytopes and the Euler relation (no face-lattice carrier is built); Gorenstein* posets and
  Alexander duality; nonnegativity of the cd-index of polytopes and Gorenstein* posets (Stanley,
  Karu); R-labelings and rank-selected Möbius invariants
  of distributive lattices ([EC1, §3.13–3.14]); the toric g-vector inequalities. Stanley's zeta
  polynomial of an unbounded poset belongs to IncidenceAlgebrasAndBinomialPosets §2.2, and
  rank-selected subposets to LabelledPosetsAndRankSelection §3.1.
- *Prior formalization.* The repository `facebookresearch/atlas-lean` (commit `f99a5a5dc`; its
  licence file restricts use for machine-learning development) proves Philip Hall's theorem,
  the case `m = 1` of the third identity of 1.1, in
  `MathlibExt/Order/IncidenceAlgebra/PhilipHall.lean` (`mu_eq_sum_chainCount`, general locally
  finite posets, chains encoded as strictly increasing maps), together with the chain-count
  recursion. It has no zeta polynomial, Eulerian posets or cd-index. The same repository records
  the Dehn–Sommerville equations for geometric simplicial spheres in `ℝ^d`, taken from
  `leanprover/lean-eval`, as an unproved wanted statement (`dehn_sommerville` in
  `WantedExt/Combinatorics/DehnSommervilleWanted.lean`); 2.2 is the poset form, for Eulerian
  posets whose proper lower intervals are boolean. A Rocq/MathComp project (llm4rocq, `mathcomp-eulerian`) treats Stanley's
  [EC1, §1.4 and §1.6]: descents of permutations and the cd-index of the symmetric group through
  min-max trees, which is the boolean algebra case seen through permutations, not the
  Eulerian-poset theory here.

## Exact supplier contracts

### From Mathlib

- `IncidenceAlgebra`, `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mu`
  (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`; `[Preorder α]`,
  `[LocallyFiniteOrder α]`, `[DecidableEq α]`; the ring structure for a semiring of coefficients,
  not necessarily commutative): 1.1, 3.1.
- `IncidenceAlgebra.mu_mul_zeta`, `IncidenceAlgebra.zeta_mul_mu` (same file; `[PartialOrder α]`,
  `[LocallyFiniteOrder α]`, `[DecidableEq α]`, `[DecidableLE α]`): `μ ζ = 1` and `ζ μ = 1`; 1.1,
  3.1. `IncidenceAlgebra.mul_apply`: the product formula; 1.1, 2.1.
- `IncidenceAlgebra.moebius_inversion_bot` (same file; `[PartialOrder α]`, `[OrderBot α]`,
  `[LocallyFiniteOrder α]`, `[DecidableEq α]`, coefficients in a ring): 2.4.
- `Ring.choose`, `Ring.choose_natCast`, `Ring.descPochhammer_eq_factorial_smul_choose`,
  `Ring.add_choose_eq` (Chu–Vandermonde), `Ring.choose_zero_pos` (`Mathlib/RingTheory/Binomial.lean`;
  binomial rings, `ℚ[X]` is one through its `ℚ`-algebra structure): 1.1.
- `Commute.add_pow` (`Mathlib/Data/Nat/Choose/Sum.lean`): 1.1.
- `Polynomial.eq_of_infinite_eval_eq` (`Mathlib/Algebra/Polynomial/Roots.lean`): 2.1, 2.2.
- `GradeMinOrder`, `grade`, `IsChain`, `Finset.image`, `Nat.card`: 1.2.
- `FreeAlgebra`, `FreeAlgebra.ι`, `FreeAlgebra.lift`, `FreeAlgebra.instNoZeroDivisors`,
  `FreeAlgebra.basisFreeMonoid` (`Mathlib/Algebra/FreeAlgebra.lean`,
  `Mathlib/LinearAlgebra/FreeAlgebra.lean`): Layer 3.
- `Nat.fib`, `Submodule.span`, `Module.finrank`, `Matrix.det_vandermonde`: 3.4.
- `affineSpan`, `AffineSubspace.direction`
  (`Mathlib/LinearAlgebra/AffineSpace/AffineSubspace/Defs.lean`), `Module.finrank`: 3.5.

### From Tau Ceti

- `TauCeti.basisFreeMonoid_apply` (`TauCeti/LinearAlgebra/FreeAlgebra.lean`; `[CommSemiring R]`):
  the free-monoid basis vector of a word is the ordered product of its letters; 3.2, 3.3.

## References

- [EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge
  University Press, 2012. The text read is the author's version of 15 July 2011,
  https://math.mit.edu/~rstan/ec/ec1.pdf, and all locators, including the proof of Thm. 3.16.9
  discussed in 2.4, refer to that version: Prop. 3.8.5 (Hall), §3.12 (zeta polynomials), §3.13
  (rank selection), §3.16 (Eulerian posets), §3.17 (the cd-index), and the Notes to Chapter 3.
- M. M. Bayer and L. J. Billera, *Generalized Dehn–Sommerville relations for polytopes, spheres
  and Eulerian partially ordered sets*, Invent. Math. 79 (1985), 143–157 (cited from [EC1]).
- M. M. Bayer and A. Klapper, *A new index for polytopes*, Discrete Comput. Geom. 6 (1991),
  33–47 (cited from [EC1]).
- R. P. Stanley, *Flag f-vectors and the cd-index*, Math. Z. 216 (1994), 483–499 (cited from
  [EC1]; the proof of 3.1 is from this paper as reproduced in [EC1]).
