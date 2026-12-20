# Roadmap: Tableau enumeration: descents, characters and Littlewood–Richardson counts

**Summary.** This roadmap counts standard and semistandard Young tableaux by their descents, by
signed decompositions into border strips, and by their rectification. Throughout, `f^λ` is the
number of standard tableaux of shape λ, `λ ⊢ n` says that λ is a partition of n, and a descent of
a standard tableau is an entry i whose successor i + 1 lies in a lower row.

The first group of results concerns descents. The Robinson–Schensted–Knuth correspondence (RSK)
sends a permutation w to a pair (P, Q) of standard tableaux of one shape, and the descent set of w
is that of Q while the descent set of `w⁻¹` is that of P. Hence, for any two sets S and T, the
number of permutations w of n letters with `Des(w⁻¹) = S` and `Des(w) = T` is the sum over `λ ⊢ n`
of the number of standard tableaux of shape λ with descent set S times the number with descent set
T. In quasisymmetric functions this reads `Σ_λ s_λ ⊗ s_λ = Σ_w F_(Des(w⁻¹)) ⊗ F_(Des(w))`, and for
the major index it gives the double Eulerian identity `Σ_w q^(maj(w⁻¹)) t^(maj(w)) = Σ_(λ ⊢ n) (Σ_P
q^(maj(P))) (Σ_Q t^(maj(Q)))`, with its product and exponential generating functions. On a skew
shape with n cells, the number of standard tableaux with a descent at i is the same for every `1 ≤
i ≤ n − 1`, and the major index gives the principal specializations of the skew Schur function. For
`n ≥ 1` and `1 ≤ k ≤ n`, the number of standard tableaux of shape `(n, n)` with k descents is the
Narayana number `C(n, k) C(n, k − 1)/n`.

The second group concerns contents and characters. The number of tableaux of a skew shape with
given content does not change when "weakly increasing along rows, strictly increasing down columns"
is replaced by "weakly decreasing, strictly decreasing". The skew characters `χ^(λ/μ)(α) = Σ_T
(−1)^(ht(T))`, sums over the border-strip tableaux of shape λ/μ and type α, are the coefficients in
`s_μ p_α = Σ_λ χ^(λ/μ)(α) s_λ`; they do not depend on the order of α, and for `μ = ∅` they are the
character values of the symmetric group.

The third group computes Littlewood–Richardson coefficients. For every standard tableau P of shape
ν, the number of standard tableaux of shape λ/μ that rectify to P is `c^λ_(μν)`, whichever P is
chosen. From this follow two descriptions of the intertwining number `⟨s_θ, s_σ⟩` of two skew Schur
functions: the number of pairs of standard tableaux of shapes θ and σ with mutually inverse reading
words, and the number of bijections between the two skew shapes that carry the weak northwest order
into the weak southwest order in both directions. Finally `c^λ_(μν)` is the number of
Berenstein–Zelevinsky patterns, the integer points of an explicit polytope.

TableauAlgorithms supplies reading words, Knuth classes, jeu de taquin with its growth diagrams,
and Greene's invariants. SymmetricFunctions supplies skew and ribbon Schur functions,
quasisymmetric functions with Gessel's expansion, the descents of standard skew tableaux and the
principal specializations. WordAndPermutationStatistics supplies descents and the major index of
words, and SymbolicMethodAndCombinatorialClasses the two-row tableaux as Dyck words. Tau Ceti's
library supplies the tableau carriers, RSK for permutations with `RSK(w⁻¹) = (Q, P)`, rim hooks and
the Specht characters.

Layer 1 treats descents: of the RSK tableaux, of skew tableaux, the quasisymmetric and double
Eulerian identities, and the Narayana count. Layer 2 treats reverse tableaux and border-strip
tableaux with the skew characters. Layer 3 treats the rectification count, the intertwining numbers and
the Berenstein–Zelevinsky patterns.

## Conventions

- **Cells, entries and shapes.** Cells are zero-indexed pairs `(i, j)`, row i and column j, rows
  numbered downwards; tableau entries, letters of words and labels of standard tableaux start at
  `0`. Diagrams are `YoungDiagram` and partitions `Nat.Partition n`, with
  `YoungDiagram.ofPartition`. A skew shape is a pair of diagrams `inner ≤ outer` in that argument
  order, written `outer/inner` or λ/μ in prose, as in `TauCeti.SkewSemistandardYoungTableau inner
  outer` and `TauCeti.SkewStandardYoungTableau inner outer`. Standard tableaux of straight shape
  are `TauCeti.StandardYoungTableau μ`, written `SYT(μ)`, and `f^μ` is `TauCeti.standardCount μ`.
  `SYT(λ/μ)` are the standard skew tableaux. Rows of a tableau are written from the top, separated
  by `/`.
- **Two reading words.** The *Knuth reading word* reads the rows from the bottom up, each from left
  to right; it is `knuthReadingWord` of TableauAlgorithms §1.1. The *Littlewood–Richardson reading
  word* reads the rows from the top down, each from right to left; it is Tau Ceti's
  `TauCeti.SkewSemistandardYoungTableau.readingWord`, the word in `TauCeti.LRTableau`. Each is the
  reverse of the other.
- **Insertion and rectification.** For a permutation σ of `Fin n`, `RSK(σ) = (P(σ), Q(σ))` is
  `TauCeti.rsk n σ`, with P the insertion and Q the recording tableau; `P(w)` for a word w is the
  row list `(TauCeti.robinsonSchensted w).1`. `rect T` is the rectification of SchurWeyl §7.1, jeu
  de taquin equivalence `JdtEquiv` and the restriction `T|_[a,b)` to the entries in `[a, b)` are
  those of TableauAlgorithms §2.1.
- **Littlewood–Richardson coefficients.** `c^λ_(μν) = Nat.card (TauCeti.LRTableau μ λ ν)` (inner μ,
  outer λ, content ν).
- **Descents of words.** `Des`, `des` and `maj` of words and permutations are `descentSet`, its
  cardinality and `majorIndex` of WordAndPermutationStatistics §1.1: zero-indexed, j is a descent
  of w when `j + 1 < n` and `w(j+1) < w(j)`, and `maj(w) = Σ_(j ∈ Des(w)) (j + 1)`. A permutation
  is read in one-line notation, so `Des(σ⁻¹)` is the descent set of the word of the inverse.
