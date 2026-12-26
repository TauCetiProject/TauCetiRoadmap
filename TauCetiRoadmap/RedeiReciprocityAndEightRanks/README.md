# Roadmap: Rédei reciprocity and eight ranks of quadratic class groups

**Summary.** For non-trivial square classes `a, b` in `ℚˣ/ℚˣ²`, represented by squarefree
integers, whose conic `x² − ay² − bz² = 0` has a nonzero rational point, adjoining a square root of
`β = x + y√a` to `E = ℚ(√a, √b)` gives a field `F` that is cyclic of degree four over
`K = ℚ(√ab)`. Twisting the point by a rational number moves the ramification of `F` over `K`; the
twists that are *minimally ramified* (unramified at the odd primes not dividing both
discriminants, and with a prescribed behaviour at `2`) always exist. For a third square class `c`
with all three conics soluble and `gcd(Δ(a), Δ(b), Δ(c)) = 1`, the
*Rédei symbol* `[a, b, c] ∈ 𝔽₂` counts, modulo `2`, the primes `p ∣ c` whose primes in `K` do not
split in `F`, plus the infinite place when `c < 0` and `F` is not totally real. The headlines:

- the symbol does not depend on the minimally ramified field, is linear in each argument, and
  satisfies *Rédei reciprocity* `[a, b, c] = [b, a, c] = [a, c, b]`; the proof is a place-by-place
  comparison with quadratic Hilbert symbols in `ℚ(√a)` followed by Hilbert's product formula;
- `[a, a, c]` is the rational biquadratic symbol `(c/a)₄`, and for a decomposition `D = d₁d₂` of the
  second kind of a positive fundamental discriminant without prime factors `3 mod 4`, the unramified
  cyclic quartic field is totally real exactly when `(d₁/d₂)₄ + (d₂/d₁)₄ = 0` (the negative Pell
  criterion);
- for a quadratic field of fundamental discriminant `D`, the eight-rank of its narrow class group is
  the four-rank minus the rank of the matrix of Rédei symbols `[d, D/d, m]`, with `d` running over
  the decompositions of the second kind and `m` over the norms of ambiguous ideals whose class is a
  square.

Everything rests on the pinned class field theory of Tau Ceti: Hilbert symbols and their product
formula, the Hasse principle for conics, the narrow Hilbert class field with its Artin isomorphism,
genus theory, and Kronecker–Weber. The prime-power ranks are those of ArithmeticStatisticsPartIV;
the four-rank formula and the governing fields of ArithmeticStatisticsPartV are neighbours.

## Conventions

- `a, b, c` are squarefree integers different from `1`; they stand for non-trivial classes of
  `ℚˣ/ℚˣ²`. For squarefree `d`, `Δ(d)` is `TauCeti.Multiquadratic.fundamentalDiscriminant d` (`d` if
  `d ≡ 1 mod 4`, else `4d`), the discriminant of `ℚ(√d)`. For a fundamental discriminant `D`,
  `rad(D)` is its squarefree part `Rat.squarefreePart D` (Tau Ceti), the squarefree `d` with
  `Δ(d) = D` (`D` if `D ≡ 1 mod 4`, else `D/4`).
- The squarefree representative of the class of `ab` is `Rat.squarefreePart (ab)`; it is `1` when
  `a = b`. Residues `d % n` are the non-negative ones (`−1 % 4 = 3`).
- The conic of `(a, b)` is soluble when some `(x, y, z) ∈ ℚ³ \ {0}` has `x² − ay² − bz² = 0`. For
  `a, b ≠ 0` this says that `ax² + by² = 1` has a rational point, which is Tau Ceti's
  `TauCeti.conicSymbol ℚ a b = 1`, the form used in `Suggested.lean`. By the Hasse principle it is
  the condition `(a, b)_p = 1` at every place `p ≤ ∞` (Tau Ceti
  `QuadraticForm.not_anisotropic_iff_isLocallyIsotropic` and
  `TauCeti.hilbertSymbol_eq_one_iff_not_anisotropic_weightedSumSquares`). It is symmetric in `a, b`.
- `IsRedeiAdmissible a b c`: `a, b, c` squarefree and different from `1`, the three conics
  `(a, b)`, `(a, c)`, `(b, c)` are soluble, and
  `gcd(gcd(Δ(a), Δ(b)), Δ(c)) = 1`.
- Number fields are types `F` with `[Field F] [NumberField F]`. "`K ⊂ F` is unramified over `p`" for
  `K = ℚ(√d)` means that a prime of `F` above `p` has ramification index over `ℚ` equal to that of
  `p` in `K` (`2` if `p ∣ Δ(d)`, else `1`): `IsUnramifiedOverQuadAt d F p`. It reads Mathlib's
  `Ideal.ramificationIdxIn`, the value at one chosen prime above `p`; every field to which it is
  applied below is Galois over `ℚ` (§1.2), so all primes above `p` have this index.
- Values of symbols are in `ZMod 2 = 𝔽₂`; `0` means "splits" or "trivial". The multiplicative
  `{±1}` of a Hilbert symbol and the additive `𝔽₂` are matched by `1 ↔ 0`.
- `𝒟` is the set of positive fundamental discriminants without prime factors `≡ 3 mod 4`.
- Junk values: `redeiValue F c` is defined for every number field `F` and every integer `c`; it is
  the Rédei symbol only for admissible `(a, b, c)` and minimally ramified `F` (§3.1).
  `quarticSymbol c a` is the biquadratic symbol only for the `a, c` of §5.1. `twoPowRank G k` is
  meant for finite `G` and `k ≥ 1` (for `k = 0` it reads the `2`-torsion).

## Layer 1: Conic fields

### 1.1 Conic fields (definition)

`IsConicFieldOf a b x y z F`: `(x, y, z) ≠ 0`, `x² − ay² − bz² = 0`, and `F` is generated over `ℚ`
by elements `sa, sb, r` with `sa² = a`, `sb² = b`, `r² = x + y·sa`. So `F = ℚ(√a, √b, √β)` with
`β = x + y√a`. Scaling the point by `t ∈ ℚˣ` gives the twist `F_t = E(√(tβ))`. (Proved here:
definition.)

*Needs:* Mathlib `IntermediateField.adjoin`.

**Checks.**

- `a = −1`, `b = 2`, `(x, y, z) = (1, 1, 1)`: `1 + 1 − 2 = 0` and `F = ℚ(i, √2, √(1 + i))`, the
  field `ℚ(ζ₈, √(1 + i))` of ArithmeticStatisticsPartV §3.30.
