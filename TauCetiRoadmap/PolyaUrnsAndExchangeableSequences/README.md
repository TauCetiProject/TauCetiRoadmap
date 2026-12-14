# Roadmap: Pólya urns and exchangeable sequences

**Summary.** A Pólya urn has a nonempty finite set `ι` of colours and initial weights `a c > 0`
for `c ∈ ι`. A ball is drawn with probability proportional to weight, returned, and one more unit
of its colour is added. The weights need not be integers: an urn with `g_c > 0` balls of colour
`c` that adds `r > 0` balls of the colour drawn is the case `a c = g_c / r` after rescaling. This
roadmap builds the theory of the sequence of draws, the classical example of an exchangeable
sequence that is not independent, for any finite number of colours. The draw sequence is defined
by the probabilities of its finite prefixes, so no conditional probability enters the definition.
Two colours are the case `ι = Bool`.

The headline theorems, each for an urn with positive weights `a` and total weight `A = ∑ c, a c`:

- The probability of a sequence of `n` draws with `k_c` draws of colour `c` is
  `∏ c, a_c(a_c+1)⋯(a_c+k_c−1) / (A(A+1)⋯(A+n−1))`, which depends only on the counts; the
  draws are exchangeable, the count vector has the Dirichlet–multinomial law, and merging colours
  gives a Pólya urn whose weights are the merged sums, so every grouping of the colours into two
  nonempty classes gives a two-colour urn.
- A process is a Pólya urn exactly when, given the past, the next colour is `c` with probability
  `(a c + k_c)/(A + n)`; this holds for the filtration of the draws, and conversely it identifies
  the urn for any filtration to which the draws are adapted with one step of delay, such as the
  construction from i.i.d. uniform variables. Its path law is the mixture over `Θ ~ Dir(a)` of
  i.i.d. draws with law `Θ`.
- The proportion of each colour is a martingale for the past draws. The vector of proportions
  converges almost surely, together with the vector of frequencies, to a random point `Θ` of the
  simplex with law `dirichletMeasure a` (Blackwell and MacQueen). Given `Θ` the draws are i.i.d.
  with law `Θ`; the proportion after `n` draws is the conditional expectation of the limit; and
  given the first `n` draws the limit has law `Dir(a + k)`.

For two colours the last layer states the results in the language of coin flips and Beta laws:
the Bayes–Laplace rule of succession, and the Beta limit with the coin flips given the limit.

The roadmap builds on the exchangeability library that the completed Exchangeability roadmap put
into Tau Ceti (exchangeability, conditionally i.i.d. sequences, de Finetti's theorem, the strong
law for conditionally i.i.d. sequences), on the Dirichlet, Dirichlet–multinomial, categorical,
Beta and beta-binomial laws of Tau Ceti, on Mathlib's martingale convergence theorems and strong
law, and on the Dirichlet–multinomial posterior of the roadmap
ConjugatePriorsAndPosteriorUpdates. Layer 1 computes the law of the draws, Layer 2 gives the
predictive rule and the Dirichlet mixture, Layer 3 proves the martingale and limit theorems, and
Layer 4 specializes to two colours.

## Conventions

- `ι` is a nonempty finite type of colours with decidable equality and a measurable space with
  measurable singletons; every subset of `ι` is measurable and `ι` is a standard Borel space
  (Mathlib instances). A process is `X : ℕ → Ω → ι` on a measurable space `Ω` with a measure `μ`.
- `A = ∑ c, a c`. For a word `w : Fin n → ι`, `k_c(w) = #{i | w i = c}`, and `E_w` is the prefix
  event `{X 0 = w 0, …, X (n−1) = w (n−1)}`.
- `polyaWordProb a w`, for `w : Fin n → ι`, is the product over `i < n` of
  `(a (w i) + #{j < i | w j = w i}) / (A + i)`. It is the empty product `1` when `n = 0`.
  Division is Mathlib's, with `x / 0 = 0`.
- `IsPolyaUrn μ X a` holds when `0 < a c` for every `c`, every `X i` is measurable, and for every
  `n` and every `w : Fin n → ι` the event `E_w` has probability `polyaWordProb a w` (as `μ.real`).
  Taking `n = 0` gives `μ.real univ = 1`, so `μ` is a probability measure; no separate instance is
  assumed.
- `weightVector p` is the weight vector of a point `p : StdSimplex ℝ≥0 ι` of the standard simplex,
  as a point of `EuclideanSpace ℝ ι`, where Tau Ceti's `dirichletMeasure` lives.
- `polyaUrnLaw p₀ a`, for a point `p₀` of the simplex, is the measure on `ℕ → ι` obtained by
  drawing `x` from `dirichletMeasure a` and then drawing i.i.d. colours with Tau Ceti's
  `categoricalMeasure` of `x`: the bind of `dirichletMeasure a` with
  `x ↦ (categoricalMeasure (p x))^{⊗ℕ}`, where `p x = p₀.extendWeights (fun c => (x c).toNNReal)`
  reads `x` as a simplex point and is `p₀` when the weights `(x c).toNNReal` do not sum to `1`.
  Dirichlet-almost every `x` lies in the simplex, where `p x` has weights `x` (Tau Ceti
  `ae_extendWeights_dirichletMeasure`), so the law does not depend on `p₀` (2.3).
- `drawFiltration X hX n` is `⨆ i < n, σ(X i)`, the σ-algebra of the draws strictly before
  time `n`; it is trivial at `n = 0`.
- `urnProportion a X c n ω = (a c + S_n^c(ω)) / (A + n)` with `S_n^c(ω) = #{i < n | X i ω = c}`.
- Rising factorials are Mathlib's `ascPochhammer`: `x⁽ᵏ⁾ = x(x+1)⋯(x+k−1)`, `x⁽⁰⁾ = 1`. For
  `x > 0` and every `m`, `x⁽ᵐ⁾ = Γ(x + m)/Γ(x)`, by induction on `m` from `Real.Gamma_add_one`;
  the routes below call this the Gamma identity. With it, for a word `w` of length `n`,
  `∏ c, a_c⁽ᵏᶜ⁾ / A⁽ⁿ⁾ = Γ(A)/Γ(A + n) · ∏ c, Γ(a_c + k_c)/Γ(a_c)`, which we write `D(a, k)`.
- Two colours: `ι = Bool`, `true` meaning white; the weights are `a true` and `a false`. `I` is
  the unit interval.

## Layer 1: the law of the draws

### 1.1 The word probability

For every `a : ι → ℝ`, every `n` and every `w : Fin n → ι`,
`polyaWordProb a w = (∏ c, (a c)⁽ᵏᶜ⁽ʷ⁾⁾) / A⁽ⁿ⁾` (`polyaWordProb_eq`). In particular the word
probability depends on `w` only through its counts.

The identity holds with no hypothesis on `a`, including when some `A + i` vanishes, because in a
field with `0⁻¹ = 0` a product of quotients is the quotient of the products.

(Proved here.) Write the product of quotients as the quotient of the two products
(`Finset.prod_div_distrib`). The product of the denominators `A + i` over `i < n` is `A⁽ⁿ⁾`, by
induction on `n` from `ascPochhammer_succ_eval`. Group the numerators by colour
(`Finset.prod_fiberwise`). For a colour `c`, list its positions in increasing order as
`i₀ < i₁ < ⋯ < i_{k−1}` (`Finset.orderIsoOfFin`). Exactly `l` positions of colour `c` precede
`i_l`, so the factor at `i_l` is `a c + l` and the factors of colour `c` multiply to `(a c)⁽ᵏ⁾`.

*Needs:* Mathlib `Finset.prod_div_distrib`, `Finset.prod_fiberwise`, `Finset.orderIsoOfFin`,
`ascPochhammer_succ_eval`. Sources: Pemantle, §2.2, equation (2.5) (two colours); Durrett,
§4.3.2, p. 226, item (a) (two colours, integer contents).

**Checks.**

- `n = 0`: both sides are `1`.
- Three colours, `a = (1, 1, 1)`, `w = (0, 1, 0)`: the product is `(1/3)·(1/4)·(2/5) = 1/30`, and
  `1⁽²⁾ · 1⁽¹⁾ · 1⁽⁰⁾ / 3⁽³⁾ = 2/60 = 1/30`.
- One colour (`ι = Unit`) with `a > 0`: every factor is `(a + i)/(a + i) = 1` and both sides are
  `1`.
- Both sides agree for three colours, all words of length at most `5` and all weight vectors with
  entries in `{0, 1, −1, 1/2, −3/2, 2, 5/3}`, including vectors with vanishing denominators.

### 1.2 Exchangeability

If `IsPolyaUrn μ X a`, then `X` is exchangeable in Tau Ceti's sense (`IsPolyaUrn.exchangeable`):
for every `n` and every permutation `σ` of `Fin n`, the law of `(X (σ 0), …, X (σ (n−1)))` equals
the law of `(X 0, …, X (n−1))`.

(Proved here.) Both laws are finite measures on the finite set `Fin n → ι`, so it suffices that
they agree on singletons (Mathlib `Measure.ext_of_singleton`). The block law gives `{w}` the mass
of the event `{X (σ i) = w i for all i}`, which is the prefix event of the word `w ∘ σ⁻¹`. The
word `w ∘ σ⁻¹` has the same colour counts as `w`. By the definition of `IsPolyaUrn` and 1.1 both
masses are `ENNReal.ofReal` of the same real number. The maps are measurable because every `X i`
is.