- **Descents of tableaux.** The descent set of a standard skew tableau with n cells is that of
  SymmetricFunctions §2.6: i is a descent when `i + 1 < n` and the entry `i + 1` lies in a row
  strictly below the entry i; `des` is the number of descents and `maj(T) = Σ_(i ∈ Des(T)) (i +
  1)`. Stanley's subsets of `{1, …, n − 1}` are the images under `j ↦ j + 1`. For `S ⊆ {0, …, n −
  2}` and a diagram λ with n cells, `d_λ(S)` is the number of `T ∈ SYT(λ)` with `Des(T) = S`. The
  descent composition `comp(S)`, and `comp(σ)`, `comp(T)` for the descent sets of σ and T, is the
  composition of n whose subset is the image of S under the shift.
- **Symmetric and quasisymmetric functions.** Λ is the stable ring `TauCeti.SymmetricFunction R` of
  SchurWeyl §7.5, with the Hall form; skew Schur functions `s_(λ/μ)` and ribbon Schur functions
  `r_α` are those of SymmetricFunctions §§2.2–2.3; QSym, `F_α` and `ι : Λ → QSym` are those of
  SymmetricFunctions §5.1. Counts are natural numbers, and identities in Λ hold over every
  commutative ring, with counts cast.
- **q-analogues.** `[m]_q = 1 + q + ⋯ + q^(m−1)`, `[m]_q! = [1]_q ⋯ [m]_q`, `[n, k]_q` is the
  Gaussian binomial coefficient `TauCeti.gaussianBinomial q n k`, and `(q; q)_n = ∏_(k=1)^n (1 −
  q^k)`.
- **Rim hooks.** Border strips are the rim hooks `YoungDiagram.IsRimHook outer inner`, with height
  `YoungDiagram.rimHookHeight outer inner`, one less than the number of rows met; here the outer
  diagram comes first.

## Layer 1: descents

### 1.1 Descents of the RSK tableaux and pairs of descent sets

For `σ ∈ S_n` prove `Des(Q(σ)) = Des(σ)`: inserting a letter after a smaller-or-equal one adds a cell
strictly to the right and weakly above, and inserting it after a larger one adds a cell strictly
below. Deduce `Des(P(σ)) = Des(σ⁻¹)` from `Equiv.Perm.rsk_inv`. For a standard skew tableau T with n
cells prove that `Des(Tᵗ)` is the complement of `Des(T)` in `{0, …, n − 2}`, with Tau Ceti's transpose.

Prove, for `S, T ⊆ {0, …, n − 2}`:

- *Pairs of descent sets:* `#{σ ∈ S_n : Des(σ⁻¹) = S, Des(σ) = T} = Σ_(λ ⊢ n) d_λ(S) d_λ(T)`.
- *The transposed form:* `#{σ ∈ S_n : Des(σ⁻¹) = S, Des(σ) = {0, …, n − 2} \ T} = Σ_(λ ⊢ n) d_λ(S)
  d_(λᵗ)(T)`.
- *One descent set:* `#{σ ∈ S_n : Des(σ) = T} = Σ_(λ ⊢ n) f^λ d_λ(T)`.
- *Refinement by longest subsequences:* for p and q, the permutations counted in the first identity
  that moreover have longest increasing subsequences of length p and longest decreasing
  subsequences of length q number `Σ d_λ(S) d_λ(T)` over the `λ ⊢ n` with `λ_0 = p` and `λᵗ_0 = q`.

*Source:* Adin–Roichman, Proposition 10.6 (*Handbook* p. 954) for the two descent sets and Definition
10.4 (*Handbook* p. 951) for descents of tableaux; EC2 Lemma 7.23.1, p. 382 (2nd ed. p. 418), Thm
7.23.2, Prop 7.23.20; Axiom `SymmetricFunction/QuasiSymmetric/RSKDescent.lean`.

*Needs:* WordAndPermutationStatistics §1.1; SymmetricFunctions §2.6; TableauAlgorithms §1.3; Tau Ceti
`TauCeti.rsk`, `Equiv.Perm.rsk_inv`, `Equiv.Perm.rowWord_rsk_apply`,
`TauCeti.SkewStandardYoungTableau.transpose`, `TauCeti.standardCount`.

*Suggested form:* `descents_rsk_recording`, `descents_rsk_insertion`, `skewDescents_transpose`,
`card_perm_descentSet_pair`, `card_perm_descentSet_pair_compl` in `Suggested.lean`.

**Checks.**

- `σ = 1 2 0`: `Des(σ) = {1}`, `σ⁻¹ = 2 0 1` has `Des = {0}`; `P(σ) = 0 2 / 1` has `Des = {0}` and
  `Q(σ) = 0 1 / 2` has `Des = {1}`. Reading `Des(P) = Des(σ)` is wrong.
- `n = 3`, `S = {0}`, `T = {1}`: the one permutation is `1 2 0`, and the sum has the one term
  `d_((2,1))({0}) d_((2,1))({1}) = 1`.
- `n = 3`, `T = {1}`: `0 2 1` and `1 2 0`, and `f^((2,1)) · 1 = 2`.
- The tableau with rows `0 1 / 2` has `Des = {1}`, and its transpose `0 2 / 1` has `Des = {0}`.

### 1.2 Descents of standard skew tableaux

For diagrams `μ ≤ λ` with `n = |λ| − |μ|` prove:

1. For all `i, j < n − 1`, as many tableaux in `SYT(λ/μ)` have a descent at i as have one at j. The
   tableaux without a descent at i are the standardizations of the semistandard tableaux of shape
   λ/μ whose content is 2 at the letter i and 1 at the n − 2 other letters below n − 1, and these
   are counted by a coefficient of the symmetric function `s_(λ/μ)`.
2. The descent sets `Des(T)` and `{n − 2 − d : d ∈ Des(T)}`, for T in `SYT(λ/μ)`, are
   equidistributed, since the reversal ρ of QSym fixes `ι(s_(λ/μ))`.
3. `ps_q(s_(λ/μ)) · (q; q)_n = Σ_(T ∈ SYT(λ/μ)) q^(maj(T))` in `ℤ⟦q⟧`, with the stable principal
   specialization `ps_q` of SymmetricFunctions §3.3.
4. For a composition α of n whose subset of `{1, …, n − 1}` has k elements, and every `m ≥ 0`,
   `F_α(1, q, …, q^(m−1)) = q^(comaj(α)) [m + n − 1 − k, n]_q`; the top entry is a natural number
   since `k ≤ n − 1`. Here `comaj(α) = Σ (n − s)` over the subset, as in SymmetricFunctions §2.6.
5. `s_(λ/μ)(1, q, …, q^(m−1)) = Σ_T q^(maj(T)) [m + n − 1 − des(T), n]_q` for every `m ≥ 0`, the
   sum over `SYT(λ/μ)`, from items 2 and 4 and Gessel's expansion.

Items 4 and 5 assume `n ≥ 1`; for `n = 0` all the values are 1.

*Source:* Gessel 1984; EC2 Props 7.19.9, 7.19.11, 7.19.12, pp. 362–364; for straight shapes item 3
combined with the hook formula is Adin–Roichman, Theorem 10.26; Axiom
`SymmetricFunction/QuasiSymmetric/{DescentSymmetry,PrincipalSpecialization,PrincipalSpecializationFin}.lean`.

*Needs:* SymmetricFunctions §§2.2, 2.6, 3.2, 3.3, 5.1, 5.3; SchurWeyl §7.1; Tau Ceti
`TauCeti.gaussianBinomial`.

*Suggested form:* `card_mem_skewDescents_eq`, `card_skewDescents_eq_reflect`,
`sum_pow_skewWeight_eq` in `Suggested.lean`, the last being item 5 with the left side written as the
sum over bounded semistandard tableaux.

**Checks.**

- `(2,1)/(1)`: the tableau with `0` at `(0,1)`, `1` at `(1,0)` has a descent at 0 and maj 1; the
  other has none; `Σ q^maj = 1 + q = (1 − q)(1 − q²)/(1 − q)²`, the value for
  `s_((2,1)/(1)) = h_1²`.
- Shape `(2,1)`: one tableau has a descent at 0, one at 1.
- `F_((1,2))` (subset `{1}`, n = 3) at `m = 2`: the only sequence `i_0 < i_1 ≤ i_2` in `{0,1}` is
  `0 1 1`, value `q²`; this is `q^(comaj) = q²`, not `q^(maj) = q`, so the formula for one
  fundamental function uses comaj while the tableau sum may use maj.
