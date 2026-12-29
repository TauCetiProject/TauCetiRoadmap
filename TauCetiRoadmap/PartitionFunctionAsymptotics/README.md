# Roadmap: The partition function: divisor sums, self-conjugate partitions and asymptotics

**Summary.** Write `p(n)` for the number of partitions of `n`. This roadmap proves three kinds
of results about `p(n)` and its relatives.

The first is arithmetic. If `S` is a set of positive integers, `p_S(n)` counts the partitions
of `n` into parts in `S` and `σ_S(k)` is the sum of the divisors of `k` that lie in `S`, then
`n p_S(n) = ∑_{k=1}^{n} σ_S(k) p_S(n − k)` for every `n`. For `S` the positive integers this
is `n p(n) = ∑ σ(k) p(n − k)`, and it is equivalent to the formal identity
`X E′ = −E ∑ σ(k) Xᵏ` for the Euler product `E = ∏ (1 − Xᵏ)`.

The second is bijective. The Frobenius coordinates of a Young diagram, the arms and legs of its
diagonal hooks, determine it ([SymmetricFunctions] §2.3); read as two finite sets of naturals of
equal size, every such pair occurs. A partition equal to its conjugate is determined by its arms
alone, so the
self-conjugate partitions of `n` are equinumerous with the partitions of `n` into distinct odd
parts and have generating function `∏_{i ≥ 0} (1 + q^{2i+1})`. Removing the Durfee square of a
self-conjugate partition leaves a partition into parts at most the side of the square, counted
twice.

The third is analytic. On the unit disc `P(q) = ∑ p(n) qⁿ` is `1/∏(1 − qᵏ)`, and through the
inversion law of the Dedekind eta function it satisfies, for `Re z > 0`,
`P(e^{−z}) = √(z/2π) · exp(π²/(6z) − z/24) · P(e^{−4π²/z})`. Hence
`log P(e^{−t}) = π²/(6t) + ½ log(t/2π) − t/24` up to an error between `0` and
`e^{−s}/(1 − e^{−s})²`, `s = 4π²/t`, for every `t > 0`. A circle-method theorem then turns such
information into coefficient asymptotics: if `F(z) = ∑ aₙ e^{−nz}` behaves like
`C z^β e^{A/z}` as `z → 0` in the cone `|Im z| ≤ Re z`, and is smaller by a factor `e^{−c/Re z}`
on the rest of each circle, then `aₙ ∼ C A^{β/2+1/4} e^{2√(An)} / (2√π n^{β/2+3/4})`. Applied to
`P`, this is the Hardy–Ramanujan formula `p(n) ∼ exp(π √(2n/3)) / (4n√3)`; applied to
`P(q)/P(q²)` and `P(q)P(q⁴)/P(q²)²` it gives the numbers of partitions into distinct parts,
`∼ exp(π √(n/3)) / (4 · 3^{1/4} n^{3/4})`, and of self-conjugate partitions,
`∼ exp(π √(n/6)) / (2 · 24^{1/4} n^{3/4})`. Elementary bounds come with it: `p(n) ≤ e^{π√(2n/3)}`
for every `n`.

The roadmap rests on Mathlib's partitions, their restricted and odd–distinct families,
conjugation through Young diagrams, the weighted product formula and the pentagonal series, and
on Mathlib's Dedekind eta function with its inversion law `η(−1/τ) = (√i)⁻¹ √τ η(τ)`. Tau Ceti
identifies the diagram of the conjugate with the transposed diagram and has the arm and leg
lengths of a cell. From [SymmetricFunctions] §2.3 the roadmap takes the Frobenius coordinates
with their strict decrease, their size formula, their injectivity and their behaviour under
transposition. From
[QSeriesPartitionsAndMockModularForms] the roadmap takes the partition series and its analytic
realization, leaving there the Durfee identity for all partitions and Euler's identity, and from
Mathlib's Euler function the identification of `∏ (1 − qᵏ)` with the pentagonal series on the
disc. The general transformation law of eta under `SL(2, ℤ)` belongs to [ModularForms], and
Laplace's method for integrals with a fixed phase to [AsymptoticExpansions]; neither is needed by
the routes here.

Layer 1 proves the divisor-sum recurrences and the logarithmic derivative of the Euler product.
Layer 2 defines the Durfee size and the set form of the Frobenius coordinates, proves that every
pair of sets of equal size occurs, and proves the results on self-conjugate partitions. Layer 3
defines `P` on the unit disc and proves its bounds, the modular transformation, the modular
estimate of `log P(e^{−t})` and the minor-arc bounds.
Layer 4, independent of the others, is the circle method: the Gaussian major arc and the
coefficient theorem. Layer 5 applies Layer 4 to all partitions, to partitions into distinct
parts and to self-conjugate partitions.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. Fourteen of them are the
theorems this Summary names; the others are API of the owned definitions and lemmas of the
routes (the counts of 1.1, the Durfee-size facts of 2.1, the API of 3.1, the bounds of 3.5, the
major arc of 4.2, the generating functions and minor-arc bounds of 5.2 and 5.3), which later
statements use. Three short lemmas are proved there and are not targets:
`YoungDiagram.durfeeSize_transpose` (2.1) and the two bridges of 2.2. The file is not an
exhaustive acceptance test: the other headlines of this README are targets of the same standing,
stated in prose with their locators or proof routes.

## Conventions

- **Partitions.** A partition of `n` is Mathlib's `Nat.Partition n`, and
  `p(n) = Fintype.card (Nat.Partition n)`, with `p(0) = 1`. Partitions with parts satisfying a
  decidable predicate `S : ℕ → Prop` are Mathlib's `Nat.Partition.restricted n S`; the
  predicate is read only on positive integers, since parts are positive. Mathlib's
  `Nat.Partition.distincts n` and `Nat.Partition.oddDistincts n` are the partitions into distinct,
  respectively distinct odd, parts. `Q(n)` is `#(Nat.Partition.distincts n)` and `sc(n)` is
  `#(Nat.Partition.selfConjugates n)` (2.3).
- **Divisor sums.** `σ(k)` is `ArithmeticFunction.sigma 1 k`, with `σ(0) = 0`; for a predicate
  `S`, `σ_S(k) = ∑ d ∈ k.divisors.filter S, d`, so `σ_S(0) = 0`.
- **Young diagrams.** Mathlib's `YoungDiagram`, with cells `(i, j)` (row `i`, column `j`)
  counted from `0`, `rowLen`, `colLen`, `transpose`, and `YoungDiagram.ofPartition`. The
  conjugate `Nat.Partition.conjugate` is the partition of the transposed diagram. Stanley counts
  rows from `1`, so his Frobenius arm `λᵢ − i` is `rowLen (i − 1) − i` here: the arm of the
  diagonal hook in row `i` (counted from `0`) is `rowLen i − i − 1`. Tau Ceti's
  `YoungDiagram.armLength μ (i, j)` is `rowLen i − j − 1` and `YoungDiagram.legLength μ (i, j)`
  is `colLen j − i − 1`, in truncated subtraction.
- **Formal series.** `PowerSeries R`, with Mathlib's coefficientwise (pi) topology for infinite
  products (`PowerSeries.WithPiTopology`). The Euler product `∏_{k ≥ 1} (1 − Xᵏ)` is Mathlib's
  `PowerSeries.pentagonalSeries R` (Mathlib's `PowerSeries.WithPiTopology.hasProd_one_sub_X_pow`
  identifies the two).