*Needs:* 1.1; Mathlib `Measure.ext_of_singleton`; Tau Ceti `Exchangeable`. Sources: Pemantle,
§2.2, Lemma 2.5; Durrett, §4.3.2, p. 226, item (b).

**Checks.**

- The draws are not independent: for two colours with weights `1` and `2` the first two draws are
  both of the first colour with probability `(1/3)(2/4) = 1/6`, while the first is of that colour
  with probability `1/3` and `(1/3)² = 1/9`.

### 1.3 The Dirichlet–multinomial law of the counts

If `IsPolyaUrn μ X a`, then for every `n` the count vector `c ↦ S_n^c` has law
`dirichletMultinomialMeasure n a` (`IsPolyaUrn.map_counts_eq_dirichletMultinomialMeasure`).

(Proved here.) Both sides are probability measures on the countable type `ι → ℕ` (Tau Ceti
`isProbabilityMeasure_dirichletMultinomialMeasure`), so it suffices to compare the real masses of
singletons. The event `{S_n = k}` is the disjoint union of the prefix events of the words with
counts `k`; it is empty when `∑ c, k c ≠ n`, and the Dirichlet–multinomial mass is `0` there. By
1.1 each such word has probability `∏ c, a_c⁽ᵏᶜ⁾ / A⁽ⁿ⁾`. The number `N(k)` of words of length
`n` with counts `k` is the multinomial coefficient `Nat.multinomial univ k`: in the polynomial
ring `MvPolynomial ι ℕ`, `(∑ c, X c)ⁿ` is `∑_w ∏ c, X c ^ k_c(w)` by `Finset.prod_univ_sum`, and
`∑_k Nat.multinomial univ k ∏ c, X c ^ k c` by `Finset.sum_pow_eq_sum_piAntidiag`; compare the
coefficients of the monomial with exponents `k` (`MvPolynomial.coeff_monomial`). By
`Nat.multinomial_spec` this is `n!/∏ c, k_c!`, and by the Gamma identity the mass is
`(n!/∏ c, k_c!) · Γ(A)/Γ(A + n) · ∏ c, Γ(a_c + k_c)/Γ(a_c)`, the singleton mass of Tau Ceti
`dirichletMultinomialMeasure_real_singleton`.

*Needs:* 1.1; Mathlib `Measure.ext_of_singleton`, `Finset.prod_univ_sum`,
`Finset.sum_pow_eq_sum_piAntidiag`, `MvPolynomial.coeff_monomial`, `Nat.multinomial_spec`,
`Real.Gamma_add_one`; Tau Ceti `dirichletMultinomialMeasure`,
`dirichletMultinomialMeasure_real_singleton`, `isProbabilityMeasure_dirichletMultinomialMeasure`.
No separate source: derived from 1.1.

**Checks.**

- `n = 0`: the count vector is `0` and the law is the Dirac mass at `0`.
- One colour: the count is `n` and the law is the Dirac mass at `fun _ => n` (Tau Ceti
  `dirichletMultinomialMeasure_eq_dirac_of_subsingleton`).
- For three colours, four positive weight vectors and `n ≤ 5`, the sum of the word probabilities
  with counts `k` equals `(n!/∏ k_c!) ∏ a_c⁽ᵏᶜ⁾ / A⁽ⁿ⁾` exactly, and the total is `1`.

### 1.4 The beta-binomial law of a block count

If `IsPolyaUrn μ X a`, `s` is a set of colours with `s` and its complement `sᶜ` nonempty, and `n`
is a natural number, then the number of draws among the first `n` with colour in `s` has law
`betaBinomialMeasure n (∑ c ∈ s, a c) (∑ c ∈ sᶜ, a c)`
(`IsPolyaUrn.map_card_eq_betaBinomialMeasure`). For two colours and `s = {true}` this is the
beta-binomial law `BetaBin(n, a true, a false)` of the white count.

(Proved here.) The block count is `∑ c ∈ s, S_n^c`, the image of the count vector under
`k ↦ ∑ c ∈ s, k c`. By 1.3 and `Measure.map_map` its law is the image of
`dirichletMultinomialMeasure n a` under that map, which is the beta-binomial law by Tau Ceti
`map_sum_dirichletMultinomialMeasure`.

*Needs:* 1.3; Mathlib `Measure.map_map`; Tau Ceti `map_sum_dirichletMultinomialMeasure`. No
separate source: derived from 1.3.

**Checks.**

- The hypotheses on `s` are needed: for `s = ∅` the block count is `0`, whose law is the Dirac mass
  at `0`, while `betaBinomialMeasure n 0 A` is the zero measure (its definition requires positive
  shapes); `s = univ` fails in the same way.
- Two colours with `a true = a false = 1`: the white count is uniform on `{0, …, n}`.
- For three colours, four weight vectors, four blocks and `n ≤ 5`, the block-count masses equal
  `C(n, j) (∑ c ∈ s, a c)⁽ʲ⁾ (∑ c ∈ sᶜ, a c)⁽ⁿ⁻ʲ⁾ / A⁽ⁿ⁾` exactly.

### 1.5 Merging colours

Let `IsPolyaUrn μ X a` and let `f : ι → κ` be a surjection onto a finite type `κ` with measurable
singletons. Then `IsPolyaUrn μ (fun i ω => f (X i ω)) b` with `b j = ∑ c with f c = j, a c`
(`IsPolyaUrn.comp_surjective`).

(Proved here.) Each `b j` is positive because the fibre of `j` is nonempty, and each `f ∘ X i` is
measurable because every map out of a finite type with measurable singletons is
(`measurable_of_finite`). The total weight of `b` is `A`. The prefix event of a word `v` of length
`n` over `κ` is the disjoint union of the prefix events `E_w` over the words `w` with `f ∘ w = v`.
So it suffices that `Q(v) = ∑_{f ∘ w = v} polyaWordProb a w` equals `polyaWordProb b v`; we
induct on `n`. At `n = 0` both are `1`. A word of length `n + 1` is `Fin.snoc w c`, and by the
definition of `polyaWordProb` (its last factor, `Fin.prod_univ_castSucc`),
`polyaWordProb a (Fin.snoc w c) = polyaWordProb a w · (a c + k_c(w))/(A + n)`. Summing over the
colours `c` with `f c = j` gives `∑ (a c + k_c(w)) = b j + k_j(f ∘ w)`, so
`Q(Fin.snoc v j) = Q(v) · (b j + k_j(v))/(A + n)`, which is `polyaWordProb b (Fin.snoc v j)` by the
induction hypothesis.

*Needs:* Mathlib `measurable_of_finite`, `Fin.prod_univ_castSucc`. No separate source: derived
from the definition of `polyaWordProb`.

**Checks.**

- Surjectivity is needed: a colour of `κ` outside the image of `f` has merged weight `0`, which
  `IsPolyaUrn` excludes.
- Merging all colours (`κ = Unit`) gives the one-colour urn with weight `A`.
- For three colours, four weight vectors, four maps `f` (onto two colours and onto one) and all
  words `v` of length at most `5`, `Q(v) = polyaWordProb b v` exactly.

### Examples

- Every grouping of the colours into two nonempty classes, `f : ι → Bool` surjective, gives a
  two-colour urn with weights `∑ c with f c = true, a c` and `∑ c with f c = false, a c`; Layer 4
  then applies to it.
- Durrett's case of one ball of each of two colours is `a true = a false = 1`: each word with `m`
  whites among `n` has probability `m!(n − m)!/(n + 1)!`.

### Dependencies

Mathlib: `Finset.prod_div_distrib`, `Finset.prod_fiberwise`, `Finset.orderIsoOfFin`,
`ascPochhammer_succ_eval`, `Real.Gamma_add_one`, `Measure.ext_of_singleton`, `Measure.map_map`,
`Finset.prod_univ_sum`, `Finset.sum_pow_eq_sum_piAntidiag`, `MvPolynomial.coeff_monomial`,
`Nat.multinomial_spec`, `measurable_of_finite`, `Fin.prod_univ_castSucc`. Tau Ceti: `Exchangeable`,
`dirichletMultinomialMeasure`, `dirichletMultinomialMeasure_real_singleton`,
`isProbabilityMeasure_dirichletMultinomialMeasure`, `map_sum_dirichletMultinomialMeasure`,
`betaBinomialMeasure`.

## Layer 2: the predictive rule and the Dirichlet mixture

### 2.1 The predictive rule

If `IsPolyaUrn μ X a`, then for every colour `c` and every `n`, the conditional expectation of the
indicator of `{X n = c}` given `drawFiltration X n` is `urnProportion a X c n` almost surely
(`IsPolyaUrn.condExp_indicator_eq`): given the first `n` draws, the next draw has colour `c` with
probability `(a c + S_n^c)/(A + n)`.

(Proved here.) The function `urnProportion a X c n` is a function of `X 0, …, X (n−1)`, so it is
measurable for `drawFiltration X n`, and it is integrable because it lies in `[0, 1]`. The sets of
`drawFiltration X n` are the preimages of subsets of the finite set `Fin n → ι` under the prefix
map: these preimages form a σ-algebra that contains each `σ(X i)`, `i < n`, and is contained in
their supremum. So each such set is a finite disjoint union of prefix events `E_w`. On `E_w` the
proportion is the constant `(a c + k_c(w))/(A + n)`, and
`∫_{E_w} 1{X n = c} = P(E_{Fin.snoc w c}) = P(E_w) · (a c + k_c(w))/(A + n)` by the last factor of
`polyaWordProb`. Mathlib `ae_eq_condExp_of_forall_setIntegral_eq` concludes.