- `a = b = 2`, `(2, 1, 1)`: `4 − 2 − 2 = 0` and `F = ℚ(√2, √(2 + √2))`, the real cyclic quartic
  subfield of `ℚ(ζ₁₆)`.

### 1.2 Galois structure of conic fields

Let `a, b` be squarefree, different from `1`, and `F` a conic field of `(a, b)` at `(x, y, z)`. Then
`F` is Galois over `ℚ` of degree `8` if `a ≠ b` and `4` if `a = b`; for any square roots `sa, sb` of
`a, b` in `F`, `F` is cyclic of degree `4` over `K = ℚ(sa·sb)`; and `F` is also a conic field of
`(b, a)` at `(2x, 2z, 2y)`. (Lemma 5.1 and Corollaries 5.2–5.3 of [St]; proved here.)

- For `a ≠ b` the group over `ℚ` is dihedral of order `8`; for `a = b`, `K = ℚ` and `F/ℚ` is cyclic.

*Needs:* §1.1; Mathlib `IsGalois`, `IsCyclic`.

Route. `z ≠ 0`, since `z = 0` gives `x² = ay²` with `a` a non-square, so `x = y = 0`. With
`β' = x − y√a`, `ββ' = bz²` is a non-square. `β` is not a square in `E`: if `β = s²`, conjugating
over `ℚ(√a)` gives `s̄ = ±s`; `s̄ = s` makes `ββ'` a square, `s̄ = −s` gives `s = t√b` and
`ββ' = b²N(t)²`. So `[F : E] = 2`. The element `r' = z·sb/r` has `r'² = β'`, so `F` contains all
conjugates `±r, ±r'` and is the splitting field of `(X² − a)(X² − b)(X⁴ − 2xX² + bz²)`. A
`σ ∈ Gal(F/K)` with `σ(√a) = −√a` has `σ(√b) = −√b` and `σ(r) = ±r'`, so `σ²(r) = −r`: `σ` has order
`4`. Finally `(r + r')² = 2(x + z√b)` and `(2x)² − b(2z)² − a(2y)² = 0`; `2(x + z√b)` is not a
square in `E` by the same argument (`y ≠ 0`), so `ℚ(√a, √b, r + r') = F`.

### Dependencies

§1.2 uses §1.1.

## Layer 2: Minimal ramification

### 2.1 Minimally ramified fields (definition)

`IsMinRamifiedOf a b x y z F`: `F` is a conic field of `(a, b)` at `(x, y, z)`, and, with
`K = ℚ(√ab)` (radicand `Rat.squarefreePart (ab)`):

1. `K ⊂ F` is unramified over every odd prime `p` that does not divide both `a` and `b`;
2. `K ⊂ F` is unramified over `2` when `a ≡ b ≡ 1 mod 4`, or `a ≡ 1 mod 8`, or `b ≡ 1 mod 8`;
3. when `a ≡ 3 mod 4` and `b ≡ 5 mod 8`, `F` is *2-minimal*: `F = E(r)` for some `r ∈ F` with
   `r² = (2u + 1) + 2v√a`, `u, v ∈ ℤ` (`IsTwoMinimalAt a b F`), and symmetrically when
   `b ≡ 3 mod 4` and `a ≡ 5 mod 8`.

`IsMinRamified a b F` says this holds at some point. (Definition 7.6 of [St]; Definition 7.5 there
asks that `ℚ₂(√a) ⊂ F ⊗ ℚ₂` have conductor `2`, and the text after it records the form used here,
`F = E(√β₀)` with `β₀ ∈ 1 + 2ℤ[√a]`. The two agree: in `L = ℚ₂(√a)`, `a ≡ 3 mod 4`, the square
classes of conductor dividing `2` are those of `1 + 2O_L`. Proved here: definition.) When both
discriminants are even there is no condition at `2`. For `a = b` this says `ℚ ⊂ F` is unramified
outside the primes dividing `a`, and outside `2a` when `a` is even.

*Needs:* §1.1; Mathlib `Ideal.ramificationIdxIn`; Tau Ceti
`TauCeti.Multiquadratic.fundamentalDiscriminant`, `Rat.squarefreePart`.

**Checks.**

- `a = −1`, `b = 5`, `(1, 2, 1)` (`1 + 4 − 5 = 0`): `β = 1 + 2i ∈ 1 + 2ℤ[i]`, so
  `F = ℚ(i, √5, √(1 + 2i))` meets condition 3 with `u = 0`, `v = 1`; condition 2 does not apply
  (`−1 ≡ 7`, `5 ≡ 5 mod 8`).
- The twist by `−1` gives `−β = −1 − 2i`, again in `1 + 2ℤ[i]` (`u = −1`, `v = −1`): 2-minimality
  is a condition on the field up to sign.

### 2.2 Odd twists

Let `a, b` be squarefree and different from `1`, `p` an odd prime not dividing `b`, `F` the conic
field of `(a, b)` at `(x, y, z)` and `F'` the one at `(p*x, p*y, p*z)`, where `p* = ±p ≡ 1 mod 4`
(Tau Ceti `TauCeti.Multiquadratic.oddPrimeDiscriminant p`). If `p ∣ a`, then `K ⊂ F` is unramified
over `p`. If `p ∤ a`, exactly one of `K ⊂ F`, `K ⊂ F'` is unramified over `p`. (Proposition 7.2 of
[St], stated there for `a ≠ b`; the route also covers `a = b`, where `K = ℚ` and `E = ℚ(√a)`.)

*Needs:* §1.2, §2.1; Tau Ceti `TauCeti.Multiquadratic.oddPrimeDiscriminant`.

Route. `E = K(√b) = ℚ(√a)(√b)` is unramified over `p` both over `K` and over `ℚ(√a)`, so `K ⊂ F` is
unramified over `p` exactly when `ℚ(√a) ⊂ F = ℚ(√a)(√β, √β')` is, i.e. (`p` odd) when `β` and `β'`
have even valuation at every prime `𝔭 ∣ p`. These valuations add to
`e(𝔭/p)·ord_p(bz²) = 2e·ord_p(z)`. If `p ∣ a`, `𝔭` is ramified and stable under conjugation, so
`ord_𝔭 β = ord_𝔭 β'` is even. If `p ∤ a`, `ord_𝔭 β ≡ ord_𝔭 β' mod 2`, and multiplying by `p*`
changes both parities.

### 2.3 Dyadic twists

Let `a, b` be squarefree and different from `1`, with `b ≡ 1 mod 4`, and let `F_t` be the conic
field of `(a, b)` at `(tx, ty, tz)` for `t ≠ 0`. Then:

