# Roadmap: the von Neumann expanding economy

**Summary.** A technology is a pair of nonnegative real matrices `A` and `B`, with rows indexed
by a finite set of processes and columns by a finite set of goods: run at unit intensity,
process `i` uses `a_ij` units of good `j` and returns `b_ij` units of it one period later. An
intensity vector `x` and a price vector `p` are nonnegative. The factor `α` is a growth factor
if some nonzero `x` has `α xA ≤ xB` (the economy can grow by `α` each period), and `β` is an
interest factor if some nonzero `p` has `Bp ≤ β Ap` (no process earns more than the interest
factor `β`). An economic solution at `γ` is a pair `(x, p)` with `γ xA ≤ xB`, `Bp ≤ γ Ap` and
`xBp > 0`; in it, growth factor and interest factor are the same number `γ`. The standing
conditions of Kemeny, Morgenstern and Thompson are that every process uses some good and that
every good is produced by some process.

- *Expansion factors.* Under these conditions, with at least one process, the growth factors
  have a greatest element `α₀ > 0`, the technological expansion factor, and the interest
  factors a least element `β₀ > 0`, the economic expansion factor. Then `β₀ ≤ α₀`, and the
  factors that are both are exactly those in `[β₀, α₀]`; equivalently, those `γ` for which the
  matrix game `B − γA` has value zero.
- *Existence and finiteness.* Under the same conditions there are economic solutions at `α₀`
  and at `β₀`, every economic factor lies in `[β₀, α₀]`, and for any nonnegative `A`, `B` there
  are at most `min(m, n)` economic factors, `m` processes and `n` goods.