*Needs:* Mathlib `ae_eq_condExp_of_forall_setIntegral_eq`, `Fin.prod_univ_castSucc`.

Source: Pemantle, §2.1, the construction before Theorem 2.1, pp. 4–5 (two colours).

**Checks.**

- With two or more colours the filtration must exclude the current draw. For the filtration
  `σ(X 0, …, X n)` the conditional expectation of the indicator of `{X n = c}` is the indicator
  itself, which takes the values `0` and `1`, while `urnProportion a X c n` then lies strictly
  between them. With one colour both sides are `1`.
- `P(E_{Fin.snoc w c}) = P(E_w) · (a c + k_c(w))/(A + n)` holds exactly for three colours, four
  weight vectors and all words of length at most `5`.

### 2.2 Recognition from the predictive probabilities

Let `μ` be a probability measure, `0 < a c` for every `c`, and `𝓖` a filtration of `Ω` such that
every `X i` is measurable for `𝓖 (i + 1)`. If for every `n` and `c` the conditional expectation of
the indicator of `{X n = c}` given `𝓖 n` is `urnProportion a X c n` almost surely, then
`IsPolyaUrn μ X a` (`isPolyaUrn_of_condExp_indicator`). With 2.1, for `𝓖 = drawFiltration X` this
characterizes the Pólya urn among measurable processes under a probability measure.

(Proved here.) Each `X i` is measurable, since `𝓖 (i + 1)` is below the σ-algebra of `Ω`. We show
`μ.real E_w = polyaWordProb a w` by induction on the length `n` of `w`. At `n = 0` both sides are
`1`. For `w` of length `n`, each `X i` with `i < n` is measurable for `𝓖 (i + 1) ≤ 𝓖 n`, so
`E_w ∈ 𝓖 n`, and on `E_w` the proportion is the constant `(a c + k_c(w))/(A + n)`. Mathlib
`setIntegral_condExp` (a finite measure, an integrable indicator) gives that
`μ.real E_{Fin.snoc w c}`, the integral of `1{X n = c}` over `E_w`, equals the integral of
`urnProportion a X c n` over `E_w`, which is `μ.real E_w · (a c + k_c(w))/(A + n)`. This is
`polyaWordProb a (Fin.snoc w c)` by the induction hypothesis and the last factor of
`polyaWordProb`.

*Needs:* Mathlib `setIntegral_condExp`, `Fin.prod_univ_castSucc`. No separate source: derived from
the definitions of `IsPolyaUrn` and `polyaWordProb`.

**Checks.**

- The probability hypothesis is needed: the hypothesis on conditional expectations is unchanged
  when `μ` is multiplied by `2`, but then `μ.real univ = 2`, while `polyaWordProb a w = 1` for the
  empty word.
- Exactly as in 2.1, with two or more colours the hypothesis can hold only with the delay: if
  `X n` were `𝓖 n`-measurable, the conditional expectation would be the indicator itself.

### 2.3 The law of a Pólya urn

Let `0 < a c` for every `c`, and let every `X i` be measurable. Then `IsPolyaUrn μ X a` holds if
and only if the path law of `X`, the image of `μ` under `ω ↦ (X i ω)ᵢ`, is `polyaUrnLaw p₀ a`,
for any point `p₀` of the simplex (`isPolyaUrn_iff_pathLaw_eq`). In particular Pólya urns exist:
the coordinate process on `ℕ → ι` under `polyaUrnLaw p₀ a` is one.

(Proved here.) The key computation is the mass of the cylinder `C_w` of paths beginning with a
word `w` of length `n`. The map `x ↦ categoricalMeasure (p x)` is measurable (Tau Ceti
`measurable_categoricalMeasure` composed with `StdSimplex.measurable_extendWeights` and the
coordinates), so the kernel `x ↦ (categoricalMeasure (p x))^{⊗ℕ}` is measurable by Tau Ceti
`measurable_infinitePi_const`. `Measure.bind_apply` writes `polyaUrnLaw p₀ a (C_w)` as the integral
over `Dir(a)` of the product measure of `C_w`. By `Measure.infinitePi_pi` and
`categoricalMeasure_singleton` that product measure is `∏ c, (p x)_c ^ k_c(w)`, and
`(p x)_c = x c` for Dirichlet-almost every `x` (`ae_extendWeights_dirichletMeasure`). The
integrand lies in `[0, 1]`, so the lower integral is the Bochner integral, and Tau Ceti
`integral_prod_pow_dirichletMeasure` gives `Γ(A)/Γ(A + n) ∏ c, Γ(a_c + k_c)/Γ(a_c) = D(a, k)`,
which is `polyaWordProb a w` by the Gamma identity and 1.1.

For the forward direction, the path law gives `C_w` the probability of `E_w`, which is
`polyaWordProb a w`. So the two measures agree on every cylinder `C_w`, and both have mass `1`
(Tau Ceti `isProbabilityMeasure_dirichletMeasure`). A measurable cylinder of Mathlib's
`measurableCylinders` is determined by finitely many coordinates, all below some `n`, so it is a
finite disjoint union of cylinders `C_w` with `w` of length `n`. The two measures therefore agree
on `measurableCylinders`, a π-system generating the product σ-algebra, and Mathlib
`ext_of_generate_finite` makes them equal. For the converse, `E_w` is the preimage of `C_w` under
the path map, which is measurable because every `X i` is. Its probability is
`polyaUrnLaw p₀ a (C_w) = polyaWordProb a w`, and the positivity and measurability fields are the
hypotheses.

*Needs:* 1.1; Mathlib `Real.Gamma_add_one`, `Measure.bind_apply`, `Measure.infinitePi_pi`,
`measurableCylinders`, `isPiSystem_measurableCylinders`, `generateFrom_measurableCylinders`,
`ext_of_generate_finite`; Tau Ceti `measurable_infinitePi_const`, `pathLaw`, `categoricalMeasure`,
`measurable_categoricalMeasure`, `categoricalMeasure_singleton`,
`StdSimplex.measurable_extendWeights`, `ae_extendWeights_dirichletMeasure`,
`integral_prod_pow_dirichletMeasure`, `isProbabilityMeasure_dirichletMeasure`.

Sources: Pemantle,
§2.2, Lemma 2.5 and the paragraph after it (two colours); §4.2, "Dirichlet distributions", p. 30
(the multi-colour statement).

**Checks.**

- For three colours, four weight vectors and the count vectors `(0, 0, 0)`, `(1, 0, 2)`,
  `(2, 2, 1)` and `(0, 3, 1)`, the Dirichlet moment
  `Γ(A)/Γ(A + n) ∏ c, Γ(a_c + k_c)/Γ(a_c)` reduces exactly to the word probability.
- The hypothesis `0 < a c` is needed for the converse direction: if some `a c ≤ 0`, then
  `dirichletMeasure a = 0` (Tau Ceti `dirichletMeasure_eq_zero_of_invalid`), so
  `polyaUrnLaw p₀ a = 0`. This is the path law of the zero measure, for which `IsPolyaUrn` fails
  at `n = 0`. A colour of weight `0` is excluded even when the weights are nonnegative with
  positive total, so that the word probabilities still define a law (that colour is never drawn,
  and the probabilities of all words of each length sum to `1`): its limit proportion would be
  `0`, which `dirichletMeasure` does not describe.
- One colour: `dirichletMeasure a` is the Dirac mass at the only point of the simplex (Tau Ceti
  `dirichletMeasure_eq_dirac_of_card_eq_one`) and `polyaUrnLaw p₀ a` is the Dirac mass at the
  constant path.

### 2.4 Categorical draws with a Dirichlet parameter

Let `0 < a c` for every `c`, let every `X i` be measurable, and let `Θ : Ω → StdSimplex ℝ≥0 ι`
satisfy `μ.map (weightVector ∘ Θ) = dirichletMeasure a`. If `X` is conditionally i.i.d. with
directing measure `ω ↦ categoricalMeasure (Θ ω)` (Tau Ceti `ConditionallyIIDWith`), then
`IsPolyaUrn μ X a` (`isPolyaUrn_of_conditionallyIIDWith`).

(Proved here.) Since `dirichletMeasure a` is a probability measure, it is not zero, so the map
`weightVector ∘ Θ` is almost everywhere measurable (an image measure is zero otherwise) and `μ` is
a probability measure. Fix a word `w` of length `n`. Apply the joint-law identity
`ConditionallyIIDWith.jointLaw_eq_disintegration` to the injective index map `Fin.val`. Evaluated
on the product of the whole space with `{w}`, it gives the probability of `E_w` as the integral of
`∏ᵢ categoricalMeasure (Θ ω) {w i} = ∏ c, Θ(ω)_c ^ k_c(w)` (`categoricalMeasure_singleton`). By
the law of `Θ` this is `∫ ∏ c, x_c ^ k_c dDir(a)`, which is `polyaWordProb a w` as in 2.3.

*Needs:* 1.1; Mathlib `Real.Gamma_add_one`; Tau Ceti `ConditionallyIIDWith`,
`ConditionallyIIDWith.jointLaw_eq_disintegration`, `categoricalMeasure_singleton`,
`integral_prod_pow_dirichletMeasure`, `isProbabilityMeasure_dirichletMeasure`. Source: Pemantle,
§4.2, "Dirichlet distributions", p. 30 (the `d`-sided coin with a Dirichlet prior).