1. if `a ≡ 1 mod 4`, exactly one `t ∈ {1, −1, 2, −2}` makes `K ⊂ F_t` unramified over `2`;
2. if `a ≢ 1 mod 4` and `b ≡ 1 mod 8`, exactly two `t ∈ {1, −1, 2, −2}` do;
3. if `a ≢ 1 mod 4` and `b ≡ 5 mod 8`, then `a ≡ 3 mod 4` and no `t` does.

(Proposition 7.3 of [St], stated there for `a ≠ b`; for `a = b` only case 1 occurs, and the route
covers it with `K = ℚ` and `E = ℚ(√a)`.)

*Needs:* §1.2, §2.1.

Route ([St] pp. 16–17). Since `Δ(b)` is odd, `K ⊂ F_t` is unramified over `2` exactly when
`ℚ(√a)(√(tβ), √(tβ'))` is. Up to the twist by `2`, `β` is a `2`-unit of `O = O_ℚ(√a)`, and a
`2`-unit has an unramified square root exactly when it is a square modulo `4`. For `a ≡ 1 mod 4`,
`(O/4O)ˣ` has order `4` or `12`, its squares have index `4`, and with `−1` they form the kernel of
the norm to `(ℤ/4)ˣ`; as `ββ' ≡ 1 mod 4` exactly one sign and one power of `2` work. For
`a ≢ 1 mod 4`, `(O/4O)ˣ` has order `8`, and the source compares the class of `β` with the squares
and the twists by `−1` and `2` directly. If `a` is even, `b ≡ 5 mod 8` is impossible
(`(a, b)₂ = −1`), and for `b ≡ 1 mod 8` two twists work; if `a ≡ 3 mod 4`, two twists work for
`b ≡ 1 mod 8` and none for `b ≡ 5 mod 8`, where `ℚ₂(√a) ⊂ F_t ⊗ ℚ₂` is ramified for every `t`.

**Checks.**

- `a = 41`, `b = 5`, `(13, 2, 1)`: `169 − 164 − 5 = 0`. Here `41 ≡ 1 mod 8`, so `2` splits in
  `ℚ(√41)`, and `t ∈ {1, −1, 2, −2}` works exactly when `t(13 + 2ρ)` is a `2`-adic unit `≡ 1 mod 4`
  for both `2`-adic square roots `ρ` of `41`. These roots are `≡ 1` and `≡ 3 mod 4`, so
  `13 + 2ρ ≡ 7` and `≡ 3 mod 8`; the only such `t` is `−1`, with `−7 ≡ 1` and `−3 ≡ 5 mod 8`.

### 2.4 Existence of minimally ramified fields

For squarefree `a, b` different from `1` whose conic is soluble, some number field `F` is
minimally ramified for `(a, b)`. (Lemma 7.7 of [St], first half.)

*Needs:* §1.2, §2.1, §2.2, §2.3; Tau Ceti `TauCeti.conicSymbol`.

Route. Take a primitive integral point. Only finitely many odd primes ramify in `K ⊂ F`; for each
`p ∤ gcd(Δ(a), Δ(b))` that does, `p` divides neither `Δ(a)` nor `Δ(b)` (§2.2, applied to `(a, b)`
and, through the symmetry of §1.2, to `(b, a)`), and the twist by `p*` removes it; `ℚ(√p*)` ramifies
only at `p`, so this changes nothing elsewhere. Twists by `−1` and `2` change nothing at odd primes.
At `2`: if both discriminants are even there is no condition; otherwise, by symmetry, `b ≡ 1 mod 4`,
and §2.3 (1) or (2) gives an unramified twist, except when `a ≡ 3 mod 4`, `b ≡ 5 mod 8`. There `β`
is a `2`-unit of `ℤ[√a]` (if the prime over `2` divided `β` it would divide `β'`, so `z`, then `x`
and `y`, would be even), and `(ℤ[√a]/2)ˣ = {1, √a}`. If `β ≡ 1 mod 2`, `r = √β`. Otherwise twist by
`2`: with `τ̄ = (1 + a)/2 − √a`, `ττ̄ = ((1 − a)/2)²` and `2 = (1 + √a)²/τ`, so `2β` and `βτ̄`
differ by a square of `ℚ(√a)`, and `βτ̄ ≡ √a·√a ≡ 1 mod 2`; take `r = √(βτ̄)` in the twist.

### Dependencies

§2.1 uses Layer 1's §1.1; §§2.2–2.3 use §1.2 and §2.1; §2.4 uses §§1.2, 2.1–2.3.

## Layer 3: The Rédei symbol and reciprocity

### 3.1 The Rédei value (definition)

For a number field `F` and a prime `p`, `splitDefect F p` is `0` when the primes of `F` above `p`
have residue degree `1` over `ℚ` (Mathlib `Ideal.inertiaDegIn`) and `1` otherwise. `archDefect F c`
is `1` when `c < 0` and `F` is not totally real, else `0`. The Rédei value is

`redeiValue F c = Σ_{p ∣ c} splitDefect F p + archDefect F c ∈ 𝔽₂`.

For admissible `(a, b, c)` and `F` minimally ramified for `(a, b)`, this is the Rédei symbol of
Definition 7.8 of [St], the Artin symbol `Art_c(F/K) ∈ Gal(F/E) ≅ 𝔽₂` of an ideal of norm `|c|`,
times the Frobenius at infinity when `c < 0`. (Proved here: for `p ∣ c`, `p` is split or ramified in
`ℚ(√a)` and in `ℚ(√b)` and ramified in at most one, so the primes `p_K` of `K` above `p` have
residue degree `1` and split in `E`; by the gcd condition `p_K` is in case 1 or 2 of §2.1 (for
`p = 2`, the odd discriminant is `1 mod 8` because `(b, c)₂ = 1`), so it is unramified in `F`. Its
Frobenius lies in `Gal(F/E)`, and the residue degree of a prime of `F` over `p` is its order. When
`c < 0`, `a, b > 0` and `E` is totally real. As `F/ℚ` is Galois, all primes above `p` and all
infinite places behave alike.)

- `redeiValue F` is linear in `c` for every `F` and squarefree `c, c'`: the primes dividing
  `Rat.squarefreePart (cc')` are those dividing exactly one of `c, c'`, and its sign is the product
  of the signs.
- `redeiValue F 1 = 0` for every `F`.

`IsRedeiAdmissible` of the Conventions is declared with this section.

*Needs:* §1.2, §2.1; Mathlib `Ideal.inertiaDegIn`, `Ideal.inertiaDeg_tower`;
Tau Ceti `NumberField.artinSymbol_eq_one_iff_inertiaDeg_eq_one`, `TauCeti.conicSymbol`.

**Checks.**