- **The analytic generating function.** `partitionGenFun q = ∑' n, p(n) * q ^ n`. It converges
  exactly on the open unit disc; off it the `tsum` takes its junk value `0` (so
  `partitionGenFun 1 = 0`), and every theorem except the domination bound of 3.1 assumes
  `‖q‖ < 1`. Mathlib's `eulerFunction q = ∑' n, coeff n (pentagonalSeries) * q ^ n` is
  `∏ (1 − q^{n+1})` on the disc (`hasProd_eulerFunction`), and
  `partitionGenFun q = (eulerFunction q)⁻¹` there (3.1). In the right half-plane we write
  `z = t + iθ` with `t > 0` and `q = e^{−z}`; then `‖q‖ = e^{−t}`, and the circle `‖q‖ = e^{−t}`
  is `θ ∈ [−π, π]`.
- **Roots and powers.** `Complex.sqrt w = w ^ (1/2 : ℂ)` is Mathlib's principal square root,
  and `z ^ (β : ℂ)` the principal power; on `Re z > 0` both are holomorphic and positive on the
  positive axis. Real powers of `n` are `Real.rpow`.
- **Asymptotics.** `u ∼ v` is Mathlib's `Asymptotics.IsEquivalent atTop u v`. Statements at
  `n = 0`, where `√(A/n)` and `n^{−β/2−3/4}` take junk values, are ignored by `atTop`.
- **The cone.** `saddleCone = {z | 0 < Re z ∧ |Im z| ≤ Re z}`; "`z → 0` in the cone" is the
  filter `𝓝[saddleCone] 0`. On the circle of radius `e^{−t}` the major arc `|θ| ≤ t` is the part
  of the line `Re z = t` inside the cone, and the minor arcs are `t ≤ |θ| ≤ π`.
- **Namespace.** Implementations live in the `TauCeti` namespace; `Suggested.lean` states the
  prototypes in the namespace `TauCetiRoadmap.PartitionFunctionAsymptotics`, with its
  sub-namespaces `Nat.Partition` and `YoungDiagram` for the extensions of Mathlib's namespaces.

## Layer 1: divisor sums and the logarithmic derivative

### 1.1 Multiplicities of a part

- **Removing copies of a part** (`Nat.Partition.card_restricted_le_count`). For `d > 0` with
  `S d`, the partitions of `n` with parts in `S` and at least `j` parts equal to `d` are counted
  by `p_S(n − jd)` if `jd ≤ n`, and there are none otherwise.
- **Total multiplicity of a part** (`Nat.Partition.sum_count_parts_restricted`). For `d > 0` with
  `S d`, the number of parts equal to `d`, summed over the partitions of `n` with parts in `S`,
  is `∑_{1 ≤ j ≤ n/d} p_S(n − jd)`.

*Proof route.* Removing `j` copies of `d` from the multiset of parts is a bijection onto the
partitions of `n − jd` with parts in `S`, inverse to adding them, and keeps every part in `S`
because `S d`. For the total, write the multiplicity of `d` in `μ` as the number of `j ≥ 1`
with `j ≤ count d μ`, exchange the two sums, and apply the first headline; `jd ≤ n` is
`j ≤ n/d`.

*Needs:* Mathlib `Nat.Partition.restricted`, `Multiset.count`, `Multiset.le_count_iff_replicate_le`.

**Checks.**
- `n = 4`, `d = 1`, all parts allowed: the partitions `4, 31, 22, 211, 1111` contain
  `0 + 1 + 0 + 2 + 4 = 7` ones, and `p(3) + p(2) + p(1) + p(0) = 3 + 2 + 1 + 1 = 7`.
- `n = 0`: both sides of the total are `0` (the empty sum over `j ∈ [1, 0]`).
- Negative control for `S d`: with `S` the odd numbers and `d = 2`, the left side is `0` for
  every `n`, while the right side at `n = 2` would be `p_S(0) = 1`.

### 1.2 The divisor-sum recurrence

- **Restricted partitions** (`Nat.Partition.mul_card_restricted_eq_sum`). For every `n` and
  every predicate `S`, `n p_S(n) = ∑_{k=1}^{n} σ_S(k) p_S(n − k)` in `ℕ` [DLMF, 26.10.11,
  p. 628].
- **All parts.** `n p(n) = ∑_{k=1}^{n} σ(k) p(n − k)` [DLMF, 27.14.7, p. 646, which prints
  `σ₁(n)` for `σ₁(k)`; Aigner, Exercise 3.77, p. 134]. This is the case `S = ⊤` of the first
  headline, with `restricted n ⊤ = univ` and `σ_⊤ = σ` (`ArithmeticFunction.sigma_one_apply`);
  it is a corollary and has no Lean name.
- **Distinct parts.** `n Q(n) = ∑_{k=1}^{n} σ_odd(k) Q(n − k)`, with `σ_odd(k)` the sum of the
  odd divisors of `k` [DLMF, 26.10.6, p. 628]: the case `S` odd of the first headline, with
  Mathlib's `Nat.Partition.card_odds_eq_card_distincts`.
- **Bounded parts.** The case `S = (· ≤ m)` is DLMF 26.9.9, p. 627, for partitions into at most
  `m` parts, by conjugation.
- **Formal form.** Over every commutative semiring `R`, the series
  `Π_S = ∑ p_S(n) Xⁿ` satisfies `X Π_S′ = Π_S · ∑ σ_S(k) Xᵏ`: the coefficientwise restatement
  of the first headline (`PowerSeries.coeff_mul`, `PowerSeries.coeff_derivative`).

*Proof route.* The left side `n p_S(n)` is `∑_μ ∑_d d · count d μ` over the partitions `μ` of
`n` with parts in `S`, since the parts sum to `n`. By 1.1 this is
`∑_{d ∈ S} d ∑_{1 ≤ j ≤ n/d} p_S(n − jd)`; collecting the terms with `jd = k` gives
`∑_{k=1}^{n} p_S(n − k) ∑_{d ∣ k, d ∈ S} d`. Both sides vanish at `n = 0`. The analytic route
through the logarithmic derivative of `∏ (1 − qᵏ)^{−1}` is the one of DLMF and Aigner; the
combinatorial route is Aigner's second request.

*Needs:* 1.1; Mathlib `Nat.Partition.parts_sum`, `Nat.divisors`,
`ArithmeticFunction.sigma_one_apply`, `Nat.Partition.card_odds_eq_card_distincts`.

**Checks.**
- `n = 4`: `σ(1..4) = 1, 3, 4, 7` and
  `1·p(3) + 3·p(2) + 4·p(1) + 7·p(0) = 3 + 6 + 4 + 7 = 20 = 4·p(4)`.
- `S` empty: `p_S(n) = 0` for `n ≥ 1` and `σ_S = 0`; both sides are `0`.
- Distinct parts at `n = 5`: `Q(0..5) = 1, 1, 1, 2, 2, 3` and the odd-divisor sums of `1..5` are
  `1, 1, 4, 1, 6`; `1·2 + 1·2 + 4·1 + 1·1 + 6·1 = 15 = 5·Q(5)`.
- Negative control: with the number of divisors `σ₀ = 1, 2, 2, 3` in place of `σ` the sum at
  `n = 4` is `3 + 4 + 2 + 3 = 12 ≠ 20`.

### 1.3 The logarithmic derivative of the Euler product

- **Logarithmic derivative** (`PowerSeries.X_mul_derivative_pentagonalSeries`). Over every
  commutative ring `R`, with `E = ∏_{k ≥ 1} (1 − Xᵏ)`, `X E′ = −E · ∑_{k ≥ 1} σ(k) Xᵏ` [DLMF,
  27.14.7, p. 646, where the recurrence is derived by differentiating the logarithm of the
  generating function]. Coefficientwise: the coefficients `e_k` of `E` satisfy
  `k e_k = −∑_{j=1}^{k} σ(j) e_{k−j}`.

*Proof route.* By QSeriesPartitionsAndMockModularForms 3.5 (with Mathlib's
`PowerSeries.WithPiTopology.hasProd_one_sub_X_pow`) `Π · E = 1` for `Π = ∑ p(n) Xⁿ`, over
every commutative ring. Differentiating, `X Π′ E + Π X E′ = 0`; by the formal form of 1.2 with
`S = ⊤`, `X Π′ = Π ∑ σ(k) Xᵏ`; multiplying by `E` and using `ΠE = 1` gives the claim. The
identity is first proved over `ℤ` and mapped to `R` (`PowerSeries.map`), or proved over `R`
directly, since every step is a ring identity.

*Needs:* 1.2; QSeriesPartitionsAndMockModularForms 3.5; Mathlib `PowerSeries.derivative`,
`PowerSeries.pentagonalSeries`, `PowerSeries.WithPiTopology.hasProd_one_sub_X_pow`.

**Checks.**
- `E = 1 − X − X² + X⁵ + X⁷ − X¹² − X¹⁵ + ⋯`. At `k = 1`: `1·(−1) = −σ(1)e₀ = −1`. At `k = 2`:
  `2·(−1) = −(σ(1)e₁ + σ(2)e₀) = −(−1 + 3) = −2`. At `k = 5`:
  `5·1 = −(e₄ + 3e₃ + 4e₂ + 7e₁ + 6e₀) = −(0 + 0 − 4 − 7 + 6) = 5`.
- The identity holds at every `k ≤ 30`.
- Negative control for the sign: `X E′ = +E ∑ σ(k) Xᵏ` fails at `k = 1`.

### Dependencies

Mathlib; QSeriesPartitionsAndMockModularForms 3.5 (in 1.3).

## Layer 2: Durfee squares, Frobenius coordinates and self-conjugate partitions

### 2.1 The Durfee square

**Definition** (`YoungDiagram.durfeeSize`). For a Young diagram `μ`, `durfeeSize μ` is the
number of its diagonal cells `(i, i)`: the side of its Durfee square [Stanley EC1, p. 65, where it
is the rank of `λ`, the number of rows `i` (counted from `1`) of length at least `i`]. It is the
number `r` of SymmetricFunctions §2.3.

- **Diagonal cells** (`YoungDiagram.mk_mem_iff_lt_durfeeSize`). `(i, i) ∈ μ ↔ i < durfeeSize μ`.
- **Stanley's form** (`YoungDiagram.durfeeSize_eq_card_lt_rowLen`). `durfeeSize μ` is the number
  of rows `i < colLen 0` with `i < rowLen i`.
- **Transpose** (`YoungDiagram.durfeeSize_transpose`). `durfeeSize μᵀ = durfeeSize μ`; proved in
  `Suggested.lean`.
- **Size** (`YoungDiagram.durfeeSize_sq_le_card`). `durfeeSize μ ^ 2 ≤ μ.card`.

*Proof route.* The diagonal cells form a lower set of the diagonal, so they are
`(0, 0), …, (d − 1, d − 1)`; `(i, i) ∈ μ` iff `i < rowLen i`. The transpose fixes the diagonal.
The square `{(i, j) | i, j < d}` lies below `(d − 1, d − 1)`, hence in `μ`.

*Needs:* Mathlib `YoungDiagram`, `YoungDiagram.mem_iff_lt_rowLen`, `YoungDiagram.mem_transpose`,
`YoungDiagram.card_transpose`.

**Checks.**
- `λ = 75332`: rows `7, 5, 3, 3, 2` exceed `0, 1, 2` but not `3`, so the Durfee square has side
  `3` [Stanley EC1, Figure 1.18, p. 65].
- The empty diagram has Durfee square `0`.
- A single row of length `m ≥ 1` has Durfee square `1`.
- Negative control: the number of rows `i` (counted from `1`) with `λᵢ > i` gives `2` for
  `75332`, not `3`; the off-by-one is fixed by counting rows from `0`.

### 2.2 Frobenius coordinates in set form

The Frobenius coordinates of a diagram `μ` are those of [SymmetricFunctions] §2.3: with
`r = durfeeSize μ`, the sequences `aᵢ = armLength μ (i, i)` and `bᵢ = legLength μ (i, i)` for
`i < r` [Stanley EC1, Exercise 1.70(a), p. 115, with solution and Figure 1.33, p. 161, the
Frobenius notation]. That section owns four facts: both sequences strictly decrease,
`|μ| = r + ∑ aᵢ + ∑ bᵢ`, the coordinates determine `μ`, and transposition exchanges them. They
are consumed here and are not targets of this roadmap.

**Definition** (`YoungDiagram.frobeniusArms`, `YoungDiagram.frobeniusLegs`). The set form of the
coordinates: `frobeniusArms μ` is the finite set of the numbers `rowLen i − i − 1` for
`i < durfeeSize μ`, and `frobeniusLegs μ` is `frobeniusArms μᵀ`.

- **Bridge** (`YoungDiagram.frobeniusArms_eq_image_armLength`,
  `YoungDiagram.frobeniusLegs_eq_image_legLength`). The two sets are the sets of values
  `{aᵢ | i < r}` and `{bᵢ | i < r}` of the sequences of §2.3; proved in `Suggested.lean`.
- **The set form loses nothing.** Because the sequences strictly decrease, each set has `r`
  elements and the sequences are the decreasing enumerations of the sets. Hence, by §2.3, the
  pair of sets determines `μ`, `|μ| = ∑ A + ∑ B + #A` for the pair `(A, B)` of `μ`, and
  transposition swaps the pair. These are restatements of §2.3 through the bridge and have no
  Lean name.
