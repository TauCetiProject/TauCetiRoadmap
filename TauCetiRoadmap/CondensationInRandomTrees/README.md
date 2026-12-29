# Roadmap: condensation in random trees

**Summary.** How much of a large tree's total outdegree can one vertex carry?
And what does a neighbourhood of the root reveal about that vertex? Consider
a plane Bienaymé–Galton–Watson (BGW) tree conditioned to have exactly $n$ vertices.
Let $p_k$ be its offspring probabilities, $m$ their mean, and $\Delta_1,\Delta_2$
the two largest outdegrees, counting ties. If $m<1$ and
$p_k\sim L(k)k^{-1-\theta}$ with $\theta>1$ and $L$ measurable and slowly varying,
the first goal is

$$
\left(\frac{\Delta_1}{n},\frac{\Delta_2}{n}\right)
\xrightarrow{\mathbb P}(1-m,0).
$$

The stronger result keeps the order of the other vertices. Starting just after
the first maximizer and reading cyclically, their outdegrees approach $n-1$
independent offspring draws in total variation. This gives stable fluctuations
of the maximum, a geometric law for its depth, and a long list of asymptotically
independent trees attached to it. At $\theta=1$ the same comparison holds for
$m\le 1$. In the critical case the largest degree is sublinear, the second is
negligible compared with it, and the maximizer escapes to increasing depth.

The local theorem has different hypotheses. For simply generated trees with
finite nonnegative weights charging zero and some branching degree, suppose the
supremum of the means attainable by finite tilts is $m<1$, including the tilt at
zero. Along admissible sizes the root neighbourhood converges in a space allowing
infinite outdegree. The limit has exactly one such vertex, at depth $j$ with
probability $(1-m)m^j$. Even this precise description permits examples with
two macroscopic degrees in the finite tree. To obtain the view from a uniform
vertex at positive radius, add the hypothesis $\Delta_1/n\to 1-m$ in probability.
A second extension, under the regularly varying mass hypothesis with $\theta>1$
and $m<1$, conditions on $n$ vertices with degrees in a finite or cofinite set
$\Omega$ of positive probability. The maximum then has a uniform local limit
centred at $(1-m)n/p(\Omega)$.

[BienaymeGaltonWatsonTrees](../BienaymeGaltonWatsonTrees/README.md) provides
the walk coding, tree laws and tilting.
[InfinitelyDivisibleLawsAndTriangularArrays](../InfinitelyDivisibleLawsAndTriangularArrays/README.md)
provides regular variation and domains of attraction.
[StableLocalLimitTheorems](../StableLocalLimitTheorems/README.md) provides
norming ratios, local concentration and the stable lattice theorem.

There are two routes through the roadmap. Layers 1–2 estimate a rare sum and
delete its largest summand. Layers 3–4 treat allocations, excess mass and the
local limit, even for irregular weights. Layer 5 uses the first route for the
largest degrees and the geometry of the tree. Layer 6 treats counts and the
uniform vertex. Layer 7 returns to the first route with a new estimate at
index one. For the shortest route to the two largest degrees on the linear
scale, read Layers 1–2 and then §5.1.

## Conventions

- Trees are rooted and plane. Size counts vertices, height counts edges and
  degree means number of children. Use the empty address at the root and number
  children from one. Lists and word positions start at zero. Preorder is
  lexicographic order of addresses. An absent address has degree zero.
- Write `Tₙ` for the exact-size conditioning, `Δ₁ = maxDegree` and
  `Δ₂ = secondDegree`. Erase one occurrence of the maximum to obtain the second
  rank, padding an empty list with zero. Take limits along positive conditioning
  masses. For `MassRV μ θ L` with `m ≤ 1` the law charges zero and all sufficiently
  large degrees, so stars alone give all sufficiently large sizes.
- Unless specified otherwise μ is a probability law on `ℕ = {0,1,…}`,
  `ξ ∼ μ`, `pₖ = P(ξ=k)` and `m = E ξ`. A slowly varying function is eventually
  positive. Use real arithmetic in ratios, centred differences and scales.
  The Lean prototypes use `offspringMean` in the extended nonnegative reals
  and convert to real where finiteness follows from the hypotheses.
- On a null event the conditional measure is zero. On countable spaces
  `tvDist` for finite measures is the sum of absolute differences of masses.
  Weak convergence is tested against all bounded continuous real functions.
  Each comparison of growing words takes place on a common space for that n.
- [Suggested.lean](Suggested.lean) gives signatures for the main targets. The
  specification includes the intermediate results and checks below.

## Layer 1: lattice masses and finite sums

### 1.1 Independent words and conditioning on their sum

For a probability law `μ` on `ℕ`, write `pₖ = μ.real {k}`. Use `Measure.pi` for the
law `Pₙ` of a word of `n` independent letters of law `μ` (`wordLaw μ n`).
Let `Sₙ` be the sum of its letters, `qₙ(k) = Pₙ(Sₙ = k)` the real atom of
`TauCeti.iidSumLaw μ n` (`sumMass μ n k`), and `Qₙ,ₖ` the law of the word given
`Sₙ = k` (`sumCond μ n k`). Prove the following finite identities.

- `qₙ₊ᵣ(k) = ∑_{j=0}^k qₙ(j) qᵣ(k−j)`. At a word `w` of sum `k` the atom
  of `Qₙ,ₖ` is `(∏ᵢ p_{wᵢ}) / qₙ(k)`, zero elsewhere. The conditional law is
  invariant under coordinate permutations. It is a probability law exactly
  when `qₙ(k) > 0`, and the zero measure otherwise.
- For `r ≤ n` and a prefix `u` of length `r` with sum `j ≤ k`, its probability
  under `Qₙ,ₖ` is `(∏ᵢ p_{uᵢ}) qₙ₋ᵣ(k−j) / qₙ(k)`. It is zero if `j > k`.
  Prove these by splitting the product at `r` and summing the remaining atoms
  (compare Janson (11.7), pp. 136–137).

*Needs:* Mathlib `Measure.pi`, `Measure.real`, `ProbabilityTheory.cond`;
Tau Ceti `TauCeti.iidSumLaw`, `TauCeti.iidSumLaw_eq_convolutionPower`.

**Check.** For fair zero-one letters, `q₃(1) = 3/8`. The prefix `(0,0)` has
conditional probability `1/3` and `(1,1)` has zero. Truncating a negative
remaining sum to zero before testing feasibility would give `1/3` to both.

### 1.2 From masses to tails

`MassRV μ θ L` means that `L` is measurable and slowly varying, eventually
positive, and `pₖ ∼ L(k)/k^(1+θ)`. Establish the following consequences.

- The masses are eventually positive. The ratio `p_{⌊tx⌋}/p_{⌊x⌋}` tends
  to `t^(−1−θ)` uniformly for `t` in compact subintervals of `(0,∞)`.
  In particular `θ` is unique. For every `δ > 0` and large integers `j ≥ k`,
  the ratio `pⱼ/pₖ` lies between `C⁻¹(j/k)^(−1−θ−δ)` and
  `C(j/k)^(−1−θ+δ)` for a constant `C ≥ 1`.
- For `θ > 0`, prove `P(ξ > k) ∼ k pₖ/θ ∼ L(k)/(θ k^θ)`.
  For real `0 ≤ r < θ` prove integrability of `ξ^r`, and for `r > θ`,
  `r ≥ 0`, divergence of its expectation.
- Realize each such profile with `θ > 0` by a probability law, assuming
  measurability and slow variation of `L`. If `∑_{k≥1} L(k)/k^θ` converges
  (in particular for `θ > 1`), realize every prescribed mean `0 < m ≤ 1`.
  Indeed, keep the exact profile beyond a large cutoff. If its mass and
  contribution to the mean are `t` and `u`, take `t < u < m` and put
  `m−u` at 1 and `1−t−m+u` at 0. For the unrestricted construction put all
  remaining mass at 0.

Use uniform convergence for `L`, including perturbations from the floors, and
Potter bounds for both ratios (BGT, Theorems 1.5.2 and 1.5.6).
For the tail, integrate the step function `p_{⌊kt⌋}/pₖ` from 1 to infinity.
Its integral is `∑_{j≥k} pⱼ/(k pₖ)`. A constant times `t^(−1−θ+δ)`
dominates for `0 < δ < θ`, and the single endpoint term contributes `1/k`.
This proves the discrete tail estimate here. The moments follow by power
comparison.

*Needs:* §1.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1;
StableLocalLimitTheorems §1.4; Mathlib dominated convergence, `Real.summable_nat_rpow`;
Tau Ceti `Measure.offspringMean`, `Measure.offspringMean_lt_top_iff`,
`Measure.offspringMean_eq_ofReal_integral`.

**Check.** Put `p_{2j} = c j⁻³` for `j ≥ 1` and put the remaining mass at zero
for sufficiently small `c > 0`. Then `P(ξ > k) ∼ 2c/k²` by integral comparison.
All odd atoms vanish. A regularly varying tail alone cannot give the local
ratio or even eventual positivity.

### 1.3 Local subexponentiality and Kesten's bound

Call the mass function long-tailed if it is eventually positive and
`pₖ₊₁/pₖ → 1`. Prove the equivalent ratio statement for every fixed integer
shift. A long-tailed mass function is `SubexponentialMass` if
`q₂(k)/pₖ → 2` (FKZ, Definitions 4.1 and 4.6, pp. 76 and 79,
with counting measure). Prove the following results.

- For long-tailed masses this is equivalent to
  `∑_{h(k) < j < k−h(k)} pⱼ pₖ₋ⱼ = o(pₖ)` for every integer cutoff
  `h(k) → ∞` with `2h(k) < k` eventually. A sufficient condition is
  `pⱼ ≥ c pₖ` whenever `k < j ≤ 2k` and `k` is sufficiently large, for
  some `c > 0`. Thus `MassRV μ θ L` gives local subexponentiality.
