# Roadmap: random walks conditioned to stay positive

**Summary.** Start a real random walk at `x ≥ 0`, with i.i.d. increments of mean zero and
variance `0 < σ² < ∞`. Given survival above or at zero to time `n`, the probability of
each fixed Borel prefix event converges to its probability under a Markov law. The
transition weights use the renewal function `R` of strict descending ladder heights.
Strict positivity after time zero uses weak descents and a different convention at zero.

For either convention let `m` be the mean first ladder depth of the indicated kind. The
chance of surviving through time `n` is asymptotic to `√(2/(πσ²)) m R(x)/√n` for each
fixed start. From zero, **at the conditioning horizon itself**, the position divided by
`σ√n` has a Rayleigh limit. We prove the corresponding uniform local limits on fixed
intervals for nonlattice steps and at individual admissible points for lattice steps of
maximal span. We also bound the probability of surviving and ending in a prescribed
interval when the barrier rises once. For example, from zero, staying nonnegative up to
`⌊n/2⌋`, then at least `y`, and finishing in `[y,y+1]` has probability of order `n^(−3/2)`
uniformly for `0 ≤ y ≤ √n` for a nonlattice walk.

For the resulting Markov chain `Y` under either convention and any nonnegative,
nonincreasing real function `f` on `[0,∞)`, the sum of `f(Yₙ)` over all times is finite
almost surely exactly when `∫₀^∞ y f(y) dy` is finite. In that case the expected sum
tends to zero as the start tends to infinity.

This builds on MarkovChainsAndRenewal and the free local limits of LocalLimitTheorems and
StableLocalLimitTheorems. Applications include the centered ancestral walk in a branching
random walk. Layer 1 fixes the record measures. Layer 2 builds the conditioned chain
and proves a convolution identity. Layer 3 derives survival and endpoint limits.
Layer 4 gives bounds at one barrier and at two successive levels, then studies
occupation sums and escape of the conditioned chain.

## Conventions

- Let `μ` be a Borel probability measure on `ℝ`. Write `Sⱼ = X₀ + ⋯ + Xⱼ₋₁`, `S₀ = 0`, on
  the product law of increments. Under `Pₓ` the position process is `Yⱼ = x + Sⱼ`. Write
  `P = P₀` and denote reflection of the increment law by `μ̂`. Time indices are natural
  numbers.
- **(F)** means square integrability of the identity under `μ`, zero integral and strictly
  positive second moment `σ²`. Assume (F) unless explicitly allowing any law.
- Use `B = [0,∞)` (closed) or `B = (0,∞)` (strict). Write `Cₙ` for the event `Yⱼ ∈ B` for
  `1 ≤ j ≤ n`, `qₙ(x) = Pₓ(Cₙ)`, `qₙ = qₙ(0)`. The complement `Bᶜ` is respectively
  `(−∞,0)` or `(−∞,0]`. Thus a **strict** survival test goes with a **weak** descending
  ladder. A hat on a quantity means the same construction for the reflected increments,
  with the same test.
- Probabilities in real estimates use `Measure.real`. Sum measures or integrate
  nonnegative functions in `ℝ≥0∞` before taking real values. All constants in inequalities
  are finite, strictly positive, and can depend on the law and boundary convention. Extra
  dependence is indicated in each statement. Uniform convergence means that for every
  `ε > 0` the absolute error is at most `ε` for all indicated arguments once `n` is
  sufficiently large.

## Layer 1: the killed walk and its record measures

### 1.1 Paths and killing

For any increment law and real start, use the product measure on `ℕ → ℝ` and Tau Ceti's
partial sums. Transfer the resulting position law to any measurable independent increments
with common law `μ` via the Markov law with initial mass at `x` and additive transition
kernel. Establish joint measurability in start and sample of the positions, finite
survival tests and tests with a prescribed barrier at each time. In particular, define
`splitWindow` as the event of closed survival through time `n`, with `Yⱼ ≥ y` for
`λn < j ≤ n` and `Yₙ ∈ [y+a,y+b]`. Both barrier estimates in Layer 4 use this event.

Prove the block splitting and reversal rules. Increment vectors on disjoint consecutive
blocks are independent. Reversing the order within each block preserves its law.
Negating the steps gives the reflected walk.

Construct the measurable subprobability kernels `Kₙ(x,A) = Pₓ(Cₙ, Yₙ ∈ A)`. Prove the
time-zero identity kernel, `K₁(x,A) = μ{z | x+z ∈ A ∩ B}`, and for all Borel `A`,

    Kₘ₊ₙ(x,A) = ∫ Kₙ(y,A) Kₘ(x,dy).

Give the integral rule for nonnegative Borel functions. For every `x ≥ 0` under (F), prove
`qₙ(x) > 0` for all finite `n` by taking all steps positive. Verify (F) for the fair sign
law, and preservation of (F) and `σ` by reflection.

*Needs:* Mathlib product measures, independence, kernels and integration; Tau Ceti partial
sums, independent product coordinates and additive walk law.