**Checks.**

- Measurability of the draws is part of `IsPolyaUrn`, while `ConditionallyIIDWith` only asks for
  almost everywhere measurability. Take the coordinate process on `I × (ℕ → Bool)` under Tau Ceti's
  coin-flip mixture law with a uniform bias `θ`, so that `ι = Bool`, and let `Θ` be the simplex
  point with weights `θ` at `true` and `1 − θ` at `false`, so that `categoricalMeasure Θ` is
  `coinKernel θ`. Change `X 0` on a non-Borel
  subset of the null Borel set `{θ = 1/2}`; such subsets exist because that set is uncountable. The
  changed process still satisfies the hypothesis, by `ConditionallyIIDWith.congr_process`, but
  `X 0` is no longer measurable. So `hX` is not implied by the other hypotheses.

### Examples

- The construction from i.i.d. uniform variables. Let `U₀, U₁, …` be i.i.d. uniform on `[0, 1)`,
  fix an enumeration `c₁, …, c_d` of `ι`, and let `X n` be the first `c_m` such that
  `U_n (A + n) < ∑_{l ≤ m} (a c_l + S_n^{c_l})`. Then `X n` is a measurable function of
  `U₀, …, U_n`, and given `𝓖 n = σ(U₀, …, U_{n−1})` the variable `U_n` is still uniform, so `X n`
  has colour `c` with conditional probability `(a c + S_n^c)/(A + n)`. 2.2 applies with this `𝓖`.
  For two colours Pemantle builds the urn in this way (§2.1, before Theorem 2.1, pp. 4–5).
  A simulation of `200000` runs of three draws with `a = (1, 1/2, 5/3)` reproduces every word
  probability within `0.001`.

### Dependencies

Layer 1. Mathlib: `ae_eq_condExp_of_forall_setIntegral_eq`, `setIntegral_condExp`,
`Fin.prod_univ_castSucc`, `Real.Gamma_add_one`, `Measure.bind_apply`, `Measure.infinitePi_pi`,
`measurableCylinders`, `isPiSystem_measurableCylinders`, `generateFrom_measurableCylinders`,
`ext_of_generate_finite`. Tau Ceti: `measurable_infinitePi_const`, `pathLaw`, `categoricalMeasure`,
`measurable_categoricalMeasure`, `categoricalMeasure_singleton`,
`StdSimplex.measurable_extendWeights`, `ae_extendWeights_dirichletMeasure`,
`integral_prod_pow_dirichletMeasure`, `isProbabilityMeasure_dirichletMeasure`,
`ConditionallyIIDWith`, `ConditionallyIIDWith.jointLaw_eq_disintegration`.

## Layer 3: the proportions and their limit

### 3.1 The martingale

If `IsPolyaUrn μ X a`, then for every colour `c`, `urnProportion a X c` is a martingale for
`drawFiltration X` (`IsPolyaUrn.martingale_urnProportion`).

(Proved here.) Write `Mₙ = urnProportion a X c n`, `𝓕ₙ = drawFiltration X n` and
`Yₙ = 1{X n = c}`. Then `(A + n + 1) Mₙ₊₁ = (A + n) Mₙ + Yₙ`, since `S_{n+1}^c = S_n^c + Yₙ`. Each
`Mₙ` is `𝓕ₙ`-measurable and integrable (it lies in `[0, 1]`), so
`E[Mₙ₊₁ | 𝓕ₙ] = ((A + n) Mₙ + E[Yₙ | 𝓕ₙ])/(A + n + 1)` almost surely (`condExp_add`,
`condExp_smul`, `condExp_of_stronglyMeasurable`), and by 2.1 this is
`((A + n) Mₙ + Mₙ)/(A + n + 1) = Mₙ`. Mathlib `martingale_nat` concludes.

*Needs:* 2.1; Mathlib `martingale_nat`, `condExp_add`, `condExp_smul`,
`condExp_of_stronglyMeasurable`. Source: Durrett, §4.3.2 (the one-step computation for two colours
and integer contents).

**Checks.**

- The identity `E[Mₙ₊₁; E_w] = Mₙ(w) P(E_w)` holds exactly for three colours, four weight vectors,
  each colour and all words of length at most `5`.

### 3.2 Almost sure convergence and the Dirichlet limit

If `IsPolyaUrn μ X a`, there is a measurable `Θ : Ω → StdSimplex ℝ≥0 ι` such that, almost surely,
for every colour `c`, `urnProportion a X c n → Θ_c` and `S_n^c/n → Θ_c`, and `weightVector ∘ Θ` has
law `dirichletMeasure a` (`IsPolyaUrn.exists_tendsto_dirichletMeasure`).

(Proved here.) Fix a point `p₀` of the simplex. On path space let
`S_n^c(x) = #{i < n | x i = c}` and
`L(x) = p₀.extendWeights (fun c => (limsup_n S_n^c(x)/n).toNNReal)`. It is measurable by
`Measurable.limsup` and `StdSimplex.measurable_extendWeights`, and the set `G` of paths on which
every `S_n^c(x)/n` converges to `L(x)_c` is measurable by `measurableSet_exists_tendsto` and the
measurability of `L`. Put `Θ = L ∘ (path map)`. Fix a point `p` of the simplex. Under the product
measure of `categoricalMeasure p`, the coordinates are independent (Mathlib
`iIndepFun_infinitePi`), so for each colour the indicators `1{x i = c}` are i.i.d. with mean
`p_c`, and by `strong_law_ae` almost every path has `S_n^c/n → p_c` for every `c`. On such a path
the vector of limsups is the weight vector of `p`, so `L(x) = p` (`extendWeights_weights`) and the
path lies in `G`. Dirichlet-almost every `x` gives the point `p x` with weights `x`, so integrating
over `x` (`Measure.bind_apply`) shows that `polyaUrnLaw p₀ a` gives `G` full mass. It also gives the
image of `polyaUrnLaw p₀ a` under `weightVector ∘ L` as the bind of `Dir(a)` with
`x ↦ δ_{weightVector (p x)}`, which equals `x ↦ δ_x` Dirichlet-almost everywhere
(`Measure.bind_congr_right`); this bind is `Dir(a)` (`Measure.bind_dirac`). Transport both facts
to `Ω` by 2.3. Finally, for every `n` (with `S_n^c/n = 0` at `n = 0`),
`|urnProportion a X c n − S_n^c/n| ≤ A/(A + n)`, which tends to `0`, so the proportions have the
same limits. The bound holds because
`urnProportion a X c n − S_n^c/n = (a_c n − S_n^c A)/(n(A + n))` for `n ≥ 1`, with
`0 ≤ a_c n ≤ A n` and `0 ≤ S_n^c A ≤ A n`; at `n = 0` the left side is `a_c/A ≤ 1`. (Mathlib's
martingale convergence theorem gives convergence of each proportion by 3.1, but not the joint
law of the limit.)

*Needs:* 2.3; Mathlib `Measurable.limsup`, `measurableSet_exists_tendsto`, `iIndepFun_infinitePi`,
`strong_law_ae`, `Measure.bind_apply`, `Measure.bind_congr_right`, `Measure.bind_dirac`; Tau Ceti
`StdSimplex.measurable_extendWeights`, `StdSimplex.extendWeights_weights`,
`ae_extendWeights_dirichletMeasure`.

Sources: Pemantle, §2.1, Theorem 2.1 (two colours) and §4.2,
"Dirichlet distributions", p. 30 (statement of Blackwell and MacQueen's Theorem 1 for `d`
colours); Durrett, §4.3.2.

**Checks.**

- The bound `|urnProportion a X c n − S_n^c/n| ≤ A/(A + n)` holds exactly for three colours, four
  weight vectors, each colour and all words of length at most `5`, including `n = 0`.
- Two colours with `a true = a false = 1`: the proportion of white has the uniform limit on
  `[0, 1]`, consistent with the uniform count law of 1.4.
- Merging colours along a surjection `f` (1.5) sums the coordinates of the limit in each fibre,
  and the law of the merged vector is `dirichletMeasure` of the merged weights, as Tau Ceti's
  aggregation law `map_euclideanFiberSum_dirichletMeasure` states.

### 3.3 Conditional independence given the limit

Let `IsPolyaUrn μ X a`, let `Θ : Ω → StdSimplex ℝ≥0 ι` be measurable, and let
`urnProportion a X c n → Θ_c` almost surely for every colour `c`. Then `X` is conditionally i.i.d.
with directing measure `ω ↦ categoricalMeasure (Θ ω)` (`IsPolyaUrn.conditionallyIIDWith_limit`):
given `Θ`, the draws are i.i.d. with law `Θ`.

(Proved here.) By 1.2 and de Finetti's theorem in Tau Ceti (`conditionallyIID_of_exchangeable`,
for the nonempty standard Borel space `ι`), `X` is conditionally i.i.d. with some directing
measure `ν`. The strong law for conditionally i.i.d. sequences
(`ConditionallyIIDWith.tendsto_average_ae`, applied to the indicator of each colour `c`) gives
`S_n^c/n → ν(ω){c}` almost surely. By the bound of 3.2, `S_n^c/n` and `urnProportion a X c n` have
the same limits, so `ν(ω){c} = Θ(ω)_c` for every `c`, almost surely. Every subset of `ι` is a
finite union of singletons, so `ν(ω)` and `categoricalMeasure (Θ ω)` agree on every set, almost
surely (`categoricalMeasure_singleton`; Tau Ceti `ProbabilityMeasure.ae_eq_of_forall_apply_ae_eq`,
`ι` being countably generated). The map `ω ↦ categoricalMeasure (Θ ω)` is measurable
(`measurable_categoricalMeasure`), and `ConditionallyIIDWith.congr_directing` transfers the
directing measure.