- `(a, b, c) = (−5, 41, 5)`: the point `(12, 2, 2)` (`144 + 20 − 164 = 0`) gives
  `β = 12 + 2√−5`. At the prime of `ℚ(√−5)` above `5`, with residue field `𝔽₅`, the twists
  `tβ ≡ 2t` are non-squares for `t = ±1` and squares for `t = ±2`, so `splitDefect` at `5` separates
  the two pairs of twists, and only minimal ramification decides the symbol. As `41 ≡ 1 mod 8`,
  condition 2 of §2.1 asks for `K ⊂ F_t` to be unramified over `2`. For `t = ±2`,
  `tβ = ±4(6 + √−5)`, and `±(6 + √−5)` is a unit at `2` that is not `≡ ±1 mod 4ℤ[√−5]`, while
  `±1` are the only squares of units modulo `4`, so `F_t` is ramified over `K` at `2`. The twists
  `t = ±1` are minimally ramified, and `[−5, 41, 5] = 1`.
- `c = −1`: no prime divides `c`, and `redeiValue F (−1) = archDefect F (−1)` is `0` exactly when
  `F` is totally real.

### 3.2 The local comparison

Let `(a, b, c)` be admissible, `L` a quadratic number field with `α² = a`, `β = x + yα` and
`γ = x' + y'α` in `Lˣ`, `F` minimally ramified for `(a, b)` at `(x, y, z)` and `F'` minimally
ramified for `(a, c)` at `(x', y', z')`. Then for every prime `p`, the product of the Hilbert
symbols `(β, γ)_v` over the finite places `v ∣ p` of `L` is `1` exactly when
`[p ∣ c]·splitDefect F p + [p ∣ b]·splitDefect F' p = 0`, and the product over the real places of
`L` is `1` exactly when `archDefect F c + archDefect F' b = 0`. (Lemma 8.1 of [St].)

*Needs:* §1.2, §2.1, §3.1; Tau Ceti `TauCeti.hilbertSymbol`,
`TauCeti.hilbertSymbol_eq_one_iff_exists_norm_eq`.

Route ([St] pp. 21–22). At a prime `𝔭 ∣ p` of `L` that is unramified in `L(√β)`, the `p`-part of
`[a, b, c]` is the Hilbert symbol `(β, π)_𝔭` with `π` a uniformizer: both are trivial exactly when
`𝔭` splits in `L(√β)`, since a norm from an unramified quadratic extension has even valuation. Both
sides are symmetric in `(b, β)`, `(c, γ)`, and the right side does not change if `β` is replaced by
`β'`. At `∞` at most one of `a, b, c` is negative and the cases are read off from signs. For odd
`p`, `β` is, up to squares, a uniformizer at one prime above `p` when `p ∣ b` and a unit with
unramified square root otherwise; the three cases `p ∤ bc`, `p` dividing one of `b, c`, and `p ∣ bc`
(then `p` splits in `L`) give the identity prime by prime. For `p = 2` the cases are `bc` odd, one
of `b, c` even, and both even; in the case `a ≡ 3 mod 4`, `b ≡ c ≡ 5 mod 8` the source uses the
conductor, and here the following lemma replaces it. In `ℚ₂(√a)`, `a ≡ 3 mod 4`, with uniformizer
`π`, `2 = π²ε`, and `U⁽ⁿ⁾ = 1 + πⁿO`: `U⁽⁵⁾` consists of squares (Hensel on `y² + y = πw`);
`U⁽²⁾ = U⁽³⁾·(squares)` since `(1 + π)² ∈ (1 + π²)U⁽³⁾`; and for `β ∈ U⁽³⁾` not a square,
`√β = 1 + η` with `η² + 2η = π³s`, the norms `N(1 + tη) = 1 − 2t − t²π³s` (`t` a unit, `t ∈ πO`,
`t ∈ π²O`) together with the squares generate `U⁽²⁾`. So every Hilbert symbol between elements of
`1 + 2O` is `1`; the two-minimal generators of §2.1 for `F` and `F'` lie in `1 + 2O` and differ from
`β`, `γ` by squares or by `b`, `c`, which lie in `1 + 4ℤ₂`. Hence `R₂ = 1 = L₂`.

### 3.3 Rédei reciprocity

For admissible `(a, b, c)`, `F` minimally ramified for `(a, b)` and `F'` minimally ramified for
`(a, c)`: `redeiValue F c = redeiValue F' b`, that is `[a, b, c] = [a, c, b]`. Together with the
symmetry of §1.2 (`F` is also minimally ramified for `(b, a)`), the symbol is invariant under all
permutations of its arguments. (Theorem 1.1 = Theorem 7.9 of [St].)

*Needs:* §3.2; Tau Ceti `TauCeti.hilbertSymbol_productFormula`.

Route. Sum §3.2 over all primes and the infinite place: the left sides add up to
`redeiValue F c + redeiValue F' b`, since the terms vanish at primes not dividing `bc`; the right
sides multiply to the product of all Hilbert symbols `(β, γ)_v` of `L = ℚ(√a)`, which is `1` by the
product formula (finitely many factors differ from `1`; group the finite places by the prime below).

**Checks.**

- `(41, 5, −1)` is admissible (`41 = 5² + 4²`, `5 = 1 + 2²`, `(13, 2, 1)` is a point of `(41, 5)`,
  and `gcd(41, 5, −4) = 1`). With the twist `t = −1` of §2.3, `tβ = −13 − 2√41` is negative at both
  real places of `ℚ(√41)`, so `F` is not totally real and `[41, 5, −1] = 1`. Reciprocity then gives
  `[41, −1, 5] = 1`, and §5.2 gives the same value for `D = 205`.

### 3.4 Independence of the field

For admissible `(a, b, c)` and two fields `F, F''` minimally ramified for `(a, b)`,
`redeiValue F c = redeiValue F'' c`. (Corollary 8.2 of [St].)

*Needs:* §2.4, §3.3.

Route. Take `F'` minimally ramified for `(a, c)` (§2.4); by §3.3 both values equal
`redeiValue F' b`.

### 3.5 Linearity

Let `(a, b, c)` and `(a, b', c)` be admissible with `b'' = Rat.squarefreePart (bb') ≠ 1`, and let
`F₁, F₂, F₃` be minimally ramified for `(a, b)`, `(a, b')`, `(a, b'')`. Then
`redeiValue F₃ c = redeiValue F₁ c + redeiValue F₂ c`. With the symmetry of §3.3 and the linearity
in `c` of §3.1, the symbol is trilinear. (Theorem 7.9 of [St].)

*Needs:* §2.4, §3.1, §3.3.