**Check.** For the fair sign law from zero the closed and strict tests both give
`q₁ = 1/2`. At time two they give `1/2` and `1/4`, respectively.

### 1.2 Successive ladder epochs

Write `T₀ = H₀ = 0`. Set `Tₖ₊₁` to the first `j > Tₖ` with `Sⱼ − S_{Tₖ} ∈ Bᶜ`, and
`Hₖ = −S_{Tₖ}` at finite epochs. An empty search gives `⊤` in `WithTop ℕ`, and all
following epochs are `⊤`. Use depth zero there. Ascending ladders are descending ladders
of the reflected walk. Thus heights in both directions take values in `ℝ≥0`.

For any law prove measurability of epochs and depths and the stopping-time property
in the filtration of steps observed before time `j`. Under (F) prove simultaneous almost
sure finiteness. The central limit theorem gives probability at least `1/2` of crossing any
given upper level. Intersect the decreasing events of ever crossing levels `1,2,…`.
Unboundedness above is a tail event, hence almost sure. Reflect for unboundedness below.
Apply the stopped-value independence and law theorems to the tail vector `j ↦ X_{s+j}`.
Its law does not depend on `s`, and the history at `s` sees only indices below `s`. Thus
the increments after the ladder epoch are independent of the stopped history and have the
original product law. Deduce that the pairs of successive time and depth increments are
independent and identically distributed with law that of `(T₁,H₁)`.

*Needs:* §1.1; Mathlib hitting times, filtrations, central limit theorem and Kolmogorov's
zero-one law; Tau Ceti independence at a stopping time.

### 1.3 Record measures, moments and renewal functions

At time `n` a descending record means `Sₙ − Sⱼ ∈ Bᶜ` for every `0 ≤ j < n`, including the
empty test at zero. For any increment law, prove by reversal that the record event and
`S₁,…,Sₙ ∈ Bᶜ` give the same measure of `Sₙ`. Under (F) enumerate the records by §1.2. If
`F` is the law of `H₁`, prove for Borel `A ⊆ [0,∞)`

    U(A) = ∑ₙ P(n is a descending record, −Sₙ ∈ A)
         = ∑ₖ P(Hₖ ∈ A) = F.renewalMeasure(A).

This includes the mass of the zeroth convolution power. Write `U⁺` for the ascending
record measure using comparisons in **B** (weak ascent for closed survival, strict ascent
for strict survival). Prove the following.

1. `F{0} < 1` since a negative first step has positive probability. In each direction the
   weak height law is `ζ δ₀ + (1−ζ) F_strict`, where `ζ` is the probability of a zero weak
   height. Restart at a tie to identify the positive-gap law, hence
   `U_weak = U_strict/(1−ζ)` by Tau Ceti’s positive-gap formula. The two directions have
   the same `ζ` by reversing a path returning to zero for the first weak record, with
   intermediate times strictly on the other side.
2. Prove `0 < m = E H₁ < ∞`. By reversal, `U⁺` counts the visits of `S` before `T₁`,
   including time zero. With `X` of law `μ`, `m = ∫ E[(−X−z)⁺] U⁺(dz)` by splitting at the
   last step. Bound the mass of each unit interval by the mass of `[0,1]` and sum. For
   fixed `X` the sum of the suprema is at most `X⁻(1+X⁻)`.
3. If `L` is the first `j ≥ 1` with `Sⱼ ∈ B` and `a = E S_L`, prove `ma = σ²/2`.
   Split a walk at its **last** maximum in the closed case and **first** maximum in the
   strict case. The prefix ends at an ascending record and the suffix, relative to its
   start, stays in `Bᶜ`. Reversal and the two renewal series give, for `0 < z < 1`,

       1 − z E exp(itX) = (1 − E[z^L exp(itS_L)]) (1 − E[z^T₁ exp(−itH₁)]).

   Indeed the unrestricted series of endpoint characteristic functions factors into two
   record series, each geometric in the first epoch-height transform. Let `z ↑ 1` by
   domination, divide by `t²` and let `t → 0`. The two factors need just their first moments.
4. Set `R(x) = 0` for `x < 0`, `R(0) = 1`, and for `x > 0` use `U([0,x])` in the closed
   case and `U([0,x))` in the strict case. Prove finiteness before conversion to real,
   measurability, monotonicity, `R(x) / x → 1/m` at positive infinity and
   `c(1+x) ≤ R(x) ≤ C(1+x)` for `x ≥ 0`. Apply the elementary renewal theorem, squeezing
   the open endpoint between the closed values at `x−1` and `x` for large `x`. For closed
   survival the formula at zero agrees with `U({0})`.

See [CC] §3.2, (3.5)–(3.12), [BM] Appendix A and [S] (A.1)–(A.5). In [A] (2.11)–(2.13) the
descending record positions have the opposite sign to our depths.

*Needs:* §§1.1–1.2; Mathlib characteristic functions, Taylor expansion, Tonelli and
dominated convergence; Tau Ceti renewal measure, local renewal bound, positive-gap formula
and elementary renewal theorem.

