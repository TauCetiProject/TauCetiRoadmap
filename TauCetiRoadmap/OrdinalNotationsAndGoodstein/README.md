# Roadmap: ordinal notations and Goodstein sequences

**Summary.** Write a natural number `n` in hereditary base `b`: as a sum of powers of `b` with
coefficients below `b`, every exponent written in the same way. Replacing `b` by `ω` turns this
into an ordinal below `ε₀` in Cantor normal form, and replacing `b` by any `c ≥ b` turns it into
another natural number, the base change of `n`. This roadmap develops that correspondence on
Mathlib's ordinal notations below `ε₀` and uses it for Goodstein sequences: change the base,
subtract one, repeat.

The roadmap defines the hereditary base-`b` notation of `n` as a Mathlib ordinal notation, the
evaluation of a notation at a natural number, the Hardy hierarchy along Mathlib's fundamental
sequences, and the Goodstein and weak Goodstein sequences for an arbitrary schedule of bases.
Its headline theorems are these.

- Goodstein's theorem: for every non-decreasing schedule of bases `f 0 ≤ f 1 ≤ …` and every
  starting value `m`, the Goodstein sequence (term `i` written in hereditary base `f i`, the base
  replaced by `f (i + 1)`, one subtracted) is `0` from some term on. The same holds for the weak
  Goodstein sequence, which writes only the digits in base `f i`.
- Cichoń's length formula: started in base `k ≥ 2` with the bases `k, k + 1, k + 2, …`, the
  Goodstein sequence of `m` is `0` exactly from term `H_α(k) − k` on, where `α` is the ordinal of
  the hereditary base-`k` notation of `m` and `H_α` is its Hardy function.
- For ordinals `α`, `β` below `ε₀` such that `ω^e` divides `α`, where `ω^e` is the leading
  power of `β` (no term of `α` is absorbed by `β`), `H_(α+β) = H_α ∘ H_β`. For every `α` below
  `ε₀`, `H_α` is strictly increasing and Mathlib's fast-growing function `F_α` is bounded by
  `H_(ω^α)`, with `H_(ω^k)(n) + 1 = F_k(n + 1)` at finite `k`.

For `m = 4` the formula gives `3 · 2^402653211 − 3` steps. That Goodstein's theorem cannot be
proved in Peano arithmetic (Kirby and Paris, 1982) is background here and is not a target.

The roadmap builds on Mathlib's Cantor normal form notations below `ε₀` (their order and
arithmetic), its fundamental sequences and its fast-growing hierarchy, and on Mathlib's base-`b`
digits for the weak sequence. It does not use another roadmap.

Layer 1 builds the hereditary notation, its evaluation and the invariance of the notation under
base change. Layer 2 defines the Hardy hierarchy and proves additivity, monotonicity and the
comparison with Mathlib's fast-growing hierarchy. Layer 3 defines Goodstein sequences and proves
their termination, the invariance of the Hardy value under a Goodstein step, Cichoń's length
formula and the weak Goodstein theorem.

## Conventions

- Ordinals below `ε₀` are Mathlib's notations `ONote`: `ONote.oadd e q t` stands for
  `ω ^ e * q + t` with `q : ℕ+`, its ordinal is `ONote.repr`, `ONote.NF` says it is in Cantor
  normal form, and `<` on `ONote` compares the ordinals. Below, `ω ^ e` is `ONote.oadd e 1 0`.
- Fundamental sequences are Mathlib's `ONote.fundamentalSequence`; `λ[n]` is its `n`-th term for
  a limit notation `λ`. On notations in normal form: `(ξ + ω ^ e * q)[n]` keeps `ξ` and the
  first `q − 1` copies of `ω ^ e` and replaces the last copy by `(ω ^ e)[n]`,
  `(ω ^ (β + 1))[n] = ω ^ β * (n + 1)`, and
  `(ω ^ λ)[n] = ω ^ (λ[n])`. In particular `ω[n] = n + 1`, not `n`. These are the fundamental
  sequences of Wilken (§1); Cichoń's `α[k]` is this `α[k − 1]` (Wilken, footnote 2).
- The Hardy hierarchy `hardy` is `H_0 n = n`, `H_(α+1) n = H_α (n + 1)` and `H_λ n = H_(λ[n]) n`
  for limits `λ` (Wilken (5)), along the fundamental sequences above. With these sequences
  `H_ω n = 2 n + 1`; with `ω[n] = n` it would be `2 n`.
- `ONote.fastGrowing` is Mathlib's: `F_0 = succ`, `F_(α+1) n = (F_α)^[n] n`, `F_λ n = F_(λ[n]) n`
  along the same sequences, so `F_ω n = F_(n+1) n`.