*Needs:* 1.2, 3.2; Tau Ceti `conditionallyIID_of_exchangeable`,
`ConditionallyIIDWith.tendsto_average_ae`, `ConditionallyIIDWith.congr_directing`,
`categoricalMeasure_singleton`, `measurable_categoricalMeasure`,
`ProbabilityMeasure.ae_eq_of_forall_apply_ae_eq`. Source: Pemantle, §2.2, the paragraph after
Lemma 2.5 (two colours).

**Checks.**

- The measurability of `Θ` is needed, because the directing measure of `ConditionallyIIDWith`
  must be measurable. Take the coordinate process under `polyaUrnLaw p₀ a` for `ι = Bool` and
  `a true = a false = 1`, and `Θ = L` of 3.2. Let `Θ'` equal the vertex `single true` on a
  non-Borel subset of the uncountable null Borel set `{L_true = 1/2}` and `L` elsewhere. Then `Θ'`
  is an almost sure limit, but `ω ↦ categoricalMeasure (Θ' ω)` is not measurable, since its mass
  at `true` recovers `Θ'_true`.

### 3.4 The proportion as a conditional expectation

Let `IsPolyaUrn μ X a`, let `c` be a colour and let `urnProportion a X c n → θ` almost surely,
with `θ : Ω → ℝ`. Then for every `n`, `urnProportion a X c n = E[θ | drawFiltration X n]` almost
surely (`IsPolyaUrn.urnProportion_ae_eq_condExp`). In Bayesian terms, `(a c + k_c)/(A + n)` is
the posterior mean of the probability of colour `c` after the counts `k` in `n` draws.

(Proved here.) The martingale `M` of 3.1 takes values in `[0, 1]`, so it is uniformly integrable:
apply Mathlib `uniformIntegrable_of` with the threshold `2`, above which every truncation
vanishes. `Martingale.ae_eq_condExp_limitProcess` gives `Mₙ = E[M_∞ | 𝓕ₙ]` almost surely, where
`M_∞` is Mathlib's `limitProcess`. `Submartingale.ae_tendsto_limitProcess` gives `Mₙ → M_∞`
almost surely, and limits in `ℝ` are unique, so `M_∞ = θ` almost surely. `condExp_congr_ae`
replaces `M_∞` by `θ`. No measurability of `θ` is assumed: `θ` is an almost everywhere limit of
measurable maps, so it is almost everywhere measurable (`aemeasurable_of_tendsto_metrizable_ae`).

*Needs:* 3.1; Mathlib `uniformIntegrable_of`, `Martingale.ae_eq_condExp_limitProcess`,
`Martingale.submartingale`, `Submartingale.ae_tendsto_limitProcess`, `tendsto_nhds_unique`,
`condExp_congr_ae`, `aemeasurable_of_tendsto_metrizable_ae`. No separate source: derived from 3.1.

**Checks.**

- `n = 0`: `drawFiltration X 0` is trivial and the statement reads `a_c/A = E[θ]`. With two or
  more colours this is the mean of the marginal `Beta(a_c, A − a_c)` of `Dir(a)` (Tau Ceti
  `map_eval_dirichletMeasure`, `integral_id_betaMeasure`); with one colour `θ = 1` and `a/a = 1`.

### 3.5 The posterior of the limit given the draws

Let `IsPolyaUrn μ X a`, let `Θ : Ω → StdSimplex ℝ≥0 ι` be measurable with
`urnProportion a X c n → Θ_c` almost surely for every `c`, and let `w : Fin n → ι`. Then under the
conditional measure `μ[|E_w]`, `weightVector ∘ Θ` has law `Dir(a + k(w))`, the Dirichlet law with
parameters `a c + k_c(w)` (`IsPolyaUrn.cond_map_weightVector_eq_dirichletMeasure`).

(Proved here.) By 3.2 there is a `Θ'` with Dirichlet law and the same limits, so `Θ = Θ'` almost
surely (limits are unique and a simplex point is determined by its weights,
`StdSimplex.toFun_comp_weights_injective`) and `μ.map (weightVector ∘ Θ) = Dir(a)`
(`Measure.map_congr`). By 3.3 and `ConditionallyIIDWith.jointLaw_eq_disintegration` with the index
map `Fin.val`, evaluated on the product of `{q | (q{c})_c ∈ B}` with `{w}`, for every measurable
`B ⊆ EuclideanSpace ℝ ι`
`μ({weightVector Θ ∈ B} ∩ E_w) = ∫_{weightVector Θ ∈ B} ∏ c, Θ_c ^ k_c dμ`, which by the law of
`Θ` is `∫_B ∏ c, x_c ^ k_c dDir(a)`.
The roadmap ConjugatePriorsAndPosteriorUpdates gives in its 1.2
(`posterior_multinomial_dirichletMeasure`) the posterior `(κ†π) k = Dir(a + k)` for the prior
`π = Dir(a)` and the multinomial kernel `κ x = multinomialMeasure n (q x)`, where `q x` reads `x`
with the fallback `single c₀`, `c₀ = Classical.arbitrary ι`, as that roadmap states; `κ` is a
Markov kernel by Tau Ceti `measurable_multinomialMeasure` and
`isProbabilityMeasure_multinomialMeasure`. Evaluate
Mathlib's `compProd_posterior_eq_map_swap` on `{k} ×ˢ B`:
`(κ ∘ₘ π){k} · Dir(a + k)(B) = ∫_B κ x {k} dπ`. Here `κ ∘ₘ π = dirichletMultinomialMeasure n a`
(`dirichletMultinomialMeasure_eq_bind`), whose mass at `k` is `(n!/∏ k_c!) D(a, k)`
(`dirichletMultinomialMeasure_real_singleton` and the Gamma identity), and
`κ x {k} = (n!/∏ k_c!) ∏ c, x_c ^ k_c` for Dirichlet-almost every `x`
(`multinomialMeasure_real_singleton`, `ae_extendWeights_dirichletMeasure` for `q`). Dividing by the
positive factor `n!/∏ k_c!` gives `∫_B ∏ c, x_c ^ k_c dDir(a) = D(a, k) · Dir(a + k)(B)`. Finally
`μ(E_w) = polyaWordProb a w = D(a, k) > 0` by 1.1, and `ProbabilityTheory.cond_apply` gives
`μ[|E_w](weightVector Θ ∈ B) = Dir(a + k)(B)` for every measurable `B`.

*Needs:* 1.1, 3.2, 3.3; ConjugatePriorsAndPosteriorUpdates 1.2; Mathlib
`compProd_posterior_eq_map_swap`, `ProbabilityTheory.cond_apply`, `Measure.map_congr`; Tau Ceti
`StdSimplex.toFun_comp_weights_injective`,
`ConditionallyIIDWith.jointLaw_eq_disintegration`, `dirichletMultinomialMeasure_eq_bind`,
`dirichletMultinomialMeasure_real_singleton`, `multinomialMeasure_real_singleton`,
`measurable_multinomialMeasure`, `isProbabilityMeasure_multinomialMeasure`,
`ae_extendWeights_dirichletMeasure`. Source: Pemantle, §4.2, p. 30 (two colours, the posterior
`β(R(n), B(n))`; `d` colours, the Dirichlet posterior).

**Checks.**

- `n = 0`: `E_w` is the whole space and the statement is the law `Dir(a)` of 3.2.
- The mixed moments of the conditional law are those of `Dir(a + k)`: for three colours, four
  weight vectors, all words `w` and `v` of length at most `3`,
  `P(E_{w v}) = P(E_w) · polyaWordProb (a + k(w)) v` exactly, where `w v` is the concatenation.

### Examples

- The urn is exchangeable but its exchangeable σ-algebra is not trivial. For two colours with
  `a true = a false = 1` the event `{limsup S_n^true/n ≤ 1/2}` is unchanged by finite
  permutations of the draws and has probability `1/2`. The Hewitt–Savage zero–one law of Tau Ceti
  (`hewittSavage_trivial_of_iIndep`) therefore needs independence.

### Dependencies

Layers 1 and 2; ConjugatePriorsAndPosteriorUpdates 1.2. Mathlib: `martingale_nat`, `condExp_add`,
`condExp_smul`, `condExp_of_stronglyMeasurable`, `Measurable.limsup`,
`measurableSet_exists_tendsto`, `iIndepFun_infinitePi`, `strong_law_ae`, `Measure.bind_apply`,
`Measure.bind_congr_right`, `Measure.bind_dirac`, `uniformIntegrable_of`,
`Martingale.ae_eq_condExp_limitProcess`, `Martingale.submartingale`,
`Submartingale.ae_tendsto_limitProcess`, `tendsto_nhds_unique`, `condExp_congr_ae`,
`aemeasurable_of_tendsto_metrizable_ae`, `compProd_posterior_eq_map_swap`,
`ProbabilityTheory.cond_apply`, `Measure.map_congr`.
Tau Ceti: `conditionallyIID_of_exchangeable`, `ConditionallyIIDWith.tendsto_average_ae`,
`ConditionallyIIDWith.congr_directing`, `ConditionallyIIDWith.jointLaw_eq_disintegration`,
`ProbabilityMeasure.ae_eq_of_forall_apply_ae_eq`, `StdSimplex.measurable_extendWeights`,
`StdSimplex.extendWeights_weights`, `StdSimplex.toFun_comp_weights_injective`,
`ae_extendWeights_dirichletMeasure`,
`categoricalMeasure_singleton`, `measurable_categoricalMeasure`,
`dirichletMultinomialMeasure_eq_bind`, `dirichletMultinomialMeasure_real_singleton`,
`multinomialMeasure_real_singleton`, `measurable_multinomialMeasure`,
`isProbabilityMeasure_multinomialMeasure`.

