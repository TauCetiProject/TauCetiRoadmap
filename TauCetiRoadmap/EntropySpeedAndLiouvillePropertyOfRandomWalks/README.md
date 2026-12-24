# Roadmap: entropy, speed and the Liouville property of random walks

**Summary.** Let `Γ` be a countable group and `μ` a probability measure on `Γ`. The random walk
with step law `μ` started at `x` is `Xₙ = x g₁ ⋯ gₙ` with independent steps `gᵢ` of law `μ`. Three
numbers measure how fast it spreads: the Avez entropy `h = lim H(μ^{*n})/n` (Shannon entropy of
the convolution powers), the speed `l = lim E|Xₙ|/n` for a word length `|·|`, and the volume growth
exponent `v = lim log|B(n)|/n` of the word-length balls. A function `u` on `Γ` is harmonic when
`u(x)` is the mean of `u(xg)` over `g ∼ μ`, and the walk has the Liouville property when every
bounded harmonic function is constant.

The headline theorems are:
- the fundamental inequality `h ≤ l v` for a finite generating family and steps with finite first
  moment;
- the theorem of Kaimanovich, Vershik and Derriennic: if the support of `μ` generates `Γ` as a
  semigroup and `H(μ) < ∞`, then the Liouville property, `h = 0`, triviality of the tail
  σ-algebra and triviality of the shift-invariant σ-algebra of the path space are equivalent;
- the theorem of Karlsson and Ledrappier: under the Liouville property and a finite first moment
  the speed is the mean of a homomorphism `Γ → ℝ`, so a symmetric walk with the Liouville property
  has speed `0`; hence, for the word length of a finite generating family and symmetric generating
  steps with finite first moment, positive speed, positive entropy, a nontrivial tail and the
  failure of the Liouville property are equivalent;
- on the free group of rank `k ≥ 2` the simple random walk has speed `(k − 1)/k`, entropy at least
  `2 log (k/√(2k − 1))`, and nonconstant bounded harmonic functions.

The roadmap rests on two roadmaps on main: Bastiaan Braams'
SubadditiveAndMultiplicativeErgodicTheorems supplies Kingman's subadditive ergodic theorem for the
pathwise entropy, and KestenAmenabilityAndSpectralRadius supplies the spectral radius, its even-time
limit and its value on free groups. Tau Ceti supplies the Markov-chain path law, the shift and the
tail σ-algebra of path space with the inclusion in it of Mathlib's invariant σ-algebra, conditional
entropy given a σ-algebra with its limits along monotone σ-algebras, convolution powers of
measures, the lazy version of a kernel, and the ergodicity of the Bernoulli shift.

## How to read the build

Layer 1 builds the walk on path space and identifies its time-`n` laws. Layer 2 proves the
properties of the Avez entropy and its relation to the tail. Layer 3 treats the speed, the growth
exponent and the pathwise entropy. Layer 4 relates bounded harmonic functions to invariant events
for any Markov chain on a countable space, and compares tail and invariant events for lazy chains.
Layer 5 proves the Liouville criteria for walks on groups. Layer 6 is the free group.
Two sections are credited and not counted as new targets: 1.1, the multiplicative form of a
theorem of Tau Ceti, and 3.1, which PaperLib proves on the space of steps (Prior formalization).
Both are kept on this roadmap's carrier because later sections use them in that form.

## Conventions

- `Γ` is a countable group with the discrete σ-algebra; `μ` is a probability measure on `Γ`, the
  step law. The walk moves by right multiplication: from `x` it moves to `xg` with `g ∼ μ`, so left
  multiplication by any `y` maps walks from `x` to walks from `yx`. `Pₓ` is the law on `ℕ → Γ` of
  the walk from `x`, the Markov chain with this step kernel and initial law the point mass at `x`.
- `μ^{*n}` is the `n`-th convolution power (`μ^{*0}` is the point mass at `1`, and
  `μ^{*(n+1)} = μ^{*n} ∗ μ`); it is the law of `X_n` under `P₁`. `pₙ(g) = μ^{*n}({g})`.
- `H(ν) = Σ_g −ν{g} log ν{g}` in `[0, ∞]`, natural logarithms. `H(X | 𝒜)` is the conditional
  entropy of a discrete variable given a σ-algebra, in `[0, ∞]`. The Avez entropy is
  `h(μ) = inf_{n ≥ 1} H(μ^{*n})/n ∈ [0, ∞]`; it is `∞` when `H(μ) = ∞`.