- The predecessor at `n` of a notation, used in routes: `P_n 0 = 0`, `P_n (α + 1) = α`, and
  `P_n λ = P_n (λ[n])` for limits. For a notation `α ≠ 0` in normal form,
  `H_α n = H_(P_n α) (n + 1)` (by induction on `α`: the limit steps keep `n`, the successor
  step moves to `n + 1`). Write `β ⇒_n γ` when `γ` is reached from `β` by finitely many steps,
  each replacing a successor by its predecessor or a limit `μ` by `μ[n]`.
- For `b ≥ 2`, `hereditaryNote b n` peels off the largest power `b ^ k ≤ n`; for `b ≤ 1` it is
  by definition the finite notation `n` (`ONote.ofNat n`). Layer 1 states 1.1 and 1.3 for every
  `b` and 1.2 for `b ≥ 2`. `noteEval b` replaces every `ω` by `b`.
- A base schedule is a function `f : ℕ → ℕ`; term `i` of the Goodstein sequence is read in base
  `f i`. The classical sequence is `f i = i + 2`: term `0` is `m` in base `2`. A step subtracts
  one in `ℕ`, and the hereditary notation and the evaluation of `0` are `0`, so once a term is
  `0` every later term is `0`. "The sequence is `0` from term `j` on" means
  `goodstein f m i = 0` for every `i ≥ j`. Caicedo's Goodstein function counts terms from `1`;
  his `G(n)` is the first such `j` plus one.

## Layer 1: Hereditary base notation

### 1.1 The notation and its evaluation

Define `hereditaryNote b n : ONote` as the finite notation `ONote.ofNat n` for `b ≤ 1`, and for
`b ≥ 2` by `hereditaryNote b 0 = 0` and, for `n ≥ 1`, with `k = Nat.log b n`,
`hereditaryNote b n = ONote.oadd (hereditaryNote b k) q (hereditaryNote b r)` where
`q = n / b ^ k` (as an element of `ℕ+`) and `r = n % b ^ k`. Define `noteEval b : ONote → ℕ`
by `noteEval b 0 = 0` and `noteEval b (ONote.oadd e q t) = b ^ (noteEval b e) * q + noteEval b t`.

Prove, for every `b` and `n`, that `hereditaryNote b n` is in normal form (`nf_hereditaryNote`)
and that `noteEval b (hereditaryNote b n) = n` (`noteEval_hereditaryNote`) (Rathjen, Lemma 2.3(i),
p. 6, for `b ≥ 2`; Caicedo, Lemma 2.4, p. 389). (Proved here.) Route: strong induction on `n`,
proving 1.1 together with 1.3. For `b ≤ 1` the notation is `ONote.ofNat n`, in normal form
(`ONote.nf_ofNat`), and for `n ≥ 1` it is `ONote.oadd 0 n 0`, with value `b ^ 0 * n = n`. For `b ≥ 2` and
`n ≥ 1`: `b ^ k ≤ n < b ^ (k + 1)` (`Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`), so
`1 ≤ q < b` and `r < b ^ k`; the value is `b ^ k * q + r = n` by the induction hypothesis for `k`
and `r` (both below `n`: `Nat.log_lt_self`). For normal form, the tail `hereditaryNote b r` is
`0` or has leading exponent `hereditaryNote b (Nat.log b r)` with `Nat.log b r < k`, which is
below `hereditaryNote b k` by 1.3 for numbers below `n`; with `ONote.NF.oadd` and
`ONote.NF.below_of_lt'` this gives `NF`.

**Checks.**
- `hereditaryNote 3 34` is `ω ^ ω + ω * 2 + 1` (`34 = 3 ^ 3 + 3 * 2 + 1`), as in Rathjen's
  example after Definition 2.1; `hereditaryNote 2 266` is `ω ^ ω ^ (ω + 1) + ω ^ (ω + 1) + ω`,
  and `noteEval 3` of it is `443426488243037769948249630619149892887`, Caicedo's `R_2(266)`.
- `hereditaryNote 1 5` is the finite notation `5`, and `noteEval 1` of it is `5`.

### 1.2 Base change does not change the notation

Prove that for `2 ≤ b ≤ c` and every `n`,
`hereditaryNote c (noteEval c (hereditaryNote b n)) = hereditaryNote b n`
(`hereditaryNote_noteEval_of_le`): the base change of `n` from `b` to `c`, written in hereditary
base `c`, has the notation of `n` in base `b` (Wilken, §1, p. 1: the base change from `k` to `l`
is `G_l` of the notation; it is the first equality in the proof of Rathjen, Theorem 2.5, p. 7).
(Proved here.) Route: strong induction on `n`. For `n ≥ 1` write
`hereditaryNote b n = ONote.oadd e q t` with `e`, `t` the notations of `k = Nat.log b n` and `r`,
and let `K = noteEval c e`, `R = noteEval c t`, `N = c ^ K * q + R`. By the induction hypothesis
`hereditaryNote c K = e` and `hereditaryNote c R = t`. Since `t` is below `ω ^ e`, 1.3 in base `c`
gives `R < c ^ K` (the notation of `c ^ K` is `ω ^ e`). As `1 ≤ q < b ≤ c`,
`c ^ K ≤ N < c ^ (K + 1)`, so `Nat.log c N = K`, `N / c ^ K = q` and `N % c ^ K = R`, and the
defining equation gives `hereditaryNote c N = ONote.oadd e q t`.