**Check.** For fair signs the strict downward depth is one. The weak depth is equally
likely to be zero or one. Thus `R(x) = 1 + ⌊x⌋` for closed survival and `R(x) = 2⌈x⌉` for
strict survival at `x > 0`. Using the closed interval for the weak renewal measure at zero
would give two.

## Layer 2: conditioning and fluctuation identities

### 2.1 Harmonicity

For either test prove for every `x ≥ 0` and every `n` that `∫ R(y) Kₙ(x,dy) = R(x)`,
including integrability. This is [BM], Lemma A.2, and [CC], Lemma 3.1 with the
normalizations of §1.3.

For one step, expand the renewal function at the new position using the reversed records.
The result is the sum over `j ≥ 0` of the probabilities that `S₁,…,Sⱼ ∈ Bᶜ` and
`x + Sⱼ₊₁ ∈ B`, by treating the extra increment as the last one. Terms with `Sⱼ₊₁ ∈ B` sum
to one by finite first entrance. The other terms give precisely the positive-time part of
`R(x)`. Iterate the kernel identity and deduce that `R(Yₙ) 1_{Cₙ}` is a martingale.

*Needs:* §§1.1–1.3; Mathlib conditional expectation and martingales.

### 2.2 Doob transform

Construct the Markov kernel `Q(x,dy) = R(y) K₁(x,dy)/R(x)` for `x ≥ 0`, extended by `δₓ`
for negative starts. Construct the path law `Pₓ↑` on `ℕ → ℝ` starting at `x ≥ 0` with
kernel `Q`. Prove that for each nonnegative Borel test `f` of a position prefix,

    Eₓ↑ f(Y₀,…,Yₙ) = Eₓ[f(Y₀,…,Yₙ) 1_{Cₙ} R(Yₙ)] / R(x).

Give uniqueness from these prefix laws and simultaneous almost sure membership in `B` at
every positive time. This is the transform in [S] §4.2, (4.4), with the renewal example in
§4.7 for the closed case. Translating the walk by the barrier height implements a constant
lower barrier other than zero.

*Needs:* §1.1, §1.3, §2.1; Mathlib kernels and densities; Tau Ceti Markov path law and
prefix recursion.

**Check.** From zero with fair signs the first step is up in both chains. From one the
chance of a step down is `1/4` in the closed chain and zero in the strict chain.

### 2.3 A convolution identity for the killed endpoint

Let `Dₙ = Kₙ(0,·)`, `Gₙ = law(Sₙ)`, `Mₙ = max_{0≤j≤n} Sⱼ`. The first identity is for any
increment law and the second uses (F).

    n Dₙ = ∑_{k=1}ⁿ D_{n−k} ∗ (Gₖ restricted to B),
    E Mₙ = ∑_{k=1}ⁿ E[Sₖ⁺]/k.

Compare the strict case in [C] §3.1 before (3.1), grouping ladder terms by time. Write
`J` for the analogue of `D` with `Bᶜ` in place of `B`. Use Cauchy products of sequences
of finite measures, convolving in space. Write `(δD)ₙ = n Dₙ`. By the maximum split of
§1.3, `G = DJ` for any law. Write `P⁺,P⁻` for `G` restricted to `B,Bᶜ` respectively at
positive times, both zero at time zero. By independence and the product rule,

    G(P⁺ + P⁻) = δG = (δD)J + D(δJ).

Induct simultaneously on `n` for `δD = DP⁺`, `δJ = JP⁻`. Cancel common lower-index terms
to get `n Dₙ + n Jₙ = (DP⁺)ₙ + (JP⁻)ₙ`. Restrict to the two disjoint half-lines, each
closed under addition.

For the second identity let `d,b` denote the masses and first moments of `D`, and `p,a`
those of `P⁺`. Then `δd = dp` and `δb = bp + da`. Put `c₀ = 0`, `cₖ = aₖ/k` at positive
times. By the product rule `dc` satisfies the same recursion and initial condition as
`b`. Thus `b = dc`. Convolving both sides with the masses of `J` gives the expected
maximum on the left by the same split, and the partial sums of `c` on the right.

*Needs:* §§1.1–1.3; Mathlib convolution, finite sums and integration.

## Layer 3: survival and endpoint limits

### 3.1 Survival, fixed prefixes and the endpoint at the horizon

For both tests put `θ = m √(2/(πσ²))`. Prove the following limits.

1. For fixed `x ≥ 0`, `√n qₙ(x) → θ R(x)`, and for every `x ≥ 0, n ≥ 1`,
   `√n qₙ(x) ≤ C(1+x)`. Apply also to the reflected law to obtain the upper-barrier result
   with `max Sⱼ ≤ x` in the closed case. See [BM] Lemma 2.3 and [A] (2.7), (2.14)–(2.15)
   for closed survival. The strict version follows by the same argument with the other
   choice of maximum.
2. For every fixed `x ≥ 0`, `k` and Borel event `E` of `(Y₀,…,Yₖ)`, `Pₓ(E | Cₙ) → Pₓ↑(E)`
   as `n → ∞`.