Route. `(a, b'', c)` is admissible: Hilbert symbols are multiplicative, and a prime dividing
`Δ(b'')` divides `Δ(b)` or `Δ(b')`. With `F'` minimally ramified for `(a, c)` (§2.4), §3.3 turns
each value into `redeiValue F' b''`, `redeiValue F' b`, `redeiValue F' b'`, and §3.1 adds the last
two.

### Dependencies

§3.1 uses §1.2 and §2.1; §3.2 uses §§1.2, 2.1, 3.1; §3.3 uses §3.2; §§3.4–3.5 use §2.4, §3.1 and
§3.3.

## Layer 4: Decompositions of the second kind and eight ranks

### 4.1 Decompositions of the second kind (definition)

For a fundamental discriminant `D`, a divisor `d₁ ∣ D` with `d₁` and `d₂ = D/d₁` fundamental
discriminants and `d₁ ∉ {1, D}` is *of the second kind* (`IsSecondKind D d₁`) when every prime
`p ∣ d₁` splits in `ℚ(√d₂)` and every prime `p ∣ d₂` splits in `ℚ(√d₁)` (`SplitsAt`: for odd `p`, a
nonzero square modulo `p`; for `p = 2`, `≡ 1 mod 8`). (Condition (4) of Lemma 4.2 of [St]; proved
here: definition.)

*Needs:* Mathlib `Int.IsFundamentalDiscr`.

**Checks.**

- `D = −820`: `d₁ = −20`, `d₂ = 41` is of the second kind (`41 ≡ 1 mod 8`, `41 ≡ 1 mod 5`, and
  `−20 ≡ 21 ≡ 12² mod 41`).
- `D = −820`, `d₁ = −4`, `d₂ = 205`: the conic of `(−1, 205)` has the point `(3, 14, 1)`, but
  `205 ≡ 5 mod 8`, so this decomposition is not of the second kind: soluble conics are weaker.

### 4.2 Second kind and unramified cyclic quartic fields

For a fundamental discriminant `D` and `d₁ ∣ D` with `d₁, D/d₁` fundamental and `d₁ ∉ {1, D}`: `d₁`
is of the second kind exactly when some conic field of `(rad(d₁), rad(D/d₁))` is unramified over
`K = ℚ(√D)` at every prime. (Lemma 4.2 and Corollary 7.4 of [St].)

*Needs:* §1.2, §2.1, §2.2, §2.3, §4.1; Tau Ceti `Rat.squarefreePart`,
`TauCeti.ClassFieldTheory.fieldRange_le_narrowHilbertClassField_iff`,
`TauCeti.ClassFieldTheory.narrowHilbertClassArtinEquiv`,
`NumberField.NarrowClassGroup.sq_eq_one_iff_exists_map_ringOfIntegersQuadraticConj_eq_self`,
`QuadraticForm.not_anisotropic_iff_isLocallyIsotropic`.

Route. If `d₁` is of the second kind, `(d₁, d₂)_p = 1` at every finite `p` (for odd `p ∣ d₁` it is
`(d₂/p)`, for `2 ∣ d₁` it is `1` as `d₂ ≡ 1 mod 8`, at `p ∤ D` both are units), so at `∞` by the
product formula, and the conic has a point (Hasse principle). With `a = rad(d₁)`, `b = rad(d₂)`,
a primitive point gives a field unramified at odd primes: for odd `p ∣ D` by §2.2 for `(a, b)`
and, through §1.2, for `(b, a)`; for odd `p ∤ D`, a prime `𝔭 ∣ p` of `ℚ(√a)` dividing `β` does not
divide `β'` (else `p` divides `2x`, `2y` and then `z`), so `ord_𝔭 β = ord_𝔭(bz²) = 2 ord_p(z)` is
even. Then §2.3 (1) or (2) gives a twist unramified at `2`, and twists by `−1` and `2` change
nothing at odd primes; case (3) would need `2 ∣ d₁` and `d₂ ≡ 5 mod 8`. Conversely an unramified
abelian `F/K` lies in the narrow Hilbert class field, so `Gal(F/K) ≅ ℤ/4` is a quotient of
`Cl⁺(K)` and gives a quartic character `ψ` with `2ψ = χ_{d₁}`. Then `χ_{d₁}` vanishes on
`Cl⁺(K)[2]`, which is generated by the classes of the ramified primes (ambiguous ideals); its value
at the prime above `p ∣ d₂` is `(d₁/p)` and at `p ∣ d₁` it is `(d₂/p)`.

### 4.3 The symbol `[d₁, d₂, −d₁d₂]`

Let `d` be squarefree, `D = Δ(d)`, `d₁` of the second kind, `d₂ = D/d₁`, and `F` minimally ramified
for `(rad(d₁), rad(d₂))`. Then `(rad(d₁), rad(d₂), −d)` is admissible and
`redeiValue F (−d) = 0`. (Proposition 7.10 of [St].)

*Needs:* §3.4, §4.2; Tau Ceti `TauCeti.ClassFieldTheory.narrowHilbertClassArtinEquiv`,
`TauCeti.ClassFieldTheory.hilbertClassField_le_narrowHilbertClassField`,
`TauCeti.ClassFieldTheory.fieldRange_le_narrowHilbertClassField_iff`,
`TauCeti.ClassFieldTheory.fieldRange_le_hilbertClassField_iff`,
`TauCeti.ClassFieldTheory.finrank_narrowHilbertClassField`,
`TauCeti.ClassFieldTheory.finrank_hilbertClassField`,
`TauCeti.ClassFieldTheory.isUnramifiedAtInfinitePlaces_hilbertClassField`,
`NumberField.NarrowClassGroup.toClassGroup_ker`,
`TauCeti.NumberFieldArithmetic.artinHomAway_restrict`.

Route. Admissibility: `(d₁, −d₁d₂)_p = (d₁, d₂)_p(d₁, −d₁)_p = 1`, the same for `d₂`, and `d₁, d₂`
are coprime. By §3.4 compute in an unramified `F` (§4.2); it lies in the narrow Hilbert class field
`H⁺`, and its Artin symbols factor through `Cl⁺(K)`. If `D < 0`, the ideal `(√D)` (or `(√D/2)`) of
norm `−d` is principal and `K` has no real place, so the symbol is trivial. If `D > 0`, `c = −d < 0`
and the symbol is `Art((√D))·Art(∞)`. The kernel of `Cl⁺(K) → Cl(K)` consists of principal classes
and is `{1, [(√D)]}` (a generator of positive norm can be made totally positive). The Hilbert class
field `H ⊂ H⁺` is real at every real place, so complex conjugation at a real place lies in
`Gal(H⁺/H)`, as does `Art([(√D)])` (its restriction to `H` is the Artin symbol of a principal
ideal). If `H⁺ = H` both are trivial. Otherwise `Gal(H⁺/H)` has order `2`, and `H⁺` is not real at
that place: an automorphism `σ` of the separable closure restricting to the conjugation of `K`
maps `H⁺` onto an abelian extension of `K`, unramified at every finite prime, of the same degree,
so `σ(H⁺) = H⁺` (maximality of `H⁺`), and `σ` exchanges the two real places of `K`; if `H⁺` were
real at one of them it would be real at both, hence contained in `H` (maximality of `H`). So the
two elements coincide, and the symbol is `Art(∞)² = 1`.