- Shape `(2,1)`, `m = 2`, item 5: both tableaux have one descent and `[3, 3]_q = 1`, so the value is
  `q + q²`, that of the fillings `0 0 / 1` and `0 1 / 1`.

### 1.3 Quasisymmetric expansions of the Cauchy element

Let `C_n` and `C′_n` be the Cauchy elements of SymmetricFunctions §1.5. Prove, over every commutative
ring:

- `(ι ⊗ ι)(C_n) = Σ_(σ ∈ S_n) F_(comp(σ⁻¹)) ⊗ F_(comp(σ))` in `QSym ⊗ QSym`, and
  `(ι ⊗ ι)(C′_n) = Σ_(σ ∈ S_n) F_(comp(σ⁻¹)) ⊗ F_(comp(σ)ᶜ)`, from §1.1 and Gessel's expansion;
- the refinement: for p and q, `(ι ⊗ ι)(Σ s_λ ⊗ s_λ)` over the `λ ⊢ n` with `λ_0 = p`, `λᵗ_0 = q` is
  the sum of `F_(comp(σ⁻¹)) ⊗ F_(comp(σ))` over the σ whose longest increasing and decreasing
  subsequences have lengths p and q;
- `⟨s_λ, r_α⟩ = #{T ∈ SYT(λ) : comp(T) = α}` for `λ ⊢ n` and a composition α of n, by comparing
  Gessel's expansion with the ribbon coordinates of SymmetricFunctions §5.6;
- `ι(r_α) = Σ_(σ : comp(σ⁻¹) = α) F_(comp(σ))`;
- `(ι ⊗ id)(C_n) = Σ_α F_α ⊗ r_α` and `(ι ⊗ ι)(C_n) = Σ_(α, β) ⟨r_α, r_β⟩ F_α ⊗ F_β`, sums over the
  compositions of n.

The expansion `ι(f) = Σ_α ⟨f, r_α⟩ F_α` is SymmetricFunctions §5.6's and the count
`⟨r_α, r_β⟩ = #{σ : comp(σ) = α, comp(σ⁻¹) = β}` is SymmetricFunctions §5.4's; both are used here.

*Source:* Gessel 1984; EC2 Thm 7.23.2, p. 383, Cors 7.23.4, 7.23.5, 7.23.7, pp. 384–385, Prop 7.23.20;
Axiom `SymmetricFunction/QuasiSymmetric/{RSKDescent,BorderStripSchur}.lean`.

*Needs:* §1.1; SymmetricFunctions §§1.5, 2.3, 5.1, 5.3, 5.4, 5.6; TableauAlgorithms §1.3.

**Checks.**

- `n = 2`: `(ι ⊗ ι)(C_2) = F_((2)) ⊗ F_((2)) + F_((1,1)) ⊗ F_((1,1))`, from the identity and the
  transposition, both involutions.
- `α = (2,1)`: the σ with `comp(σ⁻¹) = (2,1)` are `0 2 1` and `2 0 1`, so
  `ι(r_((2,1))) = F_((2,1)) + F_((1,2)) = ι(s_((2,1)))`.
- `⟨s_((2,1)), r_((2,1))⟩ = 1`, for the tableau `0 1 / 2`, and `⟨s_((3)), r_((2,1))⟩ = 0`.

### 1.4 The double Eulerian identities

Let `F_n(q, t) = Σ_(σ ∈ S_n) q^(maj(σ⁻¹)) t^(maj(σ))`. Prove:

1. in `ℤ[q, t]`, `F_n(q, t) = Σ_(λ ⊢ n) (Σ_(P ∈ SYT(λ)) q^(maj(P))) (Σ_(Q ∈ SYT(λ)) t^(maj(Q)))`,
   by summing the count of pairs of descent sets in §1.1;
2. with the major-index formula of SymmetricFunctions §5.3, which makes each factor the polynomial
   `q^(n(λ)) [n]_q! / ∏_(u ∈ λ) [h(u)]_q`, `F_n(q, t) = Σ_(λ ⊢ n) q^(n(λ)) t^(n(λ)) [n]_q! [n]_t! /
   ∏_(u ∈ λ) [h(u)]_q [h(u)]_t`, each summand being the product of the two polynomial quotients;
3. in `ℤ⟦q, t, z⟧`, where the infinite product converges coefficientwise, `(Σ_n F_n(q, t) z^n /
   ((q; q)_n (t; t)_n)) · ∏_(i, j ≥ 0) (1 − q^i t^j z) = 1`;
4. in `ℚ⟦q, t, z⟧`, `Σ_n F_n(q, t) z^n / ((q; q)_n (t; t)_n) = exp(Σ_(n ≥ 1) z^n / (n (1 − q^n)(1 −
   t^n)))`.

Items 3 and 4 follow from item 1, the stable principal specialization of §1.2 applied to both
factors of the Cauchy element, and its `h ⊗ m` and power-sum forms.

*Source:* Garsia–Gessel 1979; EC2 Cor 7.23.9, p. 385 (2nd ed. p. 422); Axiom
`Permutation/DoubleEulerian.lean`.

*Needs:* §§1.1, 1.2; SymmetricFunctions §§1.5, 3.3, 5.3; WordAndPermutationStatistics §1.1;
Mathlib `MvPowerSeries`, `PowerSeries.exp`.

*Suggested form:* item 1 is `sum_majorIndex_inv_majorIndex_eq_sum` in `Suggested.lean`.

**Checks.**

- `F_2 = 1 + qt` (the transposition is its own inverse with maj 1). Summing zero-indexed descent
  positions without the shift would give 2.
- `F_3 = 1 + qt + qt² + q²t + q²t² + q³t³`: `1 2 0` has `maj = 2` and inverse `2 0 1` with `maj = 1`,
  giving `q t²`, and `2 0 1` gives `q² t`. The λ-sum agrees: `(3)` gives 1, `(2,1)` gives
  `(q + q²)(t + t²)`, `(1,1,1)` gives `q³t³`.

### 1.5 Two-row tableaux, peaks and Narayana numbers

Let `n ≥ 1` and let `rect 2 n = YoungDiagram.rect 2 n` be the diagram with two rows of length n. For
`T ∈ SYT(rect 2 n)` the word whose letter at k is U if the entry k lies in the top row and D if it
lies in the bottom row is a Dyck word of semilength n, and every Dyck word arises once
(SymbolicMethodAndCombinatorialClasses §6.5). Prove that i is a descent of T exactly when the
letters at i and i + 1 are U and D, so that `des(T)` is the number of peaks of the Dyck word. Deduce:

- for `1 ≤ k ≤ n`, the number N of `T ∈ SYT(rect 2 n)` with k descents satisfies
  `n · N = C(n, k) · C(n, k − 1)`, and `N = narayana n k`;
- no `T ∈ SYT(rect 2 n)` has 0 descents or more than n descents, so summing over k gives
  `Σ_(k=1)^n narayana n k = f^(rect 2 n)`, which agrees with the hook-length value
  `f^(rect 2 n) · ∏_u h(u) = (2n)!`, the Catalan number.

*Source:* E. Deutsch 1999 (Dyck paths by number of peaks); Stanley, *Catalan Numbers*, item 168,
p. 44, and A46(a), pp. 124–125; Adin–Roichman §10.3.3 for the major index on two-rowed shapes.