## Layer 4: two colours, coin flips and Beta laws

### 4.1 The rule of succession

Let `ι = Bool`, `0 < a true`, `0 < a false`, let every `X i` be measurable, and let `Θ : Ω → I`
have law `Beta(a true, a false)`, that is, `μ.map (fun ω => (Θ ω : ℝ)) = betaMeasure (a true)
(a false)`. If `X` is conditionally i.i.d. with directing measure `ω ↦ coinKernel (Θ ω)`, then
`IsPolyaUrn μ X a` (`isPolyaUrn_of_conditionallyIIDWith_coinKernel`). By 2.1: given `k` white draws
among the first `n`, the next draw is white with conditional probability
`(a true + k)/(a true + a false + n)`, which is Laplace's `(k + 1)/(n + 2)` for the uniform prior.

(Proved here.) As in 2.4, `μ` is a probability measure. Fix a word `w` of length `n` with `k`
letters `true`. The joint-law identity of `ConditionallyIIDWith` for the index map `Fin.val`,
evaluated on the product of the whole space with `{w}`, gives the probability of `E_w` as the
integral of `∏ᵢ coinKernel (Θ ω) {w i} = Θ(ω)ᵏ (1 − Θ(ω))ⁿ⁻ᵏ`, using `coinKernel_apply_true` and
the complement for `false`. By the law of `Θ` this is `∫ tᵏ(1 − t)ⁿ⁻ᵏ dBeta(a true, a false)`,
which `integral_rpow_mul_one_sub_rpow_betaMeasure` evaluates as
`beta(a true + k, a false + n − k)/beta(a true, a false)`. By the Gamma identity this is
`(a true)⁽ᵏ⁾ (a false)⁽ⁿ⁻ᵏ⁾ / (a true + a false)⁽ⁿ⁾`, which is `polyaWordProb a w` by 1.1.

*Needs:* 1.1, 2.1; Mathlib `isProbabilityMeasureBeta`, `Real.Gamma_add_one`; Tau Ceti
`ConditionallyIIDWith`, `ConditionallyIIDWith.jointLaw_eq_disintegration`, `coinKernel_apply_true`,
`integral_rpow_mul_one_sub_rpow_betaMeasure`. Source: Wagenmakers–Zabell–Gronau, eq. (1), for
`a true = a false = 1` and `k = n`.

**Checks.**

- `a true = a false = 1`, `n` white draws: the next is white with probability `(n + 1)/(n + 2)`,
  and the next `m` are all white with probability `(n + 1)/(n + m + 1)`.
- For `(a true, a false) ∈ {(1, 1), (2, 3), (1/2, 3/2)}` and `k ≤ n ≤ 3`, the Beta integral equals
  the word probability exactly.

### 4.2 The Beta limit and the coin flips given it

If `ι = Bool` and `IsPolyaUrn μ X a`, there is a measurable `Θ : Ω → I` such that, almost surely,
`urnProportion a X true n → Θ` and `S_n^true/n → Θ`; `Θ` has law `Beta(a true, a false)`; and `X`
is conditionally i.i.d. with directing measure `ω ↦ coinKernel (Θ ω)`
(`IsPolyaUrn.exists_tendsto_betaMeasure`). With 1.5 this applies to every grouping of the colours
of a finite-colour urn into two nonempty classes.

(Proved here.) Let `Θ'` be given by 3.2 and put `Θ ω = (Θ' ω)_true`, which lies in `[0, 1]`
(`StdSimplex.weights_apply_le_one`). The convergences are those of 3.2 at the colour `true`. The
law of `Θ` is the image of `Dir(a)` under the coordinate `true`, which is
`Beta(a true, ∑ c with c ≠ true, a c) = Beta(a true, a false)` (Tau Ceti
`map_eval_dirichletMeasure`). By 3.3 the draws are conditionally i.i.d. with directing measure
`categoricalMeasure (Θ' ω)`. That measure and `coinKernel (Θ ω)` are probability measures on `Bool`
with the same mass at `true` (`categoricalMeasure_singleton`, `coinKernel_apply_true`), hence
equal, and `coinKernel ∘ Θ` is measurable (`measurable_coinKernel`);
`ConditionallyIIDWith.congr_directing` transfers the directing measure.

*Needs:* 3.2, 3.3; Mathlib `StdSimplex.weights_apply_le_one`; Tau Ceti
`map_eval_dirichletMeasure`, `categoricalMeasure_singleton`, `coinKernel_apply_true`,
`measurable_coinKernel`, `ConditionallyIIDWith.congr_directing`. Sources: Pemantle, §2.1,
Theorem 2.1 and §2.2, the paragraph after Lemma 2.5; Durrett, §4.3.2.

**Checks.**

- `a true = a false = 1`: the limit is uniform on `[0, 1]`, consistent with the uniform count law
  of 1.4.
- The hypothesis `0 < a false` cannot be dropped from the Beta law: Mathlib's `Real.Gamma_zero`
  gives `beta (a true) 0 = 0`, so `betaMeasure (a true) 0 = 0`; and `betaMeasure 0 b = 0` (Tau Ceti
  `betaMeasure_zero_left`). Both are excluded by `IsPolyaUrn`.

### Dependencies

Layers 1–3. Mathlib: `isProbabilityMeasureBeta`, `Real.Gamma_add_one`, `Real.Gamma_zero`,
`StdSimplex.weights_apply_le_one`. Tau Ceti: `ConditionallyIIDWith`,
`ConditionallyIIDWith.jointLaw_eq_disintegration`, `ConditionallyIIDWith.congr_directing`,
`coinKernel`, `coinKernel_apply_true`, `measurable_coinKernel`,
`integral_rpow_mul_one_sub_rpow_betaMeasure`, `betaMeasure_zero_left`, `map_eval_dirichletMeasure`,
`categoricalMeasure_singleton`.

## Scope and ownership

This roadmap owns the Pólya urn with finitely many colours: the six definitions of the Conventions
and the sixteen theorems 1.1–4.2. The two-colour statements of Layer 4 are the corollaries in the
language of Tau Ceti's coin flips and Beta laws; the other two-colour facts (the word law, the
beta-binomial count, the martingale and the conditional expectation) are the case `ι = Bool` of the
general theorems. The Beta mixture of coin flips as the path law of a two-colour urn follows from
4.1 and 2.3: the coordinate process of Tau Ceti's coin-flip mixture law with a
`Beta(a true, a false)` bias is a Pólya urn by 4.1, so both path laws equal `polyaUrnLaw p₀ a`.
Everything is written against the library built by the completed Exchangeability roadmap and Tau
Ceti's Dirichlet library, and restates none of it.

Already in the library and used or cited, not restated:

- De Finetti's theorem for exchangeable sequences in a standard Borel space, the equivalence of
  exchangeability with mixtures of i.i.d. laws, and the uniqueness of directing measures.
- The Hewitt–Savage zero–one law (`hewittSavage_trivial_of_iIndep`).
- The finite de Finetti bounds of Diaconis and Freedman
  (`ExchangeableAt.etvDist_prefixLaw_sampleWithReplacement_le` and its relatives). Their exact
  collision form and its attainment by distinct values are stated by the FiniteSamplingDiscrepancy
  roadmap.
- The Dirichlet law with its mixed moments, marginals, aggregation law and simplex bridge; the
  categorical, multinomial and Dirichlet–multinomial laws with their aggregation laws; the coin-flip
  mixture `coinKernel`; the Beta and beta-binomial laws with their moments.

The conjugate update of a Dirichlet prior by multinomial counts is a target of the roadmap
ConjugatePriorsAndPosteriorUpdates (its 1.2); 3.5 uses it and states the urn form, the posterior
given the observed draw history, which that roadmap does not treat.