### 4.4 The eight-rank formula

Let `d` be squarefree, `d ≠ 1`, `K = ℚ(√d)`, `D = Δ(d)`, `C = Cl⁺(K)`, and `rk₄`, `rk₈` the
prime-power ranks of `C` (`twoPowRank C 2`, `twoPowRank C 3`). Let `W` be the set of positive
squarefree `m ∣ D` such that the ideal `𝔪` with `𝔪² = (m)` has a square narrow class, and for each
`e` of the second kind let `F_e` be minimally ramified for `(rad(e), rad(D/e))`.
Then `rk₈ = rk₄ − rank`, where `rank` is the dimension of the span, in the `𝔽₂`-functions on the
decompositions of the second kind, of the rows `e ↦ redeiValue F_e m`, `m ∈ W`. (Theorem 4.1 with
(23) and Definition 4.4 of [St]; the basis-free form and its proof are ours.)

*Needs:* §3.1, §3.4, §4.1, §4.2; ArithmeticStatisticsPartIV §3.10; Tau Ceti
`NumberField.NarrowClassGroup.sq_eq_one_iff_exists_map_ringOfIntegersQuadraticConj_eq_self`,
`TauCeti.Multiquadratic.isSquare_iff_forall_genusCharFunNarrowClassGroupHom_eq_one`,
`TauCeti.ClassFieldTheory.narrowHilbertClassArtinEquiv`.

Route. `rk₄ = dim(C[2] ∩ 2C)` and `rk₈ = dim(C[2] ∩ 4C)`, the kernel of `φ₈ : C[2] ∩ 2C → 2C/4C`, so
`rk₈ = rk₄ − rank φ₈` (Theorem 4.1 of [St]). The classes of the ideals `𝔪`, `m ∈ W`, are all of
`C[2] ∩ 2C`: two-torsion classes are classes of ambiguous ideals, which are rational ideals times
products of ramified primes. The map `j : 2C/4C → (functions on the second-kind decompositions)`,
`2y ↦ (e ↦ χ_e(y))`, is well defined and injective: the characters `χ_e` are the non-trivial
quadratic characters vanishing on `C[2]` (§4.2), i.e. the non-zero elements of `2·Ĉ[4]`, and
`χ_e(y) = 0` for all `e` means `ψ(2y) = 0` for every `ψ ∈ Ĉ[4]`, i.e. `2y ∈ 4C`. Finally the row of
`m` is `j(φ₈[𝔪])`. For `m = 1` both are zero (`[𝔪] = 0`, and `redeiValue F_e 1 = 0` by §3.1).
For `m ≠ 1`, first `(rad(e), rad(D/e), m)` is admissible: `m > 0`; for a
prime `q ∣ e` not dividing `m`, `(e, m)_q = (m/q)`, and this is the genus character of `q*` at
`[𝔪]`, trivial since `[𝔪]` is a square; for `q ∣ m` and `q ∣ e`, writing `e = qu`, `m = qw`,
`(e, m)_q = (−uw/q)`, and the genus character of `q*` at `[𝔪]` is `(w/q)·((D/q*)/q) = (−uw/q)`
(using `((D/e)/q) = 1`); for `q ∣ m`, `q ∤ e`, `(e, m)_q = (e/q) = 1` by the second kind; `q = 2`
follows from the product formula; the gcd condition holds as `e` and `D/e` are coprime. Then by §3.4
compute in an unramified `F'_e` (§4.2) with quartic character `ψ_e`, `2ψ_e = χ_e`: every prime above
`p ∣ m` splits in `E`, so by §3.1 the value is `ψ_e([𝔪]) = ψ_e(2y) = χ_e(y)` for `[𝔪] = 2y`.

**Checks.**

- `D = −68` (`d = −17`): the reduced forms `(1, 0, 17)`, `(2, 2, 9)`, `(3, ±2, 6)` give `Cl⁺ ≅ ℤ/4`,
  so `rk₄ = 1`, `rk₈ = 0`. The decompositions of the second kind are `−4·17` (`17 ≡ 1 mod 8`,
  `−4 ≡ 8² mod 17`) taken either way, and `W = {1, 2, 17, 34}`. The point `(1, 4, 1)` of the conic
  of `(−1, 17)` gives the minimally ramified `F = ℚ(i, √17, √(1 + 4i))` (`1 + 4i ≡ 1 mod 4`). In
  `ℚ₂(i)`, `(1 + 4i)/5 ≡ 1 + 4(i − 1)` modulo `8`, a square, and `5` is not a square, so the prime
  above `2` does not split in `F` over `E`: `[−1, 17, 2] = 1`. With `[−1, 17, 17] = 0` (§4.3) the
  rows of `2`, `17`, `34` are `(1, 1)`, `(0, 0)`, `(1, 1)`: rank `1 = rk₄ − rk₈`.
- `D = −820`: the `2`-part of `Cl⁺ = Cl` is `ℤ/2 × ℤ/4`, so `rk₄ = 1`, `rk₈ = 0`; the
  decompositions of the second kind are `−20·41` taken either way (`−4·205` and `5·(−164)` fail at
  `2`). `W = {1, 5, 41, 205}`: `𝔭₅` and `𝔭₄₁` lie in the class of the form `(5, 0, 41)` of order
  `2`, a square, while `𝔭₂` (form `(2, 2, 103)`) is not a square. The symbols
  `[−5, 41, 5] = 1` (§3.1), `[−5, 41, 205] = 0` (§4.3) and, by linearity in `c`,
  `[−5, 41, 41] = 1` give rows `(1, 1)`, `(0, 0)`, `(1, 1)` for `5`, `205`, `41`: rank
  `1 = rk₄ − rk₈`.
- Degenerate: `d = −1`, `D = −4`: there is no decomposition of the second kind (`−4 = d₁d₂` with
  fundamental factors forces `{d₁, d₂} = {1, −4}`), the function space is zero and
  `rk₈ = rk₄ = 0`.

### Dependencies

§4.1 uses no earlier section; §4.2 uses §§1.2, 2.1–2.3, 4.1; §4.3 uses §3.4 and §4.2; §4.4 uses
§§3.1, 3.4, 4.1, 4.2 and ArithmeticStatisticsPartIV §3.10.