3. From zero, under `P(· | Cₙ)`, the law of `Sₙ/(σ√n)` tends weakly to the Rayleigh law
   `χ₂` of scale one, with density `g(t) = max(t,0) exp(−t²/2)`. Use bounded continuous
   tests. Compare [C] (1.3) for strict survival.

**Survival route.** The central limit theorem and bounded second moments of the normalized
sums give `E[Sₖ⁺]/√k → σ/√(2π)`. By §2.3, `E Mₙ ∼ σ√(2n/π)`. The expected number `Aₙ` of
ascending records of the matched kind through `n`, including zero, is `∑_{j=0}ⁿ qⱼ` by
reversal. The expected sum of the ascending height increments through the **next** record
after `n` is `a Aₙ`, since each such increment is included according to the preceding
epoch. This random sum equals `Mₙ` plus the final increment. For each `b > 0` its expected
excess is bounded by `b + Aₙ E[S_L 1_{S_L>b}]`. Thus `E Mₙ/Aₙ → a`, and §1.3 yields
`Aₙ ∼ 2θ√n`.

For positive `x`, split at the first minimum for closed survival and the last for strict
survival. The sum `∑_{j=0}ⁿ qⱼ(x)` is `∑_{i=0}ⁿ pᵢ(x) A_{n−i}`, where `pᵢ(x)` counts the
descending record at time `i` with depth at most `x` or strictly less than `x`,
respectively. These masses sum to `R(x)`. Divide by `Aₙ` and use dominated convergence.
The same formula bounds the sum by `R(x) Aₙ`. Monotonicity in time gives the uniform
bound. Take difference quotients between `n` and `⌊(1±ε)n⌋`, then let `ε ↓ 0`, to obtain
the pointwise limit. For the prefix limit integrate `1_{Cₖ} q_{n−k}(Yₖ)/qₙ(x)` against the
event and use domination by a constant times `1+|Yₖ|` for large `n`.

**Endpoint route.** Write `Fₙ` for the conditional scaled endpoint law and take `F₀ = δ₀`.
By centering, splitting on the first exit through time `n` gives
`E[Sₙ 1_{Cₙ}] = E[H₁ 1_{T₁≤n}] ≤ m`. Hence the `Fₙ` have uniformly bounded first moments.
By §2.3, `Fₙ` mixes laws of

    √s Uⱼ + √(1−s) Vₖ,     j = n−k,  s = j/n,  1 ≤ k ≤ n,

with independent `Uⱼ` of law `Fⱼ` and `Vₖ` of law `Sₖ/(σ√k)` given `Sₖ ∈ B`. The weights
are `qⱼ P(Sₖ ∈ B)/(n qₙ)`. By the survival limit, the central limit theorem and Riemann
sums they converge in the variable `s` to `ds/(2√s)`. The weights with `j ≤ εn` have total
mass `O(√ε + 1/√n)`, those with `k ≤ εn` have mass `O(ε)`.

Replacing `Uⱼ` by a Rayleigh variable and `Vₖ` by a standard half-normal in the limiting
mixture gives the Rayleigh law. Verify by convolution, using for `0 < u < t` the identity

    ∫₀¹ u exp(−u²/(2s) − (t−u)²/(2(1−s))) / √(2π s³(1−s)) ds = exp(−t²/2).

Substitute `r = √((1−s)/s)` then `v = ur − (t−u)/r`, cancelling the odd part of the
Jacobian. Integrate in `u` from zero to `t`. Compare [C] (4.7) and Appendix B. For
convergence, take the supremum of the expectation error against `1`-Lipschitz functions
vanishing at zero. This error is bounded by the first moments. Replacing `Vₖ` costs `o(1)`
in the mixture by the central limit theorem and bounded second moments (truncate tails,
then approximate Lipschitz tests on a compact interval by a finite net). Replacing the
mixing law costs `o(1)` by the common modulus `C√|s−s'|` of these tests integrated against
fixed inputs. The remaining errors for `Fⱼ` have coefficients the weights times `√s`, of
limiting sum `1/2`. The limsup is therefore zero. Truncation and piecewise linear
approximation give the bounded continuous tests.

*Needs:* §§1.1–1.3, §§2.1–2.3; Mathlib central limit theorem, dominated convergence and
real integration; Tau Ceti chi law and density.

### 3.2 Nonlattice local limit

Assume `¬ μ.IsLatticeLaw`, meaning that no coset `c+dℤ`, `d > 0`, carries the law. For
either test and each fixed `h > 0`, prove uniformly for real `r` with `bₙ = σ√n`,

    bₙ P(Sₙ ∈ [r,r+h) | Cₙ) − h g(r/bₙ) → 0.

This specializes [C] Theorem 1 for strict survival to finite variance. For closed
survival see the application in [S], proof of Lemma A.7.