- **Surjectivity** (`YoungDiagram.exists_frobenius_eq`). Every pair `(A, B)` of finite sets of
  naturals with `#A = #B` is the arms and legs of some `μ`.
- **The equivalence.** With the injectivity of §2.3, surjectivity gives an equivalence between
  Young diagrams and pairs of finite sets of naturals of equal cardinality, under which
  transposition swaps the pair; the partitions of `n` correspond to the pairs with
  `∑ A + ∑ B + #A = n`. This is a restatement and has no Lean name.

*Proof route.* Bridge: `armLength μ (i, i)` is `rowLen i − i − 1` by Tau Ceti's
`YoungDiagram.armLength_def`; for the legs, `legLength μ (i, i)` is `colLen i − i − 1`
(`YoungDiagram.legLength_def`), the transpose has row lengths `colLen i`, and its Durfee size is
that of `μ` (2.1). Surjectivity: build the diagram with cells `(i, j)` such that
`i ≤ j < i + 1 + aᵢ` or `j ≤ i < j + 1 + bⱼ` for indices below `#A`, with `A` and `B` sorted
decreasingly; it is a lower set because both sequences strictly decrease, its diagonal cells are
the `(i, i)` with `i < #A`, and its row `i < #A` has length `i + 1 + aᵢ`, its column `j < #A`
length `j + 1 + bⱼ`.

*Needs:* 2.1; [SymmetricFunctions] §2.3; Tau Ceti `YoungDiagram.armLength`,
`YoungDiagram.legLength`, `YoungDiagram.armLength_def`, `YoungDiagram.legLength_def`; Mathlib
`YoungDiagram.rowLen`, `YoungDiagram.colLen`, `Finset.sort`.

**Checks.**
- `λ = 77421`: conjugate `5433222`, Durfee square `3`, arms `6, 5, 1`, legs `4, 2, 0`, and
  `12 + 6 + 3 = 21 = |λ|` [Stanley EC1, solution of Exercise 1.70, p. 161].
- The hook `(m + 1, 1^k)`, a row of length `m + 1` and `k` further rows of length `1`, has
  Frobenius coordinates `({m}, {k})`.
- `(2, 2)` has arms `{1, 0}` and legs `{1, 0}`, the coordinates `(1, 0 | 1, 0)` of the Check of
  SymmetricFunctions §2.3.
- For every `n ≤ 20` the map is injective on partitions of `n` and its image is exactly the set
  of equal-size pairs with `∑ A + ∑ B + #A = n`.
- Beta numbers: with Tau Ceti's `YoungDiagram.betaNumber` and `ℓ = colLen 0` rows, the arms are
  the numbers `betaNumber μ ℓ i − ℓ` for the rows `i < ℓ` with `betaNumber μ ℓ i ≥ ℓ`.
- For `77421`, `ℓ = 5`, the beta numbers of the rows `i < 5` are `11, 10, 6, 3, 1`, and
  `11, 10, 6` give the arms `6, 5, 1`.
- Negative control: dropping the `+ r` in the size formula gives `0` for the single cell `(0 | 0)`.
- Negative control for the range `i < durfeeSize μ`: over all rows `i < colLen 0` the numbers
  `rowLen i − i − 1` of `(2, 1)` are `1` and, by truncation, `0`, giving `{1, 0}`; its arms are
  `{1}`.

### 2.3 Self-conjugate partitions

**Definition** (`Nat.Partition.selfConjugates`). The self-conjugate partitions of `n`: the
`μ : Nat.Partition n` with `μ.conjugate = μ`.

- **Distinct odd parts** (`Nat.Partition.card_selfConjugates_eq_card_oddDistincts`). For every
  `n`, `sc(n) = #(oddDistincts n)` [Stanley EC1, Proposition 1.8.4 and Figure 1.16, p. 63;
  Charalambides, Theorem 10.8, p. 387].
- **Generating function** (`Nat.Partition.hasProd_selfConjugates`). Over every commutative
  semiring with a Hausdorff topology, `∑ sc(n) Xⁿ = ∏_{i ≥ 0} (1 + X^{2i+1})` in the
  coefficientwise topology [Stanley EC1, (1.80), p. 63].

*Proof route.* By Tau Ceti's `YoungDiagram.ofPartition_conjugate` the diagram of `μ.conjugate`
is the transposed diagram, so `μ` is self-conjugate iff its diagram is symmetric, iff its arms
equal its legs (transposition swaps arms and legs, and they determine the diagram:
SymmetricFunctions §2.3 in the set form of 2.2). By the surjectivity and the size formula of 2.2
the self-conjugate partitions of `n` therefore correspond to the finite sets `T` with
`∑_{t ∈ T} (2t + 1) = n`, and
`T ↦ {2t + 1 | t ∈ T}` is a bijection onto the partitions of `n` into distinct odd parts: the
diagonal hook with arm `t` has `2t + 1` cells. For the generating function, specialize
Mathlib's `Nat.Partition.hasProd_genFun` at the weight `f(i, c) = [i odd ∧ c = 1]`, whose
`n`-th coefficient counts the partitions into distinct odd parts and whose factors are
`1 + X^{2i+1}` at odd indices and `1` at even ones; reindex by `i ↦ 2i + 1` and use the first
headline.

*Needs:* 2.2; [SymmetricFunctions] §2.3; Mathlib `Nat.Partition.conjugate`,
`Nat.Partition.oddDistincts`, `Nat.Partition.hasProd_genFun`, `YoungDiagram.equivPartition`;
Tau Ceti `YoungDiagram.ofPartition_conjugate`.

**Checks.**
- `sc(0..20) = 1, 1, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 4, 5, 5, 5, 6, 7`, equal to the
  counts of partitions into distinct odd parts and to the coefficients of `∏ (1 + q^{2i+1})` up
  to `n = 40`.
- `(6, 6, 5, 3, 3, 2)` of `25` is self-conjugate with diagonal hooks `11, 9, 5` [Charalambides,
  Remark 10.4, pp. 387–388].
- `54431` is self-conjugate with hooks `9, 5, 3` [Stanley EC1, Figure 1.16, p. 63].
- The partitions of `2` are `(2)` and `(1, 1)`, conjugate to each other, so `sc(2) = 0`.
- `(2, 1)` is self-conjugate, and `(3)` and `(1, 1, 1)` are conjugate to each other, so
  `sc(3) = 1`.
- Negative control: `∏ (1 + qᵏ)` over all `k` (distinct parts) has coefficient `2` at `q³`,
  while `sc(3) = 1`.

### 2.4 Durfee squares of self-conjugate partitions

- **Durfee decomposition** (`Nat.Partition.card_selfConjugates_durfeeSize`). The self-conjugate
  partitions of `n` with Durfee square of side `k` are counted by the partitions of
  `(n − k²)/2` into parts at most `k` when `k² ≤ n` and `n − k²` is even, and there are none
  otherwise [Stanley EC1, solution of Exercise 1.76, p. 163].
- **All partitions.** The Durfee-square identity `1/(q; q)_∞ = ∑ q^{k²}/(q; q)_k²` is the value
  at `z = 1` of the rank series of QSeriesPartitionsAndMockModularForms 4.3, which is proved
  there by splitting a Young diagram at its Durfee square; it is not restated here.

*Remark.* Summed over `k`, with 2.3 and Mathlib's
`Nat.Partition.hasProd_powerSeriesMk_card_restricted` for the predicate `(· ≤ k)`, the headline
gives `∏_{i ≥ 1} (1 + q^{2i−1}) = ∑_{k ≥ 0} q^{k²} / ((1 − q²)(1 − q⁴)⋯(1 − q^{2k}))` [Stanley
EC1, Exercise 1.76, (1.129), p. 116, with his `q` set to `1` and his `x` written `q`]. This is
the case of base `q²` and `z = q` of Euler's identity
`∑ q^{n(n−1)/2} zⁿ/(q; q)ₙ = ∏_{j ≥ 0} (1 + zqʲ)` for `|q| < 1`, owned by
QSeriesPartitionsAndMockModularForms 2.4, and is not a target here.

*Proof route.* Removing the `k × k` Durfee square of a symmetric diagram leaves the part to its
right, a diagram `ν` with at most `k` rows, and its mirror image below. So `n = k² + 2|ν|`, and
`ν` is any diagram with at most `k` rows; by conjugation (Tau Ceti's
`Nat.Partition.conjugate_parts`) these are the partitions with parts at most `k`. Conversely any
such `ν` and its mirror image glue to a symmetric diagram with Durfee square `k`, because the
`k`-th diagonal cell is not added.