- *Uniqueness.* If no nonempty proper set of goods can be produced from itself (Gale's
  irreducibility), or if every entry of `A + B` is positive (von Neumann's assumption), then
  `α₀ = β₀` and it is the only economic factor.
- *The closed Leontief model.* For `B = I` and an irreducible `A` with Perron root `r`,
  `α₀ = β₀ = 1/r`, and `1/r` is the only economic factor.

The roadmap builds on Tau Ceti's theorem of the alternative of Tucker and its Perron–Frobenius
theorem for irreducible matrices, on Mathlib's irreducible matrices, and on the minimax theorem
for matrix games of the roadmap RegretMinimizationAndEquilibria.

Layer 1 is a strict complementarity theorem for a single matrix, the tool of 2.3 and Layer 3.
Layer 2 builds the two expansion factors and their game form, Layer 3 the economic solutions,
their number and the two uniqueness theorems, and Layer 4 the closed Leontief model.

## Conventions

- **Technology.** `ι` (processes) and `κ` (goods) are finite types, possibly empty, with `m` and
  `n` elements. `A B : Matrix ι κ ℝ`; nonnegativity is the hypothesis `∀ i j, 0 ≤ A i j`, and
  likewise for `B`. The conditions of Kemeny, Morgenstern and Thompson are (K1)
  `∀ i, ∃ j, 0 < A i j` and (K2) `∀ j, ∃ i, 0 < B i j`.
- **Vectors.** Intensities are `x : ι → ℝ`, prices `p : κ → ℝ`; `xA` is `x ᵥ* A`, `Ap` is
  `A *ᵥ p`, `xBp` is `x ⬝ᵥ (B *ᵥ p)`. Inequalities between vectors are entrywise. A vector is
  semipositive if it is nonnegative and nonzero; a nonnegative vector is nonzero exactly when its
  entries have positive sum.
- **Factors.** `growthFactors A B` is the set of `α` with a semipositive `x`, `α • (x ᵥ* A) ≤
  x ᵥ* B`; `interestFactors A B` the set of `β` with a semipositive `p`,
  `B *ᵥ p ≤ β • (A *ᵥ p)`. Maxima and minima are stated with `IsGreatest` and `IsLeast`.
- **Economic solutions.** `IsEconomicSolution A B γ x p` says `0 ≤ x`, `0 ≤ p`,
  `γ • (x ᵥ* A) ≤ x ᵥ* B`, `B *ᵥ p ≤ γ • (A *ᵥ p)` and `0 < x ⬝ᵥ (B *ᵥ p)`; then `x` and `p`
  are semipositive. `economicFactors A B` is the set of such `γ`. This is the system of von
  Neumann and of Kemeny, Morgenstern and Thompson with one factor in place of two: if
  `α xA ≤ xB`, `x(B − αA)p = 0`, `Bp ≤ β Ap`, `x(B − βA)p = 0` and `xBp > 0`, then
  `α xAp = xBp = β xAp` and `xAp ≠ 0`, so `α = β`; and for `α = β = γ` the two equalities
  follow from the two inequalities, since `x(B − γA)p` is then both `≥ 0` and `≤ 0`.
- **Games.** `simplex ι` is copied verbatim from RegretMinimizationAndEquilibria (Conventions).
  `gameValue M` is `⨆ x : simplex ι, ⨅ y : simplex κ, x ⬝ᵥ (M *ᵥ y)`, the value of the game in
  which the row player receives `x ⬝ᵥ (M *ᵥ y)`; this is the payoff `Matrix.payoff M x y` of
  that roadmap. For nonempty `ι` and `κ` the family is bounded, so the supremum and infimum are
  the true ones; for an empty index type they are junk, and 2.4 assumes both nonempty.
- **Spectral radius.** For a real square matrix, `spectralRadius ℂ (A.map (↑))`, as in Tau
  Ceti's Perron–Frobenius files; Mathlib's `Matrix.IsIrreducible` includes nonnegativity.
- **Irreducible technology.** A set `S` of goods is independent if some set `T` of processes
  has `a_ij = 0` for `i ∈ T`, `j ∉ S`, and for every `j ∈ S` some `i ∈ T` with `b_ij > 0`
  (Gale's definition). The empty set is always independent (take `T = ∅`), so
  `IsIrreducibleTechnology A B` asks that no nonempty `S ≠ univ` be independent.

## Layer 1: strict complementarity

### 1.1 A strictly complementary pair

Prove `exists_strictly_complementary`: over a linearly ordered field `K`, for every
`M : Matrix ι κ K` there are `x ≥ 0` and `p ≥ 0` with `x ᵥ* M ≥ 0`, `M *ᵥ p ≤ 0`,
`x i − (M *ᵥ p) i > 0` for every `i` and `p j + (x ᵥ* M) j > 0` for every `j`.

So every row index has `x i > 0` or `(M p) i < 0`, and every column index has `p j > 0` or
`(x M) j > 0`. In the language of the game `M`, this is the strong theorem of the alternative
for its homogeneous form (Stolwijk, Theorem 2.3, states it for central optimal strategies).

Route: apply Tau Ceti's Tucker theorem
`TauCeti.exists_nonneg_sum_smul_eq_zero_and_forall_coeff_add_dual_pos` in `V = κ → K` to the
family indexed by `ι ⊕ κ` with `a (inl i) = (fun j ↦ M i j)` and `a (inr j) = −Pi.single j 1`.
It gives `z ≥ 0` on `ι ⊕ κ` with `∑ z k • a k = 0`, and a functional `y` with `y (a k) ≥ 0`
and `z k + y (a k) > 0` for all `k`. Put `x i = z (inl i)`, `w j = z (inr j)` and
`q j = y (Pi.single j 1)`, so that `y v = ∑ j, q j * v j` by linearity. The relation reads
`x ᵥ* M = w`, so `x ᵥ* M ≥ 0`. The sign conditions read `(M *ᵥ q) i ≥ 0` and `−q j ≥ 0`; put
`p = −q ≥ 0`, so `M *ᵥ p ≤ 0`. The strict inequalities read `x i − (M *ᵥ p) i > 0` at `inl i`
and `(x ᵥ* M) j + p j > 0` at `inr j`. Empty `ι` or `κ` need no separate treatment.

**Checks.**
- `M = 0` of any size: `x = 1`, `p = 1` satisfy all conditions.
- `M = [[1]]`: `M p ≤ 0` forces `p = 0`, and then the row condition forces `x > 0`.
  `M = [[−1]]`: `x M ≥ 0` forces `x = 0`, and then the row condition forces `p > 0`.

*Needs:* Tau Ceti `TauCeti.exists_nonneg_sum_smul_eq_zero_and_forall_coeff_add_dual_pos`.
(Tucker 1956; proved here.)

### Examples

- For `M = [[1, −1], [−1, 1]]` (matching pennies), `x = (1, 1)`, `p = (1, 1)` give
  `x M = 0`, `M p = 0`, and the four strict inequalities read `1 > 0`.

### Dependencies

1.1 uses Tau Ceti.

## Layer 2: expansion factors

### 2.1 The technological expansion factor

Define `growthFactors`. Prove `exists_isGreatest_growthFactors`: if `ι` is nonempty, `A` and `B`
are nonnegative and (K1), (K2) hold, there is `α₀ > 0` with
`IsGreatest (growthFactors A B) α₀`.

Route: `κ` is nonempty by (K1). Let `1` be the all-ones intensity vector; by (K2) every entry
`(1 B) j = ∑_i b_ij` is positive. With `c = 1 + max_j (1 A) j`, the number
`ε = (min_j (1 B) j) / c` is positive and `ε (1 A) j < (1 B) j` for all `j`, so `ε` is a growth
factor. Upper bound: let `r_i = ∑_j a_ij > 0` (K1) and `s_i = ∑_j b_ij`. If `α > 0` is a growth
factor with witness `x`, summing `α (x A) j ≤ (x B) j` over `j` gives
`α ∑_i x_i r_i ≤ ∑_i x_i s_i`, so `α ≤ max_i s_i / min_i r_i`, as `∑_i x_i > 0`. So the set is
nonempty and bounded above; let `α₀` be its supremum, `α₀ ≥ ε > 0`. Choose growth factors
`α_k → α₀` with witnesses `x_k` scaled to entry sum `1`. The set of nonnegative vectors with
entry sum `1` is compact, so a subsequence converges to some `x*` with entry sum `1`; the
inequalities `α_k (x_k A) ≤ x_k B` pass to the limit, so `α₀ (x* A) ≤ x* B` and `α₀` is a
growth factor.

**Checks.**
- (K2) is needed for positivity: `A = [[1]]`, `B = [[0]]` has growth factors `(−∞, 0]`.
- (K1) is needed: `A = [[0]]`, `B = [[1]]` has every real number as a growth factor.
- Nonempty `ι` is needed: for empty `ι` there is no semipositive `x`, and the set is empty.

*Needs:* Mathlib compactness of closed bounded sets in `ι → ℝ`. (Gale, Theorem 9.3, as stated
in QuantEcon; Stolwijk, Theorem 2.2; proved here.)

### 2.2 The economic expansion factor

Define `interestFactors`. Prove `exists_isLeast_interestFactors`: under the hypotheses of 2.1
there is `β₀ > 0` with `IsLeast (interestFactors A B) β₀`.

Route: the all-ones price vector `1` has `(A 1) i = r_i > 0` (K1), so
`max_i (B 1) i / (A 1) i` is an interest factor. If `β` is an interest factor with witness `p`,
pick `j` with `p j > 0` and, by (K2), `i` with `b_ij > 0`; then `(B p) i ≥ b_ij p j > 0`, and
`β (A p) i ≥ (B p) i > 0` with `(A p) i ≥ 0` forces `β > 0`. So the set is nonempty and bounded
below by `0`; let `β₀` be its infimum. As in 2.1, witnesses scaled to entry sum `1` have a
limit point `p*` with `B p* ≤ β₀ (A p*)`, so `β₀` is an interest factor, and by the argument
just given `β₀ > 0`.

**Checks.**
- (K2) is needed for positivity: for `A = [[1]]`, `B = [[0]]` the least interest factor is `0`.

*Needs:* Mathlib compactness of closed bounded sets in `κ → ℝ`. (QuantEcon; Stolwijk,
Theorem 2.2; proved here.)

### 2.3 The interval of allowable factors

Prove `le_and_mem_growthFactors_inter_interestFactors_iff`: if `A` is nonnegative,
`IsGreatest (growthFactors A B) α₀` and `IsLeast (interestFactors A B) β₀`, then `β₀ ≤ α₀`, and
`γ` is both a growth and an interest factor if and only if `β₀ ≤ γ ≤ α₀`.

Route: (i) If `α` is a growth factor with witness `x` and `α' ≤ α`, then `α' (x A) ≤ α (x A)`
because `x A ≥ 0`, so `α'` is a growth factor. (ii) Likewise interest factors are closed upwards.
(iii) Every `γ` is a growth or an interest factor: the hypothesis on `α₀` makes `ι` nonempty;
apply 1.1 to `M = B − γ A`. If `x ≠ 0`, then `x ᵥ* M ≥ 0` says that `γ` is a growth factor. If
`x = 0`, the row inequalities give `(M p) i < 0` for every `i`, so `p ≠ 0`, and `M p ≤ 0` says
that `γ` is an interest factor. (iv) If `β₀ > α₀`, then `(α₀ + β₀)/2` is neither, against (iii).
So `β₀ ≤ α₀`; the characterization follows from (i), (ii) and the extremal properties.

**Checks.**
- `A = I₃`, `B = diag(4, 2, 1)`: `α₀ = 4`, `β₀ = 1`, and the allowable factors are `[1, 4]`.

*Needs:* 1.1. (Gale, Lemma 9.4, as stated in QuantEcon; Stolwijk, Theorem 2.2(f); proved
here.)

### 2.4 The game form

Define `simplex` (copied verbatim) and `gameValue`. Prove `gameValue_nonneg_iff_and_nonpos_iff`:
for nonempty `ι` and `κ`, any `A`, `B` and any real `γ`, `gameValue (B − γ • A) ≥ 0` if and
only if `γ` is a growth factor, and `gameValue (B − γ • A) ≤ 0` if and only if `γ` is an
interest factor.

With 2.1–2.3: under the hypotheses of 2.1, the game `B − γA` has value zero exactly when
`β₀ ≤ γ ≤ α₀` (Kemeny, Morgenstern and Thompson, as stated in Stolwijk, p. 30).

Route: put `M = B − γ • A`; `x ᵥ* M ≥ 0` is `γ • (x ᵥ* A) ≤ x ᵥ* B`, and `M *ᵥ p ≤ 0` is
`B *ᵥ p ≤ γ • (A *ᵥ p)`. RegretMinimizationAndEquilibria 2.1, the theorem stated there as
`Matrix.exists_mixedNash`, gives `a ∈ simplex ι` and `b ∈ simplex κ` with
`x ⬝ᵥ (M *ᵥ b) ≤ a ⬝ᵥ (M *ᵥ b) ≤ a ⬝ᵥ (M *ᵥ y)` for all `x`, `y` in the simplices. Every payoff
is at most `∑ i j, |M i j|` in absolute value, so the infima and the supremum are those of
bounded families, and `gameValue M = a ⬝ᵥ (M *ᵥ b) =: w`: each infimum over `y` is at most the
payoff at `b`, which is at most `w`, and the infimum at `a` is at least `w`. If `w ≥ 0`, taking
`y = Pi.single j 1` gives `(a ᵥ* M) j ≥ 0` for every `j`, and `a` is semipositive, so `γ` is a
growth factor. Conversely, a witness `x` scaled to entry sum `1` lies in `simplex ι` and has
`x ⬝ᵥ (M *ᵥ y) = (x ᵥ* M) ⬝ᵥ y ≥ 0` for every `y` in the simplex, so `w ≥ 0`. The second
equivalence is the same argument with `b`.

**Checks.**
- `A = I₃`, `B = diag(4, 2, 1)`: `B − 3A = diag(1, −1, −2)` has value `0`; `B − 5A` has negative
  value and `B − A/2` positive value.

*Needs:* RegretMinimizationAndEquilibria 2.1; Mathlib `Convexity.StdSimplex`. (Proved here.)

### Examples

- One process and two goods, `A = [[1, 1]]`, `B = [[2, 1]]`: `α₀ = β₀ = 1`; the growth factors
  are `(−∞, 1]` and the interest factors `[1, ∞)`.

### Dependencies

2.1 and 2.2 use Mathlib; 2.3 uses 1.1; 2.4 uses RegretMinimizationAndEquilibria 2.1.

## Layer 3: economic solutions

### 3.1 Existence at both expansion factors

Define `IsEconomicSolution` and `economicFactors`. Prove
`mem_economicFactors_of_isGreatest_of_isLeast`: if `A`, `B` are nonnegative, (K2) holds,
`IsGreatest (growthFactors A B) α₀` and `IsLeast (interestFactors A B) β₀`, then `α₀` and `β₀`
are economic factors, and every economic factor lies in `[β₀, α₀]`.

Route. The hypothesis on `α₀` makes `ι` nonempty, and the one on `β₀` makes `κ` nonempty.
*Positivity.* For the all-ones intensity vector `1`, (K2) makes every `(1 B) j` positive; with
`c = 1 + max_j (1 A) j`, the number `ε = (min_j (1 B) j) / c > 0` has `ε (1 A) ≤ 1 B`, so `ε` is
a growth factor and `α₀ ≥ ε > 0`. For a witness `p` of `β₀`, pick `j` with `p j > 0` and, by
(K2), `i` with `b_ij > 0`; then `β₀ (A p) i ≥ (B p) i ≥ b_ij p j > 0` with `(A p) i ≥ 0`, so
`β₀ > 0`. *Containment.* In an economic solution `x` and `p`
are nonzero, so `γ` is a growth factor and an interest factor, and `β₀ ≤ γ ≤ α₀`.

*At `β₀`.* Apply 1.1 to `M = B − β₀ A`, giving `x`, `p`. Then `x M p ≥ 0` (as `x M ≥ 0`,
`p ≥ 0`) and `x M p ≤ 0` (as `M p ≤ 0`, `x ≥ 0`), so `x M p = 0`, that is `xBp = β₀ xAp`. First,
`p ≠ 0`: otherwise the column inequalities give `(x M) j > 0` for all `j`, and for a witness
`p₀` of `β₀` the number `x M p₀` is positive (some entry of `p₀` is positive) and also `≤ 0`
(as `M p₀ ≤ 0`). Suppose `xBp = 0`. Then `xAp = 0`, as `β₀ > 0`. Let `I₁` be the support of
`x` and `J₁` that of `p`; the sums `xBp` and `xAp` have nonnegative terms, so `b_ij = a_ij = 0`
for `i ∈ I₁`, `j ∈ J₁`, and hence `(B p) i = (A p) i = 0` for `i ∈ I₁`. For `i ∉ I₁` the row
inequality gives `(B p) i < β₀ (A p) i`, so `(A p) i > 0`. Let `γ'` be the largest of `β₀ − 1`
and the ratios `(B p) i / (A p) i` for `i ∉ I₁`; then `γ' < β₀` and `B p ≤ γ' (A p)`, so `γ'` is
an interest factor, against the minimality of `β₀`. So `xBp > 0`, and `(x, p)` is an economic
solution at `β₀`.

*At `α₀`.* Apply 1.1 to `M = B − α₀ A`; again `x M p = 0`. First, `x ≠ 0`: otherwise the column
inequalities give `p j > 0` for all `j` and the row inequalities `(M p) i < 0` for all `i`, and
for a witness `x₀` of `α₀` the number `x₀ M p` is negative and also `≥ 0`. Suppose `xBp = 0`;
with `I₁`, `J₁` as before, `(x B) j = (x A) j = 0` for `j ∈ J₁`, and for `j ∉ J₁` the column
inequality gives `(x B) j > α₀ (x A) j`. Let `γ'` be the smallest of `α₀ + 1` and the ratios
`(x B) j / (x A) j` over `j ∉ J₁` with `(x A) j > 0`; then `γ' > α₀` and `γ' (x A) ≤ x B`, so
`γ'` is a growth factor, against the maximality of `α₀`. So `(x, p)` is an economic solution at
`α₀`.

**Checks.**
- (K2) is needed: `A = [[1]]`, `B = [[0]]` has `α₀ = β₀ = 0` and no economic solution, since
  `xBp = 0` always.
- `A = I₃`, `B = diag(4, 2, 1)`: economic solutions at `4`, `2`, `1` with `x = p` the first,
  second and third unit vector. The factor `3` is allowable (2.3) but not economic:
  `3 (x A) ≤ x B` forces `x₂ = x₃ = 0` and `B p ≤ 3 (A p)` forces `p₁ = 0`, so `xBp = 0`.

*Needs:* 1.1. (Kemeny, Morgenstern and Thompson; Stolwijk, Theorem 2.4, whose proof uses
central solutions and the strong theorem of the alternative; the route here uses 1.1 instead.
Proved here.)

### 3.2 At most `min(m, n)` economic factors

Prove `economicFactors_finite_and_ncard_le`: if `A` and `B` are nonnegative, the set of
economic factors is finite and has at most `min(m, n)` elements.

Route. Write `M_γ = B − γ A` and `E` for the set of economic factors. For `γ ∈ E` with solution
`(x, p)`, `x M_γ p = 0` as in 3.1, so `xBp = γ xAp`, and `xBp > 0`, `xAp ≥ 0` give `γ > 0`. Fix
for each `γ ∈ E` the pair `(xᵞ, pᵞ)` of 1.1 for `M_γ`. *Supports.* If `x_i > 0`, then
`x M_γ pᵞ = 0` (it is `≥ 0` and `≤ 0`) is a sum of terms `x_i (M_γ pᵞ) i ≤ 0`, so
`(M_γ pᵞ) i = 0`, and the row inequality of 1.1 gives `xᵞ_i > 0`. Likewise `p j > 0` gives
`pᵞ j > 0`. *Indices.* `xBp > 0` gives `i`, `j` with `x_i b_ij p_j > 0`; call them `i(γ)` and
`j(γ)`. Then `xᵞ_i > 0`, `pᵞ_j > 0` and `b_ij > 0`, so `(xᵞ B) j > 0` and `(B pᵞ) i > 0`. Since
`xᵞ M_γ pᵞ = 0` is a sum of nonnegative terms `(xᵞ M_γ) j' pᵞ j'`, `pᵞ j > 0` gives
`(xᵞ M_γ) j = 0`, so `γ (xᵞ A) j = (xᵞ B) j > 0`; likewise `γ (A pᵞ) i = (B pᵞ) i > 0`.
*Injectivity.* Let `γ' < γ` in `E` with `j(γ') = j(γ) = j`. Then
`xᵞ M_γ' = xᵞ M_γ + (γ − γ') xᵞ A ≥ 0` with `j`-th entry `(γ − γ') (xᵞ A) j > 0`, so
`xᵞ M_γ' pᵞ'` is positive, as `pᵞ' j > 0`; but `M_γ' pᵞ' ≤ 0` and `xᵞ ≥ 0` make it `≤ 0`. So
`j` is injective on `E`. Let `γ < γ''` in `E` with `i(γ) = i(γ'') = i`. Then
`M_γ'' pᵞ = M_γ pᵞ − (γ'' − γ) A pᵞ ≤ 0` with `i`-th entry negative, and `xᵞ''_i > 0`, so
`xᵞ'' M_γ'' pᵞ < 0`, while `xᵞ'' M_γ'' ≥ 0` and `pᵞ ≥ 0` make it `≥ 0`. So `i` is injective on
`E`, and `E` injects into `κ` and into `ι`.

**Checks.**
- The bound is attained: `A = I₃`, `B = diag(4, 2, 1)` has the three economic factors `4, 2, 1`.
- `A = [[1, 1]]`, `B = [[2, 1]]` (one process): the only economic factor is `1`, with `x = (1)`,
  `p = (0, 1)`.

*Needs:* 1.1. (Stolwijk, Theorem 2.6, after Moeschlin, and Theorem 2.5; proved here.)

### 3.3 Irreducible technologies

Define `IsIrreducibleTechnology`. Prove
`economicFactors_eq_singleton_of_isIrreducibleTechnology`: under the hypotheses of 3.1, if the
technology is irreducible, then `β₀ = α₀` and `α₀` is the only economic factor.

Route. Write `M_γ = B − γ A`. *Positive outputs.* Let `(x, p)` be an economic solution at `γ`.
The number `x M_γ p` is `≥ 0` (as `x M_γ ≥ 0`, `p ≥ 0`) and `≤ 0` (as `M_γ p ≤ 0`, `x ≥ 0`),
so `xBp = γ xAp`; with `xBp > 0` and `xAp ≥ 0` this gives `γ > 0`. Let `T` be the support of
`x` and `S = {j | (x B) j > 0}`, nonempty as `xBp > 0`. For
`i ∈ T` and `j ∉ S`, `γ (x A) j ≤ (x B) j = 0` gives `(x A) j = 0`, hence `a_ij = 0`; for `j ∈ S`
some `i ∈ T` has `b_ij > 0`. So `S` is independent, and irreducibility forces `S = univ`:
`x B > 0` entrywise. *Uniqueness.* Let `γ' < γ` be economic with solution `(x', p')`. Then
`x M_γ' = x M_γ + (γ − γ') x A ≥ 0` and `x M_γ' p' ≤ 0`, so `x M_γ' p' = 0`; for `j` with
`p' j > 0` both `(x M_γ) j` and `(γ − γ') (x A) j` vanish, so `(x B) j = 0`, a contradiction. So
there is at most one economic factor, and by 3.1 both `α₀` and `β₀` are economic factors.

**Checks.**
- Irreducibility is needed: `A = I₃`, `B = diag(4, 2, 1)` has the independent set of goods
  `{1}` and three economic factors.
- `A` the cyclic permutation matrix with `a_12 = a_23 = a_31 = 1`, `B = I₃`: irreducible (an
  independent set containing a good contains the next one), not covered by 3.4 (`A + B` has
  zero entries), with `α₀ = β₀ = 1` and `x = p = (1, 1, 1)`.

*Needs:* 3.1. (Gale, Theorem 9.10, as stated in QuantEcon; proved here.)

### 3.4 Von Neumann's assumption

Prove `economicFactors_eq_singleton_of_add_pos`: under the hypotheses of 3.1, if every entry of
`A + B` is positive, then `β₀ = α₀` and `α₀` is the only economic factor.

Route: write `M_γ = B − γ A` and let `(x, p)` be an economic solution at `γ`. Then
`x M_γ p` is `≥ 0` and `≤ 0`, so `xBp = γ xAp`, and `xBp > 0`, `xAp ≥ 0` give `γ > 0`. For any `j`,
`(x (A + B)) j > 0` as `x` is semipositive; if `(x B) j = 0` then `γ (x A) j ≤ 0` gives
`(x A) j = 0`, impossible. So `x B > 0` entrywise. If `γ' < γ` is economic with solution
`(x', p')`, then `x M_γ' = x M_γ + (γ − γ') x A ≥ 0` and `x M_γ' p' ≤ 0`, so `x M_γ' p' = 0`, and
for `j` with `p' j > 0` both `(x M_γ) j` and `(x A) j` vanish, so `(x B) j = 0`, a
contradiction. So there is at most one economic factor, and 3.1 gives `α₀` and `β₀` as
economic factors.

**Checks.**
- Not a case of 3.3: `A = I₂` and `B` the all-ones `2 × 2` matrix has the independent set `{1}`
  (with `T = {1}`), and `α₀ = β₀ = 2` with `x = p = (1, 1)`.

*Needs:* 3.1. (von Neumann 1945, §§10–11, under his assumption `a_ij + b_ij > 0`; here (K2) is
added as a hypothesis. Proved here.)

### Examples

- `A = [[0, 1], [1, 0]]`, `B = I₂`: irreducible, `A + B > 0`, unique economic factor `1`.

### Dependencies

3.1 and 3.2 use 1.1; 3.3 and 3.4 use 3.1.

## Layer 4: the closed Leontief model

### 4.1 Irreducible input matrices

Prove `growthFactors_one_isGreatest_inv_of_isIrreducible`: for nonempty `ι`, an irreducible
`A : Matrix ι ι ℝ` and `r` with `spectralRadius ℂ (A.map (↑)) = ENNReal.ofReal r`, the
technology `(A, 1)` has `IsGreatest (growthFactors A 1) r⁻¹`,
`IsLeast (interestFactors A 1) r⁻¹`, and `economicFactors A 1 = {r⁻¹}`.

Route: Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul` gives `s > 0` and `u` with all
`u i > 0` and `A u = s u`; `Matrix.spectralRadius_eq_of_mulVec_eq_smul` gives
`spectralRadius = ENNReal.ofReal s`, so `r = s > 0`. The transpose is irreducible (Mathlib
`Matrix.IsIrreducible.transpose`) and has the same spectral radius
(`Matrix.spectralRadius_transpose`), so the same theorems give `w` with all `w i > 0` and
`w ᵥ* A = r • w`. *Growth.* `r⁻¹ (w A) = w = w ᵥ* 1`, so `r⁻¹` is a growth factor. If `α` is a
growth factor with witness `x` and `α > 0`, then `α (x A) ⬝ᵥ u = α r (x ⬝ᵥ u) ≤ x ⬝ᵥ u`, and
`x ⬝ᵥ u > 0`, so `α ≤ r⁻¹`. *Interest.* `1 *ᵥ u = u = r⁻¹ (A u)`, so `r⁻¹` is an interest factor.
If `β` is one with witness `p`, then `w ⬝ᵥ p ≤ β (w ⬝ᵥ A p) = β r (w ⬝ᵥ p)` and `w ⬝ᵥ p > 0`,
so `β ≥ r⁻¹`. *Economic.* `(w, u)` is an economic solution at `r⁻¹`, as `w ⬝ᵥ u > 0`; an
economic factor is a growth and an interest factor, hence equals `r⁻¹`.

The bound on interest factors is also Tau Ceti's Collatz–Wielandt bound
`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` applied to `β⁻¹ p ≤ A p`. The technology
`(A, 1)` is irreducible in the sense of 3.3 (an independent set `S` of goods has `S ⊆ T`, so no
row in `S` has a positive entry outside `S`), so uniqueness also follows from 3.3; what 4.1 adds
is the value `r⁻¹` of the two expansion factors.

**Checks.**
- `A = [[1, 2], [3, 0]]` has eigenvalues `3` and `−2`, `w = (3, 2)` with `w A = 3 w`, `u = (1, 1)`
  with `A u = 3 u`; the only economic factor is `1/3`.
- Irreducibility is needed: `A = diag(1, 2)` has economic solutions at `1` (with `x = p` the
  first unit vector) and at `1/2` (the second).

*Needs:* Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`; Mathlib `Matrix.IsIrreducible.transpose`,
`Matrix.spectralRadius_transpose`. (Gale, Theorem 9.11, as stated in QuantEcon; proved here.)

### Examples

- `A = [[0, 1], [1, 0]]`: `r = 1`, and the only economic factor is `1`.

### Dependencies

4.1 uses Tau Ceti and Mathlib.

## Scope and ownership

This roadmap owns the targets stated above: the strict complementarity theorem 1.1, the
expansion factors and their game form, the existence, finiteness and uniqueness theorems for
economic solutions, and the closed Leontief model with an irreducible input matrix.

Already in the libraries and not targets: Tucker's theorem of the alternative and the
Perron–Frobenius theorem for irreducible matrices (Tau Ceti); irreducible matrices and Sion's
minimax theorem (Mathlib). RegretMinimizationAndEquilibria states the minimax theorem for
matrix games, used in 2.4. RegularSplittingsAndMMatrices 1.3 states that for `B ≥ 0`,
`ρ(B) < 1` if and only if `I − B` is invertible with `(I − B)⁻¹ ≥ 0`: the productivity criterion
of the open Leontief model.

Not treated here: the Hawkins–Simon theorem (positive leading principal minors of `I − A`) and
the nonsubstitution theorem, both proved in public Lean libraries (see below); turnpike
theorems; Gale's result that for a reducible input matrix with `B = I` every optimal intensity
vector is a left eigenvector; open von Neumann models with consumption; algorithms for
computing the factors.

Prior formalization. The Hawkins–Simon theorem is proved without `sorry` in PaperLib of
[google-deepmind/formal-papers](https://github.com/google-deepmind/formal-papers) (Apache-2.0,
read at commit `91adefe`): `PaperLib/LinearAlgebra/Matrix/MMatrixMinor.lean`,
`Matrix.perronRoot_lt_one_iff_forall_leadingPrincipalMinor_pos` and
`Matrix.IsZMatrix.isNonsingularMMatrix_iff_exists_pos_mulVec_pos`; and in
[google-deepmind/formal-papers-2024](https://github.com/google-deepmind/formal-papers-2024)
(commit `f542402`), `arxiv/2412.13564/Papers/arxiv_2412_13564/OpenModel.lean`,
`Papers.arxiv_2412_13564.hawkinsSimon_tfae`, a five-way equivalence on `Fin n`. The same
PaperLib proves the mathematics of 1.1 in
`PaperLib/Optimization/LinearProgramming/TuckerDuality.lean`,
`LinearProgramming.exists_tucker_ineq_pair`; it is not a dependency of Tau Ceti, so 1.1 is
stated here. Samuelson's nonsubstitution theorem, in the form of Mas-Colell, Whinston and Green,
Proposition 5.AA.2, is proved in
[LeanEconomics/LeanMicroeconomics](https://github.com/LeanEconomics/LeanMicroeconomics)
(Apache-2.0, commit `d188694`),
`MicroeconomicTheory/05_Production/MWGProduction/Nonsubstitution.lean`,
`MWG.Production.proposition_5_AA_2`, with the open Leontief model's Neumann series in
`LinearActivity.lean`, `MWG.Production.proposition_5_AA_1_neumann`. The repository
[or4nge19/MCMC](https://github.com/or4nge19/MCMC) (commit `581afc0`) states a Hawkins–Simon
criterion with `sorry` in `MCMC/PF/LinearAlgebra/Matrix/PerronFrobenius/Leontief.lean`. No Lean,
Isabelle or Coq development of the von Neumann model was found.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`: `Matrix.IsIrreducible` (nonnegative
  entries, strongly connected graph of positive entries), `Matrix.IsIrreducible.transpose`.
- `Mathlib/Analysis/Matrix/Spectrum.lean`: `Matrix.spectralRadius_transpose`.
- `Convexity.StdSimplex` (`Mathlib/Analysis/Convex/StdSimplex.lean`), through `simplex`.

### From Tau Ceti

- `TauCeti/Geometry/Convex/Cone/Alternative.lean`:
  `TauCeti.exists_nonneg_sum_smul_eq_zero_and_forall_coeff_add_dual_pos` (`[Fintype ι]`, a
  linearly ordered field `K`, `a : ι → V`): there are `x ≥ 0` with `∑ j, x j • a j = 0` and
  `y : Module.Dual K V` with `0 ≤ y (a j)` and `0 < x j + y (a j)` for all `j`.
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`:
  `Matrix.IsIrreducible.exists_mulVec_eq_smul` (`[Nonempty n]`, `A.IsIrreducible`): some
  `r > 0` and `v` with all entries positive have `A *ᵥ v = r • v`.
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`:
  `Matrix.spectralRadius_eq_of_mulVec_eq_smul` (`[Nonempty n]`, `A ≥ 0`, `v` with positive
  entries, `A *ᵥ v = r • v`): `spectralRadius ℂ (A.map (↑)) = ENNReal.ofReal r`.
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean`:
  `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` (`A ≥ 0`, `y ≥ 0`, `y ≠ 0`,
  `t • y ≤ A *ᵥ y`): `ENNReal.ofReal t ≤ spectralRadius ℂ (A.map (↑))`; named in 4.1.

### From TauCetiRoadmap.RegretMinimizationAndEquilibria

- Definition `simplex` (Conventions), copied verbatim.
- 2.1, `Matrix.exists_mixedNash` (`[Nonempty ι] [Nonempty κ]`, `M : Matrix ι κ ℝ`): there are
  `a ∈ simplex ι`, `b ∈ simplex κ` with `M.payoff x b ≤ M.payoff a b` for `x ∈ simplex ι` and
  `M.payoff a b ≤ M.payoff a y` for `y ∈ simplex κ`, where `M.payoff x y = x ⬝ᵥ (M *ᵥ y)`.

## References

- D. Gale, *The Theory of Linear Economic Models*, McGraw-Hill (1960); University of Chicago
  Press (1989), Chapter 9, Lemma 9.4 and Theorems 9.3, 9.10, 9.11, as stated in QuantEcon below.
- J. G. Kemeny, O. Morgenstern, G. L. Thompson, *A generalization of the von Neumann model of
  an expanding economy*, Econometrica **24** (1956), 115–135.
- QuantEcon, *Von Neumann Growth Model (and a Generalization)*, Tools and Techniques lectures,
  <https://tools-techniques.quantecon.org/von_neumann_model.html>, Sections 9.2–9.5.
- J. A. Stolwijk, *An Application of the Von Neumann Model to Bangladesh*, thesis, Wageningen
  (1987), <https://edepot.wur.nl/132867>, Chapter 2, Sections 2.3–2.4, pp. 29–44.
- A. W. Tucker, *Dual systems of homogeneous linear relations*, in *Linear Inequalities and
  Related Systems*, Annals of Mathematics Studies 38 (1956).
- J. von Neumann, *A model of general economic equilibrium*, Rev. Econ. Stud. **13** (1945),
  1–9, §§1–5 and 10–11.