*Needs:* §1.1; SymbolicMethodAndCombinatorialClasses §§6.4–6.5; SymmetricFunctions §2.6; Tau Ceti
`YoungDiagram.rect`, `TauCeti.StandardYoungTableau.rowWord`,
`TauCeti.standardCount_mul_prod_hookLength`; Mathlib `DyckWord`.

*Suggested form:* `mem_descents_rect_two_iff`, `mul_card_descents_rect_two` in `Suggested.lean`.

**Checks.**

- `n = 2`: `0 1 / 2 3` is `U U D D` with descent set `{1}`, and `0 2 / 1 3` is `U D U D` with
  descent set `{0, 2}`: one tableau each for `k = 1, 2`.
- The distributions for `n = 3, 4` are `1, 3, 1` and `1, 6, 6, 1`, with sums `5` and `14`.
- Counting the i with `i + 1` in a higher row would count valleys `D U`, with distribution `1, 3,
  1` at `k = 0, 1, 2` for `n = 3`.
- `Σ_T q^(maj(T))` for `rect 2 3` is `q³ + q⁵ + q⁶ + q⁷ + q⁹ = q³ [6]_q! / ([3]_q! [4]_q!)`,
  MacMahon's q-Catalan polynomial times `q³`.

### Examples

For `n = 3` the double Eulerian polynomial is `1 + qt + qt² + q²t + q²t² + q³t³`, with one term for
each permutation; the four middle terms come from the shape `(2,1)`.

### Dependencies

WordAndPermutationStatistics §1.1; SymmetricFunctions §§1.5, 2.2, 2.3, 2.6, 3.2, 3.3, 5.1, 5.3, 5.4, 5.6;
TableauAlgorithms §1.3; SymbolicMethodAndCombinatorialClasses §§6.4–6.5; SchurWeyl §7.1.

## Layer 2: contents and characters

### 2.1 Reverse semistandard skew tableaux

Define `ReverseSkewTableau inner outer`, for `inner ≤ outer`: a function `ℕ → ℕ → ℕ` vanishing off the
skew cells, weakly decreasing along rows and strictly decreasing down columns, in the shape of Tau
Ceti's `TauCeti.SkewSemistandardYoungTableau`, with coercion, extensionality and content. For
`inner = ⊥` construct the equivalence with `ReverseSSYT outer` of PlanePartitions §2.1, which owns the
straight case, compatible with its complementation. Prove:

- for every N, `e ↦ N − 1 − e` on the skew cells is a bijection from the reverse tableaux with entries
  below N onto `TauCeti.BoundedSkewSSYT N inner outer`, the number of entries k of one being the
  number of entries `N − 1 − k` of the other;
- for every `a : ℕ → ℕ`, the number of reverse tableaux of shape λ/μ and content a equals the number of
  semistandard tableaux of shape λ/μ and content a, the skew Kostka number. For a not of finite
  support both counts are 0; otherwise take N bounding the support, complement, and use that the
  coefficients of the skew Schur polynomial in N variables are invariant under reversing the
  variables.

*Source:* EC2 Prop 7.10.4, pp. 314–315; Macdonald I.5 (symmetry of skew Schur functions); Aigner,
p. 361 (Kostka numbers); Axiom `SymmetricFunction/Schur/Kostka.lean`.

*Needs:* SymmetricFunctions §2.2; PlanePartitions §2.1; Tau Ceti
`TauCeti.SkewSemistandardYoungTableau`, `TauCeti.BoundedSkewSSYT`.

*Suggested form:* `ReverseSkewTableau`, `natCard_reverse_eq_natCard` in `Suggested.lean`.

**Checks.**

- Shape `(2)`, one `0` and one `1`: the tableau `0 1` and the reverse tableau `1 0`, one each.
- Shape `(1,1)`, content two `0`s: none of either kind; a definition with weakly decreasing
  columns would count `0 / 0`.
- Shape `(2,1)`, two `1`s and one `0`: `0 1 / 1` is the only tableau, `1 1 / 0` the only reverse one.

### 2.2 Border-strip tableaux and skew characters

For diagrams `μ ≤ λ` and a list `α = (α_0, …, α_(k−1))` of positive integers, a border-strip tableau of
shape λ/μ and type α is a chain `μ = κ_0 ≤ κ_1 ≤ ⋯ ≤ κ_k = λ` with
`YoungDiagram.IsRimHook κ_(i+1) κ_i` and `|κ_(i+1)| = |κ_i| + α_i`; its height is
`Σ_i YoungDiagram.rimHookHeight κ_(i+1) κ_i`. These form a finite type. Define
`χ^(λ/μ)(α) = Σ_T (−1)^(ht(T)) ∈ ℤ`. Prove:

1. In Λ over every commutative ring, `s_μ p_α = Σ_λ χ^(λ/μ)(α) s_λ` over the λ with `|λ| = |μ| + Σ
   α_i`, where `p_α` is the product of the `p_(α_i)`, by iterating the multiplication rim-hook rule
   of SymmetricFunctions §2.2.
2. `χ^(λ/μ)(α) = ⟨p_α, s_(λ/μ)⟩` over ℤ; hence `χ^(λ/μ)(α)` does not depend on the order of α, and
   `χ^(λ/μ)(α) = Σ_ν c^λ_(μν) χ^ν(α)` over the ν of size `|λ| − |μ|`.
3. `χ^(λ/∅)(α) = TauCeti.spechtCharValue λ ρ` for every list α of the parts of ρ, by
   `TauCeti.spechtCharValue_eq_sum_rimHook`. With it, item 1 at `μ = ∅` is Tau Ceti's Frobenius
   formula `TauCeti.psumPart_eq_sum_spechtCharValue_smul_schurPoly`.
4. Over a ℚ-algebra, `s_(λ/μ) = Σ_ν z_ν⁻¹ χ^(λ/μ)(ν) p_ν`, the sum over the ν of size `|λ| − |μ|`.
5. The border-strip tableaux of shape λ/μ and type `1ⁿ`, `n = |λ| − |μ|`, are the saturated chains
   of TableauAlgorithms §2.2, all of height 0, so `χ^(λ/μ)(1ⁿ) = #SYT(λ/μ)`.
6. Border strips with given row lengths: for positive `a_0, …, a_(k−1)`, `k ≥ 1`, and a row `i_0`
   there are diagrams `ν ≤ κ` with κ/ν a rim hook having `a_t` cells in row `i_0 + t` for `t < k`
   and no other cells; and two rim hooks with the same numbers of cells in consecutive rows have
   cell sets that are translates of each other in `ℤ²`.
7. Over ℚ, `s_δ` for the staircase `δ = (m − 1, …, 1, 0)`, `m ≥ 1`, lies in the subalgebra
   generated by the odd power sums `p_1, p_3, p_5, …`: the staircase has no rim hook of even size,
   so `χ^δ(ν) = 0` when ν has an even part.

The orthogonality of the characters is Tau Ceti's
(`TauCeti.symmetricCharacterTable_row_orthogonality`).

*Source:* Macdonald I.3, Example 11 and I.7; Sagan §4.10; EC2 §7.17, Thm 7.17.3, Cors
7.17.4–7.17.5, Prop 7.17.7, pp. 345–348; Axiom
`SymmetricGroupCharacter/{BorderStrip,BorderStripTableau,PowerSumExpansion,Staircase}.lean`. <!--
UNVERIFIED: the Macdonald and Sagan section locators are from memory -->