Use the convolution identity of §2.3. In the conditional expression the terms have
coefficients `qⱼ/(n qₙ)`, `j = n−k`, against `Fⱼ` and the **unconditional** increment sum
of length `k` restricted to `B`. By the free concentration bound the scaled contribution
for `min(j,k) ≤ εn` is bounded by `Cₕ ∑ 1/√((j+1)k)` over those indices, hence
`Oₕ(√ε + 1/√n)` for small `ε`. On the remaining indices use Stone's theorem. For a scaled
location `r/bₙ → t` and `j/n → s ∈ (0,1)`, the free window multiplied by `bₙ`, integrated
against `Fⱼ`, tends to

    h ∫ 1_{√s u < t} φ((t−√s u)/√(1−s)) g(u) du / √(1−s),

where `φ` is the standard normal density. Indeed the sign test can cut the window only
near `√s u = t`, a null boundary in the limit. Changing a free closed endpoint to an open
one costs uniformly `o(1)` after scaling by applying Stone's theorem with arbitrarily
small fixed widths. For `r/bₙ → ±∞` use tightness of `Fⱼ` and decay of `φ`. These
sequential arguments give uniformity by subsequences on the compact middle range of `s`.
Sum there with limiting weight `ds/√s`, send `ε ↓ 0`, and use the integral in §3.1.

*Needs:* §2.3, §3.1; StableLocalLimitTheorems §3.1, §4.1; Tau Ceti lattice laws; Mathlib
convergence in distribution and integration.

### 3.3 Lattice local limit

Assume `μ` is carried by `c+dℤ` with `d > 0` maximal among all such spans allowing any
shift. For either test prove uniformly over `r = nc+dk`, `k ∈ ℤ`,

    bₙ P(Sₙ = r | Cₙ) − d g(r/bₙ) → 0.

Use the argument of §3.2 with point probabilities. The difference between an admissible
endpoint and the prefix position lies on the correct coset for the remaining sum. Apply
the free real-lattice local limit with this same shift and span, keeping the original
positions for testing the barrier. See [C] Theorem 2 for strict survival and span one, and
[CC] Proposition 4.1 for the lattice bridge notation.

*Needs:* §2.3, §3.1; LocalLimitTheorems §1.5; Mathlib convergence in distribution and
integration.

**Check.** For fair signs `c = 1`, `d = 2`. At odd times the mass at each even integer is
zero. Using span one would predict positive scaled mass along even integers nearest `√n`.

## Layer 4: barrier estimates

### 4.1 Upper bounds at one level and after a rise

Use closed survival. For nonnegative starts, `[0,r]` and `(−∞,r]` give the same killed
mass even at time zero. For `n ≥ 1` put `w(t) = min(1+t,√n)` for `t ≥ 0`. Prove for all
`x,r ≥ 0`

    Kₙ(x,[r,r+1]) ≤ C w(x) w(r) / n^(3/2),
    Kₙ(x,[0,r])   ≤ C w(x) w(r)² / n^(3/2),
    Eₓ[|Yₙ−x| 1_{Cₙ}] ≤ C(1+x).

For each `0 < λ < 1`, all `x,y ≥ 0`, `0 ≤ a ≤ b` and `n ≥ 1`, prove

    Pₓ(Cₙ, Yⱼ ≥ y for λn < j ≤ n, Yₙ ∈ [y+a,y+b])
       ≤ Cλ (1+x)(1+b−a)(1+b) / n^(3/2).

At `y = 0` this gives the single-barrier interval bound. See [S] (A.9) and Lemmas A.1–A.4,
and [A] (2.8)–(2.9). The latter includes the split time when integral, which only shrinks
the event.

For the first estimate impose survival on the first third and reverse and negate the last
third, which must stay above `−r−1`. The free middle block must land in a translate of a
unit interval determined by the two outer blocks. Apply §3.1 to the outer blocks and the
concentration bound to the middle. Sum unit windows for the cumulative bound, using
survival alone when `1+r ≥ √n`. The absolute moment follows from §2.1 and the two-sided
growth of `R`. For the rise, take both outer blocks of length `⌊(1−λ)n/3⌋`. The reversed
block now stays above `−b`. Cover the middle target by at most `1+⌊b−a⌋` unit windows.
Increase constants for the finitely many times at which an outer block is empty.

*Needs:* §1.1, §1.3, §2.1, §3.1; StableLocalLimitTheorems §4.1.

### 4.2 Green measure

For closed survival, `x ≥ 0` and nonnegative Borel `f`, prove

    ∑ₙ ∫ f(t) Kₙ(x,dt) = ∫_{[0,x]} U(dy) ∫ U⁺(dz) f(x−y+z).

Split at the first minimum and sum over the two independent blocks by Tonelli. The prefix
contributes a strict descending record of depth at most `x`, the suffix a nonnegative
path, hence by reversal a weak ascending record. This is [BM] Theorem A.3 with the weak
ascending measure retaining the tie factor. Deduce [S] Lemma A.5 for all `r ≥ 0`,

    ∑ₙ Kₙ(x,[0,r]) ≤ C(1+r)(1+min(r,x)).

Indeed only `y ∈ [max(0,x−r),x]` and `z ∈ [0,r]` contribute.