## Layer 5: Biquadratic symbols and negative Pell

### 5.1 The symbol `[a, a, c]`

`quarticSymbol c a = Σ_{p ∣ a odd} [c^((p−1)/4) ≢ 1 mod p] + [2 ∣ a and c ≢ 1 mod 16] ∈ 𝔽₂`. For
`(a, a, c)` admissible (so `a > 0`, its odd prime factors are `1 mod 4`, `c` is a square modulo each
of them, and `c ≡ 1 mod 8` when `a` is even) this is the rational biquadratic symbol `(c/a)₄`, and
for `F` minimally ramified for `(a, a)`, `redeiValue F c = quarticSymbol c a`. (Definition 7.1 and
(38)–(39) of [St], where it is the definition; the identification with the Rédei value is ours.)

*Needs:* §1.2, §2.1, §3.1; Tau Ceti `TauCeti.ClassFieldTheory.kroneckerWeber`,
`TauCeti.NumberField.isArithFrobAt_iff_galEquivZMod_eq_unitOfCoprime`.

Route. `F/ℚ` is cyclic of degree `4` and contains `ℚ(√a)` (§1.2), so by Kronecker–Weber it lies in a
cyclotomic field and is cut out by a Dirichlet character `ψ_F` of order `4` with `2ψ_F = χ_a`; the
Frobenius of a prime `q ∤ n` acts as `q mod n`. Minimal ramification makes the components of `ψ_F`
at odd primes not dividing `a`, and at `2` for odd `a`, trivial. At odd `p ∣ a`, `2ψ_p = χ_p`, and
at `2` for even `a`, `2ψ₂ = χ₈`, so `ψ₂` factors through `(ℤ/16)ˣ` with `ψ₂(9) = 2ψ₂(5) = 1/2`. For
admissible `c` the value `ψ_p(c) ∈ {0, 1/2}` does not depend on the choice of `ψ_p` (as
`χ_p(c) = 0`) and is `1/2` exactly when `c^((p−1)/4) ≢ 1 mod p`. Each `q ∣ c` splits in `ℚ(√a)`, so
by §3.1 (with `K = ℚ`) `redeiValue F c = ψ_F(c) = quarticSymbol c a`.

**Checks.**

- `quarticSymbol 2 17 = 1` (`2⁴ = 16 ≡ −1 mod 17`) and `quarticSymbol 2 73 = 0` (`2¹⁸ ≡ 1 mod 73`;
  `73 = 3² + 64·1²`).
- `a = 2`: `quarticSymbol 17 2 = 0` and `quarticSymbol 41 2 = 1` (`41 ≡ 9 mod 16`). With
  `F = ℚ(√2, √(2 + √2))` (§1.1), the primes splitting completely are those `≡ ±1 mod 16`: `17`
  splits and `41` does not.

### 5.2 The negative Pell criterion

Let `D ∈ 𝒟`, `d₁` of the second kind, `d₂ = D/d₁`, and `F` a conic field of
`(rad(d₁), rad(d₂))` unramified over `ℚ(√D)` at every prime. Then `F` is totally
real exactly when `(d₁/d₂)₄ + (d₂/d₁)₄ = 0`, i.e. `quarticSymbol r₁ r₂ + quarticSymbol r₂ r₁ = 0`
with `rᵢ = rad(dᵢ)`.
(Theorem 10.1 of [St].)

The name refers to the equation `x² − dy² = −1`, `d = rad(D)`. It has an integer solution exactly
when `ℚ(√D)` has a unit of norm `−1`, that is when the narrow Hilbert class field of `ℚ(√D)` is
totally real. That field contains `F`, so `F` totally real is a necessary condition for a solution,
not a sufficient one: for `D = 505` the decomposition `5·101` is of the second kind, both quartic
symbols are `0` (`5²⁵ ≡ 1 mod 101`, `101 ≡ 1 mod 5`), and `x² − 505y² = −1` has no integer
solution. Solubility of the equation is not stated here.

*Needs:* §3.1, §3.3, §3.4, §4.3, §5.1.

Route. `F` is minimally ramified (case 3 of §2.1 needs a radicand `≡ 3 mod 4`, and here both
radicands are positive with prime factors `2` or `≡ 1 mod 4`),
and `F` is totally real exactly when `redeiValue F (−1) = archDefect F (−1) = 0`. Each `dᵢ ∈ 𝒟`, so
`(dᵢ, −1)_p = 1` everywhere and all symbols below are defined. By §4.3, linearity in `c` (§3.1),
reciprocity (§3.3) and §5.1:
`[d₁, d₂, −1] = [d₁, d₂, −1] + [d₁, d₂, −D] = [d₁, d₂, D] = [d₁, d₂, d₁] + [d₁, d₂, d₂]`
`= [d₁, d₁, d₂] + [d₂, d₂, d₁] = (d₂/d₁)₄ + (d₁/d₂)₄`.

**Checks.**

- `D = 205 = 5·41`: `(41/5) = 1` and `(5/41) = 1`, so `5·41` is of the second kind;
  `quarticSymbol 5 41 = 1` (`5¹⁰ ≡ −1 mod 41`) and `quarticSymbol 41 5 = 0`, so the unramified
  cyclic quartic field over `ℚ(√205)` is not totally real.

### Dependencies

§5.1 uses §§1.2, 2.1, 3.1; §5.2 uses §§3.1, 3.3, 3.4, 4.3, 5.1.

## Scope and ownership

Owned here: conic fields and their Galois structure; minimal ramification, the odd and dyadic
twists and existence; the Rédei value and its identification with the Artin symbol; the local
comparison with Hilbert symbols, Rédei reciprocity, independence of the field and linearity;
decompositions of the second kind and their unramified fields; the symbol `[d₁, d₂, −d₁d₂]`; the
eight-rank formula; the rational biquadratic symbol as `[a, a, c]`; the negative Pell criterion.

Used and not restated: the prime-power rank `rk_(2^k)` of ArithmeticStatisticsPartIV §3.10, written
out in `Suggested.lean` because that section has no Lean declaration; the Tau Ceti and Mathlib
declarations listed under the supplier contracts.

Not treated here:
- The four-rank formula of Rédei and Reichardt in conic-count form: ArithmeticStatisticsPartV §3.22.
- Governing fields: the interface and the field for `d = −4` are ArithmeticStatisticsPartV §3.30.
  The governing field of the eight-rank for general `d` (Theorem 9.1 of [St]) is not stated here.
- The second half of Lemma 7.7 of [St] (the twisting group `T_(a,b)`), Rédei's original symbol
  without infinite primes, the identification with Milnor invariants and Massey products, and higher
  Rédei symbols.