*Needs:* TableauAlgorithms §2.2; SymmetricFunctions §§1.2, 2.2; SchurWeyl §§7.5, 7.10; Tau Ceti
`YoungDiagram.IsRimHook`, `YoungDiagram.rimHookHeight`, `TauCeti.spechtCharValue`,
`TauCeti.spechtCharValue_eq_sum_rimHook`, `TauCeti.zPart`.

*Suggested form:* `BorderStripTableau`, `BorderStripTableau.height`, `skewCharacter`,
`skewCharacter_perm`, `skewCharacter_bot_eq_spechtCharValue`,
`skewCharacter_eq_sum_natCard_lrTableau_mul` in `Suggested.lean`.

**Checks.**

- `χ^((2,1))((3)) = −1`: one tableau, the whole shape, of height 1.
- `χ^((2,2))((2,2)) = 2`: two tableaux, by rows (heights `0 + 0`) and by columns (`1 + 1`).
- `χ^((2,1))((2,1)) = 0`: `(2)` then the corner `(1,0)`, sign `+1`, and `(1,1)` then `(0,1)`, sign
  `−1`. `χ^((2,1))((1,2)) = 0` with no tableau at all, since the cells of `(2,1)/(1)` are not
  connected; a definition admitting disconnected strips would count one.
- `χ^((2,1)/(1))((2)) = 0 = χ^((2))((2)) + χ^((1,1))((2)) = 1 − 1`, and
  `χ^((2,1)/(1))((1,1)) = 2 = #SYT((2,1)/(1))`.
- `s_((2,1)) = (p_1³ − p_3)/3` lies in `ℚ[p_1, p_3]`, while `s_((2)) = (p_1² + p_2)/2` does not.

### Examples

The character `χ^((2,1))` takes the values `2, 0, −1` on the types `(1,1,1), (2,1), (3)`, computed by
border-strip tableaux.

### Dependencies

SymmetricFunctions §§1.2, 2.2; SchurWeyl §§7.5, 7.10; PlanePartitions §2.1 for §2.1;
TableauAlgorithms §2.2 for §2.2.

## Layer 3: Littlewood–Richardson coefficients by rectification

### 3.1 The rectification count

Let `μ ≤ λ` and ν be diagrams with `|λ| = |μ| + |ν|`, let `P_ν =
TauCeti.StandardYoungTableau.rowSuperstandard ν`, the tableau whose rows are filled in turn, and
let `N_i = ν_0 + ⋯ + ν_(i−1)`. Write `st L` for the standardization of a semistandard skew tableau
L (SchurWeyl §7.1). Prove:

1. A skew semistandard tableau whose Knuth reading word is weakly increasing rectifies to a single
   row.
2. *Windows.* For L of shape λ/μ and content ν and every i, every prefix of the
   Littlewood–Richardson reading word of L has at least as many letters i as letters `i + 1` iff
   `JdtEquiv ((st L)|_[N_i, N_(i+2))) (P_ν|_[N_i, N_(i+2)))`.
3. *Recognition of standardizations.* A standard skew tableau T of shape λ/μ is `st L` for a
   Littlewood–Richardson tableau L of content ν iff `JdtEquiv (T|_[N_i, N_(i+2))) (P_ν|_[N_i,
   N_(i+2)))` for every `i < ℓ(ν)`, with `N_(ℓ(ν)+1) = N_(ℓ(ν))`. For `ℓ(ν) ≥ 2` the condition at
   the last row `i = ℓ(ν) − 1` follows from the one at `ℓ(ν) − 2`, because jeu de taquin
   equivalence is compatible with restriction; for `ℓ(ν) = 1` it is the whole condition and cannot
   be dropped.
4. `L ↦ st L` is a bijection from `TauCeti.LRTableau μ λ ν` onto the standard skew tableaux of
   shape λ/μ that rectify to `P_ν`. For `μ = ∅`, `λ = ν` the only Littlewood–Richardson tableau is
   `TauCeti.LRTableau.highestWeight ν`, with standardization `P_ν`.
5. *The rectification count.* For **every** standard tableau P of shape ν, `#{T ∈ SYT(λ/μ) : rect T
   = P} = c^λ_(μν)`. For `P = P_ν` this is item 4; that the left side is the same for two targets
   of one shape is TableauAlgorithms §2.3. No hypothesis on sizes or containment is needed in the
   final statement: without it both sides are 0.
6. *Counting by shape.* `#SYT(λ/μ) = Σ_ν c^λ_(μν) f^ν` over the ν of size `|λ| − |μ|`.

The rules `s_(λ/μ) = Σ_ν c^λ_(μν) s_ν` (SymmetricFunctions §2.2) and `s_μ s_ν = Σ_κ c^κ_(μν) s_κ`
(SchurWeyl §7.10) are used here, not restated. The proof above is free of symmetric functions.

*Source:* van Leeuwen, Theorem 1.4.4 and Corollary 2.5.3 (the count for an arbitrary fixed target);
Fulton §§5.1–5.2; Macdonald I.9; EC2 Thms A1.3.1, A1.3.3, Def A1.3.5, Lemmas A1.3.6–A1.3.7 (the 2nd
edition renumbers Appendix 1; see References); Axiom
`YoungTableau/LittlewoodRichardson/{Standardization,StandardizationJdt,LatticeWindow,StraightLRTableau,LRTableauCount,JeuDeTaquinRule}.lean`,
`YoungTableau/JeuDeTaquin/RectifyOneRow.lean`.

*Needs:* TableauAlgorithms §§1.1, 1.2, 2.1, 2.3; SchurWeyl §§7.1, 7.2; Tau Ceti
`TauCeti.LRTableau`, `TauCeti.LRTableau.highestWeight`,
`TauCeti.StandardYoungTableau.rowSuperstandard`, `List.IsLatticeWord`.

*Suggested form:* `natCard_rectify_eq_natCard_lrTableau`, `card_skewStandard_eq_sum` in
`Suggested.lean`, with rectification read as insertion of the Knuth reading word (TableauAlgorithms
§2.1).

**Checks.**

- `c^((3,2,1))_((2,1),(2,1)) = 2`: the shape `(3,2,1)/(2,1)` has the three pairwise incomparable
  cells `(0,2), (1,1), (2,0)`; its six standard tableaux have as Knuth reading words the six
  permutations of `0 1 2`. Of these `0 2 1` and `2 0 1` insert to `0 1 / 2`, `1 0 2` and `1 2 0` to
  `0 2 / 1`, `0 1 2` to the row and `2 1 0` to the column: two for each of the two targets of shape
  `(2,1)`, and `6 = 1 · 1 + 2 · 2 + 1 · 1` in item 6.
- Item 3 for `ν = (2)` and `λ/μ = (1,1)/∅`: the column `0 / 1` is not the standardization of any
  tableau of content `(2)`, which would put two equal entries in one column, and the condition at
  `i = 0`, the only one, compares the column with the row `0 1` and fails. Conditions for
  `i < ℓ(ν) − 1` alone would be empty and accept it.

### 3.2 Intertwining numbers

For skew shapes `θ = λ/μ` and `σ = κ/ρ` with N cells each, the intertwining number is
`⟨s_θ, s_σ⟩ = Σ_ν c^λ_(μν) c^κ_(ρν)` (SymmetricFunctions §2.2 and the orthonormality of the
`s_ν`). Prove:

