# Roadmap: pattern races and Penney's game

**Summary.** Letters are drawn independently from one law `μ` on an alphabet, and several finite
words, the patterns, race: the race ends at the first draw after which the letters seen, appended
to a given history, end with one of the patterns, and that pattern wins. Throughout, the letters of
every pattern have positive probability, no pattern is a factor of another, and no pattern is a
suffix of the history. Everything is expressed through the correlation `c(u, v)` of two words: the
sum, over the lengths `k ≥ 1` for which the last `k` letters of `u` are the first `k` letters of
`v`, of the reciprocal of the probability of those `k` letters. It is the money held at the end of
`u` by a team of gamblers who bet at fair odds on the successive letters of `v`, one gambler
starting at each draw.

The headline theorems are these.

- *Li's linear system.* For `n ≥ 1` patterns `A_1, …, A_n` and a history `h`, the race ends
  almost surely, its length has finite mean, the winning probabilities `q_i` sum to one, and for
  every `j` the mean length of the race is `Σ_i q_i c(A_i, A_j) − c(h, A_j)`.
- *Conway's formulas.* For two patterns `A` and `B`, `c(A, A) − c(A, B)` and `c(B, B) − c(B, A)`
  are positive, and from the empty history the odds that `B` comes first are
  `c(A, A) − c(A, B)` to `c(B, B) − c(B, A)`. The mean length of the race is
  `(c(A, A) c(B, B) − c(A, B) c(B, A))/D` with `D = c(A, A) + c(B, B) − c(A, B) − c(B, A)`, and
  from any history both the odds and the mean length have closed forms.
- *Penney's game.* For a fair coin and every pattern `a_1 a_2 … a_m` of length `m ≥ 3`, the
  pattern `ā_2 a_1 … a_{m−1}`, which starts with the letter other than `a_2`, comes first with
  probability greater than `1/2`; so no pattern of length at least three beats every other. For
  `m = 3` this reply is the unique best one, and it wins with probability `7/8`, `3/4` or `2/3`.

The proofs are a fair-game identity (Layer 2) proved directly from independence, without a
general optional stopping theorem, and a combinatorial inequality between correlations of binary
words (Layer 5). The case of one pattern and the empty history is the classical formula
`c(A, A)` for the mean waiting time of a single word, which is not a headline here. The roadmap
builds on Mathlib's independence and product measures and on its lemmas on prefixes and suffixes
of lists.

Layer 1 treats correlations, Layer 2 the race and its fair-game identity, Layer 3 Li's system,
Layer 4 two patterns, Layer 5 Penney's game.

## Conventions

- **Namespace.** The prototypes live in `TauCetiRoadmap.PatternRacesAndPenneysGame`.
- **Letters.** The alphabet `α` is a measurable space with measurable singletons, `μ` a measure on
  it, and `μ.real {a}` the probability of the letter `a`. The draws are `X : ℕ → Ω → α` on a
  probability space `(Ω, P)`, and `IsIIDLetters P X μ` says that they are measurable, independent
  (`iIndepFun`) and each of law `μ`. Then `μ` is a probability measure.
- **Words.** Words are lists `List α`; `u <:+ v` says that `u` is a suffix of `v` and `u <:+: v`
  that `u` is a factor (a contiguous sublist) of `v`. The empty word is a suffix and a factor of
  every word. The probability of a word is `P(w) = Π_{a ∈ w} μ.real {a}`.