*Needs:* §§1.1–1.3; Mathlib Tonelli; Tau Ceti local renewal bound.

### 4.3 Lower bounds after a rise

There is a width `h > 0` depending only on the law such that, for each `A > 0` and
`0 < λ < 1`, there are `c > 0` and `n₀ ≥ 1` with

    P(Sⱼ ≥ −v for 1 ≤ j ≤ λn, Sⱼ ≥ u for λn < j ≤ n, Sₙ ≤ u+h)
       ≥ c(1+v) / n^(3/2)

for `n ≥ n₀` and `0 ≤ u,v ≤ A√n`. For a nonlattice law prove this for every fixed `h > 0`,
allowing the constants to depend on `h`. These are [S] Lemma A.10 and its small-window
refinement. At `λ = 1/2, v = 0, h = 1` the refinement gives [A] (2.10) for all
sufficiently large times. A lower bound at every time would fail even at `n = 1, u = 0`
for the centered nonlattice law uniform on `{−2,−√2,2,√2}`.

Follow [S] Lemmas A.7–A.10. Take `δ = h/2`, choosing `δ` larger than the maximal span in
the lattice case. For any fixed `0 < a ≤ b` and `D > 0`, first prove, eventually uniformly
for `a√n ≤ r ≤ b√n` and `0 ≤ v ≤ D√n`,

    P(min_{j≤n} Sⱼ ≥ −v, Sₙ ∈ [r,r+δ)) ≥ c(1+v)/n.

At `v = 0` use §§3.1–3.3. Split at the first minimum as in §3.1, keeping records of depth
at most `v` through time `⌊n/2⌋`. The remaining window begins at `r` plus that depth and
is still in a compact positive range after scaling. The expected number of retained
records is at least `c'(1+v)`. Indeed for bounded `v` count time zero. For large `v`
choose `0 < η ≤ 1` small enough that §3.1 gives probability at least `3/4` of going below
`−ηv` by `⌊n/2⌋`. For `k = ⌊ηv/(4m)⌋`, Markov's inequality gives `P(Hₖ ≤ ηv) ≥ 3/4`.
Together these events force `k` retained records.

Finally split at `⌊λn⌋`. Require the first block to end in `[u+z,u+z+δ)` above barrier
`−v` and the reversed negated second block to stay nonnegative and end in `[z−δ,z)`. The
resulting endpoint is between `u` and `u+h`. Sum these independent products over a grid of
spacing `δ` between `√n` and `2√n`, using the preceding estimate for both laws.

*Needs:* §§1.1–1.3, §§3.1–3.3; MathematicalStatisticsHigherOrderAndResampling §3.1;
Mathlib Markov's inequality.

### 4.4 Uniform endpoint limit for small starts

For closed survival and any nonnegative sequence `rₙ = o(√n)`, prove for each bounded
continuous `f : ℝ → ℝ`, uniformly in `0 ≤ x ≤ rₙ`,

    (√n / R(x)) ∫ f(y/(σ√n)) Kₙ(x,dy) → θ ∫ f(t) g(t) dt.

This is [AS] (2.10)–(2.12), including uniform survival by taking the constant one. Split
at the first minimum as in §3.1. For fixed `0 < ε < 1` the contribution of times `i ≥ εn`
tends uniformly to zero. Indeed by reversal and §4.1 for the reflected walk,
`pᵢ(x) ≤ C(1+x)² i^(−3/2)`. Multiply by `q_{n−i} ≤ C/√(n−i+1)`, sum and normalize to get a
bound `C(ε,f)(1+rₙ)/√n`. The tail `∑_{i≥εn} pᵢ(x)/R(x)` has the same order. For earlier
records the remaining walk starts within `[0,rₙ]` of the barrier after translation and has
length between `(1−ε)n` and `n`. Apply the zero-start limit to its **increments**
constrained above their starting level. The translation divided by `σ√n` tends uniformly
to zero. Use tightness and uniform continuity on compact sets and let `ε ↓ 0` to remove
the change of scale.

*Needs:* §1.3, §3.1, §4.1; Mathlib integration.

### 4.5 An integral test for occupation sums

Use the Doob chain of §2.2 under either convention. For any `x ≥ 0` write
`Gₓ(A) = ∑ₙ Pₓ↑(Yₙ ∈ A)`, including time zero. Prove the bounds

    Gₓ([0,r]) ≤ C(1+r)² (1+min(x,r))/(1+x)     for all r ≥ 0,
    Gₓ([0,r]) ≥ c r²                            for r sufficiently large given x.

The constants are independent of the start. For the upper bound apply §2.2, bound the
endpoint weight by `C(1+r)/(1+x)` using §1.3 and use §4.2. The strict killed measures
are dominated by the closed ones before the change of measure.