1. *Reading permutations.* For a standard skew tableau T of shape θ, its Littlewood–Richardson
   reading word is a permutation of `0, …, N − 1`, `readingPerm T : Equiv.Perm (Fin N)`. The set of
   reading permutations of standard tableaux of shape θ is a union of classes of permutations with
   a common recording tableau (SchurWeyl §7.1's dual equivalence), and the number of standard
   tableaux of shape θ whose Knuth reading word inserts to a fixed standard tableau of shape ν is
   `c^λ_(μν)` (§3.1).
2. *Pairs of tableaux.* `⟨s_θ, s_σ⟩` is the number of pairs `(P, Q)` of standard tableaux of shapes
   θ and σ with `readingPerm Q = (readingPerm P)⁻¹`.
3. *Bijections of skew shapes.* Write `a ≼_NW b` for the product order `a ≤ b` on `ℕ × ℕ` (row of a
   at most that of b, column of a at most that of b) and `a ≼_SW b` for `b.1 ≤ a.1 ∧ a.2 ≤ b.2` (a
   in the row of b or below, in the column of b or to its left). Then `⟨s_θ, s_σ⟩` is the number of
   bijections `f` from the cells of θ to the cells of σ such that `a ≼_NW b ⇒ f a ≼_SW f b` and `f
   a ≼_NW f b ⇒ a ≼_SW b` for all cells a, b of θ.
4. *The mirrored count.* With `a ≼_NE b` for `a.1 ≤ b.1 ∧ b.2 ≤ a.2`, the number of bijections f
   with `a ≼_NW b ⇒ f a ≼_NE f b` and `f a ≼_NW f b ⇒ a ≼_NE b` is also `⟨s_θ, s_σ⟩`: composing f
   with the half turn of σ (inside the bounding rectangle of κ, which gives a skew shape `σ°`)
   carries these bijections onto those of item 3 for θ and `σ°`, and `s_(σ°) = s_σ`
   (SymmetricFunctions §2.2).

Items 3 and 4 select different bijections, with the same count.

*Source:* Zelevinsky 1981 (pictures between skew shapes); van Leeuwen §1.5; Fomin–Greene 1993; EC2
Thms A1.3.8, A1.3.9, pp. 434–435; Axiom
`YoungTableau/LittlewoodRichardson/{InverseReadingWords,IntertwiningBijection}.lean`.

*Needs:* §3.1; TableauAlgorithms §1.1; SchurWeyl §§7.1, 7.5; SymmetricFunctions §2.2; Tau Ceti
`TauCeti.rsk`, `Equiv.Perm.rsk_inv`, `TauCeti.SkewSemistandardYoungTableau.readingWord`.

*Suggested form:* `WeaklySW`, `sum_lr_mul_lr_eq_card_bijections`,
`sum_lr_mul_lr_eq_card_inversePairs` in `Suggested.lean`, with the left sides written as
`Σ_ν c^λ_(μν) c^κ_(ρν)`.

**Checks.**

- `θ = σ = (2)`: one bijection, the identity; the swap fails since `(0,0) ≼_NW (0,1)` while
  `(0,1) ≼_SW (0,0)` fails. With the northeast relation the swap is the one bijection, and the
  identity fails: the count is 1 either way, `⟨h_2, h_2⟩ = 1`, but the selected bijection is not.
- `θ = (2)`, `σ = (1,1)`: no bijection, `⟨h_2, e_2⟩ = 0`.
- `θ = σ = (2,1)/(1)`: the two standard tableaux have reading words `0 1` and `1 0`, both
  involutions, so item 2 counts 2 pairs, and `⟨h_1², h_1²⟩ = 2`.

### 3.3 Berenstein–Zelevinsky patterns

Fix `r ∈ ℕ` and let `I_r = {(i, j, k) ∈ ℕ³ : i, j, k < r, i + j + k = r}`. For functions
`l, m, n : ℕ → ℕ` (read at `1, …, r − 1`), a BZ pattern of type `(r, l, m, n)` is a function
`y : ℕ³ → ℤ`, zero off `I_r`, such that for every `1 ≤ c < r`:

- along the line `i = c`, `Σ_(t=0)^(r−c) y(c, r−c−t, t) = l(r − c)`, with every partial sum
  `Σ_(t=0)^s` nonnegative;
- along the line `j = c`, `Σ_t y(t, c, r−c−t) = m(r − c)`, partial sums in increasing t
  nonnegative;
- along the line `k = c`, `Σ_t y(r−c−t, t, c) = n(r − c)`, partial sums in increasing t
  nonnegative.

In the triangular picture the node `(i, j, k)` sits in row `r − i` from the apex at position
k from the left side, so the three families are the horizontal rows, the northwest columns and the
southwest columns. For diagrams λ, μ, ν
with at most r rows and `|λ| = |μ| + |ν|`, the BZ type is `l(i) = λ_(r−i−1) − λ_(r−i)`,
`m(i) = μ_(i−1) − μ_i`, `n(i) = ν_(i−1) − ν_i` (zero-indexed row lengths).

Construct an explicit equivalence between `TauCeti.LRTableau ν λ μ` (shape λ/ν, content μ) and the
BZ patterns of this type, as follows. For an LR tableau L let `a(p, q) = L.rowCount p q`, the
number of entries q in row p (`q ≤ p < r`). Put `Ã(r, q) = μ_(q−1) − μ_q`,
`Ã(p, p) = −(ν_p + Σ_(t<p) a(p, t))` and `Ã(p, q) = a(p, q)` for `q < p < r`; the pattern of L is
`y(i, j, k) = Ã(i + j, i) − Ã(i + j − 1, i − 1)`, the second term absent when `i = 0`. Prove that
its partial sums along the three families are the entries `a(p, q)`, the slacks of column
strictness and the slacks of the ballot condition, that this is a BZ pattern, and that the map is
bijective, with inverse reading `a(p, q)` off partial sums of the lines `j = p − q` and
reconstructing L by `TauCeti.SkewSemistandardYoungTableau.ofRowCount`. Deduce that the set of BZ
patterns of each type is finite and that `#BZ(r, l, m, n) = c^λ_(μν)`, with
`c^λ_(μν) = c^λ_(νμ)` (SchurWeyl §7.2).

Puzzles, hives and the associated tilings give further integer-point models of `c^λ_(μν)`; they are
TensorProductCombinatorics' and are not compared here.

*Source:* Berenstein–Zelevinsky 1992; Pak–Vallejo 2005, which relates these patterns to the other
polyhedral models; Propp, *Handbook* p. 564 (the tiling model); EC2 Def A1.3.10, Thm A1.3.11,
equation (A1.151); Axiom `YoungTableau/LittlewoodRichardson/BZPattern.lean`.

*Needs:* SchurWeyl §7.2; Tau Ceti `TauCeti.LRTableau`, `TauCeti.SkewSemistandardYoungTableau.rowCount`,
`TauCeti.SkewSemistandardYoungTableau.ofRowCount`.

*Suggested form:* `bzIndex`, `IsBZPattern`, `finite_bzPattern_and_natCard_eq` in `Suggested.lean`.

**Checks.**

- `r = 2`, so `I_2 = {(1,1,0), (1,0,1), (0,1,1)}`. `λ = (1,1)`, `μ = ν = (1)`: type
  `l = (0)`, `m = n = (1)`, one pattern `y(0,1,1) = 1`, the others 0, and `c = 1`. `λ = (2)`,
  `μ = ν = (1)`: `l = (2)`, one pattern `y(1,1,0) = y(1,0,1) = 1`, `y(0,1,1) = 0`, and `c = 1`.
  `λ = (1,1)`, `μ = (2)`, `ν = ∅`: no pattern, and `c = 0` since `(2) ⊄ (1,1)`.
- `r = 4`, `l = (1,2,0)`, `m = (1,1,0)`, `n = (1,2,1)`: exactly two patterns. In
  the first, `y(2,0,2) = 2`, `y(2,1,1) = −1`, `y(2,2,0) = 1`, `y(3,0,1) = 1`, `y(0,1,3) = 1`,
  `y(0,3,1) = 1` and the other six nodes are 0; in the second, `y(2,0,2) = 2`, `y(1,1,2) = −1`,
  `y(1,3,0) = 1`, `y(3,0,1) = 1`, `y(0,1,3) = 1`, `y(0,2,2) = 1` and the others 0. Negative entries
  occur, so the patterns are not the LR tableaux' row counts themselves.
- `r = 1`: `I_1` is empty and there is one pattern, matching `c^((a+b))_((a),(b)) = 1`.

### Examples

`c^((3,2,1))_((2,1),(2,1)) = 2` three ways: two Littlewood–Richardson tableaux (SchurWeyl §7.2),
two standard tableaux rectifying to `0 2 / 1` (§3.1), and two BZ patterns of type
`r = 3`, `l = m = n = (1,1)` (§3.3).

### Dependencies

TableauAlgorithms §§1.1, 1.2, 2.1, 2.3; SchurWeyl §§7.1, 7.2, 7.5; SymmetricFunctions §2.2.

## Downstream consumers

- SchurWeyl and TensorProductCombinatorics can take the rectification count, the intertwining
  numbers and the BZ patterns as further models of the coefficients `c^λ_(μν)`, the multiplicities
  in tensor products of polynomial representations and in restrictions to Young subgroups.
- The skew characters `χ^(λ/μ)` are the character values of the skew Specht modules, and §2.2 gives
  them by a signed count.

## Scope and ownership

This roadmap owns the enumeration of tableaux by descents, by border strips and by rectification:
the descents of the RSK tableaux, the count of pairs of descent sets and the descents of transposes
(§1.1); the symmetry of descents on skew shapes and the principal specializations through the major
index (§1.2); the quasisymmetric expansions of the Cauchy elements and of ribbon Schur functions
(§1.3); the double Eulerian identities (§1.4); the descents of tableaux of shape `(n, n)` (§1.5);
reverse semistandard tableaux of skew shape (§2.1); border-strip tableaux and skew characters
(§2.2); the rectification count (§3.1); intertwining numbers (§3.2); Berenstein–Zelevinsky patterns
(§3.3).

Owned elsewhere: reading words, Knuth classes, insertion, standardization of tableaux, Greene's
invariants, jeu de taquin equivalence, growth diagrams with the independence of the target,
evacuation, promotion, symmetric matrices and dual RSK (TableauAlgorithms); slides, rectification,
dual equivalence, Littlewood–Richardson tableaux and the rule, RSK of matrices (SchurWeyl
§§7.1–7.2, 7.10–7.11); skew and ribbon Schur functions, rim-hook rules, the descent set of a
standard skew tableau, Gessel's expansion, `ι(f) = Σ_α ⟨f, r_α⟩ F_α`, `⟨r_α, r_β⟩` as a count, the
major-index formula (SymmetricFunctions); descents and major index of words
(WordAndPermutationStatistics §1.1); Narayana numbers and the bijection of two-row tableaux with
Dyck words (SymbolicMethodAndCombinatorialClasses §§6.4–6.5); reverse semistandard tableaux of
straight shape (PlanePartitions §2.1); hives, honeycombs, puzzles (TensorProductCombinatorics); the
orthogonality of characters (Tau Ceti).

Outside this roadmap: crystal operators, shifted tableaux, and K-theoretic Littlewood–Richardson rules.

## Exact supplier contracts

### From Mathlib

- `YoungDiagram` with its lattice order, `transpose`, `rowLen`, `colLen`, `cells`; `Nat.Partition`;
  `SemistandardYoungTableau`; `DyckWord`.
- `Equiv.Perm`, `List.ofFn`, `Polynomial`, `PowerSeries`, `MvPowerSeries`, `PowerSeries.exp`.

### From Tau Ceti

- **Tableaux** (`Combinatorics/Young/`): `TauCeti.SkewSemistandardYoungTableau` with `content`,
  `readingWord`, `rowCount`, `ofRowCount`, and `TauCeti.BoundedSkewSSYT` (`SkewTableau.lean`);
  `TauCeti.SkewStandardYoungTableau` with `toSemistandard`, `transpose`, `botEquiv`
  (`StandardTableau/Skew.lean`); `TauCeti.StandardYoungTableau` with `rowWord`
  (`StandardTableau/LatticeWord.lean`), `toRows` (`StandardTableau/Rows.lean`), `rowSuperstandard`
  (`StandardTableau/Reading.lean`); `TauCeti.standardCount` (`StandardTableau/Basic.lean`);
  `TauCeti.standardCount_mul_prod_hookLength` (`HookLength/Formula.lean`); `YoungDiagram.rect`
  (`Rect/Basic.lean`); `YoungDiagram.IsRimHook`, `YoungDiagram.rimHookHeight` (`RimHook.lean`).
- **Littlewood–Richardson** (`Combinatorics/Young/LittlewoodRichardson/Basic.lean`):
  `TauCeti.LRTableau`, `TauCeti.LRTableau.highestWeight`; `List.IsLatticeWord`
  (`RobinsonSchensted.lean`).
- **RSK**: `TauCeti.robinsonSchensted` (`RobinsonSchensted.lean`), `TauCeti.rsk`,
  `Equiv.Perm.rowWord_rsk_apply` (`RSK.lean`), `Equiv.Perm.rsk_inv` (`Schensted/Symmetry.lean`).
- **Characters and symmetric functions**: `TauCeti.spechtCharValue`
  (`RepresentationTheory/Symmetric/Specht/Character.lean`),
  `TauCeti.spechtCharValue_eq_sum_rimHook` (`Specht/MurnaghanNakayama.lean`),
  `TauCeti.psumPart_eq_sum_spechtCharValue_smul_schurPoly`
  (`RepresentationTheory/Symmetric/FrobeniusCharacteristic.lean`),
  `TauCeti.symmetricCharacterTable_row_orthogonality` (`Specht/Orthogonality.lean`),
  `TauCeti.zPart` (`RepresentationTheory/Symmetric/ClassSize.lean`), `TauCeti.SymmetricFunction`,
  `TauCeti.gaussianBinomial` (`RingTheory/Polynomial/GaussianBinomial/Basic.lean`).

### From TauCetiRoadmap.RepresentationTheory.SchurWeyl

Section 7.1 supplies slides, rectification and its independence of the slide order, standardization
and destandardization of skew tableaux, Knuth equivalence as equality of insertion tableaux, and
dual equivalence; §7.2 the Littlewood–Richardson tableaux, their rule and `c^κ_(μν) = c^κ_(νμ)`;
§7.5 the ring `Λ_R` with its Hall form; §7.10 the rule in `Λ_R`.

### From TauCetiRoadmap.SymmetricFunctions

Section 1.2 supplies the power-sum basis over ℚ; §1.5 the Cauchy elements `C_n`, `C′_n` with their
`h ⊗ m` and power-sum forms; §2.2 skew Schur functions, `s_(λ/μ) = Σ_ν c^λ_(μν) s_ν`, the half-turn
invariance, the monomial expansion and the multiplication rim-hook rule; §2.3 ribbon Schur
functions; §3.2 the finite principal specialization; §3.3 the stable one; §5.1 QSym, `F_α`, `ι` and
the reversal ρ; §2.6 the descent set of a standard skew tableau; §5.3 Gessel's expansion, `ps_q(F_α)`
and the major-index formula; §5.4 `⟨r_α, r_β⟩` as a count of permutations; §5.6 `ι(f) = Σ_α ⟨f,
r_α⟩ F_α`.

### From TauCetiRoadmap.TableauAlgorithms

Section 1.1 supplies the Knuth reading word; §1.2 standardization and its compatibility with
insertion; §1.3 the lengths of the longest increasing and decreasing subsequences of a permutation
as the first row and column lengths of its RSK shape; §2.1 `JdtEquiv`, its description by Knuth
reading words, `rect T = P(knuthReadingWord T)` and its compatibility with restriction; §2.2
standard skew tableaux as saturated chains; §2.3 the independence of `#{T ∈ SYT(λ/μ) : rect T = P}`
of the choice of P in its shape.

### From TauCetiRoadmap.WordAndPermutationStatistics

Section 1.1 supplies `descentSet` and `majorIndex` of a word `w : Fin n → α` over a linear order,
zero-indexed, and on `Equiv.Perm (Fin n)` read as a word.

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

Section 6.5 supplies the bijection of the standard tableaux of shape `(n, n)` with the Dyck words of
semilength n and the fact that a change of row from top to bottom is a peak; §6.4 the count of Dyck
words by peaks with `n · narayana n k = C(n, k) C(n, k − 1)`.

### From TauCetiRoadmap.PlanePartitions

Section 2.1 supplies `ReverseSSYT μ` for a straight shape with its complementation.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof can be read. It is a
reading aid: Axiom's definitions are not prescriptive, and several differ from this roadmap's
conventions (its entries start at 1, its slides move the right neighbour on ties, and its
Littlewood–Richardson coefficient is a rational Hall inner product).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| §§1.1, 1.3 | `SymmetricFunction/QuasiSymmetric/{RSKDescent,BorderStripSchur}.lean` |
| §1.2 | `SymmetricFunction/QuasiSymmetric/{DescentSymmetry,PrincipalSpecialization,PrincipalSpecializationFin}.lean` |
| §1.4 | `Permutation/DoubleEulerian.lean` |
| §2.1 | `SymmetricFunction/Schur/Kostka.lean` |
| §2.2 | `SymmetricGroupCharacter/{BorderStrip,BorderStripTableau,PowerSumExpansion,Staircase}.lean` |
| §3.1 | `YoungTableau/LittlewoodRichardson/{Standardization,StandardizationJdt,LatticeWindow,StraightLRTableau,LRTableauCount,JeuDeTaquinRule}.lean` |
| §3.2 | `YoungTableau/LittlewoodRichardson/{InverseReadingWords,IntertwiningBijection}.lean` |
| §3.3 | `YoungTableau/LittlewoodRichardson/BZPattern.lean` |

## References

Locators into EC2 give theorem numbers of the first edition, with first-edition pages; a page
marked "2nd ed." belongs to the second edition. The first-edition pages of single theorems are
those recorded in the blueprint of the formalization below and were not compared with the book; the
section openings (pp. 308, 345, 356, 382, 413) agree with the author's published table of contents.
Appendix 1 is renumbered in the second edition: the rectification count and the pattern count,
Theorems A1.3.1 and A1.3.11 here, are to be found among its Theorems A1.5.1 (p. 704) and A1.6.4 (p.
712). <!-- UNVERIFIED: which first-edition theorem corresponds to which of A1.5.1, A1.6.4; second
edition not available -->

- R. P. Stanley, *Enumerative Combinatorics, Volume 2*, Cambridge Studies in Advanced Mathematics
  62, Cambridge University Press, 1999; second edition (vol. 208 of the series), 2023. §§7.10,
  7.17, 7.19, 7.23 and Appendix 1 (by S. Fomin), §A1.3. Lemma A1.3.6 appears in §3.1 with its
  condition imposed at every row of ν, which matters when ν has one row. <!-- UNVERIFIED: series
  number and year of the second edition -->
- R. M. Adin and Y. Roichman, *Standard Young tableaux*, in: M. Bóna (ed.), *Handbook of
  Enumerative Combinatorics*, CRC Press, 2015, pp. 895–974; arXiv:1408.4497, whose numbering is
  cited. Definition 10.4, Proposition 10.6, §10.3.3, Theorem 10.26.
- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007.
  P. 361.
- A. D. Berenstein and A. V. Zelevinsky, *Triple multiplicities for sl(r+1) and the spectrum of the
  exterior algebra of the adjoint representation*, J. Algebraic Combin. 1 (1992), 7–22.
- E. Deutsch, *Dyck path enumeration*, Discrete Math. 204 (1999), 167–202.
- S. Fomin and C. Greene, *A Littlewood–Richardson miscellany*, European J. Combin. 14 (1993),
  191–212.
- W. Fulton, *Young Tableaux*, London Mathematical Society Student Texts 35, Cambridge University
  Press, 1997. Chapter 5.
- A. M. Garsia and I. Gessel, *Permutation statistics and partitions*, Adv. Math. 31 (1979),
  288–305.
- I. M. Gessel, *Multipartite P-partitions and inner products of skew Schur functions*, in:
  *Combinatorics and Algebra*, Contemporary Mathematics 34, American Mathematical Society, 1984,
  pp. 289–317.
- M. A. A. van Leeuwen, *The Littlewood–Richardson rule, and related combinatorics*, in:
  *Interaction of Combinatorics and Representation Theory*, MSJ Memoirs 11, Mathematical Society of
  Japan, 2001, pp. 95–145; arXiv:math/9908099. §1.5, Theorem 1.4.4, Corollary 2.5.3.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Oxford University
  Press, 1995. Chapter I, §§3, 5, 7, 9.
- I. Pak and E. Vallejo, *Combinatorics and geometry of Littlewood–Richardson cones*, European J.
  Combin. 26 (2005), 995–1008; arXiv:math/0407170.
- J. Propp, *Enumeration of tilings*, in: M. Bóna (ed.), *Handbook of Enumerative Combinatorics*,
  CRC Press, 2015. P. 564.
- B. E. Sagan, *The Symmetric Group*, second edition, Graduate Texts in Mathematics 203, Springer, 2001.
  §4.10.
- R. P. Stanley, *Catalan Numbers*, Cambridge University Press, 2015.
- A. V. Zelevinsky, *A generalization of the Littlewood–Richardson rule and the
  Robinson–Schensted–Knuth correspondence*, J. Algebra 69 (1981), 82–94.
- Axiom Math, *R. Stanley's Enumerative Combinatorics formalized in Lean 4*,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.

<!-- UNVERIFIED: the page ranges of Fomin–Greene, Pak–Vallejo, van Leeuwen's printed version and the Adin–Roichman chapter; the numbers of results inside Gessel 1984 and Garsia–Gessel 1979 are not given because the texts were not available -->