**Checks.**
- The hypothesis `2 ≤ b` is needed: for `b = 1`, `c = 2`, `n = 2`, the left side is the
  notation `ω` of `2` in base `2`, the right side the finite notation `2`.
- The hypothesis `b ≤ c` is needed: for `b = 3`, `c = 2`, `n = 2`, the same two notations occur.

### 1.3 The notation is strictly increasing

Prove that for every `b`, `hereditaryNote b m < hereditaryNote b n ↔ m < n`
(`hereditaryNote_lt_hereditaryNote_iff`) (Rathjen, Lemma 2.3(iv), p. 6, for `b ≥ 2`; Wilken,
§1, p. 1, where the inverse map is an order isomorphism). (Proved here.) Route: for `b ≤ 1` the
notations are the finite notations and `ONote.repr_ofNat` applies. For `b ≥ 2`, show `m < n`
implies the strict inequality, by strong induction on `n` jointly with 1.1; the converse follows,
since `m = n` gives equal notations and `n < m` the reverse inequality. If `m = 0` use
`ONote.oadd_pos`. Otherwise compare `Nat.log b m` with `Nat.log b n`: if smaller, the leading
exponents compare by the induction hypothesis and `ONote.oadd_lt_oadd_1` applies; if equal, the
leading coefficients satisfy `m / b ^ k ≤ n / b ^ k`, and either they differ
(`ONote.oadd_lt_oadd_2`) or the remainders satisfy `m % b ^ k < n % b ^ k`
(`ONote.oadd_lt_oadd_3` with the induction hypothesis).

Together with 1.2: for `2 ≤ b ≤ c`, the base change `n ↦ noteEval c (hereditaryNote b n)` is
strictly increasing (both sides of `m < n` keep their notations in base `c`).

### Examples

- The base change of `4 = 2 ^ 2` from `2` to `3` is `27`, whose base-3 notation is `ω ^ ω`, the
  base-2 notation of `4`; the base-3 notation of `26 = 27 − 1` is `ω ^ 2 * 2 + ω * 2 + 2`, below
  `ω ^ ω`.

### Dependencies

Mathlib only: `ONote`, `ONote.ofNat`, `ONote.nf_ofNat`, `ONote.NF`, `ONote.oadd_lt_oadd_1`,
`ONote.oadd_lt_oadd_2`, `ONote.oadd_lt_oadd_3`, `ONote.oadd_pos`, `ONote.repr_ofNat`,
`ONote.NF.below_of_lt'`, `Nat.log`, `Nat.log_lt_self`, `Nat.pow_log_le_self`,
`Nat.lt_pow_succ_log_self`.

## Layer 2: The Hardy hierarchy along Mathlib's fundamental sequences

### 2.1 The Hardy functions and their additivity

Define `hardy : ONote → ℕ → ℕ` by recursion along `ONote.fundamentalSequence`, as
`ONote.fastGrowing` is defined: `id` at `0`, `n ↦ hardy a (n + 1)` when the notation is the
successor of `a`, and `n ↦ hardy (λ[n]) n` at a limit.

Prove that for notations `α`, `β` in normal form such that `ω ^ e` divides `α` (as ordinals)
whenever `β = ONote.oadd e k t`, `hardy (α + β) = hardy α ∘ hardy β` (`hardy_add`) (Caicedo,
Corollary 1.15, p. 387, states it for `α ≥ β`; the pair `α = ω + 1`, `β = ω` of the Check gives the
same values `3` and `5` with the Hardy functions of Caicedo's Definition 1.13, so the hypothesis
here is divisibility). (Proved here.) Route: first a lemma on fundamental sequences. For such `α` and `β ≠ 0`,
if `β` is the successor of `β'` then `α + β` is the successor of `α + β'`, and if `β` is a limit
with sequence `g` then `α + β` is a limit with sequence `n ↦ α + g n`. Proof by induction on `α`,
unfolding `ONote.add` and `ONote.fundamentalSequence`: when the last term of `α` is `ω ^ e * q`
it merges with the leading term `ω ^ e * k` of `β` into `ω ^ e * (q + k)`, whose sequence keeps
the first `q + k − 1` copies of `ω ^ e`; otherwise the terms of `β` follow those of `α`. The
divisibility hypothesis passes to `β'` and to every `g n`, whose leading exponents are at most `e`
(`Ordinal.opow_dvd_opow`). Then induct on `β` (well-founded on `ONote`): at `β = 0` both sides
are `hardy α` (`α + 0 = α` for `α` in normal form, by `ONote.repr_add` and `ONote.repr_inj`); at
a successor `H_(α+β) n = H_(α+β') (n + 1) = H_α (H_β' (n + 1)) = H_α (H_β n)`; at a limit
`H_(α+β) n = H_(α + g n) n = H_α (H_(g n) n) = H_α (H_β n)`. Normal form of `β'` and `g n` is
`ONote.fundamentalSequence_has_prop`.