- For each fixed integer `r ≥ 1`, prove `qᵣ(k) ∼ r pₖ` and local
  subexponentiality of the law of `Sᵣ`. For every `ε > 0` find `K` and
  `C > 0` such that `qᵣ(k) ≤ C(1+ε)^r pₖ` for **all** `k ≥ K` and
  **all** `r ≥ 1` (Kesten's bound).

Split the convolution into the two disjoint ends and the middle
(FKZ, Theorems 4.7 and 4.14, pp. 80 and 85). The contribution of each fixed
end of length `H+1`, divided by `pₖ`, tends to `P(ξ ≤ H)`. For the converse use
a diagonal cutoff increasing slowly enough to preserve uniform ratios
over both ends. The dyadic condition bounds the middle by
`2pₖ P(ξ > h(k))/c`. For the powers, induct by the same split, using
`qᵣ(j) ≤ Cᵣ pⱼ` for large `j`, then compare the powers `2r` and `r`.
For Kesten's bound choose `K` so that
`∑_{j≥K} pⱼ pₖ₋ⱼ ≤ (1+ε/2)pₖ` for all large `k`, with negative indices
assigned zero. The end `j<K` in `∑ⱼ qᵣ(j) pₖ₋ⱼ` costs a bounded multiple of
`pₖ` independently of `r`. Thus `Aᵣ = sup_{k≥K} qᵣ(k)/pₖ` satisfies
`Aᵣ₊₁ ≤ (1+ε/2)Aᵣ + C₀`, absorbing finitely many sites by `qᵣ(k) ≤ 1`
(FKZ, Corollary 4.10 and Theorem 4.11, pp. 81–82).

*Needs:* §§1.1–1.2; Mathlib series of nonnegative terms.

## Layer 2: a local large deviation and deletion of the maximum

### 2.1 Linear excess in an exact sum

For a probability law on `ℕ`, let `DDSConditions μ κ` consist of the following
hypotheses.

- `1 < κ ≤ 2` and `E[ξ^κ] < ∞`.
- For some `C,c > 0` and all large `k`, `pⱼ ≤ C pₖ` for `j ≥ k` and
  `pⱼ ≥ c pₖ` for `k < j ≤ 2k`.
- `pⱼ/pₖ → 1` uniformly on `|j−k| ≤ k^(1/κ)` as `k → ∞`. The test
  `j=k` forces eventual positivity under Lean's convention for division.

Prove local subexponentiality and the **uniform local estimate**. With
`m = E ξ`, for every `a > 0`, uniformly over integers `s ≥ 0` with
`x = s−nm ≥ an`,

```text
qₙ(s) / (n p_{⌊x⌋}) → 1.
```

This is the lattice case of the O-regular variation branch of DDS, Corollary
2.1, p. 7, with the comparison assumptions stated directly (see also
Appendix A, p. 43). For `Y = ξ−m` the event `∑ Yᵢ ∈ (x−1,x]` is exactly
`Sₙ=s`. The corresponding single-step mass is `p_{⌊x+m⌋}`, asymptotic
to `p_{⌊x⌋}`. This shift matters even on a lattice of span one.

**Route.** Use the following direct proof for the stated lattice hypotheses.
The dyadic lower bound gives `pₖ ≥ k^(−B)` eventually for some `B > 0` by
iteration. Together with almost decrease it also gives
`sup_{j≥δx} pⱼ ≤ C(δ) p_{⌊x⌋}` for each fixed `0 < δ < 1`.
Chaining a bounded number of shifts gives the ratio hypothesis on
`|j−k| ≤ A k^(1/κ)` for each fixed `A > 0`.

1. Establish tightness of `(Sᵣ−rm)/n^(1/κ)` for `r ≤ n`. Truncate each
   letter at `z = K n^(1/κ)`, setting larger letters to zero. The probability
   that truncation changes any letter, the centring error divided by `z`,
   and the truncated variance of the sum divided by `z²` are each bounded
   by `E[ξ^κ]/K^κ`. Apply Chebyshev and let `K` increase.
2. Write `Mᵣ` for the largest letter, with `M₀=0`. Take `D>B+1`,
   `0<δ<1` with `Dδ < κ−1`, and `t = D log(x)/x`. On `ξ ≤ δx`,
   bound `exp(tY)` by `1+tY+C t^κ |Y|^κ exp(tδx)`, using Taylor's
   bound for `|tY|≤1` and a direct estimate outside. The truncated first
   moment of `Y` is nonpositive for large `x`. Independence gives
   `P(Sₙ ≥ s, Mₙ ≤ δx) ≤ x^(−D) exp(O(n t^κ x^(Dδ))) = o(n p_{⌊x⌋})`
   uniformly since `n ≤ x/a`.
3. Put `d = s−Sₙ₋₁`, with signed subtraction. A union bound gives
   `P(Sₙ=s, Mₙ>δx) ≤ n E[p_d 1_{d>δx}]`. Inserting
   `1_{Mₙ₋₁≤δx}` in this expectation gives a lower bound by disjointness.
   The excluded event has probability at most `n E[ξ^κ]/(δx)^κ → 0`.
   Both integrands divided by `p_{⌊x⌋}` are bounded and tend to one in
   probability uniformly, by step 1 and the shift bound. This proves the
   estimate, including eventual positivity of all these sites.

Show that `MassRV μ θ L` implies these hypotheses for each `1 < κ ≤ 2`
with `κ < θ`. Hence for `θ > 1` and `m < 1`,

```text
qₙ(n−1) ∼ n p_{⌊(1−m)n⌋}.
```

Here `a=(1−m)/2` works eventually. This includes `θ=2` regardless of the
variance. For a centred integer step bounded below by `−1`, compare
Kortchemski's CIRM notes, Theorem 5.4, pp. 30–32.

*Needs:* §§1.1–1.3; Mathlib `iIndepFun_pi`, `IndepFun.variance_sum`,
`meas_ge_le_variance_div_sq`, exponential and logarithmic estimates;
Tau Ceti `Measure.offspringMean_lt_top_iff`.

**Check.** For `m=1/2, n=5, s=4`, the interval is `(1/2,3/2]`.
It selects `ξ=2` for one step and `S₅=4` for five steps. The index
`⌊x⌋=1` is only an asymptotic replacement in the single-step mass.

### 2.2 The residual word and its exact mass

For a nonempty word `w`, let `firstMax w` be the least index of a largest
letter. Define `swapDrop` by swapping that letter with the last one and
discarding the last position. It sends a word of length `n` to one of length
`n−1`, with empty output also at `n=0`. Prove measurability. For `n>0`
prove that its multiset removes exactly one copy of the largest letter and
that for input sum `s` and output `u` the removed value is `s−∑ uᵢ`.

For `n≥1` let `U` be the event of a unique maximum. With `u` of length
`n−1` and signed `d=s−∑ uᵢ`, define `residualWeight μ s u` by

```text
R(u) = n p_d / qₙ(s)    if d ≥ 0 and every uᵢ < d,
       0                otherwise.
```

Prove `Qₙ,ₛ(swapDrop = u, U) = R(u) Pₙ₋₁{u}`, including the zero-measure
case. On the strict event the inverse words are obtained by appending `d`
and exchanging it with any of the `n` positions. Each contributes the
same mass. Thus on `U` the location is uniform and independent of `u`
whenever this conditioning has positive probability (proved here, sharpening
AL (3.4)–(3.5), p. 6, on the strict event).

*Needs:* §1.1; Mathlib `Finset.min'`, `Equiv.swap`.

**Checks.** `(4,1,4,2)` gives `(2,1,4)`. Deleting in place gives
`(1,4,2)`, and swapping the last maximum gives `(4,1,2)`. For fair zero-one
letters, `n=2, s=2, u=(1)`, the conditional residual atom is one and
`R(u)=0`. A weak inequality in the test for the maximum would give
`R(u)P₁{u}=2`.

### 2.3 A criterion for deletion in total variation

For any totals `sₙ ∈ ℕ`, evaluate `R` of §2.2 under the independent sample
`Pₙ₋₁`. If `Pₙ₋₁(R < 1−ε) → 0` for each `ε>0`, prove that
`qₙ(sₙ)>0` eventually and

```text
tvDist((swapDrop)∗ Qₙ,ₛₙ, Pₙ₋₁) → 0,       Qₙ,ₛₙ(U) → 1.
```

Indeed a null conditioning event gives `R=0` everywhere. On the remaining
indices both laws dominate a common measure with density
`min(1,R)` relative to `Pₙ₋₁`. Its mass tends to one and is bounded above
by `Qₙ,ₛₙ(U)`. Mathlib's `tvDist` is at most twice the missing mass, by
summing absolute differences of atoms.

In particular, under `MassRV μ θ L`, let `bₙ ∈ ℕ` tend to infinity and assume

```text
qₙ(sₙ) ∼ n p_{bₙ},    (sₙ−Sₙ₋₁)/bₙ → 1,    Mₙ₋₁/bₙ → 0,
```

the last two limits in probability under `Pₙ₋₁`. Prove both conclusions.
The residual value is strictly dominant with probability tending to one
and uniform convergence in §1.2 gives `p_d/p_{bₙ} → 1` there in probability.
This version of the argument of AL, Theorem 1, pp. 3 and 6–7, allows
sublinear `bₙ` and takes the local estimate as a separate input.

*Needs:* §§1.1–1.2, 2.2; Mathlib `tvDist`;
Tau Ceti `MeasureTheory.tvDist_eq_tsum_abs_singleton`.

### 2.4 Deletion throughout the linear range

Under `DDSConditions μ κ`, prove both conclusions of §2.3 uniformly for
`s−nm ≥ an`, for every fixed `a>0`. In step 3 of §2.1, under the independent residual law, with probability
tending to one the missing letter is above `δx` and all other letters
are at most `δx`. On this event the ratio estimate there and §2.1 give
`R → 1` in probability uniformly. Apply the common measure bound in §2.3.
This proves the linear case directly, with the threshold in AL (2.6)
and (3.2) justified by the local estimate and tightness.

Deduce the limit in the original coordinates for `MassRV μ θ L`, `θ>1`,
`m<1` and `s=n−1`. Each survivor has reference law `μ`. Under a common
translation the product law must be translated as well. Compare
Kortchemski (2015), §2.1, p. 497, and the CIRM notes, Theorem 5.6,
pp. 32–33, where deletion preserves order. For the latter convention,
condition on the position on `U` and permute the survivors, which leaves
the independent product law invariant.

*Needs:* §§2.1–2.3; Tau Ceti `MeasureTheory.tvDist_map_le`.

## Layer 3: random allocations and excess mass

### 3.1 The three weight regimes

Use `TreeWeights w` for finite nonnegative weights with `w₀ > 0` and some `wₖ > 0` at
`k ≥ 2`. Write `Φ(s) = ∑ wₖ sᵏ`, `D = tiltDomain w = {s ∈ [0,∞) | Φ(s) < ∞}` and
`ρ = sup D`. On D the tilted law has masses `wₖ sᵏ / Φ(s)`, including `δ₀` at zero.
Identify `capacity w`, the supremum of its means on D, with Janson's `ν = Ψ(ρ)`
(Lemma 3.1 and (3.9)–(3.12), p. 110). Here `Ψ` is the mean function of
BienaymeGaltonWatsonTrees §4.3 with its one-sided endpoint convention.

Prove the classification in Janson §8, pp. 125–126. Type I, `ν ≥ 1`, has the unique
critical tilt of the supplier. If `ν < 1`, prove that D has a greatest element ρ and
the unique `IsBoundaryLaw w μ` is the tilt there, with mean `m = ν`
(`existsUnique_boundaryLaw`, `boundaryLaw_mean`). Indeed an infinite radius would give
`ν ≥ 2`, and divergence at a finite radius would give `ν = ∞`. The sign of ν
distinguishes the remaining two types.

- Type II, `0 < ν < 1`. Here `ρ > 0`, and μ is the unique equivalent offspring law
  with mean below one and no finite positive exponential moment. Rescaling the argument of
  Φ gives its generating function radius one. The supplier identifies the simply generated
  laws at every size with those of μ conditioned on size.
- Type III, `ν = 0`. Then `D = {0}` and `μ = δ₀`. No positive tilt gives an offspring law.
  In particular one must keep the original weights for the finite trees.

Show that multiplying the weights by `c qᵏ` for finite `c,q > 0` preserves ν and the
boundary law, scaling D by `1/q`. For both II and III the support of w is unbounded, since a
polynomial has infinite radius. Conversely, for a subcritical offspring law of positive
mean and radius one, its masses are type II and the law itself is the boundary law.

*Needs:* BienaymeGaltonWatsonTrees §§4.1–4.3; Tau Ceti `offspringMean`; Mathlib nonnegative series.

**Checks.** Take `w₀ = 1` and `wₖ = 1/(k(k+1)(k+2))` for `k ≥ 1`. The radius is one,
and telescoping gives `Φ(1) = 5/4`, `∑ k wₖ = 1/2`, hence `ν = 2/5`. For `wₖ = k!`
the terms fail to tend to zero at every positive argument, giving type III. The
subcritical law `(3/4)δ₀ + (1/4)δ₂` is type I, with critical tilt at `√3`.

### 3.2 Weighted allocations and tree degrees

For weights as in §3.1 define `allocationLaw w n b` on words `y : Fin n → ℕ` by giving
mass proportional to `∏ᵢ w(yᵢ)` on `∑ᵢ yᵢ = b`. Write `Z(n,b) = allocationZ w n b` for
the sum of these weights, with **boxes first**. Prove the atom formula, finiteness
(each entry is at most b on the support), normalization if `Z(n,b) > 0`, the zero
measure otherwise, exchangeability and invariance under `wₖ ↦ c qᵏ wₖ` as in §3.1.
At any positive tilt in D this is the law of n independent draws from the tilt
conditioned on total b (`sumCond` of §1.1, by `allocationLaw_eq_cond`), by cancellation of the constant factor
(Janson (11.2)–(11.10), pp. 136–137).

For `n ≥ 1` use the supplier's identity `Z(n,n−1) = n Zₙ(w)`, where `Zₙ(w)` is
`partitionFunction w n`. Prove `allocationLaw_rotate`. Rotating the depth-first
outdegree list of the simply generated tree by an independent uniform index gives the
allocation at `b = n−1`, also for type III. The bijection of a tree and a rotation
index with a word of total `n−1` preserves the weight. Its inverse gives the discrete
Vervaat representation. Deduce equality in law of all rotation-invariant statistics,
including the joint degree counts and ranked degrees with repetitions
(Janson Corollary 15.4 and Theorem 15.5, p. 169, and the coupling in Lemma 17.1,
pp. 177–178). These identities of measures also hold when both measures vanish.

Prove that the admissible tree sizes are unbounded. More precisely, for
`d = gcd {k | wₖ > 0}`, every admissible size is `1 mod d` and all sufficiently
large sizes in that class are admissible. For the latter, truncate to a finite support
retaining the gcd, zero and a branching value, normalize to an offspring law and apply
the supplier's admissibility theorem. For necessity use the total degree.

*Needs:* §§1.1, 3.1; BienaymeGaltonWatsonTrees §§2.1, 2.5, 4.1–4.3; Mathlib `Measure.pi`,
`ProbabilityTheory.cond`, `List.rotate` and finite sums.

**Check.** At `n = 3` and `w ≡ 1` the six allocations split into the three rotations of
each of `[2,0,0]` and `[1,1,0]`. The first coordinate is 2 with probability `1/6`,
while the root outdegree is 2 with probability `1/2`.

### 3.3 Occupation frequencies above the mean

Fix `IsBoundaryLaw w μ`, with mean `m = ν`. Throughout §§3.3–3.4 take any sequence
of box counts n tending to infinity and totals b with `Z(n,b) > 0` eventually and
`b/n → a` for finite `a > m`. In `ExcessLoad` compare the capacity directly with
`ENNReal.ofReal a`. This excludes infinite capacity even when the predicate is
used on its own. Under the boundary hypothesis, §3.1 identifies this comparison
with `m < a`. Write Y for the allocation and
`Nₖ = #{i | Yᵢ = k}`. Prove `allocationLaw_frequencies` (Janson Theorems 11.4
and 11.7, pp. 138–139, in these regimes).

- `Nₖ/n → μ{k}` in probability for every fixed k.
- Every fixed number of distinct coordinates converges jointly in law to independent
  draws from μ. Prove the atom limits first. Conditional on the counts we sample
  without replacement, so for a prescribed prefix z of length ℓ multiply the factors
  `(N_{zᵢ} − #{j < i | zⱼ = zᵢ}) / (n − i)` with zero-based indices, stopping at
  the first zero. Boundedness gives convergence of expectations. The limiting atoms
  sum to one, so truncation gives convergence even in total variation on `ℕ^ℓ`.

For type II prove the following input, Janson Lemma 14.4, pp. 161–162, for the
independent sum S under μ. For each `ε > 0`, eventually `P(Sₙ = b) ≥ exp(−εn)`.
Truncate the masses of μ at a fixed large K retaining the span and a support point
above a. Tilt the polynomial `Φ_K` to mean `b/n`. The parameters tend to the
positive solution `s_K` at a by strict increase and continuity, since the mean runs
from zero to the largest retained index. The lattice triangular-array estimate of
BienaymeGaltonWatsonTrees §4.7(a) applies with finite fixed support, constant span
dividing b, bounded third moments and positive limiting variance. For box counts on a
subsequence, fill missing rows with targets rounded to a nearest span multiple of
`an`. Any failure along arbitrary counts has a subsequence with strictly increasing
counts. Undo the tilt and
bound the original weights from below by the truncated ones. The resulting lower
bound has logarithm divided by n tending to `log Φ_K(s_K) − a log s_K`. As K grows,
`s_K → 1`. At any fixed nonnegative argument below one the limiting mean is below a, and at
any argument above one the divergence of the polynomial sums makes the normalized
mass on every bounded set vanish. Every finite partial sum at `s_K` converges to
the corresponding mass under μ, giving `liminf Φ_K(s_K) ≥ 1`. This proves the
input. Divide the exponential Hoeffding bound for the independent indicator sums by
this lower bound, as in Janson (14.25)–(14.27), pp. 163–164.

For type III use this direct argument. Fix `k ≥ 1` with `wₖ > 0` and an integer
`r > k` with `wᵣ > 0`. Replace a prefix of r copies of k by k copies of r and
`r−k` zeros. The total is unchanged, so the probability of the original prefix
is at most `wₖ^r / (wᵣ^k w₀^(r−k))`. Given `Nₖ ≥ εn`, sampling without replacement
gives a lower bound `(ε/2)^r` for that prefix for all large n, at fixed r and
`0 < ε < 1`. Radius zero gives arbitrarily large r with `wᵣ^(1/r)` arbitrarily
large, or else a geometric series would dominate Φ at some positive argument.
Thus `P(Nₖ ≥ εn) → 0`. Unsupported k have count zero. At most `b/(K+1)` boxes
exceed K. Letting K grow after the finite collection of positive counts gives
`N₀/n → 1` in probability.

*Needs:* §§3.1–3.2; BienaymeGaltonWatsonTrees §§4.3, 4.7; Mathlib
`hasSubgaussianMGF_of_mem_Icc`, `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`;
Tau Ceti total variation on countable spaces.

**Check.** For `w ≡ 1` the tilted mean `s/(1−s)` diverges as `s` increases to one.
With `b = n → ∞` all totals are admissible and the limiting load is one, yet
`ExcessLoad` fails. Converting the capacity to a real first would give
`⊤.toReal = 0` and incorrectly accept this example.

### 3.4 Where the excess mass goes

Under §3.3's hypotheses put `largeLoad K Y = (1/n) ∑_{i : Yᵢ > K} Yᵢ`.
Prove both assertions of `allocationLaw_excess` (Janson Lemma 19.32, pp. 219–220).

1. For every deterministic `Kₙ → ∞` and `ε > 0`, the probability that this load
   exceeds `a − m + ε` tends to zero.
2. There exists a deterministic `Ωₙ → ∞` such that for every `Kₙ → ∞` eventually
   bounded above by `Ωₙ`, the load tends to `a − m` in probability.

For fixed K the complementary load tends to `∑_{k ≤ K} k μ{k}`. Use monotonicity
for the first part. For the second, choose successive stages so the complementary
load at cutoff j differs from that partial sum by at most `1/j` with probability
at least `1−1/j` from stage j onward. Let Ω equal j between consecutive stages and
squeeze. This tolerance also handles `m = 0`.

Transfer both statements and the frequencies to tree degrees at `b = n−1` and
`a = 1`. In particular the maximum divided by n exceeds `1−m+ε` with vanishing
probability. If it converges to `1−m` in probability, the second largest divided by
n tends to zero. Apply the upper bound with `Kₙ = ⌊√n⌋` and subtract the maximum
on the event that the second largest exceeds a fixed positive fraction of n.

*Needs:* §§3.2–3.3; Mathlib monotone convergence of nonnegative series.

**Check.** At `b = n−1` the cutoff `Kₙ = n` gives zero load identically, even in
type III where `1−m = 1`. The second statement needs its upper constraint on K.

## Layer 4: local limits with an infinite outdegree

### 4.1 The compact space of plane trees

Define `ExtendedTree` as the closed subspace of `List ℕ → ℕ∞` cut out by
`d(u ++ [j]) = 0` unless `1 ≤ j ≤ d(u)`. Use the order topology on `ℕ∞` and the
product topology on degree fields. An address is present when every letter satisfies
these bounds at its preceding prefix. Prove the prefix and child rules, vanishing of
canonical fields off present addresses, and continuity of `extendedPrune`, which
keeps degrees at present addresses and sets the others to zero. It preserves addresses
and is the identity on canonical fields. Prove the subtree restriction and composition
rules by prepending the address, with the one-vertex tree at absent addresses.

Prove `extendedTree_compactification` (Janson §6, pp. 118–121). This space is compact
and Polish with the inherited Borel structure. The coordinate inclusion `extendLocal`
embeds the supplier's locally finite trees onto the trees with all degrees finite and
commutes with pruning. The embedding `extendTree` of finite trees factors through it
by the supplier's degree map and has dense image. Indeed each validity test for a fixed
letter is clopen, giving closedness and continuity. The countable compact ordered
factor is second countable and metrizable, and its Borel sets are all subsets. Cutting
off both depth and the number of children retained at each vertex gives finite trees
converging coordinatewise. Degree convergence is equivalent to eventual agreement on
the presence of each address, since presence of child j tests the threshold j.

Prove a weak convergence criterion for probability laws on this space. It suffices,
and is necessary, to test finite intersections of coordinate conditions `d(u) = k`
and `d(u) ≥ K` for finite k and K. These cylinders form a countable clopen basis
including the whole space and closed under intersections when the empty set is added.
Use inclusion-exclusion for finite unions, then approximate open sets from within by
increasing finite unions and apply the open-set criterion. Use the same basis for
uniqueness of the law.

*Needs:* BienaymeGaltonWatsonTrees §§1.1, 1.3–1.4; Tau Ceti `LocallyFiniteTree`,
`prune`, `PlaneTree.degreeAt`; Mathlib `ℕ∞`, product and subspace topologies,
`PolishSpace`, `BorelSpace`, `tendsto_of_forall_isOpen_le_liminf`.

**Check.** The stars with r leaves converge to the infinite star as r tends to
infinity. The condition `d([]) = ∞` has probability zero for every finite star and
one in the limit. Thresholds are clopen.

### 4.2 The condensation tree

For any offspring distribution μ on `ℕ` with `m = Eμ < 1`, construct
`condensationLaw μ` by summing measures. Let D be a field of independent μ draws at
all addresses. For each address u restrict its law to fields where u is present,
replace `D(u)` by ∞ and prune (`explodeAt`). Add the resulting image measures and
multiply by `1−m`. Prove measurability and retain u as a mark in the joint version.

Prove normalization and the following description (`condensationLaw_depth`,
Janson (5.2)–(5.3) and (T2), pp. 115–116). Almost surely u is the unique vertex of
infinite outdegree. Its depth has mass `(1−m)mʲ` at `j ≥ 0`. Indeed the sum of the
probabilities of presence over addresses of length j is `mʲ`, by induction using
`∑_{i≥1} P(D ≥ i) = m` at the next letter. Replacement leaves the ancestors
unchanged. For any specified path to u, prescribing the outdegree k and the particular
continuing child i at a strict ancestor contributes `μ{k}` when `1 ≤ i ≤ k`,
zero otherwise. The terminal factor is `1−m`. Prove the corresponding branching
property. Conditional on such a finite path and prescribed ancestor degrees of positive probability,
the off-path trees and the countably many trees at u are independent ordinary BGW
trees with law μ for their offspring. They use disjoint independent subfields.
This identifies the marked construction with the spine that stops with probability
`1−m` at each step and otherwise, for `m > 0`, chooses k with mass `k μ{k}/m` and
one of its children uniformly. At `m = 0` the root is the endpoint and the tree is
the infinite star.

*Needs:* §4.1; BienaymeGaltonWatsonTrees §3.1; Tau Ceti `IsAddress`, `offspringMean`;
Mathlib `Measure.infinitePi`, `Measure.infinitePi_map_restrict`, `Measure.sum`,
`Measure.restrict`, `Measure.map` and geometric series.

**Check.** For the type II example of §3.1, the root has infinite outdegree with
probability `3/5` and outdegree two with probability `2 μ{2} = 1/15`. The finite
masses sum to `2/5`.

### 4.3 The local limit for simply generated trees

For every `IsBoundaryLaw w μ`, along sizes n tending to infinity with
`partitionFunction w n > 0`, prove that the image of `simplyGeneratedLaw w n` under
`extendTree` converges weakly to `condensationLaw μ`
(`tendsto_simplyGeneratedLaw_boundary`, Janson Theorem 7.1(ii), pp. 121–122).
Thus type III gives the infinite star. In type I the positive critical tilt and
continuity of `extendLocal` transport the supplier's critical local limit to the
embedded Kesten tree. The branching assumption excludes the deterministic unary law.
All three cases use admissible sizes only.

First prove `simplyGeneratedLaw_subtree` for all weights of §3.1. Fix a finite plane
tree s with vertices in depth-first order `v₁,…,v_ℓ` and degrees `cᵢ`, and prescribe
finite degrees `dᵢ ≥ cᵢ` there. For `n > ℓ` and the allocation Y at `b = n−1`,

```text
P(d⁺(vᵢ) = dᵢ for all i) = n/(n−ℓ) · (∑ᵢ dᵢ + 1 − ℓ) · P(Yᵢ = dᵢ for i ≤ ℓ).
```

Here the left law is the simply generated tree at n. Complete the prescribed vertices
by filling the `r = ∑ᵢ(dᵢ−cᵢ)` vacant child slots in a fixed order with a forest of
r trees. For `r > 0` the cycle lemma counts r good rotation indices among `n−ℓ`
in the residual word, preserving product weights. If `r = 0` no larger tree can
complete s. If `r > n−ℓ` both events are impossible. Use §3.2 for the normalizers (Janson Lemma 15.9, (15.10), pp. 171–172).

Here is a direct proof for the clopen tests of §4.1, combining the cases of Janson
§16, pp. 174–177. Enlarge the queried addresses to the vertices of a finite tree,
discarding addresses containing zero after testing their forced zero degrees.
Split degrees below the number of children in this enlarged tree into exact
values, deleting absent branches after testing their forced zeros. This leaves tests
`Yᵢ ∈ Aᵢ` on a finite tree with each `Aᵢ` a singleton or upper tail in `ℕ∞`
forcing `Yᵢ ≥ cᵢ`. Include the root even when it was unqueried. Sum the displayed
formula. Apart from `n/(n−ℓ)`, the result is the sum over i of

```text
E[(Yᵢ−cᵢ) 1{Yⱼ ∈ Aⱼ for all j ≤ ℓ}].
```

Write `pⱼ = μ(Aⱼ ∩ ℕ)`. Prove that the i-th summand tends to

```text
(∑_{k∈Aᵢ∩ℕ} (k−cᵢ) μ{k} + (1−m) 1{∞ ∈ Aᵢ}) · ∏_{j≠i} pⱼ.
```

For a singleton use §3.3. For a tail let B impose only the other `ℓ−1` tests.
Exchangeability gives
`(n−ℓ+1) E[Yᵢ 1_B] = (n−1)P(B) − ∑_{j≤ℓ, j≠i} E[Yⱼ 1_B]`.
The sum on the right is bounded by `(ℓ−1)(n−1)/n`. Divide through and subtract
the excluded finite values using §3.3, then the term `cᵢ` times the test probability.
This yields the formula since `∑ k μ{k} = m`.

The same sum gives the probability under §4.2. The spine either first leaves s by
one of `k−cᵢ` free slots at vertex i, or ends at i with outdegree ∞. In each case
the other degree tests contribute the product over `j ≠ i`. This proves convergence
on the entire basis, including tests at descendants of vertices with large degree.

*Needs:* §§3.1–3.3, 4.1–4.2; BienaymeGaltonWatsonTrees §§2.1, 2.4, 4.2–4.3, 5.4;
Mathlib `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`.

**Checks.** With s the root alone, the finite formula is `n k P(Y₁ = k)/(n−1)`,
agreeing with §3.2's example. In the limit each finite k has mass `k μ{k}`, the
remaining `1−m` going to ∞ (Janson Theorem 7.10, p. 124). The hypotheses say nothing
about a unique linear maximum. In Janson Example 19.37, (19.136)–(19.145),
pp. 226–227, one type II sequence gives a vanishing largest degree fraction along
one subsequence and two degrees equal to `n/3` with high probability along another.

## Layer 5: complete condensation and the geometry of the largest vertex

### 5.1 The cyclic word and complete condensation

Write `u★ = hub t` for the first maximizer in preorder. Read the next `n−1` outdegrees
cyclically, omitting `u★`. Define `CyclicIID μ` to mean that the distance in total variation
between this word under `sizeConditionedLaw μ n` and `μ^⊗(n−1)` tends to zero.
This includes eventual admissibility, since otherwise the distance from the zero measure
to the product probability stays bounded away from zero on a subsequence.

Prove `cyclicIID_of_swapDrop`. It suffices that under `Sₙ = n−1` the swapped and shortened
word tends in total variation to that product and the probability of a unique maximum
tends to one. Restrict both laws to unique maxima. A cyclic change of origin preserves
the word after the maximum, so the Vervaat representation reduces this claim to the
bridge. Given the position of its unique maximum, the remaining coordinates are
exchangeable. Thus the two orderings agree in law on this event. Bound the remainder
by twice the probability of ties in our convention.
Deduce `cyclicIID_subcritical` for `MassRV μ θ L`, `θ > 1`,
`m < 1`. This is the cyclic form of Kortchemski, Proposition 2.6.

**Complete condensation.** Under `CyclicIID μ` and `m < 1` prove `CyclicIID.top_two`,

$$
(\Delta_1(T_n)/n,\Delta_2(T_n)/n) \longrightarrow (1-m,0) \quad\text{in probability}.
$$

For every tree, `Δ₁ = n−1 − sum(afterHub)` and `Δ₂ = max(afterHub)`.
Transfer the law of large numbers and the union bound `n P(ξ > εn) → 0` for
integrable ξ. Thus the maximum is unique with probability tending to one.
See Kortchemski, Theorem 1(i)–(ii), pp. 490–491, for the power-law application.

*Needs:* §§1.1, 2.2–2.4; BienaymeGaltonWatsonTrees §4.2; Tau Ceti total variation on countable spaces;
Mathlib law of large numbers.

**Check.** The valid word `[1,3,0,0,0]` leaves `[0,0,0,1]` in cyclic order.
Swapping with the last entry and dropping it gives `[1,0,0,0]`. The argument compares
laws, and the two functions really differ.

### 5.2 Fluctuations of the maximum and the second degree

- **Second degree.** Under `MassRV μ θ L`, `θ > 0`, produce integers `aₙ → ∞` with
  `n P(ξ > aₙ) → 1` (`exists_tail_scale`). Take the first crossing of `1/n` by the tail,
  whose consecutive terms have ratio tending to one. Under `CyclicIID μ`, for any such
  choice, `P(Δ₂ ≤ x aₙ) → exp(−x^(−θ))` for `x > 0`
  (`CyclicIID.secondDegree_limit`). Raise the one-coordinate probability to power `n−1`.
  This uses the tail quantile even in the Gaussian domain.
- **Common normalization** (`exists_sum_norming`). Let `X` be integer valued with
  `E exp(−cX) < ∞` for some `c > 0` and `P(X > k) ∼ A(k) k^(−θ)` for measurable
  slowly varying `A` and `θ > 1`. Write `α = min(θ,2)`. Choose a measurable slowly
  varying `g` positive on all of `ℝ`. Use `Bₙ = omegaScale θ g n`, with `B₀ = 1`
  and `Bₙ = g(n)n^(1/α)` for `n ≥ 1`. The sum of `n` independent copies, centred by
  `n E X` and divided by `Bₙ`, converges to `Y` with characteristic function
  `exp((−it)^α)` and density `stuflerDensity α`. This form also applies to the signed
  block sum in §6.2.
- **First degree.** For `MassRV μ θ L`, `θ > 1`, `m < 1`, use a common `Bₙ` for
  `(Sₙ−nm)/Bₙ ⇒ Y` and `(Δ₁−(1−m)n)/Bₙ ⇒ −Y` (`maxDegree_fluctuations`).
  Indeed the second numerator is the negative of the centred remaining sum minus
  `1−m`. Here `Bₙ₋₁/Bₙ → 1`. Compare Kortchemski, Theorem 1(i)–(iii), pp. 490–491,
  and Janson, Theorem 19.34(i)–(iii) and Remark 19.35, pp. 220–221, for pure powers.

*Route for the normalization.* Centre `X` first. For `θ < 2` take the absolute-tail
quantile. The scaled jump measures have limit `θ x^(−1−θ) dx` on the positive half-line
and vanish on the negative one. Tail integration gives convergence of the truncated
drifts, and the truncated second moments at cutoff `δ` have limiting order `δ^(2−θ)`.
The array criterion therefore gives a stable limit with positive skew and no Gaussian
part. For `θ ≥ 2` the truncated variance `V` is slowly varying, also when `θ = 2` and
`V → ∞`. Divide the unit Gaussian norming by `√2` to get `n V(Bₙ)/Bₙ² → 2`. The omitted mean divided by `Bₙ/n` tends to zero
by tail integration and `x² P(|X−EX| > x) = o(V(x))`. In both cases the norming has
index `1/α`. Extend its slow factor by constant interpolation on unit intervals.
Replace any nonpositive values by one. The new function is measurable and agrees
with the old one eventually, so it remains slowly varying and gives the same limits.
The convention at zero makes the scale positive at every index (`omegaScale_pos`).
Comparing two blocks of length `n` with length `2n` forces the strictly stable centring.
Rescale by a positive constant so that the stable scale is
`s = (−cos(πα/2))^(1/α)`. In Tau Ceti's parametrization use skew `1` and location
`s tan(πα/2)` to obtain zero S₁ location.

*Needs:* §§1.2, 5.1; InfinitelyDivisibleLawsAndTriangularArrays §§5.3, 6.1–6.3, 7.2, 7.4;
StableLocalLimitTheorems §§1.2–1.4; Tau Ceti stable density; Mathlib law of large numbers.

**Checks.** At `α = 2` the characteristic function is `exp(−t²)`, with variance two.
For finite offspring variance `σ² > 0` take `Bₙ = σ√(n/2)` for `n ≥ 1`. With masses asymptotic to
`c/k³` the truncated variance grows as `c log x`. The scales `aₙ` and `Bₙ` then have
orders `√n` and `√(n log n)` respectively.

### 5.3 Depth, attached trees and the rest of the tree

Use `finiteTreeLaw μ` for the unconditioned BGW law restricted to
finite trees, expressed by their product masses. For `m < 1` it has mass one
(`finiteTreeLaw_probability`), by the first-passage representation and negative drift.

Assume `CyclicIID μ` for the following three targets.

1. For `m ≤ 1` and fixed `j ≥ 0` prove `P(depth(u★) = j) → (1−m)mʲ`
   (`CyclicIID.hub_depth`). At `m = 1` every bounded set of depths loses all mass.
2. For `m < 1` and deterministic integers `rₙ ≥ 0` with `rₙ/n → c < 1−m`, the first
   `rₙ` fringe trees at the children of `u★` in order approach `rₙ` independent BGW
   trees in total variation (`CyclicIID.attached_forest`). Pad missing trees with leaves.
3. For `m < 1` the number of vertices outside the fringe rooted at `u★` is tight
   (`CyclicIID.outsideSize_tight`).

*Route.* Subtract one from each letter of `afterHub` and let `W` be the partial sums.
For `n > 1` append the missing step and rotate at the first minimum, reached by
time `n−1` since `Wₙ₋₁ = −Δ₁ ≤ −1`. The singleton has depth zero. The depth formula counts
indices `i < n−1` where `Wᵢ = min(Wᵢ,…,Wₙ₋₁)`. Indices before that first minimum
cannot contribute. Equivalently count positive weak ascending record times of the
reversed increments. For the independent walk the probability of no such time up to
`r > 0` is `E[(−Wᵣ)⁺]/r`, by reversing the forest cycle lemma. It tends to `1−m`
by bounded convergence since `Wᵣ ≥ −r`. Restart after each weak record by factoring
finite word probabilities. This gives the geometric law and also the critical conclusion.

The descendants form the prefix ending on the first hit of `−Δ₁`. Decode the first
`rₙ` trees by stopping at `−rₙ`. The chance of running out of children vanishes by §5.1.
An infinite independent word reaches this level by time `n−1` with probability tending
to one, by the law of large numbers. Transfer by total variation. The remaining suffix
has sum zero in step coordinates. Its length is bounded by the last visit to zero of the
reversed walk, tight by negative drift. Compare Kortchemski, Theorem 2(ii), Proposition
2.6 and Corollary 2.7. The route proves the statements with the cyclic approximation
itself as hypothesis.

*Needs:* §5.1; BienaymeGaltonWatsonTrees §§2.1–2.2, 2.4–2.5, 3.4; Tau Ceti
`tvDist_map_le`; Mathlib independent products and strong law.

**Check.** For `[1,3,0,0,0]` the residual increments are `[−1,−1,−1,0]`. Their
reverse has exactly one positive weak record time. Counting only strict records
would give the root. The suffix has length one.

### 5.4 Height of the whole tree

For `MassRV μ θ L`, `θ > 1` and `m < 1` prove `height_tight`,
`height(Tₙ) = log n / log(1/m) + Oₚ(1)` (Kortchemski, Theorem 4, p. 492).
Here `m > 0` follows from eventual positivity.

Let `qₕ` be the probability that a BGW tree reaches generation `h`. For its offspring
generating function `G`, `qₕ₊₁ = 1−G(1−qₕ) ≤ m qₕ`. Choose
`0 < δ < min(1,θ−1)`. Bounding `kq−1+(1−q)ᵏ` by the smaller of `kq` and
`(kq)²/2` gives `qₕ₊₁ ≥ m qₕ − C qₕ^(1+δ)`. Thus `qₕ/mʰ` has positive limit by
the infinite product criterion and `qₕ ≤ mʰ`. The following comparison needs only `CyclicIID μ` and `0 < m < 1`.
For the lower bound take the maximum
over `⌊cn⌋` children, `0 < c < 1−m`. For the upper bound extend the independent word
to decode `n` trees and use a union bound, since on tree words the actual child forest is a prefix. To transfer this event,
decode every complete tree in the residual word and ignore its unfinished suffix.
The depth of its attachment and the height outside it are tight by §5.3.

*Needs:* §§1.2, 5.1, 5.3; BienaymeGaltonWatsonTrees §§3.2, 3.4; Mathlib infinite products.

## Layer 6: conditioning by degree counts and pointing at a uniform vertex

### 6.1 Marking vertices under a degree count

For any offspring law μ, write `p_d = μ{d}`, `X = ξ−1` for `ξ ∼ μ` and
`I(d) = 1_{d ∈ Ω}` for `Ω ⊆ ℕ`. Define `omegaCount Ω` to count vertices with
outdegree in Ω and `omegaConditionedLaw μ Ω n` to condition `finiteTreeLaw μ` on
this count being n. Prove the atom formula (product weight divided by the event
mass), normalization for a positive event mass and the zero-measure convention
otherwise. The choices `Ω = ℕ` and `Ω = {0}` give `sizeConditionedLaw` and
conditioning on leaves, respectively.

Within Layer 6 use step sums `S_s = ∑_{i=1}^s X_i` and `J_s = ∑_{i=1}^s I(ξ_i)` for independent copies.
Define `R_j(x) = omegaRenewalMass μ Ω j x = ∑_{s≥0} P(J_s=j, S_s=x)`, including
the empty word. For degree counts `N_d` on the tree, prove `omega_marked_identity`

    E[N_d 1_{omegaCount Ω = j + I(d)}] = p_d R_j(−d).

This expectation uses only finite trees. Prove the ordered pair formula
`omega_pair_identity` for two distinct vertices.
For degrees d and e the count is `N_d (N_e − 1_{e=d})`, the event requires
`j + I(d) + I(e)` hits, and the right side is

    p_d p_e ∑_{s≥0} (s+1) P(J_s=j, S_s=1−d−e).

Indeed, at total size t the cycle lemma weights a rotation-invariant count by
`1/t` on the event `S_t=−1`. There are t choices of the first mark and
`t−1` of the second. Delete the marked letters and sum the nonnegative terms
over lengths. This argument also applies when μ is concentrated at one value.

*Needs:* §5.3; BienaymeGaltonWatsonTrees §§2.1, 2.4, 3.4, 4.2; Mathlib
`Measure.pi`, `ProbabilityTheory.cond`, nonnegative sums.

**Check.** For `p₀=p₁=1/2` and `Ω={0}` every finite tree has exactly one leaf.
Here `R₀(0)=∑_{s≥0}2^(−s)=2` and the marked leaf gives `p₀ R₀(0)=1`.

### 6.2 A local limit for the stopped sums

In §§6.2–6.3 assume `MassRV μ θ L` for a probability law μ, `θ>1`, mean `m<1`,
Ω finite or cofinite and `q=μ(Ω)>0`. Set `c = omegaRate μ Ω = (1−m)/q`,
`α=min(θ,2)` and `h=stuflerDensity α` as in §5.2. Prove
`exists_omegaRenewalLimit`. For some measurable slowly varying g positive on
all of `ℝ`, take `a_n = omegaScale θ g n` as in §5.2. Then

    sup_{x∈ℤ} |a_n q R_n(x) − h((x+cn)/a_n)| → 0.

Split the original walk at visits of the offspring sequence to Ω. Prove the
block decomposition including lengths. A block
consists of G failures followed by one hit, `P(G=k)=q(1−q)^k`. Given G, draw
each failure independently from μ conditioned on Ωᶜ, then draw the hit
independently from μ conditioned on Ω. For `q=1` there are no failures. Let W
be the sum of steps in a block and B the sum for an independent string of G
failures. By splitting words after each hit, the masses
`q P(J_s=j, S_s=x)` are the joint law of total length s and total sum x for j
independent blocks followed by that last string. The final q accounts for
terminating the string. Thus `q R_j` is a probability law, the mean total
length is `(j+1)/q−1` and `E W=−c`.

- Prove W has maximal lattice span one. For cofinite Ω the block with no
  failures gives consecutive large values. For finite Ω use a single failure
  followed by a fixed possible hit. The negative tail is exponentially bounded
  by the block length. Prove `P(W>x) ∼ P(ξ>x)/q`. For cofinite Ω only the hit
  has a heavy tail, and the total of bounded failures is exponentially light.
  For finite Ω the ratio for zero failures is eventually zero. With
  a fixed positive number k of failures it tends to `k/(1−q)`.
  Indeed for a sum of k nonnegative failure degrees use the maximum for a
  lower bound. If their sum exceeds x but the maximum is at most `(1−ε)x`,
  at least two exceed `εx/k`, for `0<ε<1`. Let ε decrease to zero and
  absorb the fixed shifts. The union bound at `(x−max Ω)/k` and Potter's
  bound give a polynomial in k dominating the ratio, also when the argument
  is small by the polynomial lower bound on the tail at x. Average over G.
- Apply `exists_sum_norming` of §5.2 to W with slow factor `L/(qθ)`, then
  apply Gnedenko's theorem at span one to its sums with centering `−cn`.
  The positivity hypothesis at every index follows from `omegaScale_pos`.
  Convolving by the fixed law of B preserves the uniform estimate by
  uniform continuity and boundedness of h. Also prove that under `qR_n` the
  coordinate divided by n tends to `−c` in probability, by the law of large
  numbers.

*Needs:* §§1.2, 5.2, 6.1; StableLocalLimitTheorems §§1.1–1.4, 2.1; Mathlib
independent products, geometric series, dominated convergence and the strong law.

### 6.3 The maximum with n vertices of outdegree in Ω

Let `T_n^Ω ∼ omegaConditionedLaw μ Ω n`. For the local limit, any measurable
slowly varying g satisfying `OmegaRenewalLimit` from §6.2 works. Only eventual
positivity is needed here. Prove the following two estimates.

- `omegaCount_mass` (Stufler, *Maximal offspring*, (1.7), PDF p. 5).
  `P(omegaCount Ω = n) ∼ p_{⌊cn⌋}/q`, hence all sufficiently large n are possible.
- `maxDegree_omega_localLimit` (ibid., Theorem 1.1, PDF p. 1).
  `sup_{d∈ℤ} |a_n P(Δ₁(T_n^Ω)=d) − h((cn−d)/a_n)| → 0`.

Prove these estimates by the following direct use of the two marks in §6.1.
Stufler's proof uses a tree transformation in §§3–4. Here §6.2 gives the local
estimate after marking.

1. Write `p*=p_{⌊cn⌋}`. For sufficiently small fixed `0<δ<c` the probability
   of n hits and no degree at least δn is `o(p*/a_n)`. Indeed, at size
   `t≥n` drop the hit constraint after bounding the degrees. For
   `1<κ<min(θ,2)`, `λ=A log(n)/n`, use
   `E[exp(λξ) 1_{ξ<δn}] ≤ 1 + λm + C λ^κ n^(Aδ) E[ξ^κ]`,
   by Taylor's inequality at zero and the exponential bound above one.
   Choose A with `A(1−m)/2>θ+4`, then δ with `Aδ<κ−1`.
   The last term is `o(λ)`. The exponential bound for total degree `t−1`
   is at most `exp(λ−λt(1−m)/2)` eventually. Sum the geometric bound
   over all `t≥n` and apply Potter's bounds.
2. On `d≥δn`, `I(d)=b` is constant eventually and `p_d≤Cp*` uniformly.
   By §6.1 the expected number of these marks on the n-hit event is
   `∑_{d≥δn} p_d R_{n−b}(−d) ∼ p*/q`, by concentration from §6.2 and
   uniform regular variation near cn. The expected count of ordered pairs
   there with first degree d fixed and both large is `O(p_d n p*)`.
   Indeed after bounding the other mass by `Cp*`, summing over e removes
   the sum constraint, and `∑_s (s+1)P(J_s=n−2b)=O(n)` by §6.2.
   Summing over d costs `O(np*)` in place of `p_d` by §1.2, so the pair
   expectation is `O(n²(p*)²)=o(p*)`. This proves the first assertion.
3. For each large d the first-mark expression differs from the joint mass
   of maximum d and n hits by at most the fixed-d pair bound, uniformly
   `o(p*/a_n)` since `n a_n p* → 0`. Apply §6.2 at `n−b`,
   using `a_{n−b}/a_n → 1`. On bounded standardized intervals `p_d/p* → 1`
   uniformly. Outside these intervals use the bounded ratio and decay of h
   at infinity, then enlarge the intervals. Step 1 covers smaller d, with
   zero mass at negative d. Divide by the first assertion.

*Needs:* §§1.2, 6.1, 6.2; InfinitelyDivisibleLawsAndTriangularArrays §6.1;
StableLocalLimitTheorems §§1.2, 1.4; Mathlib exponential inequalities and geometric series.

**Checks.** At `Ω=ℕ` the rate is `1−m` and W is `ξ−1`. At `Ω={0}` the
rate is `(1−m)/p₀`. With finite variance one can take
`a_n=√(n Var(W)/2)` for `n ≥ 1`, since `h` at index two has variance two.

### 6.4 Pointed plane trees

Code a tree viewed from a distinguished vertex by `PointedCode`, a countable
product of bits. Record membership of each address in the central fringe
tree. At each successive ancestor, starting at the parent, record its presence
and the address sets of the sibling trees to the left and right of the
distinguished child, numbered outwards from that child. A missing sibling
has empty address set. Keep the original root direction. Prove the following
facts (Stufler, *Rerooted*, §§4.1–4.2, pp. 6–8).

- The valid codes form a closed subspace. Require a central root, ancestors
  forming an initial segment, no siblings at absent ancestors, initial
  segments of present siblings on each side and the plane tree address
  rules of §4.1 within each nonempty tree. Every violation has a finite
  witness. The result is compact Polish. Show equivalence with the product
  of the degree coordinates (4.1)–(4.2) there. Child membership is a
  threshold test on a degree, and these tests generate the topology on
  `ℕ ∪ {∞}`. The isolated absence symbol for an ancestor is essential.
- Prove `pointAt` injective on finite trees with a valid distinguished
  address by reassembling each successive parent. At admissible size n,
  `uniformPointLaw w n` is the law of this code with each address selected
  with probability `1/n` given the tree. Show that finite bit tests
  characterize weak convergence, by uniform approximation of continuous
  functions on the compact product.

For an offspring law μ of mean `m<1`, construct `pointedLimit μ` as in
*Rerooted*, §5.2, p. 10. A finite `Frame` consists of the two sibling forests.
Give a frame of lengths l and r weight `p_{l+r+1}` times the product of the
BGW tree masses in both lists. The sum is m, since there are d ways to split
`d−1` siblings. Give a list of frames weight `frameStringMass`, the product
of its frame weights times `1−m`. Prove this is normalized by summing by
length. Use two independent such lists, one below and one above a single
ancestor with infinitely many siblings of the distinguished child on both
sides. Use independent unconditioned BGW trees at those sibling positions
and at the center. Prove measurability by coordinates and
`pointedLimit_probability`. The finite-tree probability instance used in
the product construction comes from §5.3.

*Needs:* §§4.1, 5.3; Tau Ceti `PlaneTree.vertices`, `PlaneTree.fringe?`;
Mathlib `Measure.infinitePi`, product topology and geometric series.

### 6.5 Rerooting under complete condensation

Take type II weights with boundary law μ of mean `0<m<1`. Along any sequence
of admissible sizes tending to infinity assume `Δ₁/n → 1−m` in probability.
Prove `uniformVertex_tendsto`, weak convergence of `uniformPointLaw w n`
to `pointedLimit μ` (Stufler, *Rerooted*, Theorem 5.3, p. 10).
The case `MassRV μ θ L` with `θ>1` follows by §5.1. The counting proof
also gives a joint limit with the location of the maximum.

Prove `hubWindow_tendsto`. Prescribe a finite central fringe tree, both
finite lists of ordinary frames and the nearest l left and r right sibling
trees at the intervening ancestor. Require the latter ancestor to be the
unique maximizer. For each such record (`matchesWindow`) the probability
tends to the product of the two `frameStringMass` values and the BGW masses
of the central and `l+r` extra trees.

1. Let v be the number of specified vertices excluding the maximizer, counting
   the ordinary ancestors as well. Write z for their outdegrees in a fixed
   order, including the distinguished child in each ordinary ancestor's
   outdegree. Then `∑ z = v−(1+l+r)`. For maximizer degree d put
   `D=d−1−l−r` and `N=n−1−v`. Take n large enough that N is positive.
   There are `D+1` ways to split the remaining D children across the two
   sides for `D≥0`. Their ordered forest has N vertices, degree sum `N−D`,
   and all outdegrees strictly below d. The cycle lemma with this invariant
   restriction gives factor `D/N` on words of that sum, including zero
   contribution for `D=0`. Degrees with `D<0` contribute nothing.
2. Equivalently, take the allocation of `n−1` balls in n boxes, let d be its
   maximum and set `D₊=max(D,0)`. The required probability equals

       E[1_{first v entries equal z, unique maximum outside them}
         (D₊+1) D₊ / (N (n−v))].

   Indeed the probability weight of each pointed tree is its product weight
   divided by `n Zₙ(w)`, the allocation normalizer. Fixing the location of
   the unique maximum just after z costs `1/(n−v)` by exchangeability.
   The remaining coordinates are precisely the forest letters in step 1.
3. The second maximum divided by n tends to zero by §3.4 applied above
   `⌊√n⌋` and the assumption on the first. Thus the maximum is unique with
   high probability and misses the first v coordinates with high probability.
   The bounded factor in the expectation tends to `(1−m)²` in probability.
   By §3.3 the fixed word tends to its product mass, giving the stated limit.
   For fixed l and r the limiting record masses sum to one by §6.4.
   The countable records are disjoint, hence their laws converge in total
   variation with any failure put in a cemetery state (truncate to a finite
   set of limiting mass near one). Every finite bit test is determined on
   successful records for sufficiently large fixed l and r. This proves weak
   convergence.

*Needs:* §§3.1–3.4, 5.1, 6.4; BienaymeGaltonWatsonTrees §§2.1, 2.4.

**Check.** The limiting depth of the uniform vertex is one plus the sum of
two independent variables with mass `(1−m)m^j` at `j≥0`. In particular depth
one has limiting probability `(1−m)²`, whereas the hub is at the root with
limiting probability `1−m`.

## Layer 7: condensation at the Cauchy boundary

### 7.1 The deficit and a local estimate

Take `MassRV μ 1 L` and `m ≤ 1` throughout this layer. In particular
`∑_{k≥1} L(k)/k` converges. Conversely, for any measurable slowly varying L with
this summability, realize every mean in `(0,1]` (§1.2, `exists_massRV_with_mean`). Keep the
specified masses `L(k)/k²` beyond a sufficiently large cutoff, fill the missing mean
at one and put the rest at zero.

Take any integers `aₙ → ∞` with `n P(ξ > aₙ) → 1`. Put

$$
u_n = \mathbb E[\xi\,\mathbf 1_{\{\xi\le a_n\}}],\qquad
d_n = n(1-u_n) = (1-m)n + n\mathbb E[\xi\,\mathbf 1_{\{\xi>a_n\}}].
$$

Prove `dₙ/aₙ → ∞` and `dₙ/n → 1−m` (`deficit_limits`). Indeed
`nL(aₙ) ∼ aₙ`, and summing the missing mean over `(aₙ,Kaₙ]` alone gives
`∼ L(aₙ) log K` for each fixed `K > 1`. Now prove `sumMass_cauchy`,

$$
\mathbb P(S_n=n-1) \sim n p_{\lfloor d_n\rfloor}.
$$

This is Berger, Theorem 2.4, (2.7) and (2.10), p. 4, with right-tail balance
one, centring `n uₙ` and integer excess `n−1−⌊n uₙ⌋ ∼ dₙ`. No moment of order
greater than one is available here.

*Route for this site.* The truncated second moment is asymptotic to `x L(x)`
by summation. The domain-of-attraction criterion at index one with centring
`nuₙ` and scale `aₙ` gives tightness. For either half of the sample the
probability of any particular sum is `O(1/aₙ)` by the uniform concentration
bound and the norming ratio. Values of `aₙ` on a finite initial segment may be
changed to positive ones.

1. For the other `n−1` letters, `(n−1−Sₙ₋₁)/dₙ → 1` in probability by tightness
   and `aₙ₋₁ ∼ aₙ`. To use the same cutoff, the change in centring is
   `o(aₙ)` by the mass estimate between the two asymptotically equal cutoffs.
   Their maximum divided by `dₙ` tends to zero by the tail estimate and Potter's
   bound. Thus the part with a letter larger than `δ dₙ` is asymptotic to
   `n p_{⌊dₙ⌋}` for fixed `0 < δ < 1`. Use the same disjoint lower bound and
   bounded mass ratios as in §2.1.
2. Write `R = dₙ/aₙ`, `t = 12 log(R)/dₙ` and `δ = 1/48`. On `Sₙ=n−1` one half
   exceeds its length times `uₙ` by at least `dₙ/3` eventually. For the sum with
   all letters at most `δdₙ`, bound the probability of this deviation in that
   half by `O(R^(−4))`. Indeed
   `n log E[exp(tξ) 1_{ξ≤δdₙ}] ≤ ntuₙ + o(1)`. Below `aₙ` the Taylor error
   after multiplication by n is `O((taₙ)²)`. Above it the additional term is
   at most `nt exp(tδdₙ) E[ξ 1_{aₙ<ξ≤δdₙ}]`, of order
   `O(log(R) R^(−1+12δ+1/4))` by Potter's bound with exponent `1/4`.
   Multiply by the other half's concentration bound. The result is negligible
   since `n p_{⌊dₙ⌋} ≥ c R^(−2−1/4)/aₙ` eventually for some `c>0`.

*Needs:* §§1.2, 2.1, 5.2; InfinitelyDivisibleLawsAndTriangularArrays §§6.1–6.3, 7.4;
StableLocalLimitTheorems §§1.3–1.4, 4.1; Mathlib truncated integrals and exponential inequalities.

### 7.2 Two sizes of the exceptional degree

Apply the deletion criterion with `bₙ = ⌊dₙ⌋`. Prove `cyclicIID_cauchy` and
`cauchy_top_two`. The residual word after the first maximizer approaches the
independent sample in total variation, and jointly in probability

$$
\frac{\Delta_1(T_n)}{d_n} \longrightarrow 1,\qquad
\frac{\Delta_2(T_n)}{\Delta_1(T_n)} \longrightarrow 0.
$$

Use the two residual estimates of §7.1 and the identities of §5.1. The following
consequences separate the two regimes.

- If `m < 1` the first degree is asymptotic in probability to `(1−m)n` and the
  depth has limiting masses `(1−m)mʲ` (Kortchemski–Vetter, Theorems 1.1(i)–(ii)
  and 3.1, pp. 2 and 6). The ordered forest conclusion of §5.3 also applies.
- If `m = 1` then `Δ₁/n → 0` and the maximizer leaves every fixed number of
  generations (`critical_hub_escapes`). Sum the depth formula of §5.3 over the
  finitely many excluded depths. Compare Kortchemski–Richier, pp. 1841–1843,
  in particular Theorems 2–3. Their truncated mean uses `ξ−1`. Moving the cutoff
  by one and replacing the tail moment of `ξ−1` by that of ξ costs `O(1)` after
  multiplication by n, hence `o(dₙ)`. These are first-order statements.

*Needs:* §§2.3, 5.1, 5.3, 7.1; Mathlib finite sums of measures.

**Check.** At criticality with `pₖ ∼ c/(k² log² k)`, `aₙ ∼ cn/log² n` and
`dₙ ∼ cn/log n`. Both degrees are sublinear, yet the ratio of the second to the first
vanishes. Changing only small masses to make the mean subcritical restores linear growth.

### 7.3 When the logarithmic height has bounded fluctuations

For `m < 1` prove `cauchy_height` (Kortchemski–Vetter, Theorem 1.1(iii), p. 2).
The ratio `height(Tₙ)/log n` tends in probability to `1/log(1/m)`, and the difference
`height(Tₙ) − log n / log(1/m)` is tight if and only if `E[ξ log ξ] < ∞`, with
`0 log 0 = 0`.

Repeat the forest comparison of §5.4, which uses only §5.3 with `CyclicIID μ`
from §7.2 and `0 < m < 1`. The recurrence for `qₕ` gives `qₕ₊₁/qₕ → m`
by dominated convergence, hence `qₕ^(1/h) → m`, sufficient for the ratio result.
For the sharper assertion let `D(q) = m − (1−G(1−q))/q`. The product for
`qₕ/mʰ` has positive limit exactly when `∑ₕ D(qₕ) < ∞`. For fixed k the contribution
before averaging is `k − (1−(1−q)ᵏ)/q`, bounded above by `min(k,k²q/2)` and below
by `k/2` when `kq ≥ 2`. Sum over h using `qₕ ≤ mʰ` for the upper bound and
`qₕ ≥ P(ξ≥1)ʰ` for the lower bound. This gives bounds of order `k log k` for
large k. If the product tends to zero, even the maximum of n independent heights
falls below `log n / log(1/m) − K` with probability tending to one for every
fixed K. The tight outside size and attachment depth preserve this conclusion.

*Needs:* §§5.3–5.4, 7.2; BienaymeGaltonWatsonTrees §3.2; Mathlib nonnegative series and infinite products.

**Check.** With masses `c/(k² logᵖ k)` eventually and `p > 1`, the first moment
is finite. The extra integrability holds exactly for `p > 2`.

## Worked examples

**A boundary law with an explicit scale.** Take the weights of §3.1 with
`wₖ = 1/(k(k+1)(k+2))` for positive k. Then `p₀ = 4/5`,
`pₖ ∼ 4/(5k³)` and `m = 2/5`. The same number `3/5` occurs in three
different ways.

| Observation | Limit | Input |
| --- | --- | --- |
| The root has at least K children, first letting n and then K tend to infinity | Probability `3/5` | §4.3 |
| The largest outdegree divided by n | `3/5` in probability | §5.1 |
| The first maximizer is the root | Probability `3/5` | §5.3 |

The leaf-count version of §6.3 centres the maximum at `3n/4` for n leaves.
For n vertices the probability that a uniformly chosen vertex is a child of
the original root tends to `9/25` by §6.5. The different normalizations come
from counting leaves in one question and choosing a vertex in the other.

**Why the order matters.** The law of the ranked degrees already determines
the maximum. To count the vertices in the first r subtrees attached to it,
read the residual walk until it hits `−r`. This is the statistic behind sums
of successive subtree sizes in Kortchemski, Theorem 3, p. 492. Section 5.3
supplies an independent forest for any fixed fraction strictly below the
limiting number of children per vertex. A functional limit up to the last
child would also need control of the endpoint.

## Scope and ownership

- The lattice estimates here concern individual masses, conditioning on exact
  sums and the entire residual sample. The general big-jump domain of DDS,
  nonlattice thresholds and an arbitrary subexponential tail lie outside the
  scope. `StableLocalLimitTheorems` supplies the estimates at the ordinary
  fluctuation scale.
- `BienaymeGaltonWatsonTrees` owns finite and locally finite trees, their
  coding and BGW laws, the tilting identities and the critical Kesten limit.
  This roadmap adds the boundary classification, random allocations above
  the attainable mean, the space permitting infinite degrees and the
  condensation limit. It compares all tree representations through their
  ordered addresses. In particular, type III uses the weighted allocation
  even though its boundary offspring law is concentrated at zero.
- The concrete targets for maximum degrees use local mass assumptions. The
  pointed limit in §6.5 needs only type II and the stated maximum law. The
  degree-count theorem concerns the maximum and the conditioning probability.
  The joint pruned-tree approximation for general degree counts in Stufler,
  *Maximal offspring*, Theorem 1.2, is a further problem.
- At index one the targets stop at first order for the maximum and at escape
  for its critical depth. The scaled critical depth law, the centring of
  Cauchy fluctuations and metric limits of looptrees require further work.

## Exact supplier contracts

### From Mathlib

- Finite and countable independent products (`Measure.pi`, `Measure.infinitePi`,
  `Measure.infinitePi_map_restrict`), `Measure.sum`, `Measure.restrict`, `Measure.map`,
  `Measure.real`, `ProbabilityTheory.cond`, `tvDist`, nonnegative series,
  integrals, dominated convergence, real powers and infinite products.
- `iIndepFun_pi`, `IndepFun.variance_sum`, `meas_ge_le_variance_div_sq`,
  `hasSubgaussianMGF_of_mem_Icc` and
  `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` for truncation and
  concentration. Use `strong_law_ae_real` for integrable real variables.
- The order topology of `ℕ∞`, countable product topologies,
  `borel_eq_top_of_countable`, `IsClosed.polishSpace`,
  `MeasureTheory.ext_of_generate_finite`,
  `MeasureTheory.tendsto_of_forall_isOpen_le_liminf` and
  `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto` for cylinder tests
  and weak convergence.

### From Tau Ceti

- `TauCeti.Combinatorics.Tree.Plane.Address` gives the labelled plane tree
  with `vertices`, `degreeAt`, `size`, `height` and `fringe?`. Specialize the label
  to `Unit`. `TauCeti.Combinatorics.Tree.LocallyFinite` gives `IsAddress`,
  `LocallyFiniteTree`, `prune`, `isAddress_prune` and `prune_eq_self`.
- `TauCeti.Probability.GaltonWatson.Kernel` gives `Measure.offspringMean`,
  `Measure.offspringMean_lt_top_iff` and `Measure.offspringMean_eq_ofReal_integral`.
  `TauCeti.Probability.InfinitelyDivisible.Basic` gives `TauCeti.iidSumLaw`
  and its identification with convolution powers for finite measures.
- `TauCeti.MeasureTheory.Measure.TotalVariation.Countable` and
  `TauCeti.MeasureTheory.Measure.TotalVariation.Map` supply
  `MeasureTheory.tvDist_eq_tsum_abs_singleton` for countable spaces with
  measurable singletons and `MeasureTheory.tvDist_map_le` for measurable maps.
- `TauCeti.Probability.Distributions.Stable.PDF` gives `stablePDFReal` and
  `stableMeasure_eq_withDensity` for positive scale. Use `stableS1Location`
  to convert the location in §5.2, and `Measure.charFunDensity` from
  `TauCeti.Analysis.Bochner.CharFun.Inversion` for the density comparison.

### From TauCetiRoadmap.BienaymeGaltonWatsonTrees

- §§1.1, 1.3–1.4 give the finite and locally finite trees and the local topology.
  The finite tree goes to `prune t.degreeAt`. Use §§2.1–2.2, 2.4–2.5 for the
  forest decoder, the suffix-minimum depth formula, good rotation indices and
  the Vervaat bijection.
- §§3.1–3.2, 3.4 give construction by independent fields, branching, finite
  product masses and the independent forest stopped at `−r`. In §5.3 negative
  drift ensures that the restriction to finite trees is a probability law.
- §§4.1–4.3 give product weights, the partition identity, the rotation
  representation, admissibility and the strictly increasing mean of a tilt
  under the branching hypothesis. In the prototypes `treeWeight` multiplies
  weights over the preorder list. The discrete measurable structure and
  `partitionFunction`, `simplyGeneratedLaw` and `sizeConditionedLaw` specialize
  the supplier to unit labels. `tiltedLaw` uses its formula unchanged.
- §4.7(a) supplies the lattice estimate for the triangular array with fixed
  finite support in §3.3. Only this part of §4.7 is used. Section 5.4 of the
  supplier gives the critical local limit for laws other than `δ₁`, along
  the span class. The comparison in §4.3 uses no second moment.

### From TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays

§6.1 supplies the predicates `IsRegularlyVarying` and `IsSlowlyVarying` copied
in the prototypes and uniformity on compact subintervals of `(0,∞)` for
measurable functions. Use §§6.2–6.3 for tail integrals and truncated moments,
§5.3 for the independent array criterion with a limit jump measure diffuse
at the cutoff, §7.2 for stable exponents and §7.4 for domains of attraction
and normings, including truncated centring at index one.

### From TauCetiRoadmap.StableLocalLimitTheorems

§§1.1–1.4 give maximal lattice span, identification of the bounded uniformly
continuous density vanishing at infinity, norming ratios and Potter bounds.
Use §2.1 at span one for complete blocks in §6.2 and §4.1 for the unit-window
concentration bound in §7.1. The normalized sums meet the domain hypothesis
by §5.2 and by the index-one tail criterion respectively.

## References

All Janson numbers in this roadmap refer to the journal edition. The journal adds a
section on condensation, so the allocation and maximum-degree numbers differ
from the first preprint.

- **FKZ.** S. Foss, D. Korshunov and S. Zachary,
  [*An Introduction to Heavy-Tailed and Subexponential Distributions*, 2nd ed.](https://doi.org/10.1007/978-1-4614-7101-1_4),
  2013, Chapter 4, pp. 75–85.
- **BGT.** N. H. Bingham, C. M. Goldie and J. L. Teugels,
  [*Regular Variation*](https://doi.org/10.1017/CBO9780511721434.003),
  first paperback edition with additions, 1989, Theorems 1.5.2 and 1.5.6, pp. 22 and 25.
- **DDS.** D. Denisov, A. B. Dieker and V. Shneer,
  [*Large deviations for random walks under subexponentiality: the big-jump domain*](https://arxiv.org/pdf/math/0703265v3),
  2008 reprint, Corollary 2.1, p. 7, proof p. 15, Appendix A, p. 43.
- **AL.** I. Armendáriz and M. Loulakis,
  [*Conditional distribution of heavy tailed random variables on large deviations of their sum*](https://arxiv.org/pdf/0912.1516v4),
  v4, 2011, (2.4)–(2.6), Theorem 1 and (3.2)–(3.8), pp. 2–3 and 6–7.
- I. Kortchemski, [*Condensation in random trees*](https://igor-kortchemski.perso.math.cnrs.fr/graal.pdf),
  CIRM course, 3 July 2019, Theorems 5.4 and 5.6, pp. 30–33.
- I. Kortchemski, [*Limit theorems for conditioned non-generic Galton–Watson trees*](https://igor-kortchemski.perso.math.cnrs.fr/articles/AIHP580.pdf),
  Annales de l’Institut Henri Poincaré, Probabilités et Statistiques **51** (2015),
  Theorems 1–4, pp. 490–492, §2.1, p. 497, Proposition 2.6 and Corollary 2.7.
- S. Janson, [*Simply generated trees, conditioned Galton–Watson trees, random allocations and condensation*](https://emis.de/ft/46862),
  Probability Surveys **9** (2012), pp. 103–252, especially §§5–9, 11, 14–16 and 19–20.
- Benedikt Stufler, [*On the maximal offspring in a subcritical branching
  process*](https://arxiv.org/abs/1901.04603v2), v2, Theorem 1.1, (1.1), (1.7),
  PDF pp. 1, 5 (*Maximal offspring*).
- Benedikt Stufler, [*Local limits of large Galton–Watson trees rerooted at a
  random vertex*](https://arxiv.org/abs/1611.01048v3), v3, §§4.1–4.2 and
  §5.2, Theorem 5.3, pp. 6–10 (*Rerooted*).
- Q. Berger, [*Notes on random walks in the Cauchy domain of attraction*](https://arxiv.org/abs/1706.07924v4),
  v4, (1.1)–(1.3), p. 1, Theorem 2.4, p. 4, and §6.2.
- I. Kortchemski and L. Vetter,
  [*Condensation in subcritical Cauchy Bienaymé trees*](https://doi.org/10.1214/25-ECP726),
  Electronic Communications in Probability **30** (2025), Theorems 1.1 and 3.1.
- I. Kortchemski and L. Richier,
  [*Condensation in critical Cauchy Bienaymé–Galton–Watson trees*](https://igor-kortchemski.perso.math.cnrs.fr/articles/AAP1447.pdf),
  Annals of Applied Probability **29** (2019), §1.4, pp. 1841–1843.

### Prior formal work

The following Lean results give points of comparison for the hypotheses,
ordering and centring conventions.

- [Random Trees in Lean](https://github.com/igor-kortchemski/random-trees-lean/tree/3fe0ebb65a83f140bcdc288df6a00d659476cba3),
  revision `3fe0ebb65`. See `window_sum_ratio_linear` and `tvDist_swapDrop_linear` in
  `BGW/Probability/OneLargeJump/LocalBigJump.lean` for regularly varying step laws.
  Compare `isEmbedding_ofTree` in `BGW/LocallyFinite/ExtendedTree.lean` and
  `sizeConditioned_cappedCylinder_tendsto` in `BGW/Spine/CondensationTree.lean`.
  The latter assumes `IsNongenericLaw`. Section 4.3 here also treats irregular
  boundary laws and zero radius.
- [Non-generic BGW trees](https://github.com/igor-kortchemski/nongeneric-bgw-trees/blob/f702e7245b6613ab4012fd14f1d15df00c46bb26/NongenericBGWTrees/SectionStatements.lean),
  revision `f702e7245`, `NongenericBGWTrees/SectionStatements.lean`,
  `theorem2_1` for the centred version of the deletion law.
- [Subcritical Cauchy trees](https://github.com/igor-kortchemski/condensation-subcritical-cauchy-bienayme-trees/blob/58a41256519b3653bd722b9b390ff134aa638e46/SubcriticalCauchy/Theorem31.lean),
  revision `58a412565`, `SubcriticalCauchy/Theorem31.lean`,
  `paper_deleted_maximum_tvDist` for deletion at index one.
