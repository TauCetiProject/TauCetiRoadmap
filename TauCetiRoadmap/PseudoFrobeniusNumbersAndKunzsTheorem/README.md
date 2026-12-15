# Roadmap: pseudo-Frobenius numbers and Kunz's theorem

**Summary.** A numerical semigroup is an additive submonoid `S` of the natural numbers with
finite complement. Its gaps, genus `g`, Frobenius number `F` (the largest gap, `−1` for `S = ℕ`),
conductor `F + 1`, multiplicity `m`, Apéry sets `Ap(S, n)` and symmetry (`F − x ∈ S` for every
integer `x ∉ S`) are those of ClassicalArithmeticCompletion, and the Tau Ceti library implements
them together with the size of Apéry sets, the decomposition `s = jn + w` through them and the
count of the elements below the conductor. This roadmap adds the pseudo-Frobenius numbers, the
integers `x ∉ S` with `x + s ∈ S` for every nonzero `s ∈ S`, and their number, the type `t(S)`.
It uses them to characterize pseudo-symmetric, almost symmetric and irreducible semigroups, to
compute the socle of a quotient of the semigroup ring `k[S]` over a field `k`, and to decide when
`k[S]` is Gorenstein.

The headline theorems are these.

- *Symmetry classes.* For a numerical semigroup, `S` is pseudo-symmetric (`F` even and
  `F − x ∈ S` for every integer `x ∉ S` other than `F/2`) exactly when `F` is even and its
  pseudo-Frobenius numbers are `F` and `F/2`, exactly when `2g = F + 2`; the equality `2g = F + t`
  holds exactly when `F − f` is pseudo-Frobenius for every pseudo-Frobenius `f ≠ F`; and `S` is
  irreducible, not the intersection of two submonoids containing it properly, exactly when it is
  symmetric or pseudo-symmetric.
- *Kunz's theorem.* For a field `k`, a numerical semigroup `S` and a nonzero `n ∈ S`, the socle
  of the finite-dimensional ring `k[S]/(tⁿ)` has dimension `t(S)`; this ring is self-injective
  exactly when `S` is symmetric; and `k[S]` has finite self-injective dimension, that is, is a
  Gorenstein ring, exactly when `S` is symmetric.

The basic facts (pseudo-Frobenius numbers as shifted maximal elements of `Ap(S, n)`, `F + t ≤ 2g`
and the other type bounds, symmetry exactly when `t(S) = 1`, decomposition into irreducibles) are
proved in full rather than left as targets. The semigroup ring is Mathlib's monoid algebra, and
Gorenstein is Tau Ceti's Iwanaga–Gorenstein condition: finite self-injective dimension, which for
a commutative Noetherian ring of finite Krull dimension is Gorensteinness.

Layer 1 describes the pseudo-Frobenius numbers by Apéry sets and proves the three inequalities.
Layer 2 characterizes symmetric, pseudo-symmetric and almost symmetric semigroups through the
pseudo-Frobenius set. Layer 3 treats irreducible semigroups and uses Layer 2. Layer 4 computes the
socle of `k[S]/(tⁿ)` from Layer 1, deduces the self-injective criterion from Layer 2, and proves
Kunz's theorem.

## Conventions

- **Semigroups.** `S : AddSubmonoid ℕ`. Being numerical (finite complement), the genus, the
  conductor, the Frobenius number (integer valued, `C − 1` for the conductor `C`), the
  multiplicity, the Apéry set and symmetry are Tau Ceti's `AddSubmonoid.IsNumericalSemigroup`,
  `AddSubmonoid.numericalGenus`, `AddSubmonoid.numericalConductor`,
  `AddSubmonoid.numericalFrobenius`, `AddSubmonoid.numericalMultiplicity`,
  `AddSubmonoid.aperySet` and `AddSubmonoid.IsSymmetricNumericalSemigroup`, written with dot
  notation on `S`; they implement ClassicalArithmeticCompletion §§4.14, 4.30 and 4.32.
  `Ap(S, n) = {s ∈ S | s − n ∉ S}`, with the difference read in `ℤ`.
- **Integers in `S`.** An integer belongs to `S` when it is the cast of an element of `S`;
  negative integers never do. The order `a ≤_S b` means `b − a ∈ S`.
- **Pseudo-Frobenius numbers.** `PF(S)` is `pseudoFrobeniusSet S : Set ℤ` (1.1) and the type
  `t(S)` is `numericalType S`, its `Set.ncard`. Because `PF(S)` is a set of integers,
  `PF(ℕ) = {−1}` and `t(ℕ) = 1`; Assi–García-Sánchez take pseudo-Frobenius numbers in `ℕ` and
  exclude `S = ℕ` where it matters, and every statement below is checked at `S = ℕ`.
- **Integer division.** `F / 2` is Lean's integer division, which rounds down; `(−1) / 2 = −1`.
- **Elements below the conductor.** `n(S)` is the number of elements of `S` below the conductor,
  written `((S : Set ℕ) ∩ Set.Iio S.numericalConductor).ncard`; since `F ∉ S`, it is the number of
  elements of `S` below `F`, the `n(S)` of Assi–García-Sánchez.
- **Semigroup ring.** For a field `k`, `k[S]` is `AddMonoidAlgebra k S`, written with a variable
  `t` so that `tˢ` is `AddMonoidAlgebra.single s 1`. For a nonzero `n ∈ S`, the ideal `(tⁿ)` is
  passed as a variable `I` with the hypothesis `I = Ideal.span {single ⟨n, hn⟩ 1}`, and `A` denotes
  the quotient `k[S]/(tⁿ)`.
- **Socle and Gorenstein.** The socle of a module is Tau Ceti's `TauCeti.socle`, the sum of its
  simple submodules; for the ring `A` as a module over itself its `k`-dimension is taken with
  `Module.finrank k`. Gorenstein is `TauCeti.IsIwanagaGorenstein`: left and right Noetherian with
  finite self-injective dimension on both sides; for a commutative ring the two sides agree.

## Layer 1: pseudo-Frobenius numbers and the type

### 1.1 The pseudo-Frobenius numbers through an Apéry set

Define, for `S : AddSubmonoid ℕ`,

    pseudoFrobeniusSet S = {x : ℤ | x ∉ S ∧ ∀ s ∈ S, s ≠ 0 → x + s ∈ S},
    numericalType S = (pseudoFrobeniusSet S).ncard.

`pseudoFrobeniusSet_eq_image_maximal_aperySet` states: for `n ∈ S` with `n ≠ 0`,

    PF(S) = {w − n | w ∈ Ap(S, n), and s ∈ S, w + s ∈ Ap(S, n) imply s = 0},

the maximal elements of `Ap(S, n)` for `≤_S`, shifted by `−n`. Finiteness of the complement is
not needed, and the statement is made for every submonoid.

(Assi–García-Sánchez, Proposition 22, for numerical semigroups.) Route, which uses neither
finiteness: if `x ∈ PF(S)` then `w = x + n ∈ S`, so `w ≥ 0`, and `w − n = x ∉ S`, so
`w ∈ Ap(S, n)`; if `s ∈ S` is nonzero with `w + s ∈ Ap(S, n)`, then `x + s ∈ S` because `x` is
pseudo-Frobenius, that is `(w + s) − n ∈ S`, a contradiction. Conversely, let `w` be maximal and
`x = w − n`; then `x ∉ S` since `w ∈ Ap(S, n)`; for nonzero `s ∈ S`, `w + s ∈ S`, and if
`x + s = (w + s) − n ∉ S` then `w + s ∈ Ap(S, n)`, so `s = 0` by maximality, a contradiction.