*Needs:* 2.1, 2.3; Mathlib `Nat.Partition.restricted`; Tau Ceti
`Nat.Partition.conjugate_parts`, `YoungDiagram.colLen_ofPartition`.

**Checks.**
- `n = 9`: the self-conjugate partitions are `333` (Durfee `3`, `ν` empty) and `51111`
  (Durfee `1`, `ν = 4` mirrored as `1111`, the partition of `4` into parts at most `1`).
- `n = 0`, `k = 0`: one partition (the empty one), and `p_{≤0}(0) = 1`.
- The identity holds for all `n ≤ 40` and `k < 7`.
- Negative control for the parity test: `n = 2`, `k = 1` has `n − k² = 1` odd and no
  self-conjugate partition of `2` exists, while the floor `(n − k²)/2 = 0` without the test
  would give `p_{≤1}(0) = 1`.

### Dependencies

Layer 2 uses Mathlib, Tau Ceti and SymmetricFunctions §2.3 (in 2.2 and 2.3);
QSeriesPartitionsAndMockModularForms 2.4 and 4.3 are named, not used by a route. It does not use
Layer 1.

## Layer 3: the partition generating function on the unit disc

**Definition** (`partitionGenFun`). `partitionGenFun q = ∑' n, p(n) qⁿ`. By
QSeriesPartitionsAndMockModularForms 3.5 the series converges for `‖q‖ < 1` with sum
`1/∏_{k ≥ 1} (1 − qᵏ)`; outside the open disc it diverges (`p(n) ≥ 1`) and the junk value is
`0`.

### 3.1 Basic analytic API

- **Holomorphy** (`differentiableOn_partitionGenFun`). `P` is holomorphic on the open unit disc.
- **The Euler function** (`partitionGenFun_mul_eulerFunction`). `P(q) · eulerFunction q = 1`
  for `‖q‖ < 1`: the adapter of the complex realization of QSeriesPartitionsAndMockModularForms
  3.5 to Mathlib's `eulerFunction`. Hence `P(q) ≠ 0` and `eulerFunction q ≠ 0` on the disc, and
  `P(q) = ∏_{k ≥ 1} (1 − qᵏ)^{−1}`; these are corollaries without Lean names.
- **The real axis** (`partitionGenFun_ofReal`). For `0 ≤ x < 1`, `P(x)` is real and `≥ 1`.
- **Domination** (`norm_partitionGenFun_le`). `‖P(q)‖ ≤ P(‖q‖)` for every `q`; off the disc
  both sides are the junk value `0`.
- **Near zero** (`norm_partitionGenFun_sub_one_le`).
  `‖P(q) − 1‖ ≤ exp(‖q‖/(1 − ‖q‖)²) − 1` for `‖q‖ < 1`.

*Proof route.* Holomorphy: a power series that converges on the open disc has radius at least
`1` (Mathlib `FormalMultilinearSeries.ofScalars`, `HasFPowerSeriesOnBall.differentiableOn`).
Euler function: by the complex realization of QSeriesPartitionsAndMockModularForms 3.5,
`∑ p(n) qⁿ = 1/∏_{j ≥ 0} (1 − q^{j+1})` for `‖q‖ < 1`; Mathlib's `hasProd_eulerFunction`
identifies the product with `eulerFunction q`, and the product is not `0` by Mathlib's
`tprod_one_add_ne_zero_of_summable` (no factor vanishes and `∑ ‖q‖^{j+1}` converges). The real
axis and domination: the coefficients are nonnegative integers with `p(0) = 1`. Near zero:
`P(x) − 1` has nonnegative coefficients, so `‖P(q) − 1‖ ≤ P(‖q‖) − 1`, and on `[0, 1)`,
`log P(x) = ∑_{k ≥ 1} xᵏ/(k(1 − xᵏ)) ≤ ∑_{k ≥ 1} xᵏ/(1 − x) = x/(1 − x)²` since
`k(1 − xᵏ) ≥ 1 − x`; the series for `log P(x)` is the sum of `−log(1 − xᵏ)`, each expanded by
Mathlib's `Complex.hasSum_taylorSeries_neg_log` and summed by Tonelli.

*Needs:* QSeriesPartitionsAndMockModularForms 3.5; Mathlib `Complex.hasSum_taylorSeries_neg_log`,
`FormalMultilinearSeries.ofScalars`, `HasFPowerSeriesOnBall.differentiableOn`, `eulerFunction`,
`hasProd_eulerFunction`, `tprod_one_add_ne_zero_of_summable`.

**Checks.**
- `P(0) = 1`.
- `P(1) = 0` by the junk convention.
- `P(x) → ∞` as `x → 1⁻`.
- `P(e^{−1}) = 1.98244090741287…`.
- Near zero: `‖P(0.3 + 0.4i) − 1‖ = 0.68937808… ≤ e^{0.5/0.25} − 1 = 6.3890561…`.
- Negative control for the domination: `P(−0.9)` has `|P(−0.9) − 1| = 8.0355771…`, far below
  `P(0.9) − 1`; the reverse inequality `‖P(q)‖ ≥ P(‖q‖)` is false off the positive axis.

### 3.2 Elementary bounds

- **The real axis** (`norm_partitionGenFun_exp_neg_le`). For `t > 0`,
  `P(e^{−t}) ≤ exp(π²/(6t))` [Flajolet–Sedgewick, (63), p. 575, whose upper
  bound is `log P(x) < (x/(1 − x)) π²/6`; at `x = e^{−t}`, `x/(1 − x) = 1/(e^t − 1) ≤ 1/t`].
- **The saddle-point bound** (`card_partition_le_exp`). For every `n`,
  `p(n) ≤ exp(π √(2n/3))` [Flajolet–Sedgewick, (66), p. 575, there with a factor `1 + o(1)` in
  the exponent].
- **Corollary.** `log p(n) ≤ π √(2n/3)` and, with 5.1, `log p(n) ∼ π √(2n/3)`; no Lean name.

*Proof route.* `log P(e^{−t}) = ∑_{k ≥ 1} 1/(k(e^{kt} − 1)) ≤ ∑ 1/(k · kt) = π²/(6t)` by
`e^{kt} − 1 ≥ kt` and Mathlib's `hasSum_zeta_two`. Then `p(n) e^{−nt} ≤ P(e^{−t})` (one
nonnegative term of the series), so `p(n) ≤ exp(π²/(6t) + nt)` for every `t > 0`; at
`t = π/√(6n)` the exponent is `π √(2n/3)`. At `n = 0` both sides are `1`.

*Needs:* 3.1; Mathlib `hasSum_zeta_two`, `Real.add_one_le_exp`.

**Checks.**
- `t = 1`: `P(e^{−1}) = 1.9824…` against `e^{π²/6} = 5.1807…`.
- `max_{n ≤ 10000} p(n) e^{−π√(2n/3)} = 1`, attained at `n = 0`.
- `p(100) = 190569292` [DLMF, 27.14(iii), p. 646] `≤ e^{π√(200/3)} = 1.38… · 10¹¹`.
- Negative control: `p(n) ≤ e^{π√(n/3)}` (the exponent of distinct parts) fails at `n = 100`.

### 3.3 The Dedekind eta function and the modular transformation

- **Eta** (`eta_mul_partitionGenFun`). For `Re z > 0`, `η(iz/2π) · P(e^{−z}) = e^{−z/24}`
  [DLMF, 27.14.12–27.14.13, p. 646, at `τ = iz/2π`].
- **Modular transformation** (`partitionGenFun_modular`). For `Re z > 0`,
  `P(e^{−z}) = √(z/2π) · exp(π²/(6z) − z/24) · P(e^{−4π²/z})` with the principal root
  [Flajolet–Sedgewick, (70), p. 577, at `τ = z/2π`].
- **The model in the cone.** Hence `P(e^{−z}) / (√(z/2π) e^{π²/(6z)}) → 1` as `z → 0` in the
  cone, since `Re(4π²/z) = 4π² Re z/|z|² ≥ 2π²/Re z` there; this is the input of Layer 4 for
  5.1 and has no Lean name.

*Proof route.* Eta: Mathlib's `ModularForm.eta` is `e^{2πiτ/24} ∏ (1 − e^{2πi(n+1)τ})`; at
`τ = iz/2π` the factor is `e^{−z/24}` and the product is `∏ (1 − e^{−(n+1)z})`, which is
`eulerFunction (e^{−z})` by Mathlib's `hasProd_eulerFunction` and the reciprocal of `P(e^{−z})` by
3.1; `Im τ = Re z/2π > 0`. Modular transformation: apply Mathlib's
`ModularForm.eta_comp_eq_csqrt_I_inv`, `η(−1/τ) = (√i)⁻¹ √τ η(τ)`, at `τ = iz/2π`, where
`−1/τ = i(4π²/z)/2π`; then `(√i)⁻¹ √(iz/2π) = √(z/2π)` because `Re z > 0` keeps both roots on the
principal branch (`arg(iz) = arg z + π/2 ∈ (0, π)`), and the factors `e^{−w/24}` of the two sides
combine to `exp(π²/(6z) − z/24)` with `w = 4π²/z`. This inversion law is the case `γ = S` of
ModularForms 0.2, where it is written `η(−1/τ) = √(−iτ) η(τ)`; Mathlib's form is the one used.

*Needs:* 3.1; Mathlib `hasProd_eulerFunction`, `ModularForm.eta`,
`ModularForm.eta_comp_eq_csqrt_I_inv`, `Complex.sqrt`.

**Checks.**
- The modular identity at `z = 1`, `0.3 + 0.2i` and `2 − 1.5i` holds to 40 digits; at `z = 1`
  both sides are `1.98244090741287…`.