**Checks.**
- `H_ω n = 2 n + 1` (from `ω[n] = n + 1`), and `H_(ω^2) n = 2 ^ (n + 1) * (n + 1) − 1`: the
  values at `n = 0, 1, 2, 3` are `1, 7, 23, 63`.
- The divisibility hypothesis is needed and `α ≥ β` is not enough: for `α = ω + 1`, `β = ω`,
  `α + β = ω * 2` and `H_(ω*2) 0 = 3`, while `H_α (H_β 0) = H_(ω+1) 1 = 5`.

### 2.2 Hardy functions are strictly increasing

Prove that for every notation `α` in normal form, `hardy α` is strictly increasing
(`hardy_strictMono`); in particular `n ≤ hardy α n` (`StrictMono.id_le`). (Proved here.) Route:
induction on `α`. The case `0` is the identity, and the successor case is
`H_(α+1) (n + 1) = H_α (n + 2) > H_α (n + 1) = H_(α+1) n`. For a limit `λ` two facts are used.
(a) Bachmann property: `λ[n + 1] ⇒_n λ[n]`. Induct on `λ` along the cases of
`ONote.fundamentalSequence`. For `ξ + ω ^ e * q` with a non-zero tail, the steps act on the tail
(the definition keeps the leading term), so the tail's chain lifts. For `ω ^ (β + 1)` the claim is
`ω ^ β * (n + 2) ⇒_n ω ^ β * (n + 1)`: the last copy of `ω ^ β` is taken down to `0`, since every
notation reaches `0` by such steps (each step lowers the ordinal). For `ω ^ μ` with `μ` a limit,
`μ[n + 1] ⇒_n μ[n]` by induction, and `β ⇒_n γ` implies `ω ^ β ⇒_n ω ^ γ`: a limit step on `β` is
one step on `ω ^ β`, and a successor step `δ + 1 → δ` becomes
`ω ^ (δ + 1) → ω ^ δ * (n + 1) ⇒_n ω ^ δ` by removing copies of `ω ^ δ`. The case with a
coefficient above `1` is the same with a fixed leading term. (b) If `β ⇒_n γ` through notations
below `λ`, then `H_γ n ≤ H_β n`: a limit step keeps the value by definition, and a successor step
gives `H_(δ+1) n = H_δ (n + 1) ≥ H_δ n` by the induction hypothesis for `δ < λ`. Then
`H_λ (n + 1) = H_(λ[n+1]) (n + 1) > H_(λ[n+1]) n ≥ H_(λ[n]) n = H_λ n`.

### 2.3 Comparison with Mathlib's fast-growing hierarchy