- A length is a function `ℓ : Γ → ℝ` with `ℓ ≥ 0` and `ℓ(gh) ≤ ℓ(g) + ℓ(h)`. The speed is
  `l(μ, ℓ) = inf_{n ≥ 1} E ℓ(X_n)/n`; it is used only when `ℓ` is `μ`-integrable (otherwise the
  expectations take the value `0` of Mathlib's integral of a non-integrable function). For a
  generating family `P` of `Γ`, `|g|` is the word length of `g`, `B(n) = {g : |g| ≤ n}`, and
  `v = inf_{n ≥ 1} log |B(n)|/n`; `P` is finite wherever `v` appears (an infinite ball has
  cardinality `0` in the convention of `Set.ncard`, and `log 0 = 0`).
- A function `u : α → ℝ` on a countable space is harmonic for a Markov kernel `κ` when
  `u(x) = ∫ u dκ(x)` for every `x`; for the walk, `u(x) = ∫ u(xg) dμ(g)`. The Liouville property
  of `κ`: every bounded harmonic function is constant. The kernel is irreducible when every state
  reaches every state with positive probability in some number of steps; for the walk this says
  that the support of `μ` generates `Γ` as a semigroup. The kernel is lazy when `κ(x)({x}) ≥ 1/2`
  for every `x`. The lazy step law is `μ̃ = (δ₁ + μ)/2`.
- On path space `ℕ → α`, `S` is the left shift, the tail σ-algebra is `⋂ₙ σ(Xⱼ : j ≥ n)` and the
  invariant σ-algebra consists of the measurable `A` with `S⁻¹A = A`. A σ-algebra is trivial for
  a law `P` when each of its events has probability `0` or `1`.
- Identities between random objects in Checks and routes hold almost surely.

## Layer 1: The walk and its laws

### 1.1 The walk as a random product

The step kernel is the multiplicative counterpart of Tau Ceti's additive random-walk kernel: from
`x` it is the law of `xg`, `g ∼ μ`, built from the identity kernel, the constant kernel `μ` and
multiplication. For a probability measure `μ` it is a Markov kernel (proved in `Suggested.lean`).
On a finite group it is the kernel `randomWalk μ` of RandomWalksOnFiniteGroups 1.1, `x ↦` the
image of `μ` under `y ↦ xy`; that definition requires `Fintype` and is not used here.

Prove `markovChainLaw_mulWalk`: for every `x`, (a) `Pₓ` is the image of the product law of
independent steps `(g₀, g₁, …)` under `(gᵢ) ↦ (x g₀ ⋯ g_{n−1})ₙ`; (b) the law of `Xₙ` under `Pₓ`
is the translate by `x` of `μ^{*n}`; (c) `pₙ(g)` equals the value at `g` of the `n`-th convolution
power of the mass function `a ↦ μ{a}` in the sense of KestenAmenabilityAndSpectralRadius 1.1.

Credited, not counted as a new target. Part (a) is the multiplicative form of Tau Ceti's
`TauCeti.Probability.hasLaw_markovChainLaw_partialSums`, which proves it for partial sums of
independent increments in a commutative additive monoid by the proof of the route below. The
statement here adds the ordered product `x g₀ ⋯ g_{n−1}` in a group that need not be commutative,
with the walk moving by right multiplication, and the identifications (b) and (c).

*Needs:* KestenAmenabilityAndSpectralRadius §1.1; Tau Ceti `TauCeti.Probability.markovChainLaw`,
`TauCeti.Probability.hasLaw_randomizedChain`, `MeasureTheory.Measure.mconvolutionPower`,
`MeasureTheory.Measure.mconvolutionPower_succ'`.

**Checks.**
- `μ = δ_g`: (a) gives `Xₙ = x gⁿ` surely, and (b) gives `μ^{*n} = δ_{gⁿ}`.
- Order of the product: on the free group on `a, b` with `μ = (δ_a + δ_b)/2`, (a) gives
  `P₁(X₁ = a, X₂ = ab) = μ{a} μ{b} = 1/4` and `P₁(X₁ = a, X₂ = ba) = 0`, since `ag = ba` forces
  `g = a⁻¹ba`, which is neither `a` nor `b`. A walk multiplying on the left would give these two
  values the other way round.

Route. Apply `hasLaw_randomizedChain` with the coordinates of the product law as noises, the
constant initial map `x` and the transition map `(y, g) ↦ yg`, whose image of `μ` at `y` is the
step kernel at `y`; the chain it builds is `x g₁ ⋯ gₙ`, and reindexing by `i ↦ i + 1` does not
change the product law of an i.i.d. sequence, which gives (a). For (b), the product of `n`
independent steps has law `μ^{*n}` by induction, since the law of `Yg` for independent `Y` and
`g ∼ μ` is the convolution of their laws. For (c), on a countable discrete group
`(ν ∗ η){g} = Σ_a ν{a} η{a⁻¹g}`; with `μ^{*(n+1)} = μ ∗ μ^{*n}` this is the recursion of 1.1 of
the Kesten roadmap, and both start at the point mass at `1`.

### Dependencies

§1.1 uses KestenAmenabilityAndSpectralRadius §1.1 and Tau Ceti.

## Layer 2: Avez entropy

### 2.1 Existence and bounds

Prove `tendsto_avezEntropy`: `H(μ^{*(m+n)}) ≤ H(μ^{*m}) + H(μ^{*n})` for all `m, n`;
`n ↦ H(μ^{*n})` is nondecreasing; `H(μ^{*n})/n → h(μ)`; and `h(μ) ≤ H(μ)` (Lyons–Peres, (14.3)
and the paragraph before it, p. 473; Avez 1972).

*Needs:* §1.1; Mathlib `Subadditive.tendsto_lim`; Tau Ceti
`TauCeti.countablePartitionEntropy_comp_le`, `TauCeti.countablePartitionEntropy_pair_le_add`,
`TauCeti.condExpCountablePartitionEntropy_le`,
`TauCeti.condExpCountablePartitionEntropy_comap_eq_conditionalPartitionEntropy`.

**Checks.**
- Simple random walk on the free group of rank two: `H(μ) = log 4` and `H(μ^{*2}) = (7/2) log 2`
  (mass `1/4` at `1` and `1/16` on each of the twelve reduced words of length two), so
  `H(μ) ≤ H(μ^{*2}) ≤ 2 H(μ)`.
- `μ = δ_g`: every `μ^{*n}` is a point mass, so `h = 0`, whatever the order of `g`.
- If `H(μ) = ∞`, monotonicity gives `H(μ^{*n}) = ∞` for `n ≥ 1`, and `h = ∞`; the bound
  `h ≤ H(μ)` is then an equality.

Route. `X_{m+n}` is a function of the pair `(X_m, X_m⁻¹X_{m+n})`, whose second entry is the product
of the steps `m+1, …, m+n` and has law `μ^{*n}` (§1.1); the entropy of a function of a pair is at
most that of the pair, which is at most the sum (the pair bound). Conditioning on `X₁ = g`,
`X_{n+1} = gY` with `Y ∼ μ^{*n}` independent of `X₁`, so `H(X_{n+1} | X₁) = H(μ^{*n})`, and
conditioning does not increase entropy. If `H(μ) = ∞` all terms from `n = 1` on are `∞`.
Otherwise the real sequence `H(μ^{*n})` is subadditive and nonnegative, Fekete's lemma gives the
limit, equal to the infimum of `H(μ^{*n})/n` over `n ≥ 1`, which is `h(μ)` and at most the term
`n = 1`.

### 2.2 Avez's lower bound

Prove `two_mul_log_inv_walkSpectralRadius_le_avezEntropy`: if `μ{g⁻¹} = μ{g}` for every `g`, then
`h(μ) ≥ 2 log (1/ρ)`, where `ρ` is the spectral radius of KestenAmenabilityAndSpectralRadius 1.1
for the mass function of `μ` (Lyons–Peres, Proposition 14.6 and its proof, p. 473; Avez 1976).

*Needs:* §1.1, §2.1; KestenAmenabilityAndSpectralRadius §1.1, §1.2; Mathlib `Real.log`.

**Checks.**
- Free group of rank two, simple walk: `ρ = √3/2` (Kesten roadmap 3.1), so the bound is
  `log (4/3) ≈ 0.2877`, below the upper bound `l v = (1/2) log 3 ≈ 0.5493` of 3.2 and 6.1.
- `Γ = ℤ`, simple walk: `ρ = 1` and the bound is `0`, as it must be since `h = 0` there (5.2 and the
  Choquet–Deny theorem).

Route. If `H(μ) = ∞` then `h = ∞`. Otherwise, by concavity of the logarithm (Jensen for the law
`pₙ`), `−H(μ^{*n}) = Σ pₙ(x) log pₙ(x) ≤ log Σ pₙ(x)²`. Symmetry of `μ` gives `pₙ(x⁻¹) = pₙ(x)`,
so `Σ pₙ(x)² = Σ pₙ(x) pₙ(x⁻¹) = p_{2n}(1)`, the return probability of the Kesten roadmap by
§1.1(c). Hence `H(μ^{*n})/n ≥ −2 log (p_{2n}(1)^{1/(2n)})`. The mass function is nonnegative,
summable and symmetric, so by 1.2 of the Kesten roadmap the right side tends to `−2 log ρ`, while
the left side tends to `h` by §2.1. (`ρ > 0`, since `p_{2n}(1) ≥ p₂(1)ⁿ` and `p₂(1) = Σ μ{g}² > 0`.)

### 2.3 Entropy and the tail

Prove `condExpEntropy_pathTail_add_avezEntropy`: if `H(μ) < ∞`, then under `P₁`, writing `𝒯` for
the tail σ-algebra, `H(X_k | 𝒯) + k h = H(μ^{*k})` for every `k`; `H(μ^{*(n+1)}) − H(μ^{*n}) → h`;
and `𝒯` is trivial for `P₁` exactly when `h = 0` (Lyons–Peres, Theorem 14.7 and its proof,
p. 474, stated there for transitive chains; Kaimanovich–Vershik 1983, Derriennic 1980).

The converse direction uses: if a discrete variable `X` with `H(X) < ∞` has `H(X | 𝒜) = H(X)`,
then `X` is independent of `𝒜` (Lyons–Peres, Exercise 14.3; proved in the route).

*Needs:* §1.1, §2.1; Tau Ceti `TauCeti.condExpCountablePartitionEntropy_pair`,
`TauCeti.tendsto_condExpCountablePartitionEntropy_iInf`,
`TauCeti.condExpCountablePartitionEntropy_anti`,
`MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`, `TauCeti.Probability.pathTail`.

**Checks.**
- Free group of rank two, simple walk: the event "the first letter of the reduced word of `Xₙ` is
  eventually `a`" is a tail event of probability `1/4`: the walk visits `1` finitely often,
  since `Σ pₙ(1) < ∞` when `ρ = √3/2 < 1`, so the first letter changes finitely often, and the
  automorphisms permuting the four letters preserve `μ`. So the tail is nontrivial and `h > 0`,
  matching 2.2.
- `μ` the point mass at the identity, on any group: `h = 0` and the walk stays at `1`, so every
  event has probability `0` or `1`.
- The start matters for the equivalence: for the simple walk on `ℤ` started from `0` or `1` with
  probability `1/2` each, the parity event `{Xₙ − n even for all large n}` has probability `1/2`;
  the statement is for a point start.

Route. For `k < n`, the chain rule gives
`H(X_k | X_n) + H(X_n) = H(X_k, X_n) = H(X_k) + H(X_n | X_k)`, and `H(X_n | X_k) = H(μ^{*(n−k)})`
by left translation. By the Markov property (given `X_n`, the future after `n` is the walk from
`X_n`), `H(X_k | X_j, j ≥ n) = H(X_k | X_n)`, so
`H(X_k | X_j, j ≥ n) = H(μ^{*k}) + H(μ^{*(n−k)}) − H(μ^{*n})`. The σ-algebras `σ(X_j : j ≥ n)`
decrease to `𝒯`, so the left side increases to `H(X_k | 𝒯)` (Tau Ceti's limit along decreasing
σ-algebras; `H(μ^{*k}) < ∞` by §2.1). With `k = 1` the increments `H(μ^{*n}) − H(μ^{*(n−1)})`
converge, and since their averages converge to `h` (§2.1) the limit is `h`; letting `n → ∞` gives
`H(X_k | 𝒯) = H(μ^{*k}) − k h`. If `𝒯` is trivial, conditioning on it changes no conditional
probability, so `H(X_k | 𝒯) = H(μ^{*k})` and `h = 0`. Conversely, adding
`H(X₁, …, X_{k−1} | X_k, 𝒯) = H(X₁, …, X_{k−1} | X_k)` (Markov property) gives
`H(X₁, …, X_k | 𝒯) = H(X₁, …, X_k) − k h`. If `h = 0` these are equal, and the independence
statement applies: `H(X) − H(X | 𝒜) = E Σ_x P[X = x | 𝒜] log (P[X = x | 𝒜]/P[X = x])`, the
expected Kullback–Leibler divergence of the conditional law from the law, which vanishes only if the
conditional law equals the law almost surely, that is, if `X` is independent of `𝒜`. So
`(X₁, …, X_k)` is independent of `𝒯` for every `k`; by the π–λ theorem `𝒯` is independent of the
whole path σ-algebra, which contains `𝒯`, so `𝒯` is independent of itself and trivial.

### Dependencies

§2.1 uses Layer 1; §2.2 uses §§1.1, 2.1 and KestenAmenabilityAndSpectralRadius §§1.1–1.2; §2.3 uses
§§1.1, 2.1.

## Layer 3: Speed, growth and pathwise entropy

### 3.1 The speed

Prove `tendsto_integral_div_walkSpeed`: for a length `ℓ` with `∫ ℓ dμ < ∞`, `E ℓ(X_n)/n → l(μ, ℓ)`
and `0 ≤ l(μ, ℓ) ≤ ∫ ℓ dμ` (Lyons–Peres, p. 475, before Theorem 14.9).

Credited to PaperLib, not counted as a new target. On the space of steps PaperLib proves the `L¹`
convergence of `ℓ(g₀ ⋯ g_{n−1})/n` to the infimum over `n ≥ 1` of `E ℓ(g₀ ⋯ g_{n−1})/n`, the
nonnegativity of that infimum and its bound by `∫ ℓ dμ` (Prior formalization). With §1.1, which
gives the product the law `μ^{*n}`, these are the three clauses. The statement is kept on the
convolution powers as the provider for 3.2, 5.1, 5.3 and 6.1.

*Needs:* §1.1; Mathlib `Subadditive.tendsto_lim`; Tau Ceti
`MeasureTheory.Measure.mconvolutionPower_add`.

**Checks.**
- `Γ = ℤ`, `μ = p δ₁ + (1 − p) δ₋₁`, `ℓ = |·|`: `l = |2p − 1|`, positive for `p ≠ 1/2`.
- Free group of rank two, simple walk, reduced word length: `E|X_n| = 1, 3/2, 17/8, 21/8` for
  `n = 1, …, 4` (exact enumeration), consistent with `l = 1/2` in 6.1.

Route. `E ℓ(X_{m+n}) = ∫∫ ℓ(xy) dμ^{*m}(x) dμ^{*n}(y) ≤ E ℓ(X_m) + E ℓ(X_n)` since
`μ^{*(m+n)} = μ^{*m} ∗ μ^{*n}`; integrability of `ℓ` under `μ^{*n}` follows by induction from the
same bound. The sequence is nonnegative and subadditive, so Fekete's lemma gives the limit, equal to
the infimum over `n ≥ 1`, which is at most the term `n = 1` and at least `0`.

### 3.2 The fundamental inequality

Prove `avezEntropy_le_walkSpeed_mul_growthExponent`: for a finite generating family and a step law
with `∫ |g| dμ < ∞`: `log |B(n)|/n → v`; `H(μ) < ∞`; and `h ≤ l v` with `l` the speed for the word
length (Lyons–Peres, Theorem 14.9(i) and its proof, p. 475; Guivarc'h 1980).

The first clause is Fekete's lemma for `log |B(n)|`, a thin clause kept inside 3.2. PaperLib
proves the limit of `|B(n)|^{1/n}` for the balls of its own word length over a finite subset (Prior
formalization); deriving the clause from it needs a lemma identifying those balls with the balls
of Mathlib's word length for the family, and then the logarithm, so it is not a rewrite of that
theorem.

*Needs:* §1.1, §2.1, §3.1; Mathlib `Subadditive.tendsto_lim`, `Group.Generators.wordLength_mul_le`;
Tau Ceti `TauCeti.sum_mul_log_div_le`.

**Checks.**
- Free group of rank `k ≥ 2`, free generators: `|B(n)| = 1 + 2k((2k − 1)ⁿ − 1)/(2k − 2)`, `5`
  and `17` for `k = 2`, `n = 1, 2`, so `v = log (2k − 1)`; with `l = (k − 1)/k` (6.1) the bound is
  `h ≤ ((k − 1)/k) log (2k − 1)`, above the lower bound `2 log (k/√(2k − 1))` of 2.2 for every
  such `k` (for `k = 2`, `3`: `0.2877 ≤ 0.5493`, `0.5878 ≤ 1.0730`).
- `Γ = ℤ` with generator `1`: `|B(n)| = 2n + 1`, `v = 0`, so `h = 0` for every step law with finite
  first moment, including the walk with drift, whose speed is positive.
- The first-moment hypothesis cannot be dropped for `H(μ) < ∞`: a step law on `ℤ` with masses
  proportional to `1/(|n| log² |n|)` for `|n| ≥ 2` has infinite entropy and infinite first moment.

Route. `B(m + n) ⊆ B(m) B(n)`, so `log |B(n)|` is subadditive and nonnegative (`1 ∈ B(n)`), and
Fekete's lemma gives the limit `v`. Fix `ε > 0` and let `ν_ε` give mass
`(1 − e^{−ε}) e^{−kε}/|S_k|` to each point of the sphere `S_k = {|g| = k}` (finite, as the family is
finite); `ν_ε` has total mass at most `1` and gives positive mass to every point. For a law `p`,
the log-sum inequality on `B(N)` with `a = p`, `b = ν_ε` gives
`Σ_{B(N)} −p log p ≤ Σ_{B(N)} p (−log ν_ε) − p(B(N)) log (p(B(N))/ν_ε(B(N)))`, and the last term
is at most `−p(B(N)) log p(B(N)) → 0`. Both sums have nonnegative terms, so letting `N → ∞` gives
`H(p) ≤ Σ_k p(S_k) (z_ε + kε + log |S_k|)`, with `z_ε = −log (1 − e^{−ε})`, and
`log |S_k| ≤ log |B(k)| ≤ k(v + ε) + C_ε` by the limit, so
`H(p) ≤ (v + 2ε) Σ_g |g| p{g} + z_ε + C_ε`. For `p = μ` this gives `H(μ) < ∞`. For `p = μ^{*n}`,
divide by `n` and let `n → ∞` (§2.1, §3.1): `h ≤ l (v + 2ε)`; let `ε → 0`.

### 3.3 Pathwise entropy

Prove `ae_tendsto_neg_log_mconvolutionPower_div`: if `H(μ) < ∞`, then `P₁`-almost surely
`−(1/n) log pₙ(Xₙ) → h` (Lyons–Peres, Theorem 14.10(ii), p. 476; Kaimanovich–Vershik 1983,
Derriennic 1980).

PaperLib proves the ergodic case of Kingman's theorem, `Ergodic.ae_tendsto_div_subadditiveConstant`,
under the hypotheses the route discharges (Prior formalization). The supplier stays
SubadditiveAndMultiplicativeErgodicTheorems on main, since an outside library cannot be a supplier
of a roadmap.

*Needs:* §1.1, §2.1; SubadditiveAndMultiplicativeErgodicTheorems §2.1, §2.5; Tau Ceti
`MeasureTheory.Measure.ergodic_shift_infinitePi_const`.

**Checks.**
- `Γ` finite and `μ` uniform: `pₙ` is uniform for `n ≥ 1`, so `−(1/n) log pₙ(Xₙ) = log |Γ|/n → 0`,
  and `h = 0`.
- The `n = 1` term has expectation `H(μ)`: the averages of the random quantities are the
  numbers of §2.1.

Route. On the space of step sequences with the product law and the shift, put
`fₙ(ω) = −log pₙ(g₀ ⋯ g_{n−1})`. Since `p_{m+n}(xy) ≥ p_m(x) p_n(y)`, `f_{m+n} ≤ f_m + f_n ∘ S^m`
wherever both masses are positive, that is almost surely; each `fₙ` is measurable (countable
discrete group), nonnegative, with `∫ fₙ = H(μ^{*n}) < ∞` (§2.1). This discharges the hypotheses
of Braams' 2.1 (a subadditive process for `n ≥ 1`) and 2.5 (a probability measure, an ergodic
shift by Tau Ceti's Bernoulli-shift theorem, integrable terms), whose conclusion is that `fₙ/n`
converges almost surely to `inf_{n ≥ 1} H(μ^{*n})/n = h`. Transfer to `P₁` with §1.1(a). (Lyons and
Peres use their Lemma 14.11 for the constancy of the limit; ergodicity of the shift on independent
steps replaces it.)

### Dependencies

§3.1 uses §1.1; §3.2 uses §§1.1, 2.1, 3.1; §3.3 uses §§1.1, 2.1 and
SubadditiveAndMultiplicativeErgodicTheorems §§2.1, 2.5.

## Layer 4: Harmonic functions and the path space

In this layer `α` is a countable space with measurable singletons, `κ` a Markov kernel on it and
`Pₓ` the law on `ℕ → α` of the chain from `x`.

### 4.1 Invariant functions and bounded harmonic functions

Prove `isHarmonic_integral_of_measurable_invariants`: for bounded `f` measurable for the invariant
σ-algebra, `x ↦ Eₓ f` is harmonic, and for every start `x`, `limsup_n E_{Xₙ} f = f` almost surely
under `Pₓ`; for bounded harmonic `u`, `u(x) = Eₓ limsup_n u(Xₙ)` (Lyons–Peres, Proposition 14.12
and its proof, p. 478).

Prove `hasLiouvilleProperty_iff_invariants_trivial`: if `κ` is irreducible and `o` is a state,
bounded invariant functions that agree `P_o`-almost surely have the same expectation under every
`Pₓ`, and the invariant σ-algebra is trivial for `P_o` exactly when `κ` has the Liouville property
(Lyons–Peres, Proposition 14.12 and Corollary 14.13, pp. 478–479).

*Needs:* Mathlib `MeasureTheory.tendsto_ae_condExp`,
`MeasureTheory.Submartingale.ae_tendsto_limitProcess`, `ProbabilityTheory.Kernel.IsIrreducible`; Tau
Ceti `MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`.

**Checks.**
- `κ(x) = δₓ` on a two-point space (not irreducible): every function is harmonic, the invariant
  σ-algebra is trivial for every `P_o`, and the Liouville property fails; irreducibility is the
  hypothesis that fails.
- Random walks on finite groups with generating support: a harmonic function is a vector fixed by
  the transition matrix (Tau Ceti's `ProbabilityTheory.Kernel.transitionMatrix_mulVec`), so it is
  constant by the maximum principle for irreducible Markov kernels,
  `ProbabilityTheory.Kernel.transitionMatrix_mulVec_eq_self_iff`, and the invariant σ-algebra is
  trivial.

Route. For bounded invariant `f`, `f(X₀, X₁, …) = f(X₁, X₂, …)`, and the Markov property at time `1`
gives `Eₓ f = Σ_y κ(x){y} E_y f`. For bounded harmonic `u`, `u(Xₙ)` is a bounded martingale, so it
converges almost surely and `limsup u(Xₙ)` is an invariant function with `Eₓ` equal to `u(x)` by
bounded convergence. For bounded invariant `f`, `E[f | X₀, …, Xₙ] = E[f ∘ Sⁿ | X₀, …, Xₙ]`, the
expectation of `f` for the chain started at `Xₙ`, by the Markov property in shift form, and Lévy's
upward theorem gives convergence to `f`. Under irreducibility, if `f = g` `P_o`-almost surely,
`x ↦ Pₓ(f ≠ g)` is a nonnegative harmonic function vanishing at `o`; `0 = Σ_y κⁿ(o){y} Pᵧ(f ≠ g)`
for every `n`, and every `y` is reached from `o`, so it vanishes everywhere. Hence `f ↦ (x ↦ Eₓ f)`
is well defined on `P_o`-classes and, with `u ↦ limsup u(Xₙ)`, gives a bijection between
`P_o`-classes of bounded invariant functions and bounded harmonic functions that maps constants to
constants. Trivial invariant σ-algebra means every bounded invariant function is `P_o`-a.s.
constant, which is the Liouville property.

### 4.2 Tail and invariant events of lazy chains

Prove `exists_measurableSet_invariants_ae_eq_of_lazy`: if `κ` is lazy, then for every start `x`
every tail event agrees, up to a `Pₓ`-null set, with an invariant event (Lyons–Peres,
Lemma 14.16, Proposition 14.17 and Theorem 14.18 with their proofs, pp. 479–480).

*Needs:* §4.1; Mathlib `MeasureTheory.tendsto_ae_condExp`; Tau Ceti
`MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`, `TauCeti.Probability.pathTail`,
`ProbabilityTheory.Kernel.lazyKernel`.

**Checks.**
- Laziness cannot be dropped (Lyons–Peres, Example 14.15): the nearest-neighbour chain on `ℕ` with
  conductance `2^{C(k,2)}` on the edge `{k − 1, k}` steps from `k ≥ 1` back to `k − 1` with
  probability `2^{C(k,2)}/(2^{C(k,2)} + 2^{C(k+1,2)}) = 1/(1 + 2ᵏ)`, a summable sequence; from `0`
  the invariant σ-algebra is trivial while the tail events `{limsup (j − Xⱼ) = 2m}` have
  probabilities strictly between `0` and `1`.
- Tau Ceti proves the invariant σ-algebra strictly smaller than the tail σ-algebra on Boolean path
  space; the statement is only up to null sets for a lazy chain's law.

Route. Write `κ = (I + Q)/2` with `Q = 2κ − I` a Markov kernel (laziness), that is, `κ` is Tau
Ceti's `ProbabilityTheory.Kernel.lazyKernel Q`. In the binomial expansion the
coefficient of `Qᵏ` in `κⁿ − κ^{n+1}` is `2^{−n−1}(C(n, k) − C(n, k − 1))`, so
`‖κⁿ(x) − κ^{n+1}(x)‖₁ ≤ 2^{−n−1} Σ_k |C(n, k) − C(n, k − 1)| = 2^{−n} C(n, ⌊n/2⌋) → 0`. A tail
event `A` is `Sⁿ`-measurable for every `n`: `1_A = fₙ ∘ Sⁿ` with `fₙ` bounded measurable and
`fₙ = f_{n+1} ∘ S`. Put `Λ(y, n) = E_y fₙ`; the Markov property at time `1` makes `Λ` space–time
harmonic, `Λ(y, n) = Σ_z κ(y){z} Λ(z, n + 1)`, and bounded by `1`. Then
`|Λ(y, n) − Λ(y, n + 1)| ≤ 2 ‖κᵐ(y) − κ^{m+1}(y)‖_TV → 0` as `m → ∞`, so `u(y) = Λ(y, n)` does not
depend on `n` and is harmonic. Under `Pₓ`, `E[1_A | X₀, …, Xₙ] = Λ(Xₙ, n) = u(Xₙ)` (Markov
property in shift form), which converges to `1_A` by Lévy's theorem; so `1_A = limsup u(Xₙ)`
almost surely, and `B = {limsup u(Xₙ) = 1}` is invariant.

### Dependencies

§4.1 uses Mathlib and Tau Ceti; §4.2 uses §4.1.

## Layer 5: The Liouville property of random walks on groups

### 5.1 Lazy walks

Prove `avezEntropy_lazyStep`: `h(μ̃) = h(μ)/2`, and `l(μ̃, ℓ) = l(μ, ℓ)/2` for every length `ℓ`
with `∫ ℓ dμ < ∞` (Lyons–Peres, Lemma 14.19 and its proof, p. 481).

*Needs:* §2.1, §3.1; Mathlib `MeasureTheory.Measure.dirac_one_mconv`,
`MeasureTheory.Measure.add_mconv`, `MeasureTheory.Measure.mconv_add`,
`MeasureTheory.Measure.mconv_smul_left`, `MeasureTheory.Measure.mconv_smul_right`; Tau Ceti
`MeasureTheory.Measure.mconvolutionPower_succ'`, `MeasureTheory.Measure.mconvolutionPower_one`,
`TauCeti.countablePartitionEntropy_id_compProd`, `TauCeti.countablePartitionEntropy_comp_le`,
`TauCeti.countablePartitionEntropy_pair_le_add`, `TauCeti.sum_mul_log_div_le`.

**Checks.**
- `Γ = ℤ`, `μ = δ₁`, `ℓ = |·|`: `l = 1`, and the lazy walk has `E|X̃ₙ| = n/2` exactly (binomial
  mean), so `l̃ = 1/2`.
- `H(μ) = ∞`: then `H(μ̃) = ∞`, both entropies are `∞`, and `∞/2 = ∞`.

Route. Write `wⱼ = C(n, j) 2^{−n}` for `0 ≤ j ≤ n`. Since `μ̃ = (δ₁ + μ)/2`, `δ₁ ∗ ν = ν` and
convolution is additive and homogeneous in each argument, induction on `n` with
`μ̃^{*(n+1)} = μ̃ ∗ μ̃^{*n}` and Pascal's rule gives `μ̃^{*n} = Σ_j wⱼ μ^{*j}`. So `μ̃^{*n}` is the
second marginal of the law `π` on `ℕ × Γ` that draws `j` with probability `wⱼ` and then a point of
law `μ^{*j}`. The log-sum inequality on `{0, …, n}` with `a = w` and `b ≡ 1` gives
`H(w) ≤ log (n + 1)`.

For `H(μ) < ∞`: the chain rule for this composition product gives
`H(π) = H(w) + Σ wⱼ H(μ^{*j})`; the second coordinate is a function of the pair, so
`H(μ̃^{*n}) ≤ H(π)`; and the pair bound gives `H(π) ≤ H(w) + H(μ̃^{*n})`. As `H(w)` is finite,
`Σ wⱼ H(μ^{*j}) ≤ H(μ̃^{*n}) ≤ Σ wⱼ H(μ^{*j}) + log (n + 1)`. By §2.1, `H(μ^{*j})/j → h` with
`H(μ^{*j}) ≤ j H(μ)` for `j ≥ 1`, and the term `j = 0` vanishes. Since `Σ_j wⱼ j/n = 1/2` and,
for each fixed `J`, the weights of `j < J` tend to `0`, `Σ wⱼ H(μ^{*j})/n → h/2`; so
`H(μ̃^{*n})/n → h/2`, which is `h(μ̃)` by §2.1. For `H(μ) = ∞`: `μ̃{x} = μ{x}/2` for `x ≠ 1`, so
`H(μ̃) ≥ (1/2) Σ_{x ≠ 1} −μ{x} log (μ{x}/2) = ∞`, and both Avez entropies are `∞` (§2.1).

For the speed, `ℓ` is `μ̃`-integrable (`∫ ℓ dμ̃ = (ℓ(1) + ∫ ℓ dμ)/2`), and the mixture gives
`E ℓ(X̃ₙ) = Σ_j wⱼ E ℓ(X_j)`. The term `j = 0` is `2^{−n} ℓ(1)`, which divided by `n` tends to
`0`; `ℓ(1)` need not vanish for a general length (the constant `1` is a length), though it does
for a word length. For `j ≥ 1`, `E ℓ(X_j) ≤ j ∫ ℓ dμ` by induction from `μ^{*1} = μ`, since
`μ^{*(j+1)} = μ ∗ μ^{*j}` and `ℓ(xy) ≤ ℓ(x) + ℓ(y)`; and `E ℓ(X_j)/j → l` (§3.1). The argument
used for the entropy gives `Σ_{j ≥ 1} wⱼ E ℓ(X_j)/n → l/2`. By §3.1 for `μ̃`, `E ℓ(X̃ₙ)/n` tends
to `l(μ̃, ℓ)`, which is therefore `l/2`.

### 5.2 The theorem of Kaimanovich, Vershik and Derriennic

Prove `tfae_hasLiouvilleProperty_mulWalk`: if the walk is irreducible and `H(μ) < ∞`, then for
every start `x` the following are equivalent: the invariant σ-algebra is trivial for `Pₓ`; the
Liouville property; `h = 0`; the tail σ-algebra is trivial for `Pₓ` (Lyons–Peres, Theorem 14.20
and its proof, p. 481; Kaimanovich–Vershik 1983, Derriennic 1980).

Prove `hasLiouvilleProperty_of_walkSpeed_eq_zero`: for a finite generating family, an irreducible
walk with `∫ |g| dμ < ∞` and speed `0` for the word length has the Liouville property (the last
clause of the same theorem).

*Needs:* §1.1, §2.3, §3.2, §4.1, §4.2, §5.1; Tau Ceti
`TauCeti.Probability.invariants_shift_le_pathTail`, `ProbabilityTheory.Kernel.lazyKernel`,
`ProbabilityTheory.Kernel.inv_two_le_lazyKernel_apply_of_mem`.

**Checks.**
- `Γ = ℤ`, `μ = p δ₁ + (1 − p) δ₋₁` with `0 < p < 1`: irreducible, `h = 0` (3.2: `v = 0`), so the
  Liouville property holds, in agreement with the Choquet–Deny theorem pinned in Tau Ceti, although
  the speed `|2p − 1|` is positive for `p ≠ 1/2`: zero speed is sufficient, not necessary.
- On `ℤ` (written additively), the point mass at `1` gives `h = 0` and the Liouville property
  (`u(x) = u(x + 1)` forces `u` constant), but its support generates only the positive integers,
  so the walk is not irreducible and the theorem says nothing. The point mass at `0` shows that the
  conclusion fails without irreducibility: `h = 0`, both σ-algebras are trivial from every start,
  and every function is harmonic.

Route. Invariant triviality and the Liouville property are equivalent by §4.1. The lazy kernel
`(I + κ)/2`, Tau Ceti's `ProbabilityTheory.Kernel.lazyKernel κ`, is the step kernel of `μ̃`: from
`x` both are `(δₓ + κ(x))/2`, so `mulWalk μ̃ = lazyKernel (mulWalk μ)` (`lazyStep` is a step law
on `Γ`, not a kernel, and does not duplicate `lazyKernel`). It has the same bounded harmonic
functions as `κ` (`u = κu` exactly when `u = (u + κu)/2`), is irreducible, is lazy by
`ProbabilityTheory.Kernel.inv_two_le_lazyKernel_apply_of_mem`, and `H(μ̃) < ∞`. Liouville ⇒
(for `μ̃`) invariant triviality (§4.1) ⇒ tail triviality (§4.2: every tail event is a.s. an
invariant event) ⇒ `h(μ̃) = 0` (§2.3) ⇒ `h = 0` (§5.1). Conversely `h = 0` ⇒ `h(μ̃) = 0` ⇒ tail
triviality for `μ̃` (§2.3) ⇒ invariant triviality (invariant events are tail events) ⇒ Liouville
(§4.1). The tail and `h` are equivalent by §2.3. These are statements at the start `1`; by
§1.1(a), `Pₓ` is the image of `P₁` under left multiplication by `x` in every coordinate, which
maps tail and invariant events to tail and invariant events, so they hold at every start. For the
second statement, §3.2 gives `H(μ) < ∞` and `h ≤ l v = 0`, with `v` finite for a finite family.

### 5.3 The theorem of Karlsson and Ledrappier

Prove `exists_hom_integral_eq_walkSpeed`: for any generating family, if `∫ |g| dμ < ∞` and the walk
has the Liouville property, there is `φ : Γ → ℝ` with `φ(ab) = φ(a) + φ(b)`, `|φ(g)| ≤ |g|` and
`∫ φ dμ = l`; if moreover `μ{g⁻¹} = μ{g}` for every `g`, then `l = 0` (Lyons–Peres,
Proposition 14.22 and its proof, pp. 482–483, stated there for finitely generated groups;
Karlsson–Ledrappier 2007).

Prove `tfae_walkSpeed_pos_of_symmetric`: for a finite generating family and a symmetric irreducible
step law with `∫ |g| dμ < ∞`, the following are equivalent: `l > 0`; `h > 0`; the tail σ-algebra is
not trivial for `P₁`; the Liouville property fails (Lyons–Peres, Theorem 14.1, p. 470, stated
there for simple random walk on a Cayley graph and derived from Theorem 14.20 and
Proposition 14.22).

*Needs:* §1.1, §3.1, §3.2, §5.2; Tau Ceti `MeasureTheory.Measure.mconvolutionPower_succ'`.

**Checks.**
- Symmetry cannot be dropped: on `ℤ` with `p ≠ 1/2` (Check of 5.2) the walk has the Liouville
  property and `l = |2p − 1| > 0`; the homomorphism is `φ(n) = n` for `p > 1/2` (`φ(n) = −n` for
  `p < 1/2`), with `∫ φ dμ = |2p − 1|`.
- Irreducibility cannot be dropped in the second statement: the point mass at `0` on `ℤ` is
  symmetric with `l = 0`, `h = 0` and trivial tail, but the Liouville property fails.

Route. Put `|·|` for the word length. `|γy| − |y|` lies in `[−|γ|, |γ|]`. Since `Γ` is countable, a
diagonal argument gives `n_j → ∞` such that
`φ(γ) = lim_j (1/n_j) Σ_{k < n_j} (E|γX_k| − E|X_k|)` exists for every `γ`, with `|φ(γ)| ≤ |γ|`
and `φ(1) = 0`. For `Z ∼ μ` independent of the walk, `Z X_k` has the law of `X_{k+1}` (§1.1(b) and
`μ ∗ μ^{*k} = μ^{*(k+1)}`); by dominated
convergence (the terms are bounded by `|γ| + |Z|`) and telescoping,
`E φ(γZ) = φ(γ) + lim_j (E|γX_{n_j}| − |γ|)/n_j = φ(γ) + l`, using `E|X_n|/n → l` (§3.1) and
`|E|γXₙ| − E|Xₙ|| ≤ |γ|`. For each `γ`, `u_γ(x) = φ(γx) − φ(x)` is bounded by `|γ|` and harmonic,
since `E u_γ(xZ) = (φ(γx) + l) − (φ(x) + l)`; by the Liouville property it is constant, equal to
`u_γ(1) = φ(γ)`, so `φ` is additive. Taking `γ = 1`, `∫ φ dμ = E φ(Z) = l`. If `μ` is symmetric,
`∫ φ(g⁻¹) dμ = l` as well, while `φ(g⁻¹) = −φ(g)`, so `l = 0`. For the equivalences: §3.2 gives
`H(μ) < ∞`, and §5.2 makes `h > 0`, a nontrivial tail and the failure of the Liouville property
equivalent; positive speed excludes the Liouville property by the first statement, and the failure
of the Liouville property forces positive speed by the second statement of §5.2.

### Dependencies

§5.1 uses §§2.1, 3.1; §5.2 uses §§1.1, 2.3, 3.2, 4.1, 4.2, 5.1; §5.3 uses §§1.1, 3.1, 3.2, 5.2.

## Layer 6: Free groups

### 6.1 The simple random walk on a free group

Prove `walkSpeed_freeWalkStep`: on the free group of rank `k ≥ 2` with the step law giving mass
`1/(2k)` to each free generator and each inverse, the speed for the reduced word length is
`(k − 1)/k`, `h ≥ 2 log (k/√(2k − 1)) > 0`, and the walk does not have the Liouville property
(Lyons–Peres, (13.5) and the sentence after it, p. 429, for the speed `1 − 2/d` on the
`d`-regular tree; the entropy bound and the failure of the Liouville property are derived here).

*Needs:* §1.1, §2.2, §3.1, §5.2; KestenAmenabilityAndSpectralRadius §1.1, §3.1; Mathlib
`FreeGroup.norm_mul_le`.

**Checks.**
- `k = 2`: speed `1/2`, and `2 log (2/√3) = log (4/3) ≈ 0.2877`.
- `k = 1` (the integers) is excluded: there the speed is `0 = (k − 1)/k` but the walk has the
  Liouville property, and `2 log (1/√1) = 0`.
- Exact expectations for `k = 2`: `E|X_n| = 1, 3/2, 17/8, 21/8` for `n = 1, …, 4`, matching the
  recursion of the route with `p₁(1) = 0`, `p₂(1) = 1/4`, `p₃(1) = 0`.

Route. From a reduced word `x ≠ 1` with last letter `s`, a step lengthens the word unless it is
`s⁻¹`, so `E[|X_{n+1}| − |Xₙ| | Xₙ] = (k − 1)/k + (1/k) 1{Xₙ = 1}` and
`E|Xₙ| = n(k − 1)/k + (1/k) Σ_{j < n} p_j(1)`. The mass function of the step law is the coefficient
function of the free walk of the Kesten roadmap 3.1, so by §1.1(c) `p_j(1)` is its return
probability and `limsup p_j(1)^{1/j} = √(2k − 1)/k < 1` (as `k² − (2k − 1) = (k − 1)² > 0`); hence
`p_j(1) → 0`, the averages vanish and `E|Xₙ|/n → (k − 1)/k`, which is the speed by §3.1 (the
reduced word length is a length). By §2.2 and the same value of `ρ`,
`h ≥ 2 log (k/√(2k − 1)) > 0`. The support generates the group, so the walk is irreducible, and
`H(μ) = log (2k)`; §5.2 turns `h ≠ 0` into the failure of the Liouville property.

### Dependencies

§6.1 uses §§1.1, 2.2, 3.1, 5.2 and KestenAmenabilityAndSpectralRadius §§1.1, 3.1.

## Scope and ownership

This roadmap owns: the step kernel of a random walk on a countable group; the Avez entropy and its
properties; the speed for a length and the volume growth exponent of a finite generating family;
Avez's lower bound; the entropy criterion for the tail; the fundamental inequality; the pathwise
entropy; the correspondence between invariant functions and bounded harmonic functions of a Markov
chain on a countable space; the comparison of tail and invariant events for lazy chains; lazy
halving; the theorems of Kaimanovich, Vershik and Derriennic and of Karlsson and Ledrappier; and
the free-group example.

- Generality. The entropy, speed and Liouville theorems are stated for random walks on groups,
  not for the transitive Markov chains of Lyons and Peres; Layer 4 is stated, as in Lyons–Peres,
  for every Markov chain on a countable space. No consumer of these statements is known; the speed
  of the walk is listed under "Not treated here" in KestenAmenabilityAndSpectralRadius, which owns
  the spectral radius, its even-time limit (1.2) and the free-group value (3.1), all used here and
  not restated.
- Credited and not counted as new targets: 1.1, the multiplicative form of the pinned
  `TauCeti.Probability.hasLaw_markovChainLaw_partialSums`, and 3.1, proved in PaperLib on the space
  of steps. Both are stated here, on the path law and the convolution powers, as providers for
  later sections.
- SubadditiveAndMultiplicativeErgodicTheorems (Bastiaan Braams) owns Kingman's subadditive ergodic
  theorem, used in 3.3 through its sections 2.1 and 2.5 exactly as stated there.
- Already in the library: the Markov-chain path law and its Markov property, conditional entropy
  given a σ-algebra with its monotonicity and its limits along monotone σ-algebras (the toolbox of
  Lyons–Peres Lemma 14.5), convolution powers of measures, the lazy version of a kernel, the
  maximum principle for irreducible chains on a finite space, the Bernoulli-shift ergodic theorem,
  and the Choquet–Deny theorem (bounded uniformly continuous harmonic functions of an abelian walk
  with densely generating support are constant), which gives the Liouville property of abelian
  walks and is not restated.
- Not treated here: the almost-sure form `|Xₙ|/n → l` of the speed (owned outside, see Prior
  formalization); the Poisson boundary and its identification (Furstenberg and Kaimanovich
  criteria); the lamplighter groups and the dichotomy `d ≤ 2` (Lyons–Peres, Corollary 14.21); the
  Varopoulos–Carne bound and `h ≥ l²/2 + log (1/ρ)` (Lyons–Peres, Theorems 13.4 and 14.9(ii));
  non-amenable groups in general (Lyons–Peres, Theorem 14.48); transitive chains that are not
  random walks on groups.

**Prior formalization.**
- google-deepmind/formal-papers (Apache-2.0), PaperLib file
  `Probability/Ergodic/SublinearTracking.lean`, on the space of steps with the product law and the
  partial products `Group.mulRandomWalk`, for a length `len` with `len ≥ 0`:
  `MeasureTheory.subadditiveConstant_mulRandomWalk_nonneg` (the constant
  `inf_{n ≥ 1} E len(g₀ ⋯ g_{n−1})/n` is nonnegative) and
  `MeasureTheory.subadditiveConstant_mulRandomWalk_le_integral` (for a probability measure and a
  measurable `len`, the constant is at most `∫ len dμ`); for a probability measure and a measurable,
  subadditive, integrable `len` on a monoid with measurable multiplication,
  `MeasureTheory.ae_tendsto_len_mulRandomWalk_div` (almost-sure convergence of
  `len(g₀ ⋯ g_{n−1})/n` to the constant) and
  `MeasureTheory.tendsto_integral_abs_len_mulRandomWalk_div` (convergence in `L¹`); and
  `MeasureTheory.ae_tendsto_wordLength_mulRandomWalk_div`, the almost-sure form for a measurable
  integrable word length. With 1.1 they give 3.1; they have no entropy or harmonic functions.
- google-deepmind/formal-papers, PaperLib file `Probability/Ergodic/KingmanSubadditive.lean`,
  `Ergodic.ae_tendsto_div_subadditiveConstant`: for an ergodic map of a probability space and a
  sequence whose terms are integrable for `n ≥ 1`, subadditive along the map almost everywhere for
  `m, n ≥ 1`, and whose averaged integrals are bounded below, `F n/n` converges almost everywhere
  to the infimum of the averaged integrals; the route of 3.3 discharges these hypotheses.
- google-deepmind/formal-papers, PaperLib file `GroupTheory/Amenable/Growth.lean`,
  `Group.growthRate` and `Group.tendsto_wordGrowth_rpow_inv`: for any finite subset `S` of a group,
  the size of the set of products of `n` elements of `S ∪ S⁻¹ ∪ {1}`, to the power `1/n`,
  converges to its infimum over `n ≥ 1`; the first clause of 3.2 is the logarithmic form for the
  balls of Mathlib's word length.
- google-deepmind/formal-papers, PaperLib file
  `Probability/RandomWalk/ElectricalNetwork/Infinite.lean`,
  `ProbabilityTheory.HasLiouvilleProperty`: the Liouville property of a locally finite network
  with symmetric conductances, proved in `ElectricalNetwork/ExtremalLength.lean` for connected
  networks that are recurrent in the extremal-length sense; it has no entropy, speed or path-space
  σ-algebras.
- facebookresearch/atlas-lean, `MathlibExt/GroupTheory/GroupGrowth.lean`,
  `Group.Generators.growth`: the number of elements of Mathlib word length at most `n`, the same
  function as `growth` in 3.2 (written there with `Set.ncard`); and
  `MathlibExt/GroupTheory/FreeBasisGrowth.lean`, `FreeGroupBasis.growth_eq_geom`: its value for a
  finite free basis of rank at least two, the formula of the first Check of 3.2.
- sascha2718/lean-fractal-geometry, vendored ExactOverlaps (0BSD),
  `vendor/ExactOverlaps/SelfSimilar/RandomWalkEntropy.lean`,
  `ExactOverlaps.SelfSimilar.System.randomWalkEntropyRate`: subadditivity and the Fekete limit of
  the entropy of the word laws of a finite affine iterated function system on `ℝ` (finitely
  supported walks on the affine group of the line); its `Entropy/KaimanovichVershik.lean`
  (`finiteEntropy_convolution_increment_le`) and formal-papers-2024, `arxiv/2404.02244`
  (`entropyRV_add_add_sub_le`) prove the Kaimanovich–Vershik inequality for finitely supported laws
  on additive groups, which no route here uses.
- google-deepmind/formal-papers-2023 (Apache-2.0), `arxiv/2305.01354`,
  `WeightedDigraph.liouville_of_potential_zero`: bounded harmonic functions are constant on a
  locally finite connected weighted graph with a cocompact action of a nilpotent group, an
  instance of the Liouville property, not the correspondence of Layer 4 or Layer 5.
- nitromannitol/Lattice-Probability (Apache-2.0), `LatticeProb/Graph/CarneVaropoulos.lean`,
  `LatticeProb.Graph.heat_le_carneVaropoulos`: the Varopoulos–Carne bound for simple random walk on
  locally finite graphs with positive degrees.

## Exact supplier contracts

### From Mathlib

- `Subadditive.tendsto_lim`, `Subadditive.lim` (`Mathlib/Analysis/Subadditive.lean`): for a
  subadditive real sequence with `u n / n` bounded below, `u n / n` converges to its infimum over
  `n ≥ 1`. Used in 2.1, 3.1, 3.2.
- `MeasureTheory.tendsto_ae_condExp` (`Mathlib/Probability/Martingale/Convergence.lean`): Lévy's
  upward theorem for an integrable function and a filtration. Used in 4.1, 4.2.
- `MeasureTheory.Submartingale.ae_tendsto_limitProcess` (same file): almost-sure convergence of an
  `L¹`-bounded submartingale on a finite measure space. Used in 4.1.
- `ProbabilityTheory.Kernel.IsIrreducible` (`Mathlib/Probability/Kernel/Irreducible.lean`), with the
  counting measure. Used in 4.1, 5.2, 5.3, 6.1.
- `Group.Generators.wordLength`, `Group.Generators.wordLength_mul_le`,
  `Group.Generators.wordLength_inv` (`Mathlib/Geometry/Group/WordMetric.lean`). Used in 3.2, 5.3.
- `FreeGroup.norm`, `FreeGroup.norm_mul_le` (`Mathlib/GroupTheory/FreeGroup/Reduce.lean`). Used
  in 6.1.
- `MeasureTheory.Measure.dirac_one_mconv`, `MeasureTheory.Measure.add_mconv`,
  `MeasureTheory.Measure.mconv_add`, `MeasureTheory.Measure.mconv_smul_left`
  (`Mathlib/MeasureTheory/Group/Convolution.lean`) and `MeasureTheory.Measure.mconv_smul_right`
  (`Mathlib/MeasureTheory/Measure/WithDensity.lean`): `δ₁ ∗ ν = ν`, and convolution of s-finite
  measures is additive in each argument and commutes with scalars. Used in 5.1.
- `MeasurableSpace.invariants` (`Mathlib/MeasureTheory/MeasurableSpace/Invariants.lean`) and
  `MeasureTheory.Measure.infinitePi` (`Mathlib/Probability/ProductMeasure.lean`).

### From Tau Ceti

- `TauCeti.Probability.markovChainLaw` (`TauCeti/Probability/Process/MarkovChain.lean`): the path
  law of the chain with an initial law and a Markov kernel. Used throughout.
- `TauCeti.Probability.hasLaw_randomizedChain` (`TauCeti/Probability/MarkovChain/Simulation.lean`):
  independent noises with a common law, passed through measurable initial and transition maps whose
  images are the initial law and the kernel, have the chain's path law. Used in 1.1.
- `MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`
  (`TauCeti/Probability/MarkovChain/MarkovProperty.lean`): for a finite initial law and `f`
  integrable under the time-`n` chain, `E[f ∘ Sⁿ | X₀, …, Xₙ]` is almost surely the expectation of
  `f` from `Xₙ`. Used in 2.3, 4.1, 4.2.
- `TauCeti.Probability.shift` (`TauCeti/Probability/Process/PathLaw/Basic.lean`),
  `TauCeti.Probability.pathTail` (`TauCeti/Probability/Process/Tail/Basic.lean`),
  `TauCeti.Probability.invariants_shift_le_pathTail`
  (`TauCeti/Probability/Process/Tail/ShiftInvariant.lean`). Used in 2.3, 4.2, 5.2.
- `TauCeti.countablePartitionEntropy`, `TauCeti.countablePartitionEntropy_comp_le`,
  `TauCeti.countablePartitionEntropy_pair_le_add`
  (`TauCeti/InformationTheory/PartitionEntropy.lean`; the entropy of a function of a countable
  label is at most that of the label, and the pair bound for a probability measure and measurable
  countable labels). Used in 2.1, 5.1.
- `TauCeti.countablePartitionEntropy_id_compProd`
  (`TauCeti/InformationTheory/PartitionEntropy/CompProd.lean`): for a probability measure `w` on a
  countable space and a Markov kernel `κ`, `H(w ⊗ κ) = H(w) + ∫ H(κ(j)) dw(j)`. Used in 5.1.
- `TauCeti.sum_mul_log_div_le` (`TauCeti/Analysis/MeanInequalities/LogSum.lean`): the log-sum
  inequality `(Σ a) log ((Σ a)/(Σ b)) ≤ Σ a log (a/b)` on a finset, for `a ≥ 0` and `b > 0`. Used
  in 3.2, 5.1.
- `TauCeti.condExpCountablePartitionEntropy`, `TauCeti.condExpCountablePartitionEntropy_le`,
  `TauCeti.condExpCountablePartitionEntropy_anti`,
  `TauCeti.condExpCountablePartitionEntropy_comap_eq_conditionalPartitionEntropy`
  (`TauCeti/InformationTheory/CondExpPartitionEntropy/Countable.lean`). Used in 2.1, 2.3.
- `TauCeti.condExpCountablePartitionEntropy_pair`
  (`TauCeti/InformationTheory/CondExpPartitionEntropy/ChainRule/Countable.lean`): the countable
  chain rule, for a σ-algebra below the ambient one, a measurable first label and a null-measurable
  second label. Used in 2.3.
- `TauCeti.tendsto_condExpCountablePartitionEntropy_iInf`
  (`TauCeti/InformationTheory/CondExpPartitionEntropy/ReverseFiltration.lean`): for a probability
  measure, an antitone sequence of σ-algebras below the ambient one and a label of finite entropy,
  convergence to the conditional entropy given the intersection. Used in 2.3.
- `MeasureTheory.Measure.mconvolutionPower`, `MeasureTheory.Measure.mconvolutionPower_succ'`,
  `MeasureTheory.Measure.mconvolutionPower_add`, `MeasureTheory.Measure.mconvolutionPower_one`
  (`TauCeti/MeasureTheory/Group/Convolution/Power.lean`). Used in 1.1, 3.1, 5.1, 5.3.
- `MeasureTheory.Measure.ergodic_shift_infinitePi_const`
  (`TauCeti/Probability/Ergodic/Bernoulli/Shift.lean`): the shift is ergodic for the product of
  copies of a probability measure. Used in 3.3.
- `MeasureTheory.Measure.additiveWalk`, `TauCeti.Probability.hasLaw_markovChainLaw_partialSums`
  (`TauCeti/Probability/MarkovChain/RandomWalk.lean`): the additive step kernel, whose shape the
  step kernel here follows, and the partial-sum form of its path law for independent increments with
  a common law in a commutative additive monoid, credited in 1.1.
- `ProbabilityTheory.Kernel.lazyKernel`,
  `ProbabilityTheory.Kernel.inv_two_le_lazyKernel_apply_of_mem`
  (`TauCeti/Probability/Kernel/Lazy.lean`): the lazy version `x ↦ (δₓ + κ(x))/2` of a kernel, and
  its holding probability at least `1/2`. Used in 4.2, 5.2.
- `ProbabilityTheory.Kernel.transitionMatrix_mulVec`
  (`TauCeti/Probability/Kernel/Matrix/Transition.lean`) and
  `ProbabilityTheory.Kernel.transitionMatrix_mulVec_eq_self_iff`
  (`TauCeti/Probability/MarkovChain/FundamentalMatrix.lean`): on a finite space the transition
  matrix sends a function to its one-step expectation, and for an irreducible Markov kernel the
  functions it fixes are the constants. Quoted in a Check of 4.1.
- `MeasureTheory.Measure.apply_eq_of_forall_eq_integral_sub`
  (`TauCeti/MeasureTheory/Group/ChoquetDeny.lean`): the Choquet–Deny theorem, quoted in a Check of
  5.2.

### From TauCetiRoadmap.KestenAmenabilityAndSpectralRadius

- §1.1: `conv`, `convPow`, `returnProb`, `walkSpectralRadius`, copied verbatim in `Suggested.lean`.
- §1.2 (`tendsto_returnProb_two_mul_rpow`): for a nonnegative, summable, symmetric real function,
  `p_{2n}^{1/(2n)} → ρ`. Used in 2.2.
- §3.1 (`TauCetiRoadmap.KestenAmenabilityAndSpectralRadius.walkSpectralRadius_freeGroupStep`):
  `ρ = √(2k − 1)/k` for the simple walk on the free group of rank `k ≥ 1`. Used in 6.1.

### From TauCetiRoadmap.SubadditiveAndMultiplicativeErgodicTheorems

- §2.1 (`IsSubadditiveProcess`): almost-everywhere strongly measurable terms for `n ≥ 1` with
  `f (m + n) ≤ f m + f n ∘ T^m` almost everywhere for `m, n ≥ 1`.
- §2.5 (`IsSubadditiveProcess.ae_tendsto_rate_of_ergodic`): for an ergodic `T` of a probability
  space and a subadditive process with integrable terms, `f n / n` converges almost everywhere in
  `EReal` to the infimum of the averaged integrals. Used in 3.3, with `T` the shift on step
  sequences under the product law.

## References

- [LP] R. Lyons and Y. Peres, *Probability on Trees and Networks*, Cambridge University Press,
  2016; corrected version of 19 August 2026, authors' page
  <https://rdlyons.pages.iu.edu/prbtree/book.pdf>: §13.1, (13.5), p. 429; §14.1, (14.3),
  Exercise 14.3, Lemma 14.5, Proposition 14.6, Theorem 14.7, Theorems 14.9 and 14.10,
  pp. 471–477; §14.2, Proposition 14.12, Corollary 14.13, Example 14.15, Lemma 14.16,
  Proposition 14.17, Theorem 14.18, Lemma 14.19, Theorem 14.20, Proposition 14.22, pp. 477–483;
  Theorem 14.1, p. 470.
- A. Avez, Entropie des groupes de type fini, *C. R. Acad. Sci. Paris Sér. A* 275 (1972),
  1363–1366 (cited through [LP]).
- A. Avez, Croissance des groupes de type fini et fonctions harmoniques, in *Théorie ergodique*,
  Lecture Notes in Math. 532, Springer, 1976, 35–49 (cited through [LP]).
- Y. Derriennic, Quelques applications du théorème ergodique sous-additif, *Astérisque* 74 (1980),
  183–201 (cited through [LP]).
- Y. Guivarc'h, Sur la loi des grands nombres et le rayon spectral d'une marche aléatoire,
  *Astérisque* 74 (1980), 47–98 (cited through [LP]).
- V. A. Kaimanovich and A. M. Vershik, Random walks on discrete groups: boundary and entropy,
  *Ann. Probab.* 11 (1983), 457–490 (cited through [LP]).
- A. Karlsson and F. Ledrappier, Linear drift and Poisson boundary for random walks, *Pure Appl.
  Math. Q.* 3 (2007), 1027–1036 (cited through [LP]).