- At `z = 2π` the transformation maps `z` to itself and the factor is
  `√1 · e^{π/12 − π/12} = 1`.
- Negative control: `+z/24` in place of `−z/24` changes the right side at `z = 1` by the factor
  `e^{1/12} = 1.0869…`.

### 3.4 The modular estimate of `log P(e^{−t})`

- **The estimate** (`log_partitionGenFun_exp_neg_bounds`). For every real `t > 0`, with
  `s = 4π²/t`,
  `0 ≤ log P(e^{−t}) − (π²/(6t) + ½ log(t/2π) − t/24) ≤ e^{−s}/(1 − e^{−s})²`
  [Flajolet–Sedgewick, (67), p. 576, where the error is given as `O(t²)` as `t → 0⁺`].

*Proof route.* Take logarithms in 3.3 at real `z = t`: the difference is exactly
`log P(e^{−s})`, which lies between `0` and `e^{−s}/(1 − e^{−s})²` by 3.1. The bound holds for
all `t > 0`, not only as `t → 0⁺`, and is exponentially small there.

*Needs:* 3.1, 3.3.

**Checks.**
- At `t = 1` the difference is `7.157…·10^{−18}`, equal to the bound to eight digits.
- At `t = 10` the difference is `0.019864…` against the bound `0.020063…`.
- At `t = 0.1` and `t = 0.01` the difference is below `10^{−30}`.
- At `t = 2π` (`s = 2π`) the difference is `log P(e^{−2π}) = 0.0018726…` and the bound is
  `e^{−2π}/(1 − e^{−2π})² = 0.0018744…`.
- `½ log(t/2π) = ½ log t − log √(2π)`, with `log √(2π) = 0.918938…`, the constant of
  Flajolet–Sedgewick (67).
- Negative control: the error bound `e^{−t}` (from `t` in place of `4π²/t`) is not small as
  `t → 0⁺`.
- Negative control: `½ log(2π t)` in place of `½ log(t/2π)` is off by `log 2π`.

### 3.5 The minor-arc bound

- **Comparison with the real axis** (`norm_partitionGenFun_le_mul_exp`). For `‖q‖ < 1`,
  `‖P(q)‖ ≤ P(‖q‖) · exp(Re(q/(1 − q)) − ‖q‖/(1 − ‖q‖))`.
- **Explicit form** (`norm_partitionGenFun_exp_neg_le_of_le_abs`). For `0 < t ≤ 1/20` and
  `t ≤ |θ| ≤ π`, `‖P(e^{−(t+iθ)})‖ ≤ P(e^{−t}) · exp(1 − 1/(11t))`.

*Proof route.* `log P(q) = ∑_{k ≥ 1} k^{−1} qᵏ/(1 − qᵏ)` (the series of 3.1, for complex `q`), so
`log ‖P(q)‖ = ∑ k^{−1} Re(qᵏ/(1 − qᵏ))`; each term is at most `k^{−1} ‖q‖ᵏ/(1 − ‖q‖ᵏ)`, the
corresponding term of `log P(‖q‖)`, and the term `k = 1` is kept exactly. For the explicit
form, `‖1 − e^{−(t+iθ)}‖² = (1 − e^{−t})² + 2e^{−t}(1 − cos θ) ≥ (1.1 t)²` in the stated range,
so `Re(q/(1 − q)) = Re(1/(1 − q)) − 1 ≤ 1/(1.1t) − 1`, while `e^{−t}/(1 − e^{−t}) ≥ 1/t − 1/2`;
the exponent is at most `1/(1.1t) − 1/t − 1/2 ≤ 1 − 1/(11t)`.

*Needs:* 3.1; Mathlib `Complex.hasSum_taylorSeries_neg_log`, `Real.cos_le_one_sub_mul_cos_sq`
(`cos θ ≤ 1 − 2θ²/π²` for `|θ| ≤ π`).

**Checks.**
- On a grid of `3000` values of `θ ∈ [t, π]`, refined near the maximum, at `t = 0.05, 0.02, 0.01`
  the excess `log(‖P(e^{−(t+iθ)})‖/P(e^{−t})) − (1 − 1/(11t))` is negative.
- The comparison holds at `q = 0.3 + 0.4i`, `−0.9 + 0.1i`, `0.7 − 0.6i`.
- Negative control: at `θ = 0` the left side equals `P(e^{−t})`, so the explicit bound fails
  without `t ≤ |θ|`.

### Dependencies

Layer 3 uses QSeriesPartitionsAndMockModularForms 3.5 and Mathlib; it does not use Layers 1–2.

## Layer 4: the circle method for generating functions of modular type

**Definition** (`saddleCone`). `saddleCone = {z : ℂ | 0 < Re z ∧ |Im z| ≤ Re z}`.

**Checks.**
- `1 + i ∈ saddleCone`: the boundary ray `|Im z| = Re z` belongs to the cone.
- `1 + 2i ∉ saddleCone`.
- `0 ∉ saddleCone`: the cone excludes its apex.
- For `t > 0` and `|θ| ≤ t`, `t + iθ ∈ saddleCone`: the major arcs lie in the cone.
- Negative control: the open cone `|Im z| < Re z` would exclude the endpoints `θ = ±t` of the
  major arc.

### 4.1 Coefficients as integrals

- **Cauchy's formula on a circle in exponential coordinates.** If `F(z) = ∑ aₙ e^{−nz}`
  converges for every `z` with `Re z > 0`, then for every `t > 0` and `n`,
  `aₙ = (2π)^{−1} ∫_{−π}^{π} F(t + iθ) e^{n(t+iθ)} dθ`. For `F = P(e^{−·})` this is the
  partition integral of Flajolet–Sedgewick, Example VIII.8, p. 575, where the
  circle has the saddle-point radius. No Lean name: it is a short consequence of termwise
  integration, used only inside 4.3.

*Proof route.* Convergence at `t/2` bounds `aₙ e^{−nt/2}`, so the series converges absolutely
and uniformly on `Re z = t`; integrate termwise (Mathlib
`intervalIntegral.hasSum_integral_of_dominated_convergence`) with
`∫_{−π}^{π} e^{ikθ} dθ = 2π [k = 0]` for integers `k`.

*Needs:* Mathlib `intervalIntegral.hasSum_integral_of_dominated_convergence`,
`integral_exp_mul_complex`.

**Checks.**
- `F(z) = (1 − e^{−z})^{−1}`, `aₙ = 1`: the integrand is `∑ₘ e^{(n−m)(t+iθ)}` and only `m = n`
  survives.
- Negative control: integrating over `[0, π]` only gives `aₙ/2` plus a nonzero contribution of the
  odd `n − m`.

### 4.2 The major arc

- **The Gaussian major arc** (`isEquivalent_integral_majorArc`). Let `A > 0`, `β` real, and `h`
  continuous on the cone with `h(z) → 1` as `z → 0` in the cone. With `tₙ = √(A/n)` and
  `z = tₙ + iθ`,
  `∫_{−tₙ}^{tₙ} z^β e^{A/z + nz} h(z) dθ ∼ √π A^{β/2+1/4} e^{2√(An)} n^{−β/2−3/4}`.

*Proof route.* An adaptation of the central approximation of Flajolet–Sedgewick, Example VIII.8,
part (i), p. 576. Substitute `θ = tₙ v`, `v ∈ [−1, 1]`, and `u = v √(n tₙ)`. Since
`n tₙ² = A`, `A/z + nz = n tₙ (2 − v²/(1 + iv)) = 2√(An) − u²/(1 + iv)`, so the integral is
`e^{2√(An)} tₙ^{β+1/2} n^{−1/2} ∫_{|u| ≤ √(ntₙ)} (1 + iv)^β e^{−u²/(1+iv)} h(z) du`. For
`|v| ≤ 1`, `Re(1/(1 + iv)) = 1/(1 + v²) ≥ 1/2` and `|(1 + iv)^β| ≤ 2^{|β|/2}`, and `h` is
bounded near `0` in the cone, so the integrand is dominated by a multiple of `e^{−u²/2}`; it
tends to `e^{−u²}` pointwise, since `v = u/√(ntₙ) → 0` and `z → 0` in the cone. Dominated
convergence and `∫ e^{−u²} du = √π` give the claim, with
`tₙ^{β+1/2} n^{−1/2} = A^{β/2+1/4} n^{−β/2−3/4}`.

*Needs:* Mathlib `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`,
`integral_gaussian`, `Complex.norm_cpow_le`.

**Checks.**
- At `θ = 0` the exponent is `A/tₙ + ntₙ = 2√(An)` exactly, since `n tₙ² = A`.
- For `P`, with `A = π²/6`, `β = ½`, `h(z) = e^{−z/24} P(e^{−4π²/z})` (the factor `(2π)^{−1/2}` is
  `C`, not part of the integral), the normalized major-arc integral is `1.6950…`, `1.7477…` and
  `1.7646…` at `n = 100`, `1000` and `10000`, against `√π = 1.77245…`.
- Negative control for the power of `n`: for the same `P`, the integral divided by
  `A^{β/2+1/4} e^{2√(An)} n^{−β/2−1/4}` (exponent `−1/4` in place of `−3/4`) is `0.1695…`,
  `0.0553…` and `0.0176…` at `n = 100`, `1000` and `10000`, tending to `0` like `√π n^{−1/2}`,
  not to `√π`.

### 4.3 The coefficient theorem