This is a consequence of Tau Ceti and not a target: `Suggested.lean` proves it from Tau Ceti's
`AddSubmonoid.mem_aperySet_iff_sub_notMem` (`TauCeti/NumberTheory/NumericalSemigroup/Apery.lean`).

**Checks.**

- `S = ⟨5, 6, 8⟩`, `n = 5`: `Ap = {0, 6, 8, 12, 14}`, the maximal elements are `12` and `14`,
  and `PF(S) = {7, 9}`, `t = 2` (Assi–García-Sánchez, Examples 23(i)).
- `S = ⟨5, 7, 9⟩`: `PF(S) = {11, 13}` (their GAP example 28).
- `S = ℕ`, any `n ≥ 1`: `Ap = {0, …, n − 1}` is a chain whose maximum is `n − 1`, and
  `PF(ℕ) = {−1}`.
- `S = 2ℕ`, `n = 2` (not numerical): `Ap = {0}`, and `PF(2ℕ) = {−2}`: odd `x` fail since `x + 2`
  is odd, `−2 + s ∈ S` for every positive even `s`, and `−4 + 2 ∉ S`.
- Exact enumeration: the identity holds for every numerical semigroup with `F ≤ 10`, every
  `0 < n ∈ S` with `n ≤ 13`, and the submonoids `2S` and `3S`.

*Needs:* Tau Ceti `AddSubmonoid.mem_aperySet_iff_sub_notMem`; Mathlib `Set.image`.

### 1.2 Finiteness, the Frobenius number and the bound by the multiplicity

`pseudoFrobeniusSet_finite_isGreatest_numericalType_le` states: for a numerical semigroup `S`,
`PF(S)` is finite, its greatest element is `F(S)`, and if `S ≠ ℕ` then `t(S) ≤ m(S) − 1`.

(Assi–García-Sánchez, §1, the remark after the definition of `PF(S)`, and Corollary 24.) Route.
`F ∉ S`: for `S = ℕ`, `F = −1`; otherwise the conductor `C ≥ 1` is least with `[C, ∞) ⊆ S`, so
`C − 1 ∉ S`. `F + s ≥ C` lies in `S` for `s ≥ 1`, so `F ∈ PF(S)`; every `x ∉ S` is below `C`, so
`x ≤ F`. Take `n = m(S)`, which lies in `S` and is positive since the complement is finite. Two
elements of `Ap(S, m)` that are congruent modulo `m` are equal (the larger minus a multiple of `m`
would lie in `S`), and each residue class modulo `m` meets `S` (all large integers lie in `S`); its
least element there lies in `Ap(S, m)`. So `Ap(S, m)` has exactly `m` elements (Tau Ceti's
`AddSubmonoid.IsNumericalSemigroup.ncard_aperySet`). By 1.1, `PF(S)` is the image of a subset of
`Ap(S, m)`, so it is finite. If `S ≠ ℕ`, then `1 ∉ S`, so `m ≥ 2` and `Ap(S, m)` has an element
`w ≠ 0`; then `0 + w ∈ Ap(S, m)` with `w ≠ 0`, so `0` is not maximal, and 1.1 maps the maximal
elements, at most `m − 1` of them, onto `PF(S)`.

This is a consequence of Tau Ceti and not a target: `Suggested.lean` proves it from 1.1 and Tau
Ceti's `AddSubmonoid.numericalFrobenius_add_one`, `AddSubmonoid.mem_of_numericalConductor_le`,
`AddSubmonoid.numericalConductor_sub_one_notMem`, `AddSubmonoid.numericalMultiplicity_mem`,
`AddSubmonoid.numericalMultiplicity_pos` (`Basic.lean`) and
`AddSubmonoid.IsNumericalSemigroup.ncard_aperySet`, `AddSubmonoid.finite_aperySet`,
`AddSubmonoid.zero_mem_aperySet` (`Apery.lean`), all in `TauCeti/NumberTheory/NumericalSemigroup/`.

**Checks.**

- `S = ℕ`: `PF = {−1}`, `t = 1 = m`; the bound `t ≤ m − 1` fails, so `S ≠ ℕ` is needed.
- `⟨m, m + 1, …, 2m − 1⟩` for `m ≥ 2` has `PF = {1, …, m − 1}` and `t = m − 1`: the bound is
  attained. For `m = 4`: `Ap(S, 4) = {0, 5, 6, 7}`, all three nonzero elements maximal.
- `⟨3, 5⟩`: `Ap(S, 3) = {0, 5, 10}`, a chain; `PF = {7} = {F}`.

*Needs:* 1.1; Tau Ceti `AddSubmonoid.IsNumericalSemigroup.ncard_aperySet`,
`AddSubmonoid.finite_aperySet`, `AddSubmonoid.mem_of_numericalConductor_le`; Mathlib
`IsGreatest`, `Set.ncard_image_le`.

### 1.3 The genus is at most the type times `n(S)`

`numericalGenus_le_numericalType_mul` states: for a numerical semigroup `S`,

    g(S) ≤ t(S) · n(S).

(Assi–García-Sánchez, Proposition 26.) Route. The gaps form a finite set ordered by `≤_S`. A gap
`y` maximal in it is pseudo-Frobenius: for nonzero `s ∈ S`, `y + s` is not a gap above `y`, so
`y + s ∈ S` (Proposition 21 there; stated as `exists_add_mem_pseudoFrobeniusSet`: every gap `x`
has some `s ∈ S` with `x + s ∈ PF(S)`). Hence for every gap `x` the set of `f ∈ PF(S)` with
`f − x ∈ S` is nonempty; let `f_x` be its least element. Then `f_x − x ∈ S` and
`f_x − x ≤ F < C`, so `x ↦ (f_x, f_x − x)` maps the gaps into `PF(S) × (S ∩ [0, C))`, and it is
injective because `x = f_x − (f_x − x)`. For `S = ℕ` both sides are `0`.