For the lower bound, fix `x`. By §3.1 the killed mass is at least `c₁(1+x)/√n` for
all sufficiently large `n`. The bound on `Kₙ(x,[0,r])` in §4.1 at `r = δ√n` removes
at most a quarter of this lower bound for small fixed `δ > 0` and large `n`. Above
`A√n`, use the absolute moment bound of §4.1 divided by `A√n−x` to remove at most
another quarter for large fixed `A`. These upper bounds again cover strict killing.
On the remaining interval the Doob weight is at least `c₂ δ√n/(1+x)`. Thus
`Pₓ↑(Yₙ ≤ A√n)` is bounded below by a common positive constant for all sufficiently
large `n`. Sum up to `⌊(r/A)²⌋`.

Let `f : ℝ → ℝ` be Borel, nonnegative and nonincreasing on `[0,∞)`. Put
`I = ∫₀^∞ y f(y) dy` and `S = ∑ₙ f(Yₙ)`, allowing infinity. Prove the following.

1. If `I < ∞`, then `Eₓ↑ S < ∞` for every `x ≥ 0` and `Eₓ↑ S → 0` as `x → ∞`.
2. For every `x ≥ 0`, almost surely `S = ∞` if and only if `I = ∞`.

See [BM] Lemma 5.2 for the first result with closed survival, and [Ch] Proposition 2.6
for the second with strict survival from zero. The following argument gives both
conventions and all starts.

Integrate the visit bounds over the superlevel sets `{y ≥ 0 | f(y) > t}`, for
`0 < t < f(0)`. These are initial intervals. The integral of their squared lengths is
`2I` by Tonelli. The upper bound tends to zero for each finite length and is dominated
by a constant times one plus the squared length. This proves the first assertion by
dominated convergence.

For `I = ∞`, truncate `f` to `[0,b]` and write `S_b, I_b` for the resulting sum
and integral. The same argument gives `sup_z E_z↑ S_b ≤ C(f(0)+I_b)` over `z ≥ 0`,
and `Eₓ↑ S_b ≥ c' I_b − Cₓ f(0)` with `c' > 0` independent of `x`. Indeed, each
superlevel interval of sufficiently large length `r` contains `[0,r/2]`, and the
remaining squared lengths are bounded in terms of `x`. Order pairs of times and apply
the Markov property at the earlier time to obtain

    Eₓ↑[S_b²] ≤ 2 (Eₓ↑ S_b) sup_{z≥0} E_z↑ S_b.

For `Eₓ↑ S_b > 0`, Cauchy–Schwarz gives

    Pₓ↑(S_b ≥ Eₓ↑ S_b / 2) ≥ (Eₓ↑ S_b)² / (4 Eₓ↑[S_b²]).

Since `I_b → ∞`, this is bounded below by a common `p > 0` for all sufficiently
large `b` given `x`. Thus `Pₓ↑(S ≥ M) ≥ p` at every finite threshold `M`, and
`Pₓ↑(S = ∞) ≥ p` for every start. Removing a finite prefix preserves divergence,
so for every prefix event `E`, the Markov property gives
`Pₓ↑(E ∩ {S = ∞}) ≥ p Pₓ↑(E)`. For the Markov property on the whole future, iterate
the prefix recursion of §2.2 on cylinders and extend by uniqueness of measures.
For each positive integer `M`, take `E` to be the event that the sum up to time
`k` is at most `M`. As `k` increases these events decrease to `{S ≤ M}`, so
continuity from above gives `0 ≥ p Pₓ↑(S ≤ M)`. Take the union over `M`.

*Needs:* §1.3, §2.2, §3.1, §§4.1–4.2; Tau Ceti Markov path kernel and prefix recursion;
Mathlib Tonelli, dominated convergence, Cauchy–Schwarz and continuity of measures.

**Checks.** With fair signs from zero, the indicator of zero gives expected sum two for
closed survival by §4.2 and the weak ascending renewal mass at zero. Strict survival
gives one, from time zero alone. For either chain, `f(y) = (1+y)⁻²` on the half-line
gives almost sure divergence. Changing the exponent to `−3` gives `I = 1/2`.

### 4.6 Escape above logarithmic curves

For either Doob chain and any start `x ≥ 0`, prove that almost surely, for every
`a > 0`, eventually `Yₙ > a log n`. By §§1.3, 2.2 and the cumulative estimate of
§4.1, for `r ≥ 0` and `n ≥ 1`,

    Pₓ↑(Yₙ ≤ r) ≤ C (1+r)³ / n^(3/2).

Use the closed killed measure for the upper bound under both conventions. Take
`r = a log n` for positive integer `a`. The bound is eventually at most `n^(−5/4)`.
Apply Borel–Cantelli and intersect these probability-one events. Taking `a > 2`
makes `√n exp(−Yₖ/4)` tend to zero uniformly over `n/2 < k ≤ n`, as needed
for [BM], p. 17, claim b.

*Needs:* §1.3, §2.2, §4.1; Mathlib logarithm growth, summability and Borel–Cantelli.

## Scope and ownership