- **Coefficients of generating functions of modular type**
  (`isEquivalent_coeff_of_saddleCone`). Let `a : ℕ → ℂ`, `F(z) = ∑ aₙ e^{−nz}` for `Re z > 0`,
  `A > 0`, `β` real and `C` complex. Assume
  - (major arcs) `F(z) / (C z^β e^{A/z}) → 1` as `z → 0` in the cone;
  - (minor arcs) for some `c > 0` and all small `t > 0`, `‖F(t + iθ)‖ ≤ ‖C‖ t^β e^{(A−c)/t}`
    whenever `t ≤ |θ| ≤ π`.

  Then `aₙ ∼ C A^{β/2+1/4} e^{2√(An)} / (2√π n^{β/2+3/4})`. The major-arc hypothesis forces
  `C ≠ 0`, since `0` is in the closure of the cone.

*Proof route.* The saddle-point method of Flajolet–Sedgewick, Example VIII.8, pp. 574–578, in the
general form used there for `P` (central approximation and bounds in the non-central region). By 4.1
at `t = tₙ = √(A/n)`, `aₙ` is `(2π)^{−1}` times the integral over `|θ| ≤ π`. The major arc
`|θ| ≤ tₙ` is 4.2 with `h(z) = F(z)/(C z^β e^{A/z})`, continuous on the cone because `F` is
holomorphic there (a power series in `e^{−z}` convergent on the disc). The minor arcs contribute at
most `‖C‖ tₙ^β e^{A/tₙ + ntₙ − c/tₙ} = ‖C‖ (A/n)^{β/2} e^{2√(An)} e^{−c√(n/A)}`, which is
`o(e^{2√(An)} n^{−β/2−3/4})`.

*Needs:* 4.1, 4.2.

**Checks.**
- The constant for 5.1: `(C, A, β) = ((2π)^{−1/2}, π²/6, ½)` gives `1/(4√3) = 0.144338…`.
- The constant for 5.2: `(2^{−1/2}, π²/12, 0)` gives `1/(4 · 3^{1/4}) = 0.189958…`.
- The constant for 5.3: `(1, π²/24, 0)` gives `1/(2 · 24^{1/4}) = 0.225900…`.
- Negative control for the minor-arc hypothesis: `F(z) = P(e^{−2z})` has `aₙ = p(n/2)` for even
  `n` and `aₙ = 0` for odd `n`, and satisfies the major-arc hypothesis with `A = π²/12`, `β = ½` and
  `C = π^{−1/2}`; but
  `‖F(t + iπ)‖ = F(t)`, so the minor-arc bound fails at `θ = π`, and so does the conclusion.

### Dependencies

Layer 4 uses only Mathlib.

## Layer 5: asymptotic counts

### 5.1 The Hardy–Ramanujan formula

- **Hardy–Ramanujan** (`isEquivalent_card_partition`).
  `p(n) ∼ exp(π √(2n/3)) / (4n√3)` [Flajolet–Sedgewick, Proposition VIII.6, (72), p. 578;
  DLMF, 27.14.8, p. 646].
- **Corollaries.** `log p(n) ∼ π √(2n/3)`, and `p(n + 1)/p(n) → 1`; no Lean names.

*Proof route.* Apply 4.3 to `aₙ = p(n)` and `F(z) = P(e^{−z})` with `A = π²/6`, `β = ½`,
`C = (2π)^{−1/2}`. The major-arc hypothesis is the model in the cone of 3.3 (with 3.1 for
`P(e^{−4π²/z}) → 1`). For the minor arcs, 3.5 gives `‖F(t + iθ)‖ ≤ P(e^{−t}) e^{1−1/(11t)}`, and
by 3.4 `P(e^{−t}) ≤ 2 (2π)^{−1/2} t^{1/2} e^{π²/(6t)}` for small `t`; so the hypothesis holds
with `c = 1/12`. The constant of 4.3 is `(2π)^{−1/2} (π²/6)^{1/2} / (2√π n) = 1/(4√3 n)` and
`2√(π²n/6) = π √(2n/3)`.

*Needs:* 3.1, 3.3, 3.4, 3.5, 4.3.

**Checks.**
- `p(n)` divided by the right side is `0.9562…`, `0.9860…` and `0.9955…` at `n = 100`, `1000`
  and `10000`; the relative error decays like `n^{−1/2}`.
- `p(200) = 3972999029388` [DLMF, 27.14(iii), p. 646].
- Negative control: `1/(4n√2)` in place of `1/(4n√3)` gives the ratio `0.8128…` at `n = 10000`.

### 5.2 Partitions into distinct parts

- **Generating function** (`hasSum_card_distincts_mul_pow`). For `‖q‖ < 1`,
  `∑ Q(n) qⁿ = P(q)/P(q²)`.
- **Minor-arc comparison** (`norm_partitionGenFun_div_le_mul_exp`). With `D(q) = P(q)/P(q²)`,
  `‖D(q)‖ ≤ D(‖q‖) · exp(Re(q/(1 − q²)) − ‖q‖/(1 − ‖q‖²))`.
- **Explicit form** (`norm_partitionGenFun_div_exp_neg_le_of_le_abs`). For `0 < t ≤ 1/20` and
  `t ≤ |θ| ≤ π`, `‖D(e^{−(t+iθ)})‖ ≤ D(e^{−t}) exp(1 − 1/(22t))`.
- **Distinct parts** (`isEquivalent_card_distincts`).
  `Q(n) ∼ exp(π √(n/3)) / (4 · 3^{1/4} n^{3/4})` [Flajolet–Sedgewick, Note VIII.24, pp. 579–580;
  DLMF, 26.10.16, p. 628, as `(768 n³)^{1/4}`].

*Proof route.* Generating function: Mathlib's
`Nat.Partition.hasProd_powerSeriesMk_card_countRestricted` at `m = 2` with
`Nat.Partition.countRestricted_two` gives `∑ Q(n) Xⁿ = ∏ (1 + Xᵏ)`, so `(∑ Q(n) Xⁿ) E = expand 2 E`
formally, with `E` the pentagonal series and `PowerSeries.expand 2` the substitution `X ↦ X²`;
multiplying by `Π = ∑ p(n) Xⁿ` (QSeriesPartitionsAndMockModularForms 3.5) gives
`∑ Q(n) Xⁿ = Π · expand 2 E`, that is `Q(n) = ∑_{i + 2m = n} p(i) e_m`
(`PowerSeries.coeff_expand`). Both factors converge absolutely on the disc, at `q` and at `q²`
(`hasSum_eulerFunction_pentagonalSeries`), so the Cauchy product
(`tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm`) gives `P(q) · eulerFunction (q²)`, which is
`P(q)/P(q²)` by 3.1. Minor arcs: `D(q) = ∏_{m odd} (1 − qᵐ)^{−1}` (DLMF 26.10.2, p. 627), so
`log ‖D(q)‖ = ∑_k k^{−1} Re(qᵏ/(1 − q^{2k}))`, compared termwise as in 3.5 with the term `k = 1`
kept; `Re(q/(1 − q²)) = ½ Re(1/(1 − q)) − ½ Re(1/(1 + q)) ≤ 1/(2.2t)` and
`e^{−t}/(1 − e^{−2t}) ≥ 1/(2t) − 1/100` give the explicit form. Asymptotics: by 3.3 at `z` and `2z`,
`D(e^{−z}) = 2^{−1/2} e^{π²/(12z) + z/24} P(e^{−4π²/z})/P(e^{−2π²/z})`, so 4.3 applies with
`A = π²/12`, `β = 0`, `C = 2^{−1/2}`, the minor-arc hypothesis holding with `c = 1/23` by 3.4.

*Needs:* 3.1, 3.3, 3.4, 3.5, 4.3; QSeriesPartitionsAndMockModularForms 3.5; Mathlib
`Nat.Partition.hasProd_powerSeriesMk_card_countRestricted`, `Nat.Partition.countRestricted_two`,
`PowerSeries.expand`, `PowerSeries.coeff_expand`, `hasSum_eulerFunction_pentagonalSeries`,
`tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm`.

**Checks.**
- `Q(n)` divided by the right side is `0.9823…`, `0.9945…` and `0.9983…` at `n = 100`, `1000`
  and `10000`.
- `768^{1/4} = 4 · 3^{1/4}`, so the two printed forms agree.
- The coefficients of `P(q)/P(q²)` are `Q(n)` up to `n = 60`.
- The explicit minor-arc bound holds on the grid of 3.5 at `t = 0.05, 0.02, 0.01`.
- Negative control: `P(q)/P(q)²` (a misplaced square) has `q`-coefficient `−1`, while `Q(1) = 1`.

### 5.3 Self-conjugate partitions

- **Generating function** (`hasSum_card_selfConjugates_mul_pow`). For `‖q‖ < 1`,
  `∑ sc(n) qⁿ = P(q) P(q⁴)/P(q²)²`.
- **Minor-arc comparison** (`norm_selfConjugates_genFun_le_mul_exp`). With
  `S(q) = P(q)P(q⁴)/P(q²)²`,
  `‖S(q)‖ ≤ S(‖q‖) · exp((Re(q/(1 − q²)) − ‖q‖/(1 − ‖q‖²))/6)`.
- **Explicit form** (`norm_selfConjugates_genFun_exp_neg_le_of_le_abs`). For `0 < t ≤ 1/20` and
  `t ≤ |θ| ≤ π`, `‖S(e^{−(t+iθ)})‖ ≤ S(e^{−t}) exp(1 − 1/(132t))`.
- **Self-conjugate partitions** (`isEquivalent_card_selfConjugates`).
  `sc(n) ∼ exp(π √(n/6)) / (2 · 24^{1/4} n^{3/4})`.