Combined with `n(S) + g(S) = F + 1` (Tau Ceti's `AddSubmonoid.ncard_inter_Iio_add_numericalGenus`)
this gives `F + 1 ≤ (t + 1) · n(S)` (Assi–García-Sánchez, Corollary 27).

Both statements of this section are consequences of Tau Ceti and not targets: `Suggested.lean`
proves them from 1.2 and Tau Ceti's
`AddSubmonoid.IsNumericalSemigroup.lt_numericalConductor_of_notMem` (`Basic.lean`).

**Checks.**

- `⟨5, 7, 9⟩`: `g = 8`, `t = 2`, the elements below the conductor `14` are `0, 5, 7, 9, 10, 12`,
  so `n = 6` and `8 ≤ 12`; and `F + 1 = 14 ≤ 3 · 6`.
- `⟨3, 5⟩`: `g = 4 = 1 · 4`, equality, as for every symmetric semigroup (`g = n`).
- Exact enumeration: true for all 171 numerical semigroups with `F ≤ 12`.

*Needs:* 1.2; Tau Ceti `AddSubmonoid.IsNumericalSemigroup.lt_numericalConductor_of_notMem`; Mathlib
`Set.ncard_le_ncard_of_injOn`, `Set.ncard_prod`.

### 1.4 Nari's inequality

`numericalFrobenius_add_numericalType_le` states: for a numerical semigroup `S`,

    F(S) + t(S) ≤ 2 g(S).

(Nari, Proposition 2.2.) Route. For `S = ℕ` both sides are `0`. Otherwise `PF(S) ⊆ ℕ`: an
element `x ∈ PF(S)` has `x + m ∈ S`, and an element of `S` below `m` is `0`, so `x < 0` forces
`x = −m`, which would give `s − m ∈ S` for every
nonzero `s ∈ S`, which fails at the least element of `S` not divisible by `m`. The map `h ↦ F − h`
sends `S ∩ [0, C)` and `PF(S) ∖ {F}` into the gaps: `F − h ∈ S` would give `F ∈ S` (for `h ∈ S`
below `C`, `h ≠ F`; for `h ∈ PF(S)`, `F − h` is a positive element added to `h`). It is injective
and the two images are disjoint, since `h ∈ S` and `f ∉ S`. Hence
`(C − g) + (t − 1) ≤ g`, that is `F + t ≤ 2g`.

This is a consequence of Tau Ceti and not a target: `Suggested.lean` proves it from 1.2 and Tau
Ceti's `AddSubmonoid.ncard_inter_Iio_add_numericalGenus` and
`AddSubmonoid.numericalConductor_sub_one_sub_notMem` (`Basic.lean`).

**Checks.**

- `⟨5, 6, 8⟩`: `F = 9`, `t = 2`, gaps `1, 2, 3, 4, 7, 9`, `g = 6`: `11 ≤ 12`, strict.
- `⟨3, 4, 5⟩`: `F = 2`, `PF = {1, 2}`, `g = 2`: `4 ≤ 4`, equality without symmetry.
- Exact enumeration: true for all numerical semigroups with `F ≤ 12`.

*Needs:* 1.2; Tau Ceti `AddSubmonoid.ncard_inter_Iio_add_numericalGenus`,
`AddSubmonoid.numericalConductor_sub_one_sub_notMem`.

### Examples

- `⟨4, 5, 6, 7⟩` (`m = 4`): `Ap(S, 4) = {0, 5, 6, 7}`, `PF = {1, 2, 3}`, `t = 3 = m − 1`,
  `g = 3`, `F = 3`: `F + t = 6 = 2g`.
- `⟨6, 7, 9, 10⟩`: gaps `1, 2, 3, 4, 5, 8, 11`, so `g = 7` and `F = 11`;
  `Ap(S, 6) = {0, 7, 9, 10, 14, 17}` with maximal elements `9, 14, 17`, so `PF = {3, 8, 11}` and
  `t = 3`; the elements below the conductor are `0, 6, 7, 9, 10`, and `7 ≤ 3 · 5`,
  `F + t = 14 = 2g`.

### Dependencies

§§1.1–1.4 use Tau Ceti `TauCeti/NumberTheory/NumericalSemigroup/{Basic,Apery}.lean` and Mathlib
`Set.ncard`, `IsGreatest`; §1.2 uses 1.1, and §§1.3–1.4 use 1.2. Every section of this layer is a
consequence of Tau Ceti and not a target.

## Layer 2: symmetric, pseudo-symmetric and almost symmetric semigroups

### 2.1 Symmetric semigroups have type one

`isSymmetric_iff_pseudoFrobeniusSet_eq_and_numericalType_eq_one` states: for a numerical
semigroup `S`, `S` is symmetric if and only if `PF(S) = {F}`, if and only if `t(S) = 1`.

(Assi–García-Sánchez, Corollary 48, (i)–(ii) and (iv).) Route. If `S` is symmetric and
`x ∈ PF(S)`, `x ≠ F`, then `F − x ∈ S` (the integer form of symmetry, Tau Ceti's
`AddSubmonoid.isSymmetricNumericalSemigroup_iff_forall_int`),
and `F − x ≠ 0`, so `F = x + (F − x) ∈ S`, a contradiction; with `F ∈ PF(S)` (1.2) this gives
`PF(S) = {F}`. Conversely, for a gap `x`, a gap `y` maximal for `≤_S` above `x` is
pseudo-Frobenius (1.3), so `y = F` and `F − x ∈ S`; negative `x` have `F − x > F`, so
`F − x ∈ S`. Since `PF(S)` contains `F` (1.2), `t(S) = 1` exactly when `PF(S) = {F}`.

This is a consequence of Tau Ceti and not a target: `Suggested.lean` proves it from 1.2, 1.3 and
`AddSubmonoid.isSymmetricNumericalSemigroup_iff_forall_int`
(`TauCeti/NumberTheory/NumericalSemigroup/Symmetric.lean`).

**Checks.**

- `⟨3, 5⟩` is symmetric with `PF = {7}`; `⟨5, 6, 8⟩` is not, with `t = 2`.
- `S = ℕ`: symmetric, `PF = {−1} = {F}`, `t = 1`.

*Needs:* 1.2, 1.3; Tau Ceti `AddSubmonoid.isSymmetricNumericalSemigroup_iff_forall_int`.

### 2.2 Pseudo-symmetric semigroups

Define `IsPseudoSymmetricNumericalSemigroup S`: `S` is numerical, `F` is even, and for every gap
`x`, `2x = F` or `C − 1 − x ∈ S`. Prove `isPseudoSymmetric_iff`: for a numerical semigroup `S`,

- `S` is pseudo-symmetric if and only if `F` is even and `PF(S) = {F, F/2}`;
- `S` is pseudo-symmetric if and only if `2g = F + 2`.

(Assi–García-Sánchez, Proposition 43(ii), Corollaries 44(ii) and 51. Their definition is
"irreducible with `F` even"; the condition of Proposition 43(ii), with `F` even, is taken as the
definition here.) Route.

- If `S` is pseudo-symmetric, then `F ≥ 2` (`F` is even, `F ≥ −1`, and `F ≠ 0` because `0 ∈ S`),
  so `F/2 ≠ F`. `F/2 ∉ S` (else `F ∈ S`); for nonzero `s ∈ S`, if `F/2 + s ∉ S` then
  `F − (F/2 + s) = F/2 − s ∈ S`, so `F/2 ∈ S`: thus `F/2 ∈ PF(S)`. Any other `x ∈ PF(S)` has
  `F − x ∈ S`, nonzero, so `F ∈ S` unless `x = F`. Conversely, if `F` is even and
  `PF(S) = {F, F/2}`, take a gap `x ≠ F/2` and a maximal gap `y ≥_S x`, which lies in `PF(S)`: if
  `y = F` then `F − x ∈ S`; if `y = F/2`, then `s = F/2 − x ∈ S` is nonzero and
  `F − x = F/2 + s ∈ S`.
- For the genus: for `0 ≤ x ≤ F`, at most one of `x` and `F − x` lies in `S`. If `F` is odd, the
  `(F + 1)/2` pairs `{x, F − x}` each contain a gap, so `2g ≥ F + 1`, and `2g = F + 2` is
  impossible by parity. If `F` is even, `F/2` is a gap and the `F/2` pairs with `x < F/2` each
  contain a gap, so `g ≥ F/2 + 1`, with equality exactly when each pair contains exactly one gap,
  which is pseudo-symmetry.

**Checks.**

- `⟨3, 4, 5⟩`: `F = 2`, gaps `1, 2`, `PF = {1, 2} = {F, F/2}`, `2g = 4 = F + 2`: pseudo-symmetric.
- `⟨5, 6, 8⟩`: `t = 2` but `PF = {7, 9}` and `F = 9` is odd: not pseudo-symmetric (Example 52
  there).
- The hypothesis "`F` even" in the first item cannot be dropped: for `S = ℕ`, `F = −1` and
  `F/2 = −1` in integer division, so `PF(ℕ) = {−1} = {F, F/2}`, yet `ℕ` is not pseudo-symmetric.
- Exact enumeration with integer division as in Lean: both items hold for all numerical
  semigroups with `F ≤ 12`.

*Needs:* 1.2, 1.3.

### 2.3 Almost symmetric semigroups

Prove `two_mul_numericalGenus_eq_iff`: for a numerical semigroup `S`, the following are
equivalent:

- `2g = F + t`;
- for every integer `x ∉ S`, `F − x ∈ S` or `x ∈ PF(S)`;
- for every `f ∈ PF(S)` with `f ≠ F`, `F − f ∈ PF(S)`.

(Nari, Proposition-Definition 2.3, (2)⇔(3), which Nari attributes to Barucci and to
Barucci–Fröberg, and Theorem 2.4, (1)⇔(3).) Route, written out here, since Nari quotes the
first equivalence without proof. Assume `S ≠ ℕ` (for `ℕ` all three hold). Let `G₂` be the set of
gaps `z` with `F − z ∉ S`. The map `h ↦ F − h` is a bijection from `S ∩ [0, C)` onto the other
gaps, so `g = n(S) + |G₂|`, and `f ↦ F − f` maps `PF(S) ∖ {F}` injectively into `G₂` (route of
1.4). Hence `2g = F + t` exactly when this map is onto `G₂`, that is:

    (★) for every gap z with F − z ∉ S, F − z ∈ PF(S).

(★) implies the third item: let `f ∈ PF(S)`, `f ≠ F`, so `z = F − f ∈ G₂`; if `z + s ∉ S` for a
nonzero `s ∈ S`, then `z + s` is a gap, `F − (z + s) = f − s ∉ S` (else `f ∈ S`), so by (★)
`f − s ∈ PF(S)` and `f = (f − s) + s ∈ S`, a contradiction; so `z ∈ PF(S)`. The third item
implies (★): for `z ∈ G₂`, take `f ∈ PF(S)` with `f − z = h ∈ S` (route of 1.3); `f ≠ F` since
`F − z ∉ S`; if `h = 0` then `F − z = F − f ∈ PF(S)`; if `h ≠ 0` then
`F − z = (F − f) + h ∈ S` because `F − f ∈ PF(S)`, a contradiction. The second item implies
(★): for `z ∈ G₂`, `z' = F − z` is a gap with `F − z' = z ∉ S`, so `z' ∈ PF(S)`. The third item
and (★) give the second: for a gap `z` with `F − z ∉ S`, `F − z ∈ PF(S) ∖ {F}` by (★), so
`z = F − (F − z) ∈ PF(S)`. Negative `x` satisfy the second item since `F − x > F`.

**Checks.**

- Symmetric and pseudo-symmetric semigroups satisfy all three (`t = 1`, `2g = F + 1`;
  `t = 2`, `2g = F + 2`).
- `⟨6, 7, 9, 10⟩`: `PF = {3, 8, 11}`, `11 − 3 = 8` and `11 − 8 = 3`: almost symmetric of type
  3, with `2g = 14 = F + t`.
- `⟨5, 6, 8⟩`: `PF = {7, 9}`, `9 − 7 = 2 ∉ PF`, and `F + t = 11 ≠ 12 = 2g`.
- `⟨4, 5, 6, 7⟩`: `PF = {1, 2, 3}`, `3 − 1 = 2`, `3 − 2 = 1`: almost symmetric of type 3, and
  `2g = 6 = F + t`.
- Exact enumeration: the three conditions agree for all numerical semigroups with `F ≤ 10`.

*Needs:* 1.2, 1.3, 1.4.

### Examples

- `⟨3, 4, 5⟩` is pseudo-symmetric, of type 2, irreducible and almost symmetric.
- `⟨5, 6, 8⟩` has type 2 and is not almost symmetric; its type equals that of a pseudo-symmetric
  semigroup, so the type alone does not detect pseudo-symmetry.

### Dependencies

§2.1 uses §§1.2–1.3 and Tau Ceti `AddSubmonoid.isSymmetricNumericalSemigroup_iff_forall_int`; §2.2
uses §§1.2–1.3; §2.3 uses §§1.2–1.4. §2.1 is a consequence of Tau Ceti and not a target.

## Layer 3: irreducible numerical semigroups

### 3.1 Irreducible means symmetric or pseudo-symmetric

Define `IsIrreducibleNumericalSemigroup S`: `S` is numerical and for all submonoids `T`, `U` of `ℕ`
with `S < T` and `S < U`, `T ⊓ U ≠ S`. Prove `isIrreducible_iff_isSymmetric_or_isPseudoSymmetric`:
for a numerical semigroup `S`, `S` is irreducible if and only if it is symmetric or
pseudo-symmetric.

(Assi–García-Sánchez, Theorem 40, Proposition 41 and Proposition 43.) A submonoid containing a
numerical semigroup is numerical, so the definition is theirs. Route.

- If `S` is irreducible and `T ⊇ S` is numerical with `F(T) = F(S)`, then `T = S`: otherwise
  `S ∪ {F}` is a submonoid (for `S ≠ ℕ`, `F + s ≥ C` for nonzero `s ∈ S`, and `2F ≥ C` as
  `F ≥ 1`; Lemma 39 there), and `S = T ⊓ (S ∪ {F})` with both properly larger (`F ∉ T`).
- If `S` is neither symmetric nor pseudo-symmetric, the set `H` of integers `x ∉ S` with
  `F − x ∉ S` and `2x ≠ F` is nonempty and bounded by `F`; for `h = max H`, `S ∪ {h}` is a
  submonoid (Proposition 41 there, with its proof) with the same Frobenius number, since `h ≠ F`
  (`F − F = 0 ∈ S`). This contradicts the previous item.
- Conversely, let `S` be symmetric or pseudo-symmetric and `S = T ⊓ U` with `S < T`, `S < U`.
  Since `F ∉ S`, say `F ∉ T`. Take `x ∈ T ∖ S`. If `F − x ∈ S` then `F = x + (F − x) ∈ T`; the
  only other case is pseudo-symmetric with `2x = F`, and then `F = x + x ∈ T`.

**Checks.**

- `ℕ` is irreducible (it has no proper oversemigroup) and symmetric.
- `⟨5, 6, 8⟩ = ⟨5, 6, 8, 9⟩ ⊓ ⟨5, 6, 7, 8⟩`, both properly larger (the first omits `7`, the second
  `9`), so it is not irreducible; it is neither symmetric nor pseudo-symmetric.
- Exact enumeration: for all numerical semigroups with `F ≤ 12`, irreducibility computed from the
  definition over all oversemigroups agrees with "symmetric or pseudo-symmetric" and with
  maximality among numerical semigroups of the same Frobenius number.

*Needs:* 2.2; Tau Ceti `AddSubmonoid.isSymmetricNumericalSemigroup_iff_forall_int`.

### 3.2 Decomposition into irreducible semigroups

`exists_finset_isIrreducible_inf_eq` states: every numerical semigroup is the infimum of a finite
set of irreducible numerical semigroups.

(Assi–García-Sánchez, Theorem 54.) Route: strong induction on the genus. An irreducible `S` is
the infimum of `{S}`. Otherwise `S = T ⊓ U` with `S < T`, `S < U`; `T` and `U` are numerical with
strictly fewer gaps, so each is the infimum of a finite set of irreducible semigroups, and `S` is
the infimum of the union. This is not a target: it follows from the definitions by induction on
the genus, and `Suggested.lean` proves it.

**Checks.**

- `⟨5, 6, 8⟩ = ⟨5, 6, 7, 8⟩ ⊓ ⟨3, 5⟩ ⊓ ⟨4, 5, 6⟩`, three symmetric semigroups (Frobenius numbers
  `9`, `7`, `7`). In the decomposition `⟨5, 6, 8⟩ = ⟨5, 6, 8, 9⟩ ⊓ ⟨5, 6, 7, 8⟩` of the Check of
  3.1, the first factor (`F = 7`, `g = 5`, `2g = F + 3`) is not irreducible, and the induction
  splits it again.
- `ℕ` is the infimum of `{ℕ}`.

*Needs:* the definition of 3.1; Mathlib `Finset.inf`.

### Examples

- The only irreducible numerical semigroup with Frobenius number `4` is `⟨3, 5, 7⟩` (gaps
  `1, 2, 4`, `2g = 6 = F + 2`, pseudo-symmetric); `⟨5, 6, 7, 8, 9⟩` also has `F = 4` but `g = 4`.

### Dependencies

§3.1 uses 2.2 and Tau Ceti `AddSubmonoid.isSymmetricNumericalSemigroup_iff_forall_int`; §3.2 uses
the definition of 3.1, follows from the definitions by induction on the genus and is not a target.

## Layer 4: the semigroup ring and Kunz's theorem

### 4.1 The socle of `k[S]/(tⁿ)` and the type

Prove `finrank_socle_quotient_eq_numericalType`: for a field `k`, a submonoid `S` of `ℕ`
(finiteness of the complement is not needed, as in 1.1), a nonzero `n ∈ S` and `A = k[S]/(tⁿ)`,

    finrank_k (socle of A as an A-module) = t(S).

(Proved here.) Route.

1. *A basis of `A`.* Every `s ∈ S` is uniquely `jn + w` with `j ∈ ℕ` and `w ∈ Ap(S, n)`
   (Tau Ceti's `AddSubmonoid.existsUnique_mem_aperySet_mul_add_eq`). So `k[S]` is free over
   `k[tⁿ]` with basis the `tʷ`, `w ∈ Ap(S, n)`; `(tⁿ) = tⁿ k[S]` is spanned by the `tˢ` with
   `s − n ∈ S`, and the images of `tʷ`, `w ∈ Ap(S, n)`, form a `k`-basis of `A`. Multiplication:
   `tᵃ · tᵇ` is `t^(a+b)` if `a + b ∈ Ap(S, n)` and `0` otherwise.
2. *`A` is local.* Let `𝔪` be the span of the `tʷ`, `w ≠ 0`. Each `tˢ`, `s ≠ 0`, is nilpotent in
   `A` (`(tˢ)ⁿ = tⁿ · t^(sn − n)`), so `𝔪` is a nilpotent ideal with `A/𝔪 = k`, the only maximal
   ideal. A simple submodule of `A` is isomorphic to `A/𝔪` and so is killed by `𝔪`; conversely
   the annihilator of `𝔪` is a `k = A/𝔪`-vector space, a sum of simple submodules. So the socle is
   the annihilator of `𝔪`, which is the set of `a` with `tˢ a = 0` for all nonzero `s ∈ S`.
3. *The annihilator.* For `a = Σ c_w tʷ`, `tˢ a = Σ c_w t^(w+s)` over the `w` with
   `w + s ∈ Ap(S, n)`, distinct `w` giving distinct `w + s`. So `a` is killed by every `tˢ`
   exactly when `c_w = 0` for every `w` that is not maximal in `Ap(S, n)` for `≤_S`. The socle has
   the basis `tʷ`, `w` maximal, and by 1.1 their number is `t(S)`.

**Checks.**

- `S = ℕ`: `A = k[t]/(tⁿ)` has socle `k tⁿ⁻¹`, dimension `1 = t(ℕ)`. With pseudo-Frobenius
  numbers taken in `ℕ`, `t(ℕ)` would be `0` and the statement false.
- `S = 2ℕ` (not numerical), `n = 2`: `Ap(2ℕ, 2) = {0}`, so `A = k`, whose socle is `k`, of
  dimension `1`; and `PF(2ℕ) = {−2}` (Check of 1.1), so `t(2ℕ) = 1`.
- `S = ⟨5, 6, 8⟩`, `n = 5`: `A` has basis `1, t⁶, t⁸, t¹², t¹⁴`, `t⁶ · t⁶ = t¹²`,
  `t⁶ · t⁸ = t¹⁴`, `t⁸ · t⁸ = 0` (`16 − 5 = 11 ∈ S`); the socle is spanned by `t¹²` and `t¹⁴`.
- Exact linear algebra over `ℚ` (the kernel of the stacked multiplication matrices of the `tˢ`):
  the socle dimension equals `t(S)` for all numerical semigroups with `F ≤ 10` and all nonzero
  `n ∈ S` with `n ≤ 12`.

*Needs:* 1.1; Tau Ceti `AddSubmonoid.existsUnique_mem_aperySet_mul_add_eq`,
`AddSubmonoid.finite_aperySet`, `TauCeti.socle`; Mathlib `AddMonoidAlgebra`, `Ideal.span`,
`Module.finrank`.

### 4.2 `k[S]/(tⁿ)` is self-injective exactly for symmetric `S`

Prove `injective_quotient_iff_isSymmetric`: with the notation of 4.1, for a numerical semigroup
`S`, `A` is an injective `A`-module if and only if `S` is symmetric.

(Proved here.) Route.

- *Symmetric implies self-injective.* Let `M = max Ap(S, n) = F + n` (Tau Ceti's
  `AddSubmonoid.IsNumericalSemigroup.isGreatest_aperySet`). For symmetric `S` and
  `w ∈ Ap(S, n)`, `M − w ∈ Ap(S, n)`: this is the Apéry criterion for symmetry, Tau Ceti's
  `AddSubmonoid.IsNumericalSemigroup.isSymmetricNumericalSemigroup_iff_forall_mem_aperySet`
  (ClassicalArithmeticCompletion §4.71). Let `λ : A → k` take the coefficient of `t^M` in the
  basis of step 1 of 4.1, and `B(a, b) = λ(ab)`, an associative `k`-bilinear form. For
  `a = Σ c_w tʷ ≠ 0` with `c_v ≠ 0`, `B(a, t^(M−v)) = c_v`, because `w + (M − v) = M` only for
  `w = v`; so `a ↦ B(a, −)` is injective. `B` is symmetric since `A` is commutative, so
  `b ↦ B(−, b)` is injective too, hence bijective by dimension (`A` is finite-dimensional). Tau
  Ceti's `Function.Bijective.moduleInjective_self` then makes `A`
  self-injective.
- *Self-injective implies symmetric.* `A` is local (step 2 of 4.1) and finite-dimensional, so
  Artinian. Tau Ceti's `TauCeti.IsLocalRing.isSimpleModule_torsionBySet_maximalIdeal_of_injective`
  (proved through `TauCeti.IsLocalRing.mem_span_singleton_of_mem_torsionBySet`) makes the
  annihilator of `𝔪`, which is the socle (step 2 of 4.1), a simple module, so isomorphic to
  `A/𝔪 = k` and of `k`-dimension `1`. So `t(S) = 1` by 4.1, and `S` is symmetric by 2.1.
- The hypothesis that `S` is numerical is needed: for `S = 2ℕ` and `n = 2`, `A = k` is
  self-injective, but `2ℕ` is not symmetric.

**Checks.**

- `S = ℕ`: `k[t]/(tⁿ)` is self-injective (the form "coefficient of `tⁿ⁻¹`" is nondegenerate);
  `ℕ` is symmetric.
- `S = ⟨3, 4, 5⟩`, `n = 3`: `A` has basis `1, t⁴, t⁵` with `t⁴ · t⁴ = t⁴ · t⁵ = t⁵ · t⁵ = 0`, so
  `𝔪² = 0`, the socle is `𝔪`, of dimension `2 = t(S)`, and `A` is not self-injective.
- `S = ⟨3, 5⟩`, `n = 3`: `A = k[t⁵]/(t¹⁵)`, with basis `1, t⁵, t¹⁰`, is `k[y]/(y³)`.

*Needs:* 2.1, 4.1; Tau Ceti `AddSubmonoid.IsNumericalSemigroup.isGreatest_aperySet`,
`AddSubmonoid.IsNumericalSemigroup.isSymmetricNumericalSemigroup_iff_forall_mem_aperySet`,
`Function.Bijective.moduleInjective_self`,
`TauCeti.IsLocalRing.isSimpleModule_torsionBySet_maximalIdeal_of_injective`; Mathlib
`Module.Injective`.

### 4.3 Kunz's theorem

Prove `isIwanagaGorenstein_iff_isSymmetric`: for a field `k` and a numerical semigroup `S`,
`k[S]` is Iwanaga–Gorenstein, that is, Noetherian with finite self-injective dimension, if and
only if `S` is symmetric.

Kunz proved that a one-dimensional analytically irreducible, residually rational Noetherian local
ring is Gorenstein
exactly when its value semigroup is symmetric (as recalled by Süer–Yeşil, §1 and the proof of
Corollary 5.1); `k[[S]]` is the basic example. The form for the polynomial semigroup ring `k[S]`
is proved here: the "only if" half from 4.2 and the libraries, the "if" half resting on the
Stacks lemmas cited in step 4, which neither Mathlib nor Tau Ceti has. Route, with
`R = k[S]`, `x = tⁿ` for a nonzero `n ∈ S`, and `𝔪_R` the ideal spanned by the `tˢ`, `s ≠ 0`.

1. *Noetherian, dimension one.* `S` is generated by `n` and the finite set `Ap(S, n)` (Tau
   Ceti's `AddSubmonoid.closure_insert_aperySet` and `AddSubmonoid.finite_aperySet`), so `S` is a
   finitely generated monoid (the instance `AddMonoid.FG` through Mathlib's
   `AddMonoid.fg_iff_addSubmonoid_fg`) and `R` a finitely generated `k`-algebra (Mathlib
   `AddMonoidAlgebra.finiteType_of_fg`), hence Noetherian (`Algebra.FiniteType.isNoetherianRing`).
   Since `R` is commutative, the right conditions of `IsIwanagaGorenstein` follow from the left
   ones (Tau Ceti's `TauCeti.IsIwanagaGorenstein.of_exists_hasInjectiveDimensionLE`). `R` is a
   domain inside `k[t]`, integral over `k[x] ≅ k[X]` (`tˢ` is a root of `Y^n − xˢ`), so
   `dim R = 1` (Stacks, Lemma 10.112.4, Tag 00OK).
2. *Dimension zero.* For a commutative Artinian ring `A` (Noetherian, so `IsIwanagaGorenstein A`
   is finite self-injective dimension), finite self-injective dimension `d` forces `d = 0`: if
   `d ≥ 1` were least, `Ext^(d+1)(−, A) = 0` makes `Ext^d(−, A)` turn injections into surjections;
   the exact sequence `Ext^d(A, A) → Ext^d(L, A) → Ext^(d+1)(A/L, A)`, for a simple submodule
   `L ⊆ A`, gives `Ext^d(L, A) = 0`; every simple module is such an `L`, since in the cases used
   here `A` is local with nonzero socle and its only simple module is its residue field; hence
   `Ext^d(N, A) = 0` for every module `N` of finite length (by induction on the length), in
   particular for every `A/J`, and Baer's criterion applied to the `(d − 1)`-st cosyzygy
   gives injective dimension at most `d − 1`. Conversely a
   self-injective Noetherian commutative ring is Iwanaga–Gorenstein, with self-injective
   dimension `0` (Tau Ceti's `TauCeti.IsIwanagaGorenstein.of_exists_hasInjectiveDimensionLE` with
   `n = 0`, through Mathlib's `Module.injective_object_of_injective_module`).
3. *Only if.* `x` is nonzero in the domain `R`, so a nonzerodivisor, and Tau Ceti's
   `TauCeti.IsIwanagaGorenstein.quotient_span_singleton` makes `A = R/xR` Iwanaga–Gorenstein
   when `R` is. `A` is finite-dimensional, so Artinian, hence self-injective by step 2, and `S` is
   symmetric by 4.2.
4. *If.* Let `S` be symmetric, so that `A` is self-injective by 4.2 and Iwanaga–Gorenstein by
   step 2; by Stacks Lemma 47.21.6 (Tag 0HB2) the Artinian ring `A` is Gorenstein. By step 2 of
   4.1, `A` is local with maximal ideal the image of `𝔪 = 𝔪_R`, so `A = R_𝔪/x R_𝔪`; `x ∈ 𝔪` is
   a nonzerodivisor of the domain `R_𝔪`, so `R_𝔪` is Gorenstein (Stacks, Lemma 47.21.7, Tag
   0BJJ). For a prime `𝔭 ≠ 𝔪`, some `tˢ`, `s ≠ 0`, is outside `𝔭` (`𝔪` is maximal), and
   `R[1/tˢ]` is `k[t, t⁻¹]` (`t = t^(js+1)/t^(js)` for `js` at least the conductor), a regular
   ring; so `R_𝔭` is regular, hence Gorenstein (Stacks, Lemma 47.21.3, Tag 0AWX). So `R` is
   Gorenstein (Definition 47.21.1, Tag 0DW7) of dimension one, and by Tag 0HB2 it has finite
   injective dimension over itself: it is Iwanaga–Gorenstein
   (`TauCeti.IsIwanagaGorenstein.of_exists_hasInjectiveDimensionLE`).

**Checks.**

- `S = ℕ`: `k[t]` is a principal ideal domain, of self-injective dimension `1`; `ℕ` is
  symmetric.
- `S = ⟨2, 3⟩`: `k[t², t³] ≅ k[X, Y]/(Y² − X³)` is a hypersurface, hence Gorenstein, and `⟨2, 3⟩`
  is symmetric (`F = 1`, `g = 1`).
- `S = ⟨3, 4, 5⟩`: `A = k[S]/(t³)` has socle dimension `2` (Check of 4.2), so `k[S]` is not
  Gorenstein; `⟨3, 4, 5⟩` is pseudo-symmetric, not symmetric.

*Needs:* 4.2, the steps of 4.1; Mathlib `AddMonoidAlgebra.finiteType_of_fg`,
`Algebra.FiniteType.isNoetherianRing`; Tau Ceti `AddSubmonoid.closure_insert_aperySet`,
`AddSubmonoid.finite_aperySet`, `TauCeti.IsIwanagaGorenstein.quotient_span_singleton`,
`TauCeti.IsIwanagaGorenstein.of_exists_hasInjectiveDimensionLE`; Stacks Tags 00OK, 0DW7, 0AWX,
0HB2, 0BJJ.

### Examples

- `⟨4, 5, 6, 7⟩`: `A = k[S]/(t⁴)` has `𝔪² = 0` and socle `𝔪` of dimension `3 = t(S)`.
- `⟨3, 5⟩`, `⟨3, 7⟩`, `⟨5, 7⟩` and every two-generator semigroup give Gorenstein rings
  `k[X, Y]/(Y^a − X^b)`; their symmetry is ClassicalArithmeticCompletion §4.84.

### Dependencies

Layers 1 and 2; Mathlib monoid algebras; Tau Ceti `TauCeti.socle`, the self-injectivity and
local-socle lemmas of 4.2 and the Iwanaga–Gorenstein lemmas of 4.3; the Stacks project, Chapter
47, Section 47.21, for the Gorenstein steps of 4.3.

## Scope and ownership

ClassicalArithmeticCompletion (Layer 4, §§4.14, 4.30–4.32, 4.51–4.55, 4.70, 4.71, 4.84) owns
numerical semigroups, gaps, genus, conductor, Frobenius number, multiplicity, Apéry sets with
their size, the unique decomposition, Selmer's formulas, the bound `2g ≥ F + 1`, symmetry, the
equivalence of symmetry with `2g = F + 1`, the Apéry criterion for symmetry and the symmetry of
two-generator semigroups. The pinned Tau Ceti library proves these in
`TauCeti/NumberTheory/NumericalSemigroup/{Basic,Apery,Symmetric,TwoGenerator}.lean`, and this
roadmap states everything on its definitions `AddSubmonoid.IsNumericalSemigroup`,
`AddSubmonoid.numericalGenus`, `AddSubmonoid.numericalConductor`,
`AddSubmonoid.numericalFrobenius`, `AddSubmonoid.numericalMultiplicity`, `AddSubmonoid.aperySet`
and `AddSubmonoid.IsSymmetricNumericalSemigroup`. Mathlib's `frobeniusNumber_pair` and Tau
Ceti's `TauCeti/NumberTheory/FrobeniusNumber.lean` treat the Frobenius number of generators, and
Tau Ceti's `AddSubmonoid.isSymmetricNumericalSemigroup_closure_pair` proves the symmetry of
two-generator semigroups.

With these library facts, 1.1–1.4 and 2.1 are consequences of Tau Ceti and not targets, and 3.2
follows from the definitions by induction on the genus and is not a target: `Suggested.lean`
proves them, together with the step `exists_add_mem_pseudoFrobeniusSet` of 1.3, from the
declarations named in their sections. The targets are 2.2, 2.3, 3.1, 4.1, 4.2 and 4.3.

This roadmap owns the pseudo-Frobenius set and the type, the description through Apéry sets and
the three inequalities of Layer 1, the characterizations of symmetric, pseudo-symmetric and
almost symmetric semigroups through the pseudo-Frobenius set and the genus, irreducibility with
its classification and the decomposition into irreducibles, and the ring-theoretic Layer 4: the
socle of `k[S]/(tⁿ)`, its self-injectivity and Kunz's theorem for `k[S]`.

Outside the scope: Wilf's conjecture and its proved cases; the embedding dimension; Kunz
coordinates and polyhedra; Arf, saturated and telescopic semigroups; complete intersections and
Herzog's theorem on three-generated semigroups; the canonical ideal and the almost Gorenstein
property of `k[[S]]` (the ring-theoretic form of 2.3); Kunz rings and the ring-theoretic form of
2.2; Hilbert series and syzygies; value semigroups of curve singularities; the completion
`k[[S]]` itself; and every algorithm. Canonical modules and Cohen–Macaulay type for general local
rings belong to DeformationAndDerivedPatchingAlgebra §3.9, which states them in prose; Layer 4
uses none of them, computing the socle and self-injectivity of `k[S]/(tⁿ)` directly.

**Prior formalization.** Several public Lean collections treat numerical semigroups. None of
them proves a target of this roadmap; the closest items are these.

- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta, Apache-2.0; read at commit
  `d0ca6d1`). `MathlibExt/NumberTheory/TripathiPseudoFrobenius.lean` proves Tripathi's formula
  for the pseudo-Frobenius numbers of the semigroup generated by `a, ha + d, …, ha + kd`
  (tripathi_pseudo_frobenius_arithmetic_progression), with the pseudo-Frobenius set written
  inline as a set of natural numbers; `TwoGeneratedNumericalSemigroup.lean` proves the symmetry
  of two-generator semigroups (numericalSemigroup_two_generated_symmetric) and
  `BrauerShockley.lean` the Brauer–Shockley formula `F = max Ap − a`, both owned on main by
  ClassicalArithmeticCompletion.
- [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Google DeepMind,
  Apache-2.0; commit `2ece089`).
  `FormalConjecturesForMathlib/NumberTheory/NumericalSemigroup.lean` defines numerical
  semigroups, the conductor and the embedding dimension, and
  `FormalConjectures/Wikipedia/WilfNumericalSemigroupConjecture.lean` states Wilf's conjecture
  and its case of embedding dimension at most three, with `sorry`.
- [solved-conjectures](https://github.com/1337isnot1337/solved-conjectures) (MIT; commit
  `523f5e1`). `lean/Conjectures/ChappelonRamirezStamateLeafType.lean` defines pseudo-Frobenius
  numbers and the type of a submonoid of `ℕ`, like this roadmap as integers (through a predicate
  `0 ≤ x ∧ x.toNat ∈ S` and positive `s`), and computes them for one semigroup of genus 66 and
  type 33, a counterexample to a conjecture of Chappelon, Ramírez Alfonsín and Stamate; the
  `AlmironMoyanoWilf*` files treat semimodules over two-generator semigroups.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; commit `9f6270b`).
  `LeanPool/FelConjecture/Solution.lean` proves Fel's conjecture on the syzygies of the semigroup
  ring through the Hilbert series of a numerical semigroup.

Not there: the description of pseudo-Frobenius numbers through Apéry sets for a general
semigroup, the type bounds, the symmetry classes through the pseudo-Frobenius set, irreducibility,
and every ring-theoretic statement of Layer 4. The certified algorithms of Bartoletti, Bonzio and
Ferrara in Rocq compute, by their abstract, gaps, Apéry sets, multiplicity, conductor and
Frobenius number. Apart from a copy of the Tripathi file in math-proof/lemma, the repositories
math-proof/lemma, Arthur742Ramos/Math-Formalization, leanprover/cslib, cslib-frontier, physlib,
bjbraams/lean-CA, lean-CKMA, lean-NASC, or4nge19/MCMC and or4nge19/SpinGlass contain nothing on
numerical semigroups. The four new definitions here are written in the shape of the Tau Ceti
files above.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/MonoidAlgebra/Defs.lean`: `AddMonoidAlgebra k M` and
  `AddMonoidAlgebra.single`, the semigroup ring and its monomials.
- `Mathlib/RingTheory/FiniteType.lean`: `AddMonoidAlgebra.finiteType_of_fg` (for a commutative
  ring `R` and a finitely generated additive monoid `M`, `AddMonoidAlgebra R M` is a finitely
  generated `R`-algebra) and `Algebra.FiniteType.isNoetherianRing` (a finitely generated algebra
  over a Noetherian commutative ring is Noetherian). Used in 4.3.
- `Mathlib/Algebra/Module/Injective.lean`: `Module.Injective`, `Module.Baer` and
  `Module.Baer.injective` (Baer's criterion). Used in 4.2 and 4.3.
- `Mathlib/LinearAlgebra/Dimension/Finrank.lean`: `Module.finrank`. `Mathlib/Data/Set/Card.lean`:
  `Set.ncard`, `Set.ncard_le_ncard_of_injOn`, `Set.ncard_prod`. Used in Layers 1 and 4.

### From Tau Ceti

- `TauCeti/NumberTheory/NumericalSemigroup/Basic.lean`: the definitions
  `AddSubmonoid.IsNumericalSemigroup`, `AddSubmonoid.numericalGaps`,
  `AddSubmonoid.numericalGenus`, `AddSubmonoid.numericalConductor`,
  `AddSubmonoid.numericalFrobenius` (`C − 1`) and `AddSubmonoid.numericalMultiplicity`;
  `AddSubmonoid.numericalFrobenius_add_one` (`F + 1 = C`),
  `AddSubmonoid.mem_of_numericalConductor_le` and
  `AddSubmonoid.IsNumericalSemigroup.lt_numericalConductor_of_notMem` (for a numerical `S`,
  `[C, ∞) ⊆ S` and every gap is below `C`), `AddSubmonoid.numericalConductor_sub_one_notMem`
  (`C − 1 ∉ S` when `C ≠ 0`), `AddSubmonoid.numericalConductor_sub_one_sub_notMem`
  (`C − 1 − s ∉ S` for `s ∈ S`, `s < C`), `AddSubmonoid.ncard_inter_Iio_add_numericalGenus`
  (`n(S) + g(S) = C`, for every submonoid), `AddSubmonoid.numericalMultiplicity_mem` and
  `AddSubmonoid.numericalMultiplicity_pos` (for a numerical `S`). Used in Layers 1 and 2.
- `TauCeti/NumberTheory/NumericalSemigroup/Apery.lean`: `AddSubmonoid.aperySet`;
  `AddSubmonoid.mem_aperySet_iff_sub_notMem`, `AddSubmonoid.zero_mem_aperySet` (for `n ≠ 0`),
  `AddSubmonoid.finite_aperySet` (for `n ∈ S`), `AddSubmonoid.IsNumericalSemigroup.ncard_aperySet`
  (`Ap(S, n)` has `n` elements, for numerical `S` and `n ∈ S`),
  `AddSubmonoid.existsUnique_mem_aperySet_mul_add_eq` and `AddSubmonoid.closure_insert_aperySet`
  (for `0 ≠ n ∈ S`), `AddSubmonoid.IsNumericalSemigroup.isGreatest_aperySet` (`max Ap(S, n) =
  C + n − 1`, for numerical `S` and `n ≠ 0`). Used in Layers 1 and 4.
- `TauCeti/NumberTheory/NumericalSemigroup/Symmetric.lean`:
  `AddSubmonoid.IsSymmetricNumericalSemigroup`;
  `AddSubmonoid.isSymmetricNumericalSemigroup_iff_forall_int` (symmetry as `F − x ∈ S` for every
  integer `x ∉ S`, with no separate hypothesis) and
  `AddSubmonoid.IsNumericalSemigroup.isSymmetricNumericalSemigroup_iff_forall_mem_aperySet` (for
  numerical `S` and `0 ≠ n ∈ S`, symmetry iff `w ↦ C + n − 1 − w` maps `Ap(S, n)` to itself). Used
  in Layers 2, 3 and 4.
- `TauCeti/Algebra/Module/Injective/SelfInjective.lean`: `Function.Bijective.moduleInjective_self`
  (an algebra over a field with a `k`-bilinear form `B` satisfying `B(xy, z) = B(x, yz)` whose flip
  is bijective is self-injective). Used in 4.2.
- `TauCeti/RingTheory/LocalRing/Socle.lean`:
  `TauCeti.IsLocalRing.isSimpleModule_torsionBySet_maximalIdeal_of_injective` (a commutative
  local Artinian self-injective ring has simple annihilator of its maximal ideal), proved through
  `TauCeti.IsLocalRing.mem_span_singleton_of_mem_torsionBySet` (in a commutative local
  self-injective ring every nonzero principal ideal contains that annihilator). Used in 4.2.
- `TauCeti/RingTheory/IwanagaGorenstein.lean`:
  `TauCeti.IsIwanagaGorenstein.of_exists_hasInjectiveDimensionLE` (a commutative Noetherian ring
  whose regular module has finite injective dimension is Iwanaga–Gorenstein) and
  `TauCeti.IsIwanagaGorenstein.quotient_span_singleton` (for a commutative Iwanaga–Gorenstein `R`
  and a nonzerodivisor `x`, `R/(x)` is Iwanaga–Gorenstein). Used in 4.3.
- `TauCeti/RingTheory/SimpleModule/Socle.lean`: `TauCeti.socle R M`, the supremum of the simple
  submodules of an `R`-module `M`. Used in 4.1.
- `TauCeti/RingTheory/IwanagaGorenstein.lean`: `TauCeti.IsIwanagaGorenstein A`, a ring that is
  left and right Noetherian with `HasInjectiveDimensionLE` of the regular module for some `n` on
  both sides. Used in 4.3.

## References

- Abdallah Assi and Pedro A. García-Sánchez, *Numerical semigroups and applications*,
  arXiv:1411.6093 (version 1). §1: the definition of `PF(S)` and `t(S)`, Propositions 21, 22 and
  26, Corollaries 24 and 27, Examples 23; §2: Lemma 39, Theorem 40, Propositions 41 and 43,
  Corollaries 44, 48 and 51, Example 52; §2.1: Theorem 54.
- Hirokatsu Nari, *Symmetries on almost symmetric numerical semigroups*, arXiv:1111.6211;
  Semigroup Forum 86 (2013), 140–154. Proposition 2.2, Proposition-Definition 2.3, Theorem 2.4.
- Meral Süer and Mehmet Yeşil, *Symmetric and pseudo-symmetric numerical semigroups via Young
  diagrams and their semigroup rings*, arXiv:2011.08540. §1 and the proofs of Corollaries 5.1
  and 5.2, where Kunz's theorem and the theorem of Barucci, Dobbs and Fontana are recalled.
- The Stacks project, Lemma 10.112.4 (Tag 00OK) and Section 47.21, Gorenstein rings: Definition
  47.21.1 (Tag 0DW7), Lemmas 47.21.3 (Tag 0AWX), 47.21.6 (Tag 0HB2) and 47.21.7 (Tag 0BJJ).
- Massimo Bartoletti, Stefano Bonzio and Marco Ferrara, *Certified algorithms for numerical
  semigroups in Rocq*, arXiv:2505.23205.
- Ernst Kunz, *The value-semigroup of a one-dimensional Gorenstein ring*, Proc. Amer. Math. Soc.
  25 (1970), no. 4, 748–751.
- Attributions made in prose without a locator: V. Barucci and R. Fröberg
  (almost symmetric semigroups, 1997); J. C. Rosales and P. A. García-Sánchez, *Numerical
  Semigroups* (Springer, 2009).