- The densities of the negative Pell equation (Fouvry–Klüners and their successors):
  ArithmeticStatisticsPartV §3.31.
- Gaussian quartic reciprocity is in Tau Ceti and in ClassicalArithmeticCompletion §1.68; the
  rational biquadratic symbol of §5.1 is a Dirichlet-character value and is not derived from it.

No consumer is recorded.

Prior formalization. No public Lean development defines the Rédei symbol, minimal ramification or
eight ranks of class groups.

## Exact supplier contracts

### From Mathlib

- `Ideal.ramificationIdxIn`, `Ideal.inertiaDegIn`
  (`Mathlib/NumberTheory/RamificationInertia/Galois.lean`): the index and degree at one chosen prime
  above `p`, common to all such primes in a Galois extension.
- `Ideal.inertiaDeg_tower` (`Mathlib/RingTheory/RamificationInertia/Inertia.lean`): residue degrees
  multiply in towers.
- `NumberField.IsTotallyReal`, `Int.IsFundamentalDiscr`, `IntermediateField.adjoin`, `IsGalois`,
  `IsCyclic`.

### From Tau Ceti

- `TauCeti.hilbertSymbol`, `TauCeti.hilbertSymbol_eq_one_iff_exists_norm_eq`,
  `TauCeti.hilbertSymbol_eq_one_iff_not_anisotropic_weightedSumSquares` (characteristic not `2`)
  (`TauCeti/NumberTheory/HilbertSymbol/Basic.lean`).
- `TauCeti.hilbertSymbol_productFormula`
  (`TauCeti/NumberTheory/QuadraticForm/Global/ProductFormula.lean`), with
  `IsDedekindDomain.HeightOneSpectrum.unitAtFinitePlace` and `TauCeti.unitAtRealPlace`
  (`TauCeti/NumberTheory/QuadraticForm/Global/Localization.lean`).
- `QuadraticForm.not_anisotropic_iff_isLocallyIsotropic`
  (`TauCeti/NumberTheory/QuadraticForm/Global/Isotropy.lean`): Hasse–Minkowski over number fields.
- `TauCeti.Multiquadratic.fundamentalDiscriminant` and
  `Int.IsFundamentalDiscr.fundamentalDiscriminant_squarefreePart`
  (`TauCeti/NumberTheory/Multiquadratic/FundamentalDiscriminant/OfSquarefree.lean`): the
  squarefree part of a fundamental discriminant `D` is the radicand with discriminant `D`.
- `Rat.squarefreePart` (`TauCeti/Data/Rat/SquarefreePart.lean`): the squarefree representative of
  the square class of a nonzero rational.
- `TauCeti.conicSymbol` (`TauCeti/NumberTheory/HilbertSymbol/Conic.lean`): `1` when `rx² + sy² = 1`
  has a point.
- `TauCeti.Multiquadratic.oddPrimeDiscriminant`
  (`TauCeti/NumberTheory/Multiquadratic/Prime/Discriminant/Basic.lean`): `p*`.
- `NumberField.artinSymbol_eq_one_iff_inertiaDeg_eq_one`
  (`TauCeti/NumberTheory/NumberField/ArtinSymbol.lean`): at an unramified prime.
- `TauCeti.NumberFieldArithmetic.artinHomAway_restrict`
  (`TauCeti/NumberTheory/NumberField/Ideal/ArtinMap.lean`).
- `TauCeti.ClassFieldTheory.narrowHilbertClassArtinEquiv`,
  `TauCeti.ClassFieldTheory.fieldRange_le_narrowHilbertClassField_iff`,
  `TauCeti.ClassFieldTheory.fieldRange_le_hilbertClassField_iff`,
  `TauCeti.ClassFieldTheory.hilbertClassField_le_narrowHilbertClassField`,
  `TauCeti.ClassFieldTheory.finrank_narrowHilbertClassField`,
  `TauCeti.ClassFieldTheory.finrank_hilbertClassField`,
  `TauCeti.ClassFieldTheory.isUnramifiedAtInfinitePlaces_hilbertClassField`
  (`TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RayClassField.lean`; base field in `Type`).
- `TauCeti.ClassFieldTheory.kroneckerWeber`
  (`TauCeti/NumberTheory/ClassFieldTheory/ClassFields/KroneckerWeber.lean`).
- `TauCeti.NumberField.isArithFrobAt_iff_galEquivZMod_eq_unitOfCoprime`
  (`TauCeti/NumberTheory/NumberField/Cyclotomic/Frobenius/Basic.lean`): `p` coprime to `n`.
- `NumberField.NarrowClassGroup.mk0`, `NumberField.NarrowClassGroup.toClassGroup_ker`
  (`TauCeti/NumberTheory/NumberField/NarrowClassGroup/Basic.lean`).
- `NumberField.NarrowClassGroup.sq_eq_one_iff_exists_map_ringOfIntegersQuadraticConj_eq_self`
  (`TauCeti/NumberTheory/NumberField/Quadratic/Conjugation/Ambiguous/Narrow.lean`): two-torsion
  narrow classes are classes of ambiguous ideals.
- `TauCeti.Multiquadratic.isSquare_iff_forall_genusCharFunNarrowClassGroupHom_eq_one`
  (`TauCeti/NumberTheory/Multiquadratic/Quadratic/GenusCharacter/PrincipalGenus.lean`): the
  principal genus theorem.

### From TauCetiRoadmap.ArithmeticStatisticsPartIV

- §3.10, the prime-power rank: for a finite abelian `A`, `rk_(p^k)(A)` is the base-`p` logarithm of
  the number of elements of order dividing `p` among the `p^(k−1)`-th powers.

## References

- [St] Peter Stevenhagen, *Rédei reciprocity, governing fields, and negative Pell*, Math. Proc.
  Cambridge Philos. Soc. 172 (2022); [arXiv:1806.06250v3](https://arxiv.org/abs/1806.06250v3).
  Lemma 4.2 p. 8; Theorem 4.1 p. 7; Lemma 5.1 and Corollaries 5.2–5.3 pp. 9–10; Definition 7.1 and
  (35)–(39) pp. 14–15; Propositions 7.2–7.3 pp. 15–17; Definitions 7.5–7.6 pp. 17–18; Corollary 7.4
  p. 17; Lemma 7.7 and Definition 7.8 p. 18; Theorem 7.9 and Proposition 7.10 p. 19; (44)–(48)
  pp. 18–20; Lemma 8.1 pp. 21–22; Theorem 1.1 p. 2, its proof and Corollary 8.2 p. 23;
  Theorem 10.1 p. 25.