*Proof route.* Generating function: 2.3 gives `∑ sc(n) Xⁿ = ∏ (1 + X^{2i+1})`, and
`∏ (1 + X^{2i+1}) · E(X) E(X⁴) = E(X²)²` formally (split `E(X) = ∏_{odd}(1 − Xᵐ) · E(X²)` and
`E(X²) = ∏_{m odd}(1 − X^{2m}) · E(X⁴)`, and `(1 + Xᵐ)(1 − Xᵐ) = 1 − X^{2m}`), so
`∑ sc(n) Xⁿ = Π · expand 4 Π · (expand 2 E)²`; as in 5.2, the Cauchy product of the four absolutely
convergent series gives `P(q) P(q⁴) eulerFunction(q²)²`, which is `S(q)` by 3.1. Minor arcs:
`‖S(q)‖ = ∏_{m odd} ‖1 + qᵐ‖` and, for `‖w‖ = x ≤ 1`, `log((1 + x)/‖1 + w‖) ≥ (x − Re w)/6`, since
`(1 + x)²/‖1 + w‖² = 1 + 2(x − Re w)/‖1 + w‖² ≥ 1 + (x − Re w)/2`, `(x − Re w)/2 ≤ 1`, and
`log(1 + y) ≥ y log 2` on `[0, 1]`; summing over odd `m` gives the comparison, and the estimates of
5.2 give the explicit form. Asymptotics: by 3.3 at `z`, `2z`, `4z` the square-root factors cancel
and `S(e^{−z}) = e^{π²/(24z) − z/24} P(e^{−4π²/z}) P(e^{−π²/z}) / P(e^{−2π²/z})²`; 4.3 applies with
`A = π²/24`, `β = 0`, `C = 1`, the minor-arc hypothesis holding with `c = 1/133`.

*Needs:* 2.3, 3.1, 3.3, 3.4, 4.3, 5.2; QSeriesPartitionsAndMockModularForms 3.5; Mathlib
`PowerSeries.expand`, `hasSum_eulerFunction_pentagonalSeries`,
`tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm`.

**Checks.**
- The coefficients of `P(q)P(q⁴)/P(q²)²` are `sc(n)` up to `n = 60`.
- `sc(n)` divided by the right side is `0.9697…`, `0.9898…` and `0.9968…` at `n = 100`, `1000`
  and `10000`.
- The comparison holds at the three points of 3.5.
- The explicit bound holds on the grid of 3.5.
- Negative control: `P(q)P(q⁴)/P(q²)` (dropping the square) has coefficient `1` at `q²`, while
  `sc(2) = 0`.

### Dependencies

Layer 5 uses Layers 2–4, QSeriesPartitionsAndMockModularForms 3.5 and Mathlib.

## Scope and ownership

The roadmap is complete when every target below is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved.

Owned here:
- multiplicities of a part, the divisor-sum recurrence for restricted partitions with its cases
  (all parts, distinct parts, bounded parts) and its formal form, and the logarithmic derivative
  of the Euler product (Layer 1);
- `YoungDiagram.durfeeSize` with its API; the set form `YoungDiagram.frobeniusArms`,
  `YoungDiagram.frobeniusLegs` of the Frobenius coordinates, with the bridge to the coordinates
  of SymmetricFunctions §2.3 and the surjectivity onto pairs of sets of equal size;
  `Nat.Partition.selfConjugates`, the count by distinct odd parts, the generating function and
  the Durfee decomposition of self-conjugate partitions (Layer 2);
- `partitionGenFun` with its analytic API, the elementary bounds, the relation to eta, the
  modular transformation, the modular estimate and the minor-arc bounds (Layer 3);
- `saddleCone`, the coefficient integral, the Gaussian major arc and the coefficient theorem
  (Layer 4);
- the Hardy–Ramanujan formula and the asymptotics of partitions into distinct parts and of
  self-conjugate partitions, with their generating functions and minor-arc bounds (Layer 5).

Consumed, not restated:
- SymmetricFunctions §2.3: the Frobenius coordinates `(aᵢ | bᵢ)` of a diagram, their strict
  decrease, the size formula `|λ| = r + ∑ aᵢ + ∑ bᵢ`, their injectivity and the exchange under
  transposition. Giambelli's formula and the hook Schur functions of that section are not used.
- QSeriesPartitionsAndMockModularForms 3.5: the partition series `Π`, `Π · P̂₊(1; X) = 1` over
  every commutative ring, and `∑ p(n) qⁿ = 1/P(q; q)` for `|q| < 1`.
- ModularForms 0.2 owns the transformation of eta under every `γ ∈ SL(2, ℤ)`, its multiplier and
  the Dedekind sums. Only its case `γ = S` enters here, and that is Mathlib's
  `ModularForm.eta_comp_eq_csqrt_I_inv`; the other cases are needed only for the
  Hardy–Ramanujan–Rademacher series (Beyond this roadmap).
- AsymptoticExpansions Layer 5 owns Laplace's method and saddle points for integrals
  `∫ e^{−xp(t)} q(t) dt` with a fixed phase `p` and amplitude `q`. The major arc of 4.2 has an
  amplitude depending on `n` and is proved directly by dominated convergence; it uses none of
  Layer 5.

Named, not used by a route:
- QSeriesPartitionsAndMockModularForms 4.3: the Durfee-square series of the rank generating
  function, whose value at `z = 1` is the Durfee identity `1/(q; q)_∞ = ∑ q^{k²}/(q; q)_k²`; this
  roadmap states only the self-conjugate decomposition.
- QSeriesPartitionsAndMockModularForms 2.4: Euler's identity
  `∑ q^{n(n−1)/2} zⁿ/(q; q)ₙ = ∏_{j ≥ 0} (1 + zqʲ)`, whose case of base `q²` and `z = q` is the
  series of self-conjugate partitions by Durfee square (the remark of 2.4 here).

Not owned here and owned elsewhere: the pentagonal recurrence
`p(n) = ∑_{j≠0} (−1)^{j+1} p(n − j(3j−1)/2)`, a coefficientwise reading of Mathlib's pentagonal
series with QSeriesPartitionsAndMockModularForms 3.5; Hayman admissibility and the saddle-point
method in the `q`-plane for functions of fast growth, owned by
AnalyticCombinatoricsSingularityAnalysis Layer 6, which does not treat `P`; Glaisher's and
Euler's theorems (Mathlib). The rank and crank statistics and congruences of `p(n)` are
QSeriesPartitionsAndMockModularForms Layer 4. The analytic logarithmic derivative of eta,
`η′/η = (πi/12) E₂`, is Mathlib's `ModularForm.logDeriv_eta_eq_E2`, with Mathlib's quasimodular
`EisensteinSeries.E2`; that of the theta functions belongs to [SpecialFunctionsTheta] 5.1;
1.3 is the formal, coefficientwise identity and uses neither. Hall's identity for successive
Durfee squares is [ArithmeticStatisticsPartIV] 3.3, a different identity from 2.4. Tau Ceti's
beta numbers (`TauCeti/Combinatorics/Young/BetaNumbers.lean`), the shifted row lengths
`rowLen i + (r − 1 − i)` that determine a diagram with at most `r` rows, are the nearby encoding
at the pin; the Frobenius coordinates, owned by SymmetricFunctions §2.3 and taken in set form in
2.2, are related to them by a Check of 2.2.

Boundary in one sentence: the divisor-sum recurrences of partition counts, the Durfee and
Frobenius combinatorics of Young diagrams with self-conjugate partitions, and the asymptotics of
partition counts whose generating functions are eta quotients are here, unless one of the
roadmaps named above states them.

## Exact supplier contracts

### From Mathlib

- Partitions: `Nat.Partition`, `Nat.Partition.restricted`, `Nat.Partition.distincts`,
  `Nat.Partition.oddDistincts`, `Nat.Partition.countRestricted_two`,
  `Nat.Partition.card_odds_eq_card_distincts`, `Nat.Partition.conjugate`,
  `Nat.Partition.parts_sum`, `Nat.Partition.hasProd_genFun`
  (weighted product over a commutative semiring with a Hausdorff topology),
  `Nat.Partition.hasProd_powerSeriesMk_card_restricted` and
  `Nat.Partition.hasProd_powerSeriesMk_card_countRestricted` (over a commutative topological
  semiring, Hausdorff; the latter for `0 < m`). Used in Layers 1, 2 and 5.
- Young diagrams: `YoungDiagram`, `YoungDiagram.ofPartition`, `YoungDiagram.equivPartition`,
  `YoungDiagram.transpose`, `YoungDiagram.rowLen`, `YoungDiagram.colLen`,
  `YoungDiagram.mem_iff_lt_rowLen`, `YoungDiagram.mem_transpose`, `YoungDiagram.card_transpose`.
  Used in Layer 2.
- Multisets and finsets: `Multiset.count`, `Multiset.le_count_iff_replicate_le`, `Nat.divisors`,
  `Finset.sort`. Used in Layers 1–2.
- Formal series: `PowerSeries.pentagonalSeries`,
  `PowerSeries.WithPiTopology.hasProd_one_sub_X_pow` (over every commutative ring with any
  topology), `PowerSeries.derivative`, `PowerSeries.coeff_derivative`, `PowerSeries.coeff_mul`,
  `PowerSeries.map`, `PowerSeries.expand` with `PowerSeries.coeff_expand` (substitution
  `X ↦ Xᵖ`). Used in 1.2–1.3 and 5.2–5.3.
- The Euler function: `eulerFunction` (`∑' n, coeff n (pentagonalSeries) * xⁿ` in a complete
  normed commutative ring), `hasSum_eulerFunction_pentagonalSeries` (used in 5.2–5.3) and
  `hasProd_eulerFunction` (`∏ (1 − x^{n+1})`; used in 3.1 and 3.3), both for `‖x‖ < 1`;
  `tprod_one_add_ne_zero_of_summable` (`∏' (1 + f i) ≠ 0` if no factor vanishes and `∑ ‖f i‖`
  converges; used in 3.1).
- `ArithmeticFunction.sigma_one_apply`: `σ 1 n = ∑ d ∈ n.divisors, d`. Used in 1.2–1.3.
- Eta: `ModularForm.eta` (`η(z) = e^{2πiz/24} ∏ (1 − e^{2πi(n+1)z})`) and
  `ModularForm.eta_comp_eq_csqrt_I_inv` (`η(−1/z) = (√i)⁻¹ √z η(z)` on the upper half-plane,
  principal roots). Used in 3.3.