Not treated: generalised Pólya urns with a replacement matrix (including Friedman's urn), urns with
infinitely many colours (the Blackwell–MacQueen and Hoppe urns, Dirichlet processes), rates of
convergence and central limit theorems for the proportions, and characterizations of the urn among
exchangeable sequences by the form of the predictive rule alone (Johnson's sufficientness
postulate).

**Prior formalizations.** Outside Lean libraries prove parts of this material; none is a
dependency of Tau Ceti, so the statements are made here as targets, in our own shape:

- google-deepmind/formal-papers (commit `91adefe6`), PaperLib: the two-colour urn in
  `PaperLib/Probability/Exchangeability/BinaryPolya.lean` (`polyaUrnMeasure`,
  `polyaUrnMeasure_real_cylinder_eq_prod_div`, `map_trueCount_polyaUrnMeasure`,
  `polyaUrnMeasure_predictive_true`, `laplace_rule_of_succession`,
  `exists_hasLaw_betaMeasure_tendsto_polyaUrnMeasure`); the equivalence between a predictive
  conditional expectation given the past draws and prefix ratios in
  `PaperLib/Probability/Combinatorics/PolyaUrn/Zabell.lean`
  (`condExp_ae_eq_iff_forall_prefixLaw_snoc`); measure-valued Pólya sequences (`IsMVPS`, in
  `PaperLib/Probability/Combinatorics/PolyaUrn/Basic.lean`), the uniqueness of their path law
  (`pathLaw_eq_of_isMVPS`) and the Blackwell–MacQueen characterization of their directing
  measures as Dirichlet processes (`isDirichletProcess_of_conditionallyIIDWith_diracMVPS`,
  `exists_conditionallyIIDWith_isDirichletProcess_of_diracMVPS`) in
  `PaperLib/Probability/Combinatorics/PolyaUrn/DirichletMixture.lean`; on a finite colour type
  the last gives the Dirichlet law of the vector of masses of the directing measure. Also the
  balanced urn with a replacement matrix in
  `PaperLib/Probability/MarkovChain/PolyaUrn/Basic.lean`, whose process predicate
  `IsBalancedPolyaUrnProcess` assumes a one-step predictive rule for a filtration with one step
  of delay, as in 2.2; its strong law needs a spectral gap, which the identity matrix of the urn
  here does not have.
- linglib-community/linglib (commit `b872a082`): the finite-colour urn in
  `Linglib/Core/Probability/Combinatorics/PolyaUrn.lean` (`ProbabilityTheory.polyaUrnProb`,
  `ProbabilityTheory.polyaUrn`) and `PolyaUrnProcess.lean`
  (`ProbabilityTheory.polyaUrnProcess_eq_iid_comp`, the Dirichlet mixture of i.i.d. sequences;
  `ProbabilityTheory.exchangeable_polyaUrnProcess`;
  `ProbabilityTheory.map_directingMeasure_polyaUrnProcess`, the Dirichlet law of the directing
  measure), with `ProbabilityTheory.polyaUrn_eq_bind_dirichlet` in
  `Linglib/Core/Probability/Distributions/Dirichlet.lean`.
- google-deepmind/formal-papers-2025 (commit `e6720d19`): for integer urns with colour-dependent
  replacement, the almost sure convergence of the proportion of one colour, without the law of
  the limit (`Papers.arxiv_2506_14859.polyaUrnLaw_ae_tendsto_limitProportion`, in
  `arxiv/2506.14859/Papers/arxiv_2506_14859/MainResults.lean`); the two-colour Beta mixture
  over a finite horizon (`Papers.arxiv_2506_08782.polyaUrnMeasure_eq_bind`, in
  `arxiv/2506.08782/Papers/arxiv_2506_08782/PolyaModel.lean`).
- google-deepmind/formal-papers-2023 (commit `b3424c5c`): the Dirichlet law of the directing
  weight vector of the diagonal three-colour urn
  (`Papers.arxiv_2305_10083.IsMVPS.hasLaw_directing_threeColor_polya`, in
  `arxiv/2305.10083/Papers/arxiv_2305_10083/FiniteColorUrns.lean`).
- facebookresearch/atlas-lean (commit `9b10bd32`): the integer two-colour count law
  `polyaUrnReal_eq_betaBinomialPMF` in `MathlibExt/Probability/Distributions/PolyaUrn.lean`.
- danlyng/Econlib (commit `d7bd9477`): the ordered-draw law `FinDist.dirichletPolya` in
  `Econlib/Probability/Distributions/DirichletMultinomial/OrderedDraws.lean`.
- apemm/Kagey-Problems (commit `96194d22`): the count law of a `d`-colour urn with equal weights
  (`Kagey131.PaperF.FL1.urnLaw_eq`, in `kagey-problems/problem131/lean/PaperD/FL1_Urn.lean`).
- jjam-de-boer/mathematical-inference (commit `92e1a48f`): for the integer two-colour urn, the
  factorization of a later event into the history weight and the urn reinforced by the history
  (`Thesis.Probability.Distros.polyaPrefixEvent_mass`, in
  `code/lean/Thesis/Probability/Distros/PolyaUpdates.lean`).

The Dirichlet law of the directing measure of a finite-colour urn is thus proved outside, and with
a strong law for conditionally i.i.d. sequences it gives the limit law of 3.2. None of these
libraries states the joint almost sure convergence of the proportions together with the law of the
limit, the recognition theorem 2.2 for filtrations other than that of the draws (for that
filtration the Zabell bridge and `pathLaw_eq_of_isMVPS` above give it), the merging theorem 1.5
or the posterior 3.5.

## Exact supplier contracts

### From Mathlib

- `ascPochhammer_succ_eval` (`Mathlib/RingTheory/Polynomial/Pochhammer.lean`): in a semiring,
  `(ascPochhammer S (n+1)).eval k = (ascPochhammer S n).eval k * (k + n)`.
- `Finset.prod_div_distrib` (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`): in a
  division commutative monoid, `∏ (f i / g i) = (∏ f i) / (∏ g i)`.
- `Finset.prod_fiberwise`: `∏ j, ∏ i ∈ s with g i = j, f i = ∏ i ∈ s, f i` for a finite target
  with decidable equality. `Finset.orderIsoOfFin`: a finset of card `k` in a linear order is
  order isomorphic to `Fin k`. `Fin.prod_univ_castSucc`: a product over `Fin (n + 1)` splits off
  its last factor.
- `Finset.prod_univ_sum` (`∏ i, ∑ j ∈ t i, f i j = ∑ x ∈ piFinset t, ∏ i, f i (x i)`) and
  `Finset.sum_pow_eq_sum_piAntidiag` (`(∑ i ∈ s, f i)ⁿ = ∑ k ∈ piAntidiag s n,
  multinomial s k * ∏ i ∈ s, f i ^ k i`, `Mathlib/Data/Nat/Choose/Multinomial.lean`);
  `Nat.multinomial_spec` (`(∏ (f i)!) * multinomial s f = (∑ f i)!`); `MvPolynomial.coeff_monomial`.
- `Real.Gamma_add_one`, `Real.Gamma_zero` (`Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean`):
  `s ≠ 0` gives `Γ(s + 1) = s Γ(s)`, and `Γ(0) = 0`.
- `ProbabilityTheory.betaMeasure`, `ProbabilityTheory.beta`, `isProbabilityMeasureBeta`
  (`Mathlib/Probability/Distributions/Beta.lean`): the Beta law on `ℝ`, a probability measure
  for `0 < α`, `0 < β`.
- `MeasureTheory.Measure.ext_of_singleton` (`Mathlib/MeasureTheory/Measure/Dirac/Basic.lean`):
  on a countable type, measures that agree on singletons are equal. `Measure.map_map`,
  `Measure.map_congr` (almost everywhere equal maps have the same image measure).
  `measurable_of_finite`: every map out of a finite type with measurable singletons is measurable.
- `Measure.bind_apply`, `Measure.bind_dirac`, `Measure.bind_congr_right`
  (`Mathlib/MeasureTheory/Measure/GiryMonad.lean`): `(m.bind f) s = ∫⁻ a, f a s ∂m` for measurable
  `s` and almost everywhere measurable `f`; `m.bind dirac = m`; binds of almost everywhere equal
  families agree.
- `Measure.infinitePi_pi` (`Mathlib/Probability/ProductMeasure.lean`): for probability measures,
  the product measure of a finite box is the product of the masses.
- `iIndepFun_infinitePi` (`Mathlib/Probability/Independence/InfinitePi.lean`): measurable
  functions of distinct coordinates are independent under `Measure.infinitePi`.
- `measurableCylinders`, `isPiSystem_measurableCylinders`, `generateFrom_measurableCylinders`
  (`Mathlib/MeasureTheory/Constructions/Cylinders.lean`), and `ext_of_generate_finite`
  (`Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean`): finite measures with equal total
  mass that agree on a generating π-system are equal.
- `ProbabilityTheory.strong_law_ae` (`Mathlib/Probability/StrongLaw.lean`): pairwise
  independent, identically distributed, integrable `X i` have averages converging almost surely
  to the mean.
- `Measurable.limsup` (`Mathlib/MeasureTheory/Constructions/BorelSpace/Order.lean`) and
  `measurableSet_exists_tendsto`
  (`Mathlib/MeasureTheory/Constructions/Polish/StronglyMeasurable.lean`).
- `MeasureTheory.martingale_nat` (`Mathlib/Probability/Martingale/Basic.lean`): for a finite
  measure, a strongly adapted integrable sequence with `f i =ᵐ E[f (i+1) | 𝓕 i]` is a martingale.
  `MeasureTheory.Martingale.submartingale` (same file): a real martingale is a submartingale.
- `tendsto_nhds_unique` (`Mathlib/Topology/Separation/Hausdorff.lean`): limits in a Hausdorff
  space are unique.
- `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`, `setIntegral_condExp`, `condExp_add`,
  `condExp_smul`, `condExp_of_stronglyMeasurable` and `condExp_congr_ae`
  (`Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean`).
- `uniformIntegrable_of` (`Mathlib/MeasureTheory/Function/UniformIntegrable.lean`): for a finite
  measure, `1 ≤ p < ∞`, almost everywhere strongly measurable `f i` with uniformly small
  truncations above a threshold are uniformly integrable.
- `Martingale.ae_eq_condExp_limitProcess`, `Submartingale.ae_tendsto_limitProcess`
  (`Mathlib/Probability/Martingale/Convergence.lean`): for a finite measure, an `L¹`-bounded
  submartingale converges almost surely to `limitProcess`, and a uniformly integrable martingale
  is the conditional expectation of it.
- `aemeasurable_of_tendsto_metrizable_ae`
  (`Mathlib/MeasureTheory/Constructions/BorelSpace/Metrizable.lean`).
- `compProd_posterior_eq_map_swap` (`Mathlib/Probability/Kernel/Posterior.lean`): for a finite
  measure `μ` on a nonempty standard Borel space and a finite kernel `κ`,
  `(κ ∘ₘ μ) ⊗ₘ κ†μ = (μ ⊗ₘ κ).map Prod.swap`. `ProbabilityTheory.cond_apply`
  (`Mathlib/Probability/ConditionalProbability.lean`): for measurable `s`,
  `μ[t|s] = (μ s)⁻¹ * μ (s ∩ t)`.
- `StdSimplex.weights_apply_le_one`: simplex weights are at most `1`.

### From Tau Ceti

- `TauCeti.Probability.Exchangeable` (`TauCeti/Probability/Exchangeability/Basic.lean`) and
  `pathLaw` (`TauCeti/Probability/Process/PathLaw/Basic.lean`, `μ.map (fun ω i => X i ω)`).
- `ConditionallyIIDWith`, `ConditionallyIIDWith.jointLaw_eq_disintegration`
  (`TauCeti/Probability/Exchangeability/ConditionallyIID/Basic.lean`): a.e. measurable `X i`, a
  measurable directing measure `ν`, and for every injective `k : Fin m → ι` the joint law of
  `(ν, (X (k i))ᵢ)` is `∫ δ_{ν ω} ⊗ (ν ω)^{⊗m} dμ`.
- `coinKernel`, `coinKernel_apply_true`, `measurable_coinKernel`
  (`TauCeti/Probability/Exchangeability/ConditionallyIID/CoinFlips.lean`): `coinKernel p` is the
  law on `Bool` with mass `p` at `true`.
- `conditionallyIID_of_exchangeable` (`TauCeti/Probability/DeFinetti/Theorem.lean`): values in a
  nonempty standard Borel space, a finite measure, a.e. measurable coordinates.
- `ConditionallyIIDWith.tendsto_average_ae`
  (`TauCeti/Probability/Exchangeability/ConditionallyIID/StrongLaw.lean`): a finite measure and
  a bounded measurable `f`.
- `ConditionallyIIDWith.congr_directing`, `ConditionallyIIDWith.congr_process`
  (`TauCeti/Probability/Exchangeability/ConditionallyIID/Congr.lean`).
- `MeasureTheory.ProbabilityMeasure.ae_eq_of_forall_apply_ae_eq`
  (`TauCeti/MeasureTheory/Measure/ProbabilityMeasure/Ext.lean`): a countably generated space.
- `TauCeti.MeasureTheory.measurable_infinitePi_const`
  (`TauCeti/MeasureTheory/Measure/ProductKernel.lean`).
- `StdSimplex.extendWeights`, `StdSimplex.extendWeights_weights`,
  `StdSimplex.toFun_comp_weights_injective` (a simplex point is determined by its weights)
  (`TauCeti/Geometry/Convex/ConvexSpace/Defs.lean`) and
  `StdSimplex.measurable_extendWeights`
  (`TauCeti/MeasureTheory/Constructions/BorelSpace/StdSimplex.lean`):
  reading a weight vector as a simplex point, with a fallback point off the simplex.
- `dirichletMeasure`, `dirichletMeasure_eq_zero_of_invalid`,
  `dirichletMeasure_eq_dirac_of_card_eq_one`, `isProbabilityMeasure_dirichletMeasure`
  (`TauCeti/Probability/Distributions/Dirichlet/Basic.lean`);
  `ae_extendWeights_dirichletMeasure` (`Dirichlet/Measurability.lean`; all `a i > 0`);
  `integral_prod_pow_dirichletMeasure` (`Dirichlet/MixedMoments.lean`; all `a i > 0`:
  `∫ ∏ x_i^{k_i} dDir(a) = Γ(∑ a)/Γ(∑ a + ∑ k) ∏ Γ(a_i + k_i)/Γ(a_i)`);
  `map_eval_dirichletMeasure` (`Dirichlet/Marginal.lean`; nontrivial `ι`: the `i`-th coordinate has
  law `Beta(a i, ∑ j ≠ i, a j)`); `map_euclideanFiberSum_dirichletMeasure`
  (`Dirichlet/Aggregation.lean`).
- `categoricalMeasure`, `categoricalMeasure_singleton`, `measurable_categoricalMeasure`
  (`TauCeti/Probability/Distributions/Categorical/Basic.lean`).
- `multinomialMeasure_real_singleton`, `isProbabilityMeasure_multinomialMeasure`
  (`TauCeti/Probability/Distributions/Multinomial/Basic.lean`) and `measurable_multinomialMeasure`
  (`Multinomial/Measurability.lean`).
- `dirichletMultinomialMeasure`, `dirichletMultinomialMeasure_eq_bind`,
  `dirichletMultinomialMeasure_real_singleton` (all `a i > 0`),
  `isProbabilityMeasure_dirichletMultinomialMeasure`,
  `dirichletMultinomialMeasure_eq_dirac_of_subsingleton`
  (`TauCeti/Probability/Distributions/DirichletMultinomial/Basic.lean`);
  `map_sum_dirichletMultinomialMeasure` (`DirichletMultinomial/Aggregation.lean`; all `a i > 0`,
  `s` and `sᶜ` nonempty).
- `ae_mem_Ioo_betaMeasure`, `betaMeasure_zero_left`,
  `integral_rpow_mul_one_sub_rpow_betaMeasure` (needs `0 < α`, `0 < β`, `0 < α + q`,
  `0 < β + s`), `integral_id_betaMeasure`
  (`TauCeti/Probability/Distributions/Beta/Basic.lean`).
- `betaBinomialMeasure` (`TauCeti/Probability/Distributions/BetaBinomial/Basic.lean`; the zero
  measure unless both shapes are positive).
- Cited only: `hewittSavage_trivial_of_iIndep`
  (`TauCeti/Probability/Exchangeability/PathSpace/HewittSavage.lean`),
  `ExchangeableAt.etvDist_prefixLaw_sampleWithReplacement_le`
  (`TauCeti/Probability/Exchangeability/FiniteDeFinetti.lean`).

### From TauCetiRoadmap.ConjugatePriorsAndPosteriorUpdates

- 1.2 `posterior_multinomial_dirichletMeasure`: for a finite nonempty `ι`, `0 < a i` for all `i`,
  `n : ℕ`, a probability measure `π = dirichletMeasure a` and a Markov kernel `κ` with
  `κ x = multinomialMeasure n ((single c₀).extendWeights (fun i => (x i).toNNReal))`, with
  `c₀ = Classical.arbitrary ι`, for every
  `x`, `(κ†π) k = dirichletMeasure (fun i => a i + k i)` for every `k : ι → ℕ` with
  `∑ i, k i = n`.

## References

- R. Durrett, *Probability: Theory and Examples*, 5th edition (online version of 11 January
  2019), §4.3.2 "Polya's Urn Scheme" (pp. 226–227: martingale, a.s. convergence, word
  probabilities and their invariance under rearrangement, items (a) and (b) on p. 226, the uniform
  and Beta limits) and §4.7 (Theorem 4.7.9, de Finetti's theorem; Theorem 4.7.10, the
  `{0, 1}`-valued case).
- R. Pemantle, *A survey of random processes with reinforcement*, Probability Surveys 4 (2007),
  1–79, doi:10.1214/07-PS094, arXiv:math/0610076: §2.1, Theorem 2.1, p. 5 (real `a, b > 0`, limit
  `Beta(a, b)`); §2.2, Lemma 2.5 and equation (2.5), p. 7 (exchangeability and the word
  probability), with the conditional independence given the limit in the paragraph after it;
  §4.2 "Statistics", pp. 29–30: the posterior `β(R(n), B(n))` (p. 30) and, under "Dirichlet
  distributions" (p. 30), the Dirichlet limit of a `d`-colour urn after Blackwell and MacQueen's
  Theorem 1 and the Dirichlet posterior after `n` draws.
- D. Blackwell and J. B. MacQueen, *Ferguson distributions via Pólya urn schemes*, Annals of
  Statistics 1 (1973), 353–355, doi:10.1214/aos/1176342372: the `d`-colour
  Dirichlet limit, cited through Pemantle's §4.2; the routes of 3.2 and 3.3 do not use it.
- G. Pólya, *Sur quelques points de la théorie des probabilités*, Annales de l'I. H. P. 1 (1930),
  no. 2, 117–161 (Numdam): the urn scheme of contagion, pp. 135–136.
- E.-J. Wagenmakers, S. Zabell and Q. F. Gronau, *J. B. S. Haldane's rule of succession*,
  Statistical Science 39 (2024), 346–354, doi:10.1214/23-STS912, arXiv:2307.09489: equation (1),
  Laplace's rule `(n + 1)/(n + 2)` after `n` agreeing instances under the uniform prior, and, in the
  paragraph after it, the probability `(n + 1)/(n + z′ + 1)` that `z′` further instances all agree.