Prove that for every `k` and `n`,
`hardy (ω ^ k) n + 1 = ONote.fastGrowing k (n + 1)` (`hardy_omega_opow_natCast`), and that for
every notation `α` in normal form and every `n`, `ONote.fastGrowing α n ≤ hardy (ω ^ α) n`
(`fastGrowing_le_hardy`) (the first is the case `α < ω` of Caicedo, Theorem 1.14(1), p. 387,
whose fast-growing functions agree with Mathlib's at finite indices). (Proved here.)

Route for the identity, by induction on `k`. At `k = 0`, `H_1 n = n + 1` and `F_0 (n + 1) = n + 2`.
The notation `k + 1` is the successor of `k`, so `(ω ^ (k + 1))[n] = ω ^ k * (n + 1)`, and
`ω ^ k * (j + 1) = ω ^ k * j + ω ^ k` satisfies the hypothesis of 2.1; hence
`H_(ω^(k+1)) n = (H_(ω^k))^[n + 1] n`. The induction hypothesis
`H_(ω^k) x + 1 = F_k (x + 1)` iterates to `(H_(ω^k))^[j] n + 1 = (F_k)^[j] (n + 1)`, and
`(F_k)^[n + 1] (n + 1) = F_(k+1) (n + 1)` is `ONote.fastGrowing_succ`.

Route for the inequality, by induction on `α`. At `0` both sides are `n + 1`. If `α` is the
successor of `α'`, `F_α n = (F_α')^[n] n` (`ONote.fastGrowing_succ`) and, as above,
`H_(ω^α) n = (H_(ω^α'))^[n + 1] n`. With `h = H_(ω^α')`, the induction hypothesis `F_α' ≤ h`
and the monotonicity of `h` (2.2) give `(F_α')^[j] n ≤ h^[j] n` by induction on `j`, and
`h^[n] n ≤ h^[n + 1] n` since `x ≤ h x` (2.2). At a limit,
`F_α n = F_(α[n]) n ≤ H_(ω^(α[n])) n = H_(ω^α) n` (`ONote.fastGrowing_limit`; the fundamental
sequence of `ω ^ α` is `n ↦ ω ^ (α[n])`).

**Checks.**
- `F_2 (n + 1) = 2 ^ (n + 1) * (n + 1)` (Mathlib's `ONote.fastGrowing_two`) and
  `H_(ω^2) n + 1` agree: `2, 8, 24, 64` at `n = 0, 1, 2, 3`.
- The identity fails beyond finite exponents: `H_(ω^ω) 1 = H_(ω^2) 1 = 7`, while
  `F_ω 2 = F_3 2 = 2048`. At a limit Mathlib's `F_ω n` is `F_(n+1) n`, while the fast-growing
  functions of Caicedo (Definition 1.7, p. 385) have `f_ω n = f_n n`; with those,
  `f_ω 2 = f_2 2 = 8 = H_(ω^ω) 1 + 1`.

### Examples

- `H_(ω^3) 2 = 3 · 2^402653211 − 1`: iterate `x ↦ 2 ^ (x + 1) * (x + 1) − 1` three times from
  `2`, through `23` and `402653183 = 3 · 2^27 − 1`.

### Dependencies

Layer 1 is not used. Mathlib: `ONote.fundamentalSequence`, `ONote.fundamentalSequence_has_prop`,
`ONote.fastGrowing`, `ONote.fastGrowing_succ`, `ONote.fastGrowing_limit`, `ONote.repr_add`,
`ONote.repr_inj`, `Ordinal.opow_dvd_opow`, `StrictMono.id_le`. 2.2 uses 2.1's lemma on
fundamental sequences of sums; 2.3 uses 2.1 and 2.2.

## Layer 3: Goodstein sequences

### 3.1 Goodstein's theorem

Define `goodstein f m : ℕ → ℕ` by `goodstein f m 0 = m` and
`goodstein f m (i + 1) = noteEval (f (i + 1)) (hereditaryNote (f i) (goodstein f m i)) − 1`.

Prove that for every non-decreasing `f` and every `m` there is `k` with `goodstein f m i = 0`
for all `i ≥ k` (`goodstein_eventually_zero`) (Goodstein, 1944, as stated in Rathjen,
Definition 2.4 and Theorem 2.5, p. 7, for non-decreasing `f` with `f 0 ≥ 2`; the classical case
`f i = i + 2` is Caicedo, Theorem 1.6, p. 384). The statement here drops `f 0 ≥ 2`. (Proved
here.) Route: (i) a term `0` stays `0` (Conventions). (ii) If `f i ≤ 1`, the notation of `x` in
base `f i` is the finite notation `x` (by definition), whose value in any base is `x`, so the step is
`x ↦ x − 1`. (iii) If `2 ≤ f i ≤ f (i + 1) = c` and `x = goodstein f m i ≥ 1`, let
`y = noteEval c (hereditaryNote (f i) x)`; then `hereditaryNote c y = hereditaryNote (f i) x`
(1.2), and `goodstein f m (i + 1) = y − 1 < y` gives
`hereditaryNote c (goodstein f m (i + 1)) < hereditaryNote (f i) x` (1.3). (iv) As `f` is
non-decreasing, either `f i ≤ 1` for all `i`, and then term `i` is `m − i` by (ii), or there is
`i₀` with `f i ≥ 2` for all `i ≥ i₀`; from `i₀` on, while the terms are non-zero their notations
in the bases `f i` strictly decrease by (iii), which a well-founded order on `ONote` (through
`ONote.repr` and `Ordinal.lt_wf`) allows only finitely often.

**Checks.**
- With `f i = i + 2`: from `3` the terms are `3, 3, 3, 2, 1, 0` (Caicedo, after Definition 1.4);
  from `4` they begin `4, 26, 41, 60, 83, 109, 139, 173`; from `19` they begin `19`,
  `7625597484990 = 3 ^ 27 + 3`, `4 ^ 256 + 3`.
- The schedule must be non-decreasing: for `f = 2, 2, 4, 2, 4, …` (that is `f 0 = 2`, then `2`
  at odd and `4` at even positive indices) the sequence from `3` is `3, 2, 3, 2, …` and never
  reaches `0`.

### 3.2 A Goodstein step keeps the Hardy value

Prove that for `b ≥ 2` and `n ≥ 1`, with `α = hereditaryNote b n` and
`n' = noteEval (b + 1) α − 1`, `hardy α b = hardy (hereditaryNote (b + 1) n') (b + 1)`
(`hardy_goodstein_step`) (Wilken, Lemma 1.1, p. 2, after Cichoń's Lemma 2: the collapse to base
`b + 1` commutes with the predecessor). (Proved here.) Route: by Conventions,
`H_α b = H_(P_b α) (b + 1)`, and by 1.2, `α = hereditaryNote (b + 1) (noteEval (b + 1) α)`. So
it suffices to prove, for `c ≥ 2` and `N ≥ 1`, that
`hereditaryNote c (N − 1) = P_(c−1) (hereditaryNote c N)`, by strong induction on `N`. Write
`hereditaryNote c N = ONote.oadd e q t` with `N = c ^ K * q + T`.
- If `t ≠ 0`: `N − 1 = c ^ K * q + (T − 1)`, whose notation is `ONote.oadd e q` of the
  notation of `T − 1`; and `P_(c−1)` acts on the tail, by the definition of the fundamental
  sequence of `ONote.oadd e q t`. Use the induction hypothesis for `T`.
- If `t = 0` and `q ≥ 2`: `N − 1 = c ^ K * (q − 1) + (c ^ K − 1)`; use the induction
  hypothesis for `c ^ K`, whose notation is `ω ^ e`.
- If `t = 0`, `q = 1`, `e = 0`: `N = 1` and both sides are `0`.
- If `t = 0`, `q = 1`, `e ≠ 0`: `N = c ^ K` with `K ≥ 1`, and
  `N − 1 = (c − 1) * c ^ (K − 1) + (c ^ (K − 1) − 1)`. By the induction hypothesis for `K` and
  for `c ^ (K − 1)`, its notation is `ONote.oadd e' (c − 1) (P_(c−1) (ω ^ e'))` with
  `e' = P_(c−1) e`. It remains to show `P_n (ω ^ e) = ω ^ e' * n + P_n (ω ^ e')` for `n ≥ 1`,
  `e ≠ 0` and `e' = P_n e`, by induction on `e`: if `e = δ + 1`,
  `(ω ^ e)[n] = ω ^ δ * (n + 1)` and the predecessor acts on the last copy of `ω ^ δ`; if `e` is a
  limit, `(ω ^ e)[n] = ω ^ (e[n])` and `P_n e = P_n (e[n])`.

**Checks.**
- The hypothesis `b ≥ 2` is needed: for `b = 1`, `n = 3`, the left side is `H_3 1 = 4` and the
  right side is `H_ω 2 = 5`.
- The hypothesis `n ≥ 1` is needed: at `n = 0` the sides are `b` and `b + 1`.

### 3.3 Cichoń's length formula

Prove that for `k ≥ 2` and all `m`, `i`,
`goodstein (fun j ↦ j + k) m i = 0 ↔ hardy (hereditaryNote k m) k − k ≤ i`
(`goodstein_eq_zero_iff`) (Wilken, §1, (4) and (6), p. 2, after Cichoń; Caicedo, Corollary 1.16,
p. 387, for the variant that subtracts before changing the base). (Proved here.) Route: let
`x_i` be the terms and `L i = hardy (hereditaryNote (i + k) x_i) (i + k)`. By 3.2,
`L (i + 1) = L i` while `x_i ≠ 0`. By 3.1 there is a least `j` with `x_j = 0`; then
`x_i ≠ 0` for `i < j` and `x_i = 0` for `i ≥ j`, and `L 0 = L j = H_0 (j + k) = j + k`. So
`j = hardy (hereditaryNote k m) k − k`, and the subtraction is exact because `H_α k ≥ k` (2.2).

**Checks.**
- With `k = 2`, the first index of `0` for `m = 0, 1, 2, 3` is `0, 1, 3, 5`, and
  `H_α 2 − 2` for the notations `0, 1, ω, ω + 1` gives the same values.
- The hypothesis `k ≥ 2` is needed: for `k = 1` and `m = 3` the terms are `3, 2, 2, 1, 0`, the
  first `0` at index `4`, while `H_3 1 − 1 = 3`; for `k = 0` and `m = 5` the first `0` is at
  index `7`, while `H_5 0 = 5`.

### 3.4 The weak Goodstein theorem

Define `weakGoodstein f m : ℕ → ℕ` by `weakGoodstein f m 0 = m` and
`weakGoodstein f m (j + 1) = Nat.ofDigits (f (j + 1)) (Nat.digits (f j) x) − 1` with
`x = weakGoodstein f m j`: the digits of `x` in base `f j` are read in base `f (j + 1)`, and one
is subtracted.

Prove that for every non-decreasing `f` and every `m` there is `k` with `weakGoodstein f m i = 0`
for all `i ≥ k` (`weakGoodstein_eventually_zero`) (Abrial, §2, for `f j = j + 2`). The statement
here is for every non-decreasing schedule. (Proved here.) Route:
for `c ≥ 2` let `o_c y` be the ordinal `ω ^ (L − 1) * d_(L−1) + … + ω * d_1 + d_0` of the base-`c`
digits `d_0, …, d_(L−1)` of `y` (`Nat.digits`, least significant first), that is
`o_c 0 = 0` and `o_c y = ω * o_c (y / c) + y % c`. It depends only on the digit list, and it is
strictly increasing in `y`: if `y / c < y' / c` then `ω * a + r < ω * (a + 1) ≤ ω * a'`,
otherwise the last digits decide. For `2 ≤ b ≤ c` the digits of
`Nat.ofDigits c (Nat.digits b x)` in base `c` are those of `x` in base `b`
(`Nat.digits_ofDigits`, with `Nat.digits_lt_base` and `Nat.getLast_digit_ne_zero`), so a step
with `2 ≤ f j ≤ f (j + 1)` from a non-zero term strictly lowers `o`. A step with
`f (j + 1) ≤ 1` is `x ↦ x − 1`: then `f j ≤ f (j + 1)`, `Nat.digits 0 x` is `[x]` for `x ≥ 1`
(`Nat.digits_zero_succ`), `Nat.digits 1 x` is the list of `x` ones (`Nat.digits_one`), and `Nat.ofDigits 0 [x]`, `Nat.ofDigits 1 [x]` and
`Nat.ofDigits 1` of `x` ones are all `x`. Conclude as in 3.1(iv), with `Ordinal.lt_wf`.

**Checks.**
- With `f j = j + 2` the terms from `25` begin `25, 108, 319, 717, 1423` (Abrial, §2), then
  `2569`; and
  the first index of `0` for `m = 0, …, 7` is `0, 1, 3, 5, 21, 61, 381, 2045`.

### Examples

- `m = 4`, `f i = i + 2`: the notation of `4` in base `2` is `ω ^ ω`, `(ω ^ ω)[2] = ω ^ 3`, and by
  3.3 and the Example of Layer 2 the sequence is `0` exactly from term `3 · 2^402653211 − 3` on.
  Caicedo (p. 384) gives `G(4) = 3 · 2^402653211 − 2`, counting terms from `1`.

### Dependencies

3.1: 1.1, 1.2, 1.3; Mathlib `Ordinal.lt_wf`, `ONote.repr`. 3.2: 1.1, 1.2, 1.3 and the identity
`H_α n = H_(P_n α) (n + 1)` of Conventions; Mathlib `ONote.fundamentalSequence`. 3.3: 3.1, 3.2,
2.2. 3.4: Mathlib `Nat.digits`, `Nat.ofDigits`, `Nat.digits_ofDigits`, `Nat.digits_lt_base`,
`Nat.getLast_digit_ne_zero`, `Nat.digits_zero_succ`, `Nat.digits_one`, `Ordinal.lt_wf`.

## Scope and ownership

This roadmap owns the hereditary notation `hereditaryNote`, the evaluation `noteEval`, the Hardy
hierarchy `hardy` along Mathlib's fundamental sequences, the Goodstein sequences `goodstein` and
`weakGoodstein`, and the theorems above. Mathlib owns the notations `ONote` and `NONote`, Cantor normal form for
ordinals (`Ordinal.CNF`), the fundamental sequences, and the fast-growing hierarchy with its
values `ONote.fastGrowing_zero`, `ONote.fastGrowing_one`, `ONote.fastGrowing_two` and
`ONote.fastGrowingε₀`; none is restated. Mathlib's `Mathlib/Logic/Hydra.lean` proves termination
of a multiset hydra game (a cut head regrows finitely many heads with smaller labels) as the
well-foundedness of `Relation.CutExpand`, and lists the Kirby–Paris hydra as future work; it is
not used here.

Not treated: the Kirby–Paris hydra game (it needs a type of finite rooted trees and the move
relation; its termination is proved in Lean in the repository named below); the independence of these statements from Peano arithmetic
(Kirby–Paris, Cichoń), which concerns provability; the domination of every `F_α`, `α < ε₀`, by
the Goodstein length function; generalized Goodstein sequences beyond `ε₀` (Wilken); and the
monotonicity and domination facts for Mathlib's `ONote.fastGrowing` itself.

Related formal work. In Lean, the repository `gotrevor/lean-gallery` of Trevor Morris
(Apache-2.0; commit `7b54a42` read) proves that the classical Goodstein sequence (bases
`i + 2`) reaches `0` (`LeanGallery.Logic.Goodstein.goodstein_terminates`, file
`LeanGallery/Logic/Goodstein/Statement.lean`), with its own base change `bump` on `ℕ` and its
ordinal map `toOrdinal` into `Ordinal`, and proves Kirby–Paris hydra termination for every
strategy and every regrowth schedule (`LeanGallery.Logic.Hydra.hydra_terminates`, files under
`LeanGallery/Logic/Hydra/`). It has no Hardy hierarchy, no length formula, no weak sequence and no
non-classical base schedule; 3.1 here covers every non-decreasing schedule. Outside Lean: the
Isabelle AFP entry *Implementing the Goodstein Function in λ-Calculus* (Felgenhauer, 2020) and the
entry *Nested Multisets, Hereditary Multisets, and Syntactic Ordinals* (Blanchette, Fleury and
Traytel, 2016), whose theories include Goodstein\_Sequence and Hydra\_Battle; and the Rocq
project `rocq-community/hydra-battles` (Castéran and others; hydra battles, ordinal notations
below `ε₀`, the Ketonen–Solovay machinery and the Hardy hierarchy). Abrial (arXiv:1701.01673v1)
gives a proof of the weak Goodstein theorem without ordinals and outlines its development in the
Rodin toolset.

## Exact supplier contracts

### From Mathlib

- `ONote` (`Mathlib/SetTheory/Ordinal/Notation.lean`): `ONote.oadd e q t` with `q : ℕ+`,
  `ONote.repr : ONote → Ordinal`, the order `a < b ↔ a.repr < b.repr` (`ONote.lt_def`), `ONote.NF`,
  `ONote.oadd_pos`, `ONote.oadd_lt_oadd_1` (needs `NF` of the smaller), `ONote.oadd_lt_oadd_2`
  (needs `NF` of the smaller), `ONote.oadd_lt_oadd_3`, `ONote.NF.below_of_lt'`, `ONote.repr_ofNat`,
  `ONote.repr_add` and `ONote.repr_inj` (both for `NF` arguments).
- `ONote.fundamentalSequence` and `ONote.fundamentalSequence_has_prop` (same file): for `NF` input
  the predecessor and the terms of the sequence are `NF`, below the notation, and the sequence is
  strictly increasing with supremum the notation.
- `ONote.fastGrowing`, `ONote.fastGrowing_succ`, `ONote.fastGrowing_limit`,
  `ONote.fastGrowing_two` (same file).
- `Ordinal.opow_dvd_opow`, `Ordinal.lt_wf`.
- `Nat.log`, `Nat.log_lt_self`, `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self` (needs `1 < b`)
  (`Mathlib/Data/Nat/Log.lean`); `ONote.ofNat` and its instance `ONote.nf_ofNat`.
- `Nat.digits`, `Nat.ofDigits`, `Nat.digits_ofDigits` (needs `1 < b`, digits below `b`, last
  digit non-zero), `Nat.digits_lt_base`, `Nat.digits_zero_succ`, `Nat.digits_one`
  (`Mathlib/Data/Nat/Digits/Defs.lean`), `Nat.getLast_digit_ne_zero`
  (`Mathlib/Data/Nat/Digits/Lemmas.lean`); `StrictMono.id_le`.

## References

- A. E. Caicedo, *Goodstein's function*, Revista Colombiana de Matemáticas 41 (2007), no. 2,
  381–391 (open on the journal's site): Definitions 1.3–1.5, Theorem 1.6 and the values of `G`,
  p. 384; Definition 1.7, p. 385; Definition 1.13, Theorem 1.14, Corollaries 1.15 and 1.16,
  p. 387; Lemma 2.4, p. 389.
- M. Rathjen, *Goodstein's theorem revisited*, arXiv:1405.4484v1 (2014): Definition 2.1, p. 5;
  Lemmas 2.2 and 2.3, p. 6; Definition 2.4 and Theorem 2.5 with its proof, p. 7.
- G. Wilken, *Generalizing Goodstein's theorem and Cichon's independence proof*,
  arXiv:2511.04526v2 (2025): §1, the fundamental sequences and the slow-growing collapse, p. 1;
  Lemma 1.1 and (3)–(6), p. 2.
- J.-R. Abrial, *Formal proof of the weak Goodstein theorem*, arXiv:1701.01673v1 (2016): §2.
- E. A. Cichoń, *A short proof of two recently discovered independence results using recursion
  theoretic methods*, Proceedings of the American Mathematical Society 87 (1983), 704–706.
- R. L. Goodstein, *On the restricted ordinal theorem*, Journal of Symbolic Logic 9 (1944),
  33–41.
- L. Kirby and J. Paris, *Accessible independence results for Peano arithmetic*, Bulletin of the
  London Mathematical Society 14 (1982), 285–293.