This roadmap treats killing, ladder renewal and conditioning for real walks under (F).
RandomWalkFluctuationTheory §§1.1–1.4 treats the fair integer walk including ballot counts.
ContinuumRandomTrees §5.3 uses weak records of a skip-free walk in a height-process argument.
RuinTheory and LindleyRecursionAndQueueRuinDuality treat passage and workload questions.
StableLocalLimitTheorems §4.2 concerns first passage for left-continuous walks. The results
here require neither a density for nonlattice steps nor a functional invariance principle.

## Exact supplier contracts

### From Mathlib

Use `Measure.infinitePi`, `iIndepFun`, `HasLaw`, `IdentDistrib`,
`MeasureTheory.hittingAfter`, `IsStoppingTime`, `ProbabilityTheory.Kernel`,
`IsMarkovKernel`, restrictions, convolution, densities, conditional expectation, Tonelli
and dominated convergence. Use
`ProbabilityTheory.measure_zero_or_one_of_measurableSet_limsup_atTop` for independent step
σ-fields, `tendstoInDistribution_inv_sqrt_mul_sum_sub` for i.i.d. square-integrable
variables, and `iteratedDeriv_charFun_zero` for the characteristic-function expansions
with finite first or second moment. Real integration includes changes of variables and
Riemann sums. For §§4.5–4.6 use the integral Cauchy–Schwarz inequality, continuity
from above of finite measures, logarithms dominated by positive powers, summable
inverse powers of exponent greater than one and the first Borel–Cantelli lemma.

### From Tau Ceti

- `TauCeti.Probability.partialSum`, `iIndepFun_eval_infinitePi` and
  `hasLaw_markovChainLaw_partialSums` for independent measurable steps. `markovChainLaw`,
  `markovChainLaw_map_prefix_succ_eq_compProd` and `Measure.eq_markovChainLaw` for the law
  of the transformed process. In §4.5 use `Kernel.markovChainKernel_apply` for the
  measurable dependence of the chain law on its start. At almost surely finite epochs use
  `IsStoppingTime.hasLaw_stoppedValue_of_countable_range` and
  `IsStoppingTime.indep_stoppedValue_of_countable_range` on tails independent of the past.
- The ordinary renewal API of MarkovChainsAndRenewal for a probability law on `ℝ≥0` with
  mass at zero less than one. Use `Measure.renewalMeasure`, `renewalMeasure_Iic_lt_top`,
  `renewalMeasure_Icc_add_le`, `renewalMeasure_Iic`,
  `renewalMeasure_eq_inv_smul_cond_compl_zero` and `tendsto_renewalFunction_div`. The
  renewal function omits the initial unit mass.
- `TauCeti.Probability.chiMeasure 2 1` and `chiPDFReal 2 1` give the Rayleigh law and
  density. Use `Measure.IsLatticeLaw` for real increments.

### From LocalLimitTheorems

In §1.5 use (F) and maximal span. Free masses scaled by `√n/d` have Gaussian profile of
variance `σ²`. Multiplying by `σ` gives the standard normal density at `r/(σ√n)`.

### From StableLocalLimitTheorems

Use §3.1 for the uniform closed-interval theorem at each fixed positive width for
nonlattice increments, and §4.1 for the uniform upper bound at any fixed positive width
for either type of law. In both, (F) gives the domain-of-attraction hypothesis by the
central limit theorem with norming `σ√n` for `n ≥ 1` (one at zero), zero centering, and
standard normal limit with density `φ`.

### From MathematicalStatisticsHigherOrderAndResampling

Use §3.1 for existence of a maximal span for a nondegenerate real lattice law.

## References

- [S] Zhan Shi, [Branching Random Walks](https://igor-kortchemski.perso.math.cnrs.fr/MAP575/docs/brw.pdf),
  MAP575 version, 2015, §§4.2, 4.7 and Appendix A, printed pp. 129–138.
- [A] Élie Aïdékon, [Convergence in law of the minimum of a branching random walk](https://arxiv.org/abs/1101.1810v6),
  v6, pp. 6–7, (2.7)–(2.15).
- [AS] Élie Aïdékon and Zhan Shi, [The Seneta–Heyde scaling for the branching random walk](https://arxiv.org/abs/1102.0217v4), v4, §2.2, pp. 7–8.
- [BM] Pierre Boutaud and Pascal Maillard, [A revisited proof of the Seneta-Heyde norming for branching random walks under optimal assumptions](https://arxiv.org/abs/1902.05330v3),
  v3, Proposition 2.2, Lemmas 2.3 and 5.2, pp. 13–17 and Appendix A.
- [Ch] Xinxin Chen, [A necessary and sufficient condition for the non-trivial limit of the derivative martingale in a branching random walk](https://arxiv.org/abs/1402.5864v1),
  v1, §2.3, Proposition 2.6, p. 7.
- [C] Francesco Caravenna, [A local limit theorem for random walks conditioned to stay positive](https://arxiv.org/abs/math/0406182v2),
  v2, Theorems 1 and 2, §§3.1, 4 and Appendix B.
- [CC] Francesco Caravenna and Loïc Chaumont, [An invariance principle for random walk bridges conditioned to stay positive](https://arxiv.org/abs/1204.6148v2),
  v2, §3.2 and Proposition 4.1.