- **Payoffs and correlations.** `chainPayoff μ w = Π_{a ∈ w} (μ.real {a})⁻¹`, which is `1/P(w)`
  when the letters of `w` have positive probability (Lean's `0⁻¹ = 0` otherwise), and
  `chainPayoff μ [] = 1`. The correlation `correlation μ u v`, written `c(u, v)`, is
  `Σ_{1 ≤ k ≤ min(|u|, |v|)} [u.drop (|u| − k) = v.take k] · chainPayoff μ (v.take k)`. It is not
  symmetric, and `c(u, []) = c([], v) = 0`. For a fair coin `c(u, v) = Σ_k [..] 2^k`, twice
  Conway's leading number.
- **The race.** `observed h X ω n = h ++ [X 0 ω, …, X (n − 1) ω]` is the word seen after `n`
  draws. For patterns `A : ι → List α`, `raceTime A h X ω : ℕ∞` is the least `n ≥ 1` with some
  `A i <:+ observed h X ω n`, and `⊤` if there is none; a pattern that is a suffix of the history
  does not end the race at time `0`. For an empty index type no pattern can occur and the race
  never ends, so from Layer 3 on the family is finite and nonempty. `FirstWins A h X i` is the
  event that `A i` is a suffix after some `n ≥ 1` draws and no pattern is a suffix after any `m`
  draws with `1 ≤ m < n`; its probability is `q_i`. The mean race length is
  `(∫⁻ ω, raceTime A h X ω ∂P).toReal`, finite by 2.2 under the standing hypotheses.
- **Two patterns.** For two patterns the family is `![A, B] : Fin 2 → List α`; index `0` is `A`
  and index `1` is `B`. We write `AA = c(A, A)`, `AB = c(A, B)`, `BA = c(B, A)`, `BB = c(B, B)`,
  `hA = c(h, A)`, `hB = c(h, B)` and `D = AA + BB − AB − BA`.
- **Coins.** `fairCoin = 2⁻¹ • Measure.count` on `Bool`, with `true` read as heads `H`. For a
  binary word `A = a_1 a_2 … a_m`, `conwayReply A = ā_2 a_1 … a_{m−1}`, where `ā` is the other
  letter (`A.getD 1 false` stands for `a_2`, so for `m ≤ 1` the first letter is `true`).

## Layer 1: Correlations

### 1.1 Correlation with the end of a longer word

For words `u`, `s`, `v`: if `u <:+ s` and either `|v| ≤ |u|` or `u` is not a factor of `v`, then
`c(s, v) = c(u, v)`.

Lean: `correlation_eq_of_isSuffix`. (Proved here.) Let `K = min(|s|, |v|) ≥ min(|u|, |v|)`. For
`k ≤ min(|u|, |v|)` the last `k` letters of `s` are the last `k` letters of `u`, so the terms with
these `k` agree. If `|v| ≤ |u|` there are no other terms. Otherwise `u` is not a factor of `v`;
for `min(|u|, |v|) < k ≤ K` we have `k > |u|`, the last `k` letters of `s` end with `u`, and if
they were the first `k` letters of `v` then `u` would be a factor of `v`; so those terms vanish.

*Needs:* `List.IsSuffix.isInfix`, `List.suffix_or_suffix_of_suffix` and the definitions.

**Checks.**

- Coin `μ(H) = μ(T) = 1/2`, `u = TH`, `s = HTH`, `v = HHT`: both correlations are `2` (only
  `k = 1` matches).
- Negative control: `u = H`, `s = TH`, `v = TH`, so that `u` is a factor of the longer `v`: then
  `c(s, v) = 4` (the term `k = 2`) and `c(u, v) = 0`.
- All `u`, `v` of length at most `3` and `s` of length at most `5` over three letters with
  probabilities `(1/2, 1/3, 1/6)` that satisfy the hypotheses, exactly (32 572 triples).

### Examples

- Fair coin: `c(HH, HH) = 2 + 4 = 6`, `c(HHT, THH) = 2`, `c(THH, HHT) = 2 + 4 = 6`,
  `c(HTH, HTH) = 2 + 8 = 10`.

### Dependencies

Mathlib's list prefix and suffix lemmas.

## Layer 2: The race and the fair-game identity

### 2.1 The fair-game identity

Let `IsIIDLetters P X μ`, let `A : ι → List α` be any countable family of patterns, `h` a
history, and `j` an index such that the letters of `A j` have positive probability and `A j` is
not a suffix of `h`. Write `τ = raceTime A h X` and `o(n) = observed h X · n`. Then for every `n`,

`E[c(o(min(τ, n)), A j)] = c(h, A j) + E[min(τ, n)]`.

Lean: `integral_correlation_stopped`. (Proved here; this is the martingale of the sketch in Kang's
notes of Li's theorem, Lemma 2.4, steps 2–3, written without the martingale language.) Write
`L = |A j|`, `a_k` for the `k`-th letter of `A j` and `π_k = chainPayoff μ ((A j).take k)`, so that
`π_0 = 1` and `π_k μ.real {a_k} = π_{k−1}` for `1 ≤ k ≤ L`. The functions involved depend on
finitely many draws and are bounded (`0 ≤ c(w, A j) ≤ π_1 + … + π_L` for every `w`), so every
expectation below is finite. They are measurable because `ι` is countable: `{τ > m}` is the
intersection, over the draw times `1 ≤ m' ≤ m` and the indices `i`, of the complements of the
events `{A i <:+ o(m')}`, and each of these events is fixed by finitely many events `{X k = a}`.
For an uncountable family the event that some pattern ends the race at draw `1` can be
non-measurable (one-letter patterns indexed by a non-measurable set of letters).

1. *Telescoping.* `{τ > m}` is the event that no pattern is a suffix of `o(m')` for `1 ≤ m' ≤ m`,
   a function of `X 0, …, X (m − 1)`. Since `o(min(τ, m + 1))` and `o(min(τ, m))` differ only on
   `{τ > m}`, where they are `o(m + 1)` and `o(m)`,
   `c(o(min(τ, n)), A j) − c(h, A j) = Σ_{m<n} 1{τ > m} (c(o(m + 1), A j) − c(o(m), A j))` and
   `min(τ, n) = Σ_{m<n} 1{τ > m}`. It suffices to show
   `E[1{τ > m} c(o(m + 1), A j)] = E[1{τ > m} (c(o(m), A j) + 1)]` for each `m`.
2. *One draw.* Let `w = o(m)` and `x = X m`. For `1 ≤ k ≤ min(|w| + 1, L)`, the last `k` letters
   of `w ++ [x]` are the first `k` letters of `A j` exactly when `x = a_k` and either `k = 1` or
   the last `k − 1` letters of `w` are the first `k − 1` letters of `A j`. So
   `c(w ++ [x], A j) = Σ_{1 ≤ k ≤ min(|w| + 1, L)} G_k · 1{x = a_k} · π_k`, with `G_1 = 1` and
   `G_k` the indicator of the second condition, a function of `X 0, …, X (m − 1)`.
3. *Independence.* `X m` is independent of `(X 0, …, X (m − 1))`, so
   `E[1{τ > m} G_k 1{X m = a_k}] = E[1{τ > m} G_k] μ.real {a_k}`, and `π_k μ.real {a_k} = π_{k−1}`.
   Hence `E[1{τ > m} c(o(m + 1), A j)] = E[1{τ > m} (1 + S)]` with
   `S = Σ_{1 ≤ k' ≤ min(|w|, L − 1)} G_{k'+1} π_{k'}`. Since `G_{k'+1}` is the indicator of the
   term `k'` of `c(w, A j)`, `S` is `c(w, A j)` minus its term `k' = L`, which is `π_L` when
   `A j <:+ w` and `0` otherwise.
4. *No completed gambler.* On `{τ > m}` the word `A j` is not a suffix of `w`: for `m ≥ 1`
   because `m < τ`, and for `m = 0` because `w = h`. So the missing term is `0` there.

*Needs:* `iIndepFun.indepFun_finset`, `IndepFun.integral_mul_eq_mul_integral`, the definitions.

**Checks.**

- Every family of one or two patterns of length at most `2`, none a factor of another, every
  history of length at most `2` of which no pattern is a suffix, and `n ≤ 5` (two letters with
  probabilities `(1/2, 1/2)` and `(1/3, 2/3)`) or `n ≤ 3` (three letters with `(1/2, 1/3, 1/6)`),
  by summing over all letter strings of length `n` in exact rationals: 780 choices of law,
  family and history, each for every such `n` and `j`, all equal; the same holds for `j` alone
  when the other pattern is a suffix of `h` (fair coin, `A ∈ {HT, HHT}`, `B ∈ {TH, HH}`,
  `h ∈ {TH, HH, HHTT}`).
- Negative control, `A j` a suffix of `h`: fair coin, the single pattern `H`, `h = H`, `n = 1`:
  the left side is `E[c(H X_0, H)] = 1` and the right side is `c(H, H) + 1 = 3`.
- Negative control, a letter of probability zero: for the single pattern `[b]` with `μ {b} = 0`,
  `c(w, [b]) = 0` for every `w` and `τ = ⊤` almost surely, so the left side is `0` and the right
  side is `n`.

### 2.2 Termination

Let `IsIIDLetters P X μ`, let `A : ι → List α` be a countable family and `h` arbitrary, and let
`A i` be nonempty with
`P(A i) = p`. Then for every `j ∈ ℕ`, `P(τ > j |A i|) ≤ (1 − p)^j`. If moreover every letter of
`A i` has positive probability, then `τ < ∞` almost surely and `E τ ≤ |A i|/p`.

Lean: `race_terminates`. (Proved here; Kang's notes, step 1, state the geometric domination.)
Let `L = |A i|` and `E_r` the event that the draws `X ((r − 1)L), …, X (rL − 1)` spell `A i`. On
`E_r` the word `o(rL)` ends with `A i`, so `τ ≤ rL`; hence `{τ > jL} ⊆ E_1ᶜ ∩ … ∩ E_jᶜ`. The
events `E_r` use disjoint blocks of draws, so they are independent, and each has probability `p`
(the draws in a block are independent with law `μ`); so the intersection has probability
`(1 − p)^j` (induction on `j`, splitting off the last block). If `p > 0` then
`P(τ = ⊤) ≤ (1 − p)^j → 0`. Finally `τ = Σ_{n ≥ 0} 1{τ > n}` in `ℕ∞`, so
`E τ = Σ_n P(τ > n) ≤ Σ_{r ≥ 0} L P(τ > rL) ≤ L Σ_r (1 − p)^r = L/p`, grouping `n` by
`r = ⌊n/L⌋`.

*Needs:* `iIndepFun.indepFun_finset`, `iIndepFun.measure_inter_preimage_eq_mul`,
`MeasureTheory.lintegral_tsum`, `ENNReal.tsum_geometric`.

**Checks.**

- Every pattern `A` of length at most `3` over two letters, alone or racing `HH` or `HTH` when
  neither is a factor of the other, coins `(1/2, 1/2)` and `(1/3, 2/3)`, empty history,
  `j ≤ 3`: the exact tail never exceeds the bound, and the exact mean never exceeds `L/p`.
- Fair coin, single pattern `HH`: `E τ = 6 ≤ 2 · 4 = 8`.
- Negative control, `A i = []`: `τ ≥ 1 > 0` everywhere, so `P(τ > 0) = 1 > (1 − 1)^1 = 0`; the
  hypothesis `A i ≠ []` is needed.

### Examples

- Fair coin, the single pattern `HH` from the empty history: `E τ = 6`; from the history `T`, also
  `6`; the single pattern `HTH` from the history `HT`:
  `E τ = c(HTH, HTH) − c(HT, HTH) = 10 − 4 = 6`.

### Dependencies

§§2.1–2.2 use the definitions of the Conventions and Mathlib's independence and integration.

## Layer 3: Li's linear system

### 3.1 Li's theorem from a history

Let `IsIIDLetters P X μ`, let `ι` be finite and nonempty, and let `A : ι → List α` and `h` satisfy:
every letter of every `A i` has positive probability, `A i` is not a factor of `A j` for `i ≠ j`,
and no `A i` is a suffix of `h`. Then `Σ_i q_i = 1` and for every `j`,

`E τ = Σ_i q_i c(A_i, A_j) − c(h, A_j)`.

Lean: `li_race_system`. (Kang's notes, Theorem 3.1, equation (3.1), for a history containing no
pattern; route proved here.) The patterns are nonempty, because the empty word is a suffix of `h`.

1. By 2.2, `τ < ∞` almost surely and `E τ < ∞`. On `{τ < ∞}` the least element `τ` of a nonempty
   set of naturals is attained: some `A i` is a suffix of `o(τ)`, and no pattern is a suffix of
   `o(m)` for `1 ≤ m < τ`, so `ω ∈ FirstWins A h X i`. Two different patterns cannot both be
   suffixes of `o(τ)`: one would be a suffix, hence a factor, of the other. So the events
   `FirstWins A h X i` are disjoint, and their union is `{τ < ∞}`, so `Σ_i q_i = 1`.
2. Let `n → ∞` in 2.1. On `{τ < ∞}`, `min(τ, n) = τ` for large `n`, so
   `c(o(min(τ, n)), A j) → c(o(τ), A j)`, bounded by `π_1 + … + π_L`: dominated convergence. And
   `E[min(τ, n)]` increases to `E τ` by monotone convergence. Hence
   `E[c(o(τ), A j)] = c(h, A j) + E τ`.
3. On `FirstWins A h X i`, `A_i <:+ o(τ)`; for `i ≠ j` the pattern `A_i` is not a factor of
   `A_j`, and for `i = j` the lengths agree; so 1.1 gives `c(o(τ), A_j) = c(A_i, A_j)`. Summing
   over `i`, `E[c(o(τ), A j)] = Σ_i q_i c(A_i, A_j)`.

*Needs:* 1.1, 2.1, 2.2, `MeasureTheory.tendsto_integral_of_dominated_convergence`,
`MeasureTheory.lintegral_tendsto_of_tendsto_of_monotone`.

**Checks.**

- Exact solution of the absorbing Markov chain on the relevant suffixes, in rationals, for every
  family of one, two or three patterns, none a factor of another, of length at most `3` over two
  letters (coins `(1/2, 1/2)` and `(1/3, 2/3)`) or at most `2` over three letters
  (`(1/2, 1/3, 1/6)`), and every history of length at most `3` of which no pattern is a suffix:
  8 458 cases, all satisfy both conclusions.
- Negative control, a pattern a factor of another: fair coin, `A_1 = T`, `A_2 = HT`. Both events
  occur when the first `T` follows an `H`, so `q_1 = 1`, `q_2 = 1/2` and `Σ_i q_i = 3/2`.

### Examples

- Fair coin, patterns `HHH`, `THT`, `HTT`, empty history: `q = (9/28, 11/28, 2/7)` and
  `E τ = 9/2`. The correlation matrix with rows `A_i` and columns `A_j` is
  `((14, 0, 2), (0, 10, 4), (0, 2, 8))`; for `j = 1`, `(9/28) · 14 = 9/2`; for `j = 2`,
  `(11/28) · 10 + (2/7) · 2 = 9/2`; for `j = 3`, `(9/28) · 2 + (11/28) · 4 + (2/7) · 8 = 9/2`.
- One pattern `A` and the empty history: `E τ = c(A, A)`, the classical mean waiting time.

### Dependencies

Layers 1 and 2.

## Layer 4: Two patterns

### 4.1 Conway's brackets are positive

Let `μ` be a probability measure on `α` and `A`, `B` words, neither a factor of the other, whose
letters have positive probability. Then `AA − BA ≥ 1`, `BB − AB ≥ 1`, `AA − AB > 0` and
`BB − BA > 0`.

Lean: `conway_brackets_pos`. (Proved here; Miller, §3, eq. (4), states the odds with these
brackets.) Realise the draws as the coordinates of `Measure.infinitePi (fun _ ↦ μ)` on `ℕ → α`;
they satisfy `IsIIDLetters`. Both words are nonempty.

1. Apply 3.1 to the single pattern `A` from the history `B` (`A` is not a suffix of `B`, being not
   a factor): `E τ = AA − BA`. Since `τ ≥ 1` everywhere, `AA − BA ≥ 1`. Symmetrically
   `BB − AB ≥ 1`, so `D ≥ 2`.
2. Apply 3.1 to `A`, `B` and the empty history: `q_A AA + q_B BA = q_A AB + q_B BB` and
   `q_A + q_B = 1`, so `BB − BA = q_A D` and `AA − AB = q_B D`.
3. `q_A ≥ P(A) > 0`: if the first `|A|` draws spell `A`, then `A` is a suffix of `o(|A|)`, and for
   `1 ≤ m < |A|` neither pattern is a suffix of `o(m)`, the first `m` letters of `A` (`A` is too
   long; `B` would be a factor of `A`). Symmetrically `q_B > 0`. With `D > 0`, both brackets are
   positive.

*Needs:* 3.1, `MeasureTheory.Measure.infinitePi_map_eval`,
`ProbabilityTheory.iIndepFun_iff_map_fun_eq_infinitePi_map₀`.

**Checks.**

- All pairs of distinct words of length `1` to `4`, neither a factor of the other, over two letters
  (coins `(1/2, 1/2)`, `(1/3, 2/3)`) and over three letters (`(1/3, 1/3, 1/3)`,
  `(1/2, 1/3, 1/6)`): 26 988 ordered pairs, all four inequalities hold exactly.
- Fair coin, `A = HH`, `B = TH`: `AA = 6`, `AB = 0`, `BA = 2`, `BB = 4`; the brackets are
  `4, 4, 6, 2`.
- Negative control, `A` a factor of `B`: `A = H`, `B = TH`: `AA − BA = 2 − 2 = 0 < 1`.

### 4.2 The race between two patterns

Let `IsIIDLetters P X μ`, let `A`, `B` be words, neither a factor of the other and neither a
suffix of the history `h`, whose letters have positive probability. Then `D > 0` and

- `q_A = (BB − BA + hA − hB)/D` and `q_B = (AA − AB + hB − hA)/D`;
- `E τ = (AA · BB − AB · BA − hA · (BB − AB) − hB · (AA − BA))/D`.

For the empty history `hA = hB = 0`: the odds that `B` comes first are `AA − AB` to `BB − BA`
(Conway's formula), and `E τ = (AA · BB − AB · BA)/D`.

Lean: `two_pattern_race`. (Miller, eqs. (4)–(5) and (8)–(10), for the empty history; route proved
here.) `D > 0` by 4.1. Apply 3.1 to `![A, B]`: `q_A AA + q_B BA − hA = E τ = q_A AB + q_B BB − hB`
and `q_A + q_B = 1`. Subtracting, `q_A (AA − AB) − q_B (BB − BA) = hA − hB`; substituting
`q_B = 1 − q_A` gives `q_A D = BB − BA + hA − hB`, and `q_B = 1 − q_A`. Then
`E τ = q_A AA + q_B BA − hA`; multiplying by `D` and expanding gives the stated numerator.

*Needs:* 3.1, 4.1.

**Checks.**

- Fair coin, `A = HHT`, `B = THH`: `AA = 8`, `AB = 2`, `BA = 6`, `BB = 8`, `D = 8`;
  `q_B = 6/8 = 3/4` and `E τ = (64 − 12)/8 = 13/2`, as the Markov chain gives.
- Coin `μ(H) = 1/3`, `A = HH`, `B = TH`: `AA = 3 + 9 = 12`, `AB = 0`, `BA = 3`, `BB = 9/2`,
  `D = 27/2`; `q_A = (3/2)/(27/2) = 1/9` and `E τ = 54/(27/2) = 4`.
- Fair coin, `A = HH`, `B = TH`, history `h = H`: `hA = 2`, `hB = 0`, `D = 8`;
  `q_A = (4 − 2 + 2)/8 = 1/2` and `E τ = (24 − 2 · 4)/8 = 2`.
- Every pair of words of length at most `3` (two letters, coins `(1/2, 1/2)`, `(1/3, 2/3)`; three
  letters, `(1/2, 1/3, 1/6)`), neither a factor of the other, and every history of length at most
  `2` of which neither is a suffix, by the exact Markov chain: all three formulas hold.

### Examples

- Fair coin, `A = HTH`, `B = HHT`: `AA = 10`, `AB = 2`, `BA = 4`, `BB = 8`, `D = 12`;
  `q_B = 8/12 = 2/3` and `E τ = (80 − 8)/12 = 6`.

### Dependencies

Layer 3.

## Layer 5: Penney's game

### 5.1 The margin of Conway's reply

For a binary word `A` of length `m ≥ 3` and `B = conwayReply A`, with fair-coin correlations,

`AA + BA − BB − AB ≥ 2^{m−3}`.

Lean: `conwayReply_margin`. (Proved here; Miller, §2, p. 9, gives the case `m = 3` in the form
`R_A(B) ≤ 2`, `R_B(B) = 8`.) Write `A = a_1 … a_m`, `A' = a_1 … a_{m−1}`, `c = ā_2`, so
`B = c A'`, and call `k` a border of a word if `1 ≤ k` and its last `k` letters are its first `k`
letters. Put `α_1 = Σ 2^k` over the borders `k ≤ m − 3` of `A` and `β_1 = Σ 2^k` over the borders
`k ≤ m − 4` of `A'`.

1. `B ≠ A`: otherwise `a_1 = ā_2` and `a_2 = a_1`.
2. `AA = 2^m + α` with `α ≥ α_1` (the term `k = m`, and the borders of `A`).
3. `BA = 2^{m−1} + β` with `β ≥ β_1`: for `k ≤ m − 1` the last `k` letters of `B` are those of
   `A'` and the first `k` letters of `A` are those of `A'`, the term `k = m` vanishes by step 1,
   and `k = m − 1` always matches.
4. `BB ≤ 2^m + 2[m ≥ 4] + 2β_1`. A term `k ≤ m − 1` needs the last `k` letters of `A'` to be
   `c` followed by the first `k − 1` letters of `A`. For `k = m − 1` this says `a_1 = ā_2` and
   `a_2 = a_1`; for `k = m − 2` (with `m ≥ 3`) it says `a_2 = ā_2`: both impossible. For
   `2 ≤ k ≤ m − 3` it requires `k − 1` to be a border of `A'`, and `2^k = 2 · 2^{k−1}`; the term
   `k = 1` is at most `2`, and exists only if `m ≥ 4`.
5. `AB ≤ 2 + 2α_1`. The term `k = m` vanishes by step 1 and `k = m − 1` would need `a_2 = ā_2`.
   For `2 ≤ k ≤ m − 2` a term requires `k − 1` to be a border of `A`; the term `k = 1` is at
   most `2`.
6. Hence `AA + BA − BB − AB ≥ 2^{m−1} − 2 − 2[m ≥ 4] − α_1 − β_1`, using `α ≥ α_1` and
   `β ≥ β_1`. For `m = 3`, `α_1 = β_1 = 0` and the bound is `2 ≥ 1`. For `m ≥ 4`,
   `α_1 ≤ 2^{m−2} − 2` and `β_1 ≤ 2^{m−3} − 2`, and the bound is
   `2^{m−1} − 4 − 2^{m−2} + 2 − 2^{m−3} + 2 = 2^{m−3}`.

*Needs:* the definitions.

**Checks.**

- Every binary word of length `3` to `16`, exactly: the smallest value of `AA + BA − BB − AB` is
  `4, 4, 8, 20, 36, 72, 148, 292, 584, 1172, 2340, 4680, 9364, 18724` for `m = 3, …, 16`, at least
  `2^{m−3}` each time.
- `A = HTH`, `B = HHT`: `10 + 4 − 8 − 2 = 4 ≥ 1`.

### 5.2 Penney's game with patterns of length three

Let `IsIIDLetters P X fairCoin` and `A` a binary word of length `3`. Among the binary words `B` of
length `3` other than `A`, the probability that `B` comes before `A` is largest exactly for
`B = conwayReply A`, and that probability is `7/8` for `A ∈ {HHH, TTT}`, `3/4` for
`A ∈ {HHT, TTH}` and `2/3` for the four other patterns.

Lean: `penney_length_three`. (Miller, §1 and §2, for the second mover's advantage; the table is
computed here.) Two different words of the same length are not factors of one another, so 4.2
with the empty history gives `q_B = (AA − AB)/D` for each of the `8 · 7 = 56` ordered pairs; the
fair-coin correlations are integers computed from the definition. The best replies are
`HHH → THH`, `HHT → THH`, `HTH → HHT`, `HTT → HHT`, `THH → TTH`, `THT → TTH`, `TTH → HTT`,
`TTT → HTT`, each unique, with the stated probabilities.

*Needs:* 4.2.

**Checks.**

- All 56 ordered pairs, by the exact Markov chain and by the formula of 4.2: they agree, and the
  maximum over `B` is attained once, at Conway's reply.
- `HTH` against `HHT`: `2/3`; against `THH`: `c(HTH, HTH) = 10`, `c(HTH, THH) = 4`,
  `c(THH, HTH) = 2`, `c(THH, THH) = 8`, `D = 12`, `q_B = 6/12 = 1/2 < 2/3`.

### 5.3 Nontransitivity

Let `IsIIDLetters P X fairCoin` and `A` a binary word of length `m ≥ 3`. Then
`conwayReply A` comes before `A` with probability greater than `1/2`. In particular no binary
pattern of length at least three comes first, with probability at least `1/2`, against every
other pattern of its length.

Lean: `penney_nontransitive`. (Proved here.) `B = conwayReply A` has length `m` and differs from
`A` (5.1, step 1), so neither is a factor of the other. By 4.2 with the empty history,
`q_B − q_A = ((AA − AB) − (BB − BA))/D = (AA + BA − BB − AB)/D > 0` by 5.1 and `D > 0`, and
`q_A + q_B = 1`; so `q_B > 1/2`.

*Needs:* 4.2, 5.1.

**Checks.**

- For every binary word of length `3` to `16` the probability of Conway's reply is at least
  `7/12`, attained at `HHTH` (`m = 4`) and `HTHHH` (`m = 5`); for `m = 3` the least value is
  `2/3`.
- Negative control, a biased coin: with `μ(H) = 9/10` and `A = HHH`, any `T` among the first
  three draws makes `THH` occur before `HHH`, and otherwise `HHH` occurs at draw `3`; so the
  reply `THH` comes first with probability `1 − (9/10)³ = 271/1000 < 1/2`. The fair coin is a
  hypothesis (Miller, §4.2, Figure 2a, shows the first player's advantage for such coins).

### Examples

- `HHT` against `THH`: `q_THH = 3/4`; `THH` against `TTH`: `2/3`; `TTH` against `HTT`: `3/4`;
  `HTT` against `HHT`: `2/3`. So `HHT`, `THH`, `TTH`, `HTT` form a cycle in which each pattern is
  beaten by the next.

### Dependencies

§5.1 uses the definitions of the Conventions only. §5.2 uses §4.2. §5.3 uses §4.2 and §5.1.

## Scope and ownership

**Owned here.** The correlation of two words with letter weights, the race between finitely many
patterns from a history and its fair-game identity, termination with a geometric tail, Li's
linear system, Conway's brackets and the two-pattern formulas with a history, and Penney's game
for a fair coin: the length-three table and nontransitivity for every length at least three.

**Generality.** The alphabet is any measurable space with measurable singletons, and the letter
law any probability measure; only the letters of the patterns need positive probability. Families
of patterns are countable in Layer 2 and finite from Layer 3 on. The
history may contain patterns as long as none is a suffix of it. Penney's statements need the
fair coin.

**Neighbouring roadmaps.** CombinatoricsOfWords treats borders and the failure function (periods are
Mathlib's `List.HasPeriod` there);
the self-correlation `c(A, A)` weights the borders of `A`, but no statement of that roadmap is
used here. OptimalStopping states optional sampling for supermartingales and stopping times
bounded by a fixed horizon; the routes here use no optional stopping theorem, since the telescoping
of 2.1 and the limit of 3.1 do the work directly. TransferMatrixMethod, an open roadmap, treats the
Goulden–Jackson cluster method for words avoiding a set of factors; its overlap polynomial
`overlapPoly` weights the proper overlaps of two words by the letters that follow the overlap, a
generating-function counterpart of the correlation here with a different weight, and no statement
of it is used.

**Not treated.** The single-pattern theory beyond the case `n = 1` of 3.1: the probability
generating function, higher moments, the tail asymptotics and the extremal words; uniqueness of the
solution of Li's system for three or more patterns (for two patterns it follows from `D > 0`);
the optimal reply in Penney's game for lengths at least four; biased coins in Penney's game;
correlation polynomials and the generating-function approach; Markov or stationary letter
sources.

**Related formal work.** google-deepmind/formal-papers-2026 (commit `b24c22670`), a formalization
of J. Huang, *Moments for generalizations of a coin flip game*, without `sorry`, proves the
single-pattern mean waiting time `CoinMoment.integral_wordWaitTime_eq_sum_wordOverlaps` in
`arxiv/2605.19904/Papers/arxiv_2605_19904/DieExpectation.lean` (finite alphabet, the canonical
product space `CoinMoment.iidMeasure`, word with positive probability), with its generating
function and higher moments in the same folder. That is the case of one pattern and the empty
history of 3.1; the library is not a dependency of Tau Ceti, and races of two or more patterns,
histories and Penney's game are not there. KnowledgeSense/math (commit `b95a52a54`),
`preprints/The-Density-of-Suffix-Replaceable-Pairs-in-Penneys-Ante-October-13-2026/lean/`, proves
without `sorry` a density theorem for pairs of words with equal stopped languages, a different
question about Penney's ante. No formalization of the odds of a pattern race, Li's system or
Penney's nontransitivity was found.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Probability/Independence/Basic.lean`: `ProbabilityTheory.iIndepFun.indepFun_finset`
  (for disjoint finsets `S`, `T` and measurable `f i`, the vectors `(f i)_{i ∈ S}` and
  `(f i)_{i ∈ T}` are independent); `ProbabilityTheory.iIndepFun.measure_inter_preimage_eq_mul`
  (the measure of `⋂_{i ∈ S} f i ⁻¹' s i` is the product, measurable `s i`).
- `Mathlib/Probability/Independence/Integration.lean`:
  `ProbabilityTheory.IndepFun.integral_mul_eq_mul_integral` (independent, a.e. strongly measurable
  `X`, `Y`: `∫ X * Y = (∫ X) * (∫ Y)`).
- `Mathlib/Probability/Independence/InfinitePi.lean`:
  `ProbabilityTheory.iIndepFun_iff_map_fun_eq_infinitePi_map₀` (on a probability space, for
  a.e.-measurable `ω ↦ (X i ω)_i`, independence is equivalent to the joint law being
  `Measure.infinitePi` of the marginals).
- `Mathlib/Probability/ProductMeasure.lean`: `MeasureTheory.Measure.infinitePi` and
  `MeasureTheory.Measure.infinitePi_map_eval` (the coordinate `i` has law `μ i`, probability
  measures).
- `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`:
  `MeasureTheory.tendsto_integral_of_dominated_convergence`.
- `Mathlib/MeasureTheory/Integral/Lebesgue/Basic.lean` and its siblings:
  `MeasureTheory.lintegral_tendsto_of_tendsto_of_monotone` (a.e. monotone, a.e. measurable),
  `MeasureTheory.lintegral_tsum` (a.e. measurable summands, countable index).
- `Mathlib/Analysis/SpecificLimits/Basic.lean`: `ENNReal.tsum_geometric`
  (`Σ_n r^n = (1 − r)⁻¹`).
- `List.IsSuffix.isInfix`, `List.suffix_or_suffix_of_suffix`, `List.IsSuffix.length_le`.

## References

- J. B. Miller, *Penney's game odds from no-arbitrage*, arXiv:1904.09888v3 (31 May 2026),
  https://arxiv.org/abs/1904.09888v3: §1 and §2, pp. 1–9 (Penney's game with three flips and the
  second mover's advantage, cited there to Penney 1969); §3, eqs. (3)–(5) (the correlation
  `R_A(B)` with general letter probabilities and the odds); §3.1, eqs. (6)–(7) (Conway's leading
  numbers); §4.1, eqs. (8)–(10) (the expected length of the race); §4.2, Figure 2a (biased coins).
- D. H. Kang, *A martingale approach to the study of occurrence of sequence patterns in repeated
  experiments*, notes for MATH 833, University of Wisconsin–Madison, Fall 2012,
  https://people.math.wisc.edu/~roch/teaching_files/833.f12/DaeHanKang.pdf: Definition 2.2 and
  (2.3) (the correlation `A * B`), Theorem 3.1, eqs. (3.1)–(3.2) (Li's system with a starting
  sequence), Lemma 2.4 and its proof sketch; a presentation of S.-Y. R. Li, Ann. Probab. 8 (1980),
  1171–1176.