- `Complex.sqrt` (`w ^ (1/2 : ℂ)`), `Complex.hasSum_taylorSeries_neg_log` (for `‖z‖ < 1`),
  `integral_gaussian`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`,
  `intervalIntegral.hasSum_integral_of_dominated_convergence`, `integral_exp_mul_complex`,
  `Complex.norm_cpow_le`, `tsum_mul_tsum_eq_tsum_sum_range_of_summable_norm`,
  `FormalMultilinearSeries.ofScalars`, `HasFPowerSeriesOnBall.differentiableOn`,
  `hasSum_zeta_two`, `Real.add_one_le_exp`, `Real.cos_le_one_sub_mul_cos_sq`,
  `Asymptotics.IsEquivalent`. Used in Layers 3–5.

### From Tau Ceti

- `YoungDiagram.ofPartition_conjugate`
  (`TauCeti/Combinatorics/Enumerative/Partition/Conjugate.lean`): the diagram of the conjugate
  partition is the transposed diagram. Used in 2.3.
- `Nat.Partition.conjugate_parts` (same file) and `YoungDiagram.colLen_ofPartition`
  (`TauCeti/Combinatorics/Young/Partitions.lean`): the parts of the conjugate are the row lengths
  of the transpose, and column `j` has one cell per part larger than `j`. Used in 2.4.
- `YoungDiagram.armLength`, `YoungDiagram.legLength` with `YoungDiagram.armLength_def`,
  `YoungDiagram.legLength_def` (`TauCeti/Combinatorics/Young/HookLength/Basic.lean`):
  `armLength μ c = rowLen c.1 − c.2 − 1` and `legLength μ c = colLen c.2 − c.1 − 1`. Used in 2.2.
- `YoungDiagram.betaNumber` (`TauCeti/Combinatorics/Young/BetaNumbers.lean`):
  `betaNumber μ r i = rowLen i + (r − 1 − i)`. Used in a Check of 2.2; no route uses it.

### From [QSeriesPartitionsAndMockModularForms]

- 3.5: for every commutative semiring `K`, `Π_K = Nat.Partition.genFun (fun _ _ => 1)` with
  coefficients `p(n)`; over a commutative ring `Π_K · P̂₊(1; X) = 1`, where `P̂₊(1; X)` is the
  formal product `∏_{j ≥ 1} (1 − Xʲ)`; for complex `|q| < 1`, `∑ p(n) qⁿ = 1/P(q; q)` with
  `P(q; q) = ∏_{j ≥ 0} (1 − q^{j+1})`. Used in 1.3, Layer 3, 5.2 and 5.3.
- 2.4: Euler's identity. Named in the remark of 2.4 and in Scope; not used by a route.
- 4.3: the Durfee-square series of the rank generating function. Named in 2.4 and in Scope; not
  used by a route.

### From [SymmetricFunctions]

- §2.3: the Frobenius coordinates of a diagram `λ`, with `r` the number of cells `(i, i)` of
  `λ`, are the pairs `(aᵢ | bᵢ)` for `i < r` with `aᵢ = YoungDiagram.armLength λ (i, i)` and
  `bᵢ = YoungDiagram.legLength λ (i, i)`; both sequences strictly decrease,
  `|λ| = r + ∑ aᵢ + ∑ bᵢ`, the coordinates determine `λ`, and transposition exchanges them. No
  hypothesis beyond `λ` being a Young diagram. Used in 2.2 and 2.3.

## Beyond this roadmap

- **The Hardy–Ramanujan–Rademacher series.** The convergent expansion
  `p(n) = (π√2)^{−1} ∑_k A_k(n) √k d/dn (sinh(π √(2/3) √(n − 1/24) / k) / √(n − 1/24))` with
  Kloosterman-type sums `A_k(n)` [DLMF, 27.14.9–27.14.10, p. 646; Flajolet–Sedgewick,
  Note VIII.22, p. 579], and Hardy's one-term approximation with error `e^{−c√n}`
  [Flajolet–Sedgewick, Note VIII.21, p. 579]. They need eta at every cusp, ModularForms 0.2, and
  the Farey dissection.
- **Meinardus' theorem.** Asymptotics of `∏ (1 − zⁿ)^{−aₙ}` from the analytic continuation of
  `∑ aₙ n^{−s}` [Flajolet–Sedgewick, Note VIII.23, p. 579], with plane partitions and
  partitions into squares as instances [Flajolet–Sedgewick, Notes VIII.24–VIII.25,
  pp. 579–580]; it needs the Mellin-transform asymptotics of harmonic sums, beyond the Mellin
  methods of AsymptoticExpansions Layer 8.
- **Partitions into primes and powers of two** [Flajolet–Sedgewick, Notes VIII.26–VIII.27,
  pp. 580–581], whose generating functions are not of modular type.

## Prior formalization

[lean-COMB](https://github.com/bjbraams/lean-COMB) (Apache-2.0), by the author of this
roadmap, at commit 8341dcc, proves without `sorry`, against its own pins of Mathlib and Tau Ceti,
statements that this roadmap contains. It is a source, not the specification; the forms differ
as noted.

- COMB/Partitions/DivisorSum.lean: COMB.Nat.Partition.replicateEquiv,
  COMB.Nat.Partition.card_le_count_parts, COMB.Nat.Partition.sum_count_parts and
  COMB.Nat.Partition.mul_card_eq_sum_sigma_mul_card give the combinatorial route of 1.1–1.2 for
  all parts only, without a predicate `S`. The formal logarithmic derivative of 1.3 is absent.
- COMB/Partitions/SelfConjugate.lean: COMB.Nat.Partition.selfConjugates,
  COMB.Nat.Partition.card_selfConjugates_eq_card_oddDistincts,
  COMB.Nat.Partition.hasProd_oddDistincts and COMB.Nat.Partition.hasProd_selfConjugates, the
  statements of 2.3. It works with symmetric diagrams only, through COMB.YoungDiagram.ofArms
  (the diagram with Frobenius coordinates `(T | T)`), COMB.YoungDiagram.dropHook and
  COMB.YoungDiagram.exists_ofArms_eq; it has no Durfee size, no general Frobenius
  correspondence (2.2) and no Durfee decomposition (2.4). COMB/Partitions/Durfee.lean proves the
  Durfee identity COMB.PowerSeries.hasSum_durfee, which this roadmap leaves to
  QSeriesPartitionsAndMockModularForms 4.3.
- COMB/Asymptotics/HardyRamanujan.lean: COMB.isEquivalent_card_partition, the statement of 5.1.
  Its route, in the modules under COMB/Asymptotics/HardyRamanujan/, is the one of 3.3–5.1
  specialized to `P` and written for the reciprocal product COMB.eulerProd,
  `z ↦ ∏' n, (1 − e^{−z(n+1)})`: EulerProduct.lean (COMB.eulerProd_modular,
  COMB.inv_eulerProd_modular, COMB.hasSum_card_partition_mul_cexp,
  COMB.norm_inv_eulerProd_sub_one_le), Coefficient.lean (the coefficient integral
  COMB.card_partition_eq_integral), MinorArc.lean (COMB.norm_inv_eulerProd_le,
  COMB.norm_inv_eulerProd_le_of_le_abs), MajorArc.lean (the major arc for its specific
  integrand COMB.majorArcIntegrand, with COMB.tendsto_integral_majorArcIntegrand) and Split.lean
  (COMB.card_partition_eq_major_add_minor, COMB.norm_minorArcs_le). It has no general
  coefficient theorem (4.3), no two-sided modular estimate in the form of 3.4, and no
  asymptotics for distinct parts or self-conjugate partitions.

## References

- [Aigner] M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer,
  2007. Used: Exercise 3.77, p. 134.
- [Charalambides] C. A. Charalambides, *Enumerative Combinatorics*, Chapman & Hall/CRC, 2002.
  Used: Theorem 10.8, p. 387; Remark 10.4, pp. 387–388.
- [DLMF] F. W. J. Olver, D. W. Lozier, R. F. Boisvert and C. W. Clark (eds.), *NIST Handbook of
  Mathematical Functions*, Cambridge University Press, 2010. Used: 26.9.9 and 26.10.2, p. 627;
  26.10.6, 26.10.11 and 26.10.16, p. 628; 27.14.7–27.14.10, 27.14.12–27.14.13 and §27.14(iii),
  p. 646.
- [Flajolet–Sedgewick] P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge
  University Press, 2009. Used: Example VIII.8, pp. 574–578; (63) and (66), p. 575;
  (67), p. 576; (70), p. 577; Proposition VIII.6, (72), p. 578; Notes VIII.21–VIII.24,
  pp. 579–580; Notes VIII.25–VIII.27, pp. 580–581.
- [Stanley EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge
  University Press, 2012. Used: Proposition 1.8.4, (1.80) and Figure 1.16, p. 63; the Durfee
  square and Figure 1.18, p. 65; Exercise 1.70(a), p. 115; Exercise 1.76, (1.129), p. 116;
  solutions of Exercises 1.70 (Figure 1.33) and 1.76, pp. 161 and 163.

[QSeriesPartitionsAndMockModularForms]: ../QSeriesPartitionsAndMockModularForms/README.md
[SpecialFunctionsTheta]: ../SpecialFunctionsTheta/README.md
[ArithmeticStatisticsPartIV]: ../ArithmeticStatisticsPartIV/README.md
[ModularForms]: ../ModularForms/README.md
[AsymptoticExpansions]: ../AsymptoticExpansions/README.md
[SymmetricFunctions]: ../SymmetricFunctions/README.md
