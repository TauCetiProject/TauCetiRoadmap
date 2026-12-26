# Roadmap: exploring random graphs through the critical window

**Summary.** Explore a graph by revealing neighbours of one waiting vertex at a time,
restarting whenever a component ends. Record the number of new neighbours minus one at
each step. Strict new minima of the resulting walk cut it into components. Its height above
its running minimum counts the possible extra edges at each step. This single walk thus
gives both component sizes and, for the graph with independent edges of probability p, the
conditional law of the numbers of edges in excess of a tree.

For fixed c ≥ 0 and p = c/n, the walk on n vertices, divided by n and run at speed n,
converges in probability uniformly on [0,1] to the solution of a reflected drift equation.
At p = 1/n the chance of any component of size at least k is at most C n k⁻³ᐟ² for an
absolute C and every integer k ≥ 1.

Fix any real λ and take p = 1/n + λ n⁻⁴ᐟ³ for large n. Run the walk at speed n²ᐟ³, divide
heights by n¹ᐟ³ and interpolate linearly. **Jointly in distribution** as n tends to infinity,

- the path converges uniformly on compact time intervals in law to
  X(t) = B(t) + λt − t²/2 with B standard Brownian motion,
- the decreasing component sizes divided by n²ᐟ³ converge in the square-summable sequence
  norm to the decreasing lengths of excursions of X above its running minimum,
- the corresponding surplus counts converge in the product of discrete count spaces to
  counts which, given X, are independent Poisson variables of means the areas of those
  excursions above the running minimum.

In particular, at every fixed rank the size divided by n²ᐟ³ stays bounded above and away
from zero with arbitrarily high probability. Given a graph on n > 0 vertices, a uniform
vertex sees a component of conditional mean size n⁻¹ ∑_C |C|², summed over components C.
Dividing this random conditional mean by n¹ᐟ³ gives the squared norm of the rescaled
sizes. It therefore converges in distribution to the sum of squared excursion lengths.

BranchingProcessesAndRandomGraphs supplies single-component comparisons and total progeny
laws. StochasticCalculus supplies Donsker's theorem. Tau Ceti's Brownian motion library
gives the limiting process, MathematicalStatisticsAsymptotic transfers convergence under
small errors, and SkorokhodSpace realizes converging path laws on one probability space.

Layer 1 identifies components and conditional edge laws. Layer 2 proves the fluid and
critical estimates, including a functional limit and control of components starting late.
Layer 3 matches intervals and transfers that control to Brownian excursions. Layer 4
passes to norm convergence and samples the surplus counts jointly with the path.

## Conventions

- Use `SimpleGraph (Fin n)` and `SimpleGraph.binomialRandom (Fin n) p` for `p : unitInterval`.
  Vertices, steps and ranks start at zero. Use the supplier's `componentSize`,
  `maxComponentSize` and `edgeProb c n` (clip c/n to [0,1]). Counts are natural numbers,
  the walk is integer-valued and all scaling and area calculations are real.
- In the window write `h = n^(1/3)`, `pₙ = clip((1 + λ/h)/n)`, `graphLaw λ n = G(n,pₙ)`.
  In Lean real division by zero gives zero. At n = 0 both probability conventions give
  zero and there are no steps. For fixed λ, eventually `0 < pₙ < 1` without clipping.
  All limits in n are along natural numbers tending to infinity.
- Use `PathSpace = C(ℝ≥0, ℝ)` with its compact-open topology and Borel sets,
  `TauCeti.wienerMeasure` and `TendstoInDistribution` on varying sample spaces. For finite
  histories use identities of event probabilities before dividing by the probability of
  a history. Conditional descriptions by division apply on positive-mass histories.
- Sources [C] and [A] are listed at the end. [C, §8.3.2, Proposition 8.5, p. 122]
  treats a Poissonized model. Here the number of vertices is deterministic throughout.
  Auxiliary Poisson variables approximate centred increments on that same time grid.

## Layer 1: a complete exploration

### 1.1 Restart times and reflection

Start with empty processed and waiting sets. At step k < n take the least waiting vertex,
or the least unprocessed vertex if the waiting set is empty. Call it current. Let Uₖ
be the vertices outside processed, waiting and current. Discover the neighbours of current
in Uₖ. Move current to processed and replace it in waiting by the discoveries. Record
`S₀ = 0`, `Sₖ₊₁ − Sₖ = Dₖ − 1` for Dₖ discoveries. Freeze both state and walk after n.
Our state is **before** choosing the next root. Choosing it takes no extra step
([C, §7.1, pp. 104–105, (7.1)], which records the stack after restart).

Prove `exploration_state`. For k ≤ n, processed and waiting are disjoint, processed has
size k and waiting is empty exactly at 0 and at strict descending records of S. Current
is a singleton for k < n. At k = n all vertices have been processed, so both waiting
and current are empty. The number of other waiting vertices, `slots`, satisfies

    Rₖ = Sₖ − min_{j≤k} Sⱼ        (k ≤ n),
    |Uₖ| = n − k − 1 − Rₖ         (k < n).

Prove the state recurrences, monotonicity of processed and of the discovered set, and
that every vertex is current exactly once. For the induction, if the waiting size is W
then `R = max(W−1,0)` and the new waiting size is R + D. A new record occurs just when
that sum is zero, and lowers the minimum by precisely one. Include n as a boundary.

*Needs:* Mathlib finite sets, ordered finite types and simple graphs.

**Check.** On the path 0–1–2, S is (0,0,0,−1). There is one block. Cutting at each
return to the running minimum gives three. For the edgeless graph `Sₖ = −k` for k ≤ n.
When n = 0 the initial state is already terminal, with no current vertex.

### 1.2 Components and surplus

Cut [0,n) into half-open blocks [l,r) between successive boundaries. Prove that the
sets of vertices processed in these blocks are precisely the supports of the connected
components, each appearing once, with size r−l. The discoveries after the root give
one parent edge per remaining vertex. A block cannot have an edge to a subsequent
block, since processing its earlier endpoint would have discovered the other one.
Prove `blocks_components`, including

    |edges of the induced graph| = (r−l−1) + surplus,

where `surplus` counts edges from current to other waiting vertices, step by step.
Classify each edge at the earlier processing time of its endpoints to get the identity.
There are `opportunities = ∑_{l≤k<r} Rₖ` possible such edges. Compare the reconstruction
from the breadth-first walk in [A, §1.3, (4)–(7), pp. 814–816].

Sort blocks by decreasing length and then increasing l. Prove the permutation and ordering
lemmas, the size sum n, and `largest_eq` identifying rank zero with `maxComponentSize`.
Pad by (0,0) with zero size, opportunities and surplus, also for the empty graph.

*Needs:* §1.1; BranchingProcessesAndRandomGraphs §2.1, §3.1; Mathlib connected components and induced graphs.

**Checks.** With just edges {0,2} and {1,3} on four vertices the two blocks have length
two and start at 0 and 2 in rank order. On the complete graph on four vertices the walk
is (0,2,1,0,−1) and there are three surplus edges.

### 1.3 Adaptive exposure

For each graph G let its history through k specify the successive states up to k. The
tested pairs are all unordered current–Uᵢ pairs at steps i < k. Prove `history_iff`.
Another graph has this history exactly when it agrees with G on these pairs. Forward,
recover each discovery set from successive states by intersecting the new waiting set
with Uᵢ. Backward, induct on steps. The tested sets at different steps are disjoint and
contain no loops.

Prove the following finite conditioning rule for every p, including 0 and 1. On a given
history, prescribing any disjoint untested sets of a present and b absent off-diagonal
pairs has joint probability with that history equal to its mass times `p^a (1−p)^b`.
In particular the unprocessed induced graph has its original independent-edge law on
that fixed vertex set, and `transition` gives

    P(history through k and Dₖ = j) = P(history through k) Bin(|Uₖ|,p){j}   (k < n).

Sum over histories for the same walk prefix to obtain the same transition given the
prefix, using §1.1. This gives [C, Propositions 7.1–7.2, pp. 105–106] under the state
convention here. Include the filtration generated by the states and the conditional mean
`|Uₖ|p` and conditional variance `|Uₖ|p(1−p)` of Dₖ.

*Needs:* §1.1; Tau Ceti edge-pattern law, sums of Bernoulli variables and binomial moments.

**Check.** At k = 0 the binomial has n−1 trials for n > 0. At k = n−1 it has none.

### 1.4 Conditional law of all surplus counts

Show that every potential surplus pair stays untested throughout. Neither endpoint
was processed earlier, and one is processed now without testing that pair. Each such pair
occurs just once. On every full history these are fixed disjoint families indexed by
block. The counts of possible pairs, the blocks themselves and their ranks are determined
by the walk. Thus for every realizable walk s, finite set I of ranks and natural counts aᵢ,
prove `surplus_factorization` by summing the full history identities,

    P(S = s and surplusᵢ = aᵢ for i ∈ I)
      = P(S = s) ∏_{i∈I} Bin(opportunitiesᵢ(s),p){aᵢ}.

This also explains why the breadth-first convention of [A, §1.3] gives the same joint
walk and count law. Prove invariance under any deterministic choice among waiting
vertices from the past discoveries, keeping the same restart rule. Record the chosen
vertices and discoveries in the history. The same cylinder argument leaves the transition
and conditional count probabilities unchanged, so induction gives the same law.

*Needs:* §§1.1–1.3; Tau Ceti sums of Bernoulli variables.

**Check.** A triangle and the star with edges {0,1}, {0,2} both have walk (0,1,0,−1).
Only the pair {1,2} is a surplus opportunity. Given this walk the surplus is Bernoulli(p)
whenever the walk has positive probability.

## Layer 2: two scales for the same walk

### 2.1 The fluid curve

For c ≥ 0 let a be the largest solution in [0,1] of `1−a = exp(−ca)`. Show that a = 0
for c ≤ 1 and that for c > 1 it is the unique positive solution, by strict concavity of
`1−t−exp(−ct)` for positive c. Define on [0,1]

    f(t) = 1 − exp(−ct) − t                         for t ≤ a,
           (c−1)(t−a) − c(t²−a²)/2                  for t ≥ a.

Prove it is the unique continuously differentiable solution with `f(0)=0` and

    f′(t) = c(1 − t − f(t) + min_{s≤t} f(s)) − 1.

The running minimum is zero up to a, then f itself. The derivatives agree at a and are
Lipschitz. For uniqueness the reflected values differ by at most twice the past uniform
error, so use Grönwall. Prove `fluid_limit` under `G(n,edgeProb c n)`,

    max_{0≤k≤n} |Sₖ/n − f(k/n)| → 0 in probability.

Include the equivalent uniform step and polygonal versions, using the modulus of f.
This is [C, §7.2, Theorem 7.3, pp. 107–108] for c > 0 with the explicit endpoint c = 0.

For arbitrary p build the martingale `Mₖ = ∑_{i<min(k,n)} (Dᵢ−p|Uᵢ|)`. Prove
`E Mₖ² ≤ k n p` by conditional variance addition and
`P(max_{j≤k}|Mⱼ| ≥ x) ≤ k n p/x²` for x > 0 by the maximal inequality applied to
its square. Eventually np = c here. Sum the drift at mesh 1/n and compare with f
by discrete Grönwall. The error on the scale of S/n from the extra 1 in
`n−i−1−Rᵢ`, the Euler remainder and the grid approximation to the running minimum is
`O_c(n⁻²)` per step. The remaining drift error is bounded by 2c/n times the
past maximum error. Take the maximum of the cumulative noise before applying Grönwall.

*Needs:* §1.1, §1.3; BranchingProcessesAndRandomGraphs §3.2; Mathlib real calculus and martingale maximal inequality.

**Check.** At c = 0 the curve is −t. At c = 1 it is −t²/2. Both have zero reflection
on [0,1], although the second has a nontrivial critical limit on a shorter clock.

### 2.2 An upper bound at the centre of the window

Prove `critical_upper`. There is an absolute C > 0 such that for every n and every integer
k ≥ 1 under `G(n,edgeProb 1 n)`,

    P(maxComponentSize ≥ k) ≤ C n / (k √k).

For 1 ≤ k ≤ n dominate a vertex's component by the total progeny with Bin(n,1/n)
offspring. For Poisson(1) offspring extinction is certain by the least fixed point of
`s ↦ exp(s−1)`. Total progeny is therefore finite almost surely. By the supplier's
progeny formula and the Poisson sum law its mass at j ≥ 1 is `exp(−j) j^(j−1)/j!`,
at most a constant times `j^(−3/2)` by Stirling. Its tail is at most `C₁/√k`.
The supplier's binomial comparison adds at most
`n⁻¹ ∑_{1≤s<k} C₁/√s ≤ 2 C₁√k/n`, still of order `1/√k`. Divide the expected number
of vertices in components of size at least k by k, as in [C, §7.3.2, pp. 112–113].
This gives the integer bound including k = 1. The event is empty for k > n.

*Needs:* BranchingProcessesAndRandomGraphs §1.2, §2.1, §2.4, §3.1, §3.2; Tau Ceti extinction and Poisson laws; Mathlib Stirling bound.

**Check.** At n = k = 1 the probability is one. The bound requires C ≥ 1 even though
the binomial offspring process at these parameters lives forever.

### 2.3 Coupling the noise to independent increments

For each λ ∈ ℝ and T > 0, prove `noise_coupling`. There is a finite C > 0 such that
for every sufficiently large n there is one coupling of `graphLaw λ n` with an infinite
sequence of independent Poisson(1) variables Zᵢ under which, for every x > 0,

    P(max_{k≤T h²} |Mₖ − ∑_{i<k}(Zᵢ−1)| ≥ x) ≤ C h/x²,       p = pₙ.

Build independent rows of n independent pairs (X,Y), X Bernoulli(pₙ), Y Poisson(1/n).
Start X at `1{Y>0}` of mean α. With independent uniforms flip a fraction
`(pₙ−α)/(1−α)` of the zeros if pₙ ≥ α, or `(α−pₙ)/α` of the ones otherwise. Prove

    E (X−Y)² ≤ 2|α−pₙ| + 2 E[Y(Y−1)] = O_λ(1/(nh) + 1/n²).

In row i < n assign the first |Uᵢ| Bernoulli variables to the queries in label order.
Fill all remaining untested pairs at the end by additional independent Bernoulli trials.
Prove the resulting graph has the stated marginal. For a fixed graph the required
row entries and final bits are exactly one constraint per off-diagonal pair by §1.3.
Let Zᵢ sum all n Poisson entries of row i, including unused ones. Keep the rows beyond the
end of the exploration for the infinite sequence.

The difference in the display is a martingale before taking absolute values, with
respect to the revealed rows. Its conditional variance increment is at most
`C₁/h + (n−|Uᵢ|)/n`, the second term for unused entries. Since `E Rᵢ ≤ i n pₙ` by
counting all discoveries, the expected variance sum for `i < ⌊T h²⌋` is `O_{λ,T}(h)`.
Apply the square maximal inequality on that horizon. This construction keeps the
random depletion of unseen vertices in the predictable drift.

*Needs:* §1.1, §1.3, §2.1; Mathlib independent products and martingales; Tau Ceti Poisson sums and moments.

### 2.4 The fixed-vertex functional limit

For every real λ prove `drift_limit`. With probability tending to one the maximum
over `0 ≤ k ≤ T h²` of the following absolute error is below any prescribed ε > 0,
for each fixed T > 0 and `t = k/h²`,

    |(Sₖ−Mₖ)/h − (λt−t²/2)|.

For large n the raw conditional drift at i is `λ/h − pₙ(i+1+Rᵢ)`. For
`L = ⌊T h²⌋` prove `max_{k≤L} Rₖ ≤ 2 max_{k≤L} |Mₖ| + L max(λ,0)/h` by subtracting
the value of S at a running minimum and dropping the nonpositive depletion.
The right side is bounded in probability after division by h by §2.1. Thus the
Rᵢ term in the divided sum vanishes in probability since `L pₙ → 0`. The term
`pₙ k(k+1)/(2h)` differs uniformly from `t²/2` by a quantity tending to zero.

Define `polygon` by linear interpolation of `Sₖ/h` at times `k/h²`, constant from
step n onward, identically zero at n = 0. Prove continuity, grid evaluation and the
following `exploration_limit` in the compact-open path space,

    polygon ⇒ X,       X(t) = B(t) + λt − t²/2.

Here B has Wiener measure. Compare [A, Theorem 3, p. 816], with a breadth-first walk
and a step path. The following route supplies the interpolation and the fixed-vertex
proof for the chosen exploration.

1. For fixed T > 0 work through time T+1 in the two estimates to cover the last
   fractional step. Use §2.3 with x = ε h. Interpolation gives the same uniform
   error bound, up to the vanishing modulus of the deterministic drift.
2. Apply Donsker to the centred Poisson(1) increments with `m = ⌈T h²⌉` terms.
   At s ∈ [0,1] evaluate the unit-time polygon at `s T h²/m` and multiply by
   `√m/h`. These changes give exactly the noise comparison polygon at Ts.
   By an almost surely uniformly convergent representation on [0,1] and uniform
   continuity of its limit, it converges in law to `√T B(s)`, equal in law to
   `B(Ts)` by Gaussian increments. Add the drift and use Slutsky on the coupling.
3. Prove the extension to the half-line. Metrize compact convergence by the sum over
   positive integers j of `2^(−j)` times the sup distance on [0,j] truncated at 1.
   Stopping both paths at integer T changes this distance from each original to
   its stopped path by at most `2^(−T)`. Apply convergence on [0,T] to tests of the
   stopped paths. Let T grow for bounded Lipschitz tests. Approximate a closed-set
   indicator from above by truncated distance cutoffs to conclude weak convergence.

*Needs:* §1.1, §1.4, §2.1, §2.3; StochasticCalculus §1.5; SkorokhodSpace §2.2; MathematicalStatisticsAsymptotic §1.1; Tau Ceti Wiener measure and Poisson moments; Mathlib weak convergence.

**Check.** The depletion sum begins at i+1. At λ = 0 and k = 1 the conditional
drift is −1/n. Omitting the root from the count of excluded vertices gives zero.

### 2.5 Control of components starting late

Let `lateMass(m)` be the sum of `((r−l)/h²)²` over blocks with l ≥ m.
Prove `late_bound`. For every fixed λ and `T > max(0,λ)`, eventually in n,

    E lateMass(⌊T h²⌋) ≤ 2/(T−λ).

Condition through step m **before** choosing the next current vertex, with m the
displayed cutoff. The vertices outside processed and waiting, at most n−m in number,
induce a fresh independent-edge graph by §1.3. Every block starting at or after m
is a whole component of that graph. Vertices of a block straddling m can contribute
other components to the induced graph, which only increases the bound. Prove that
for a graph on u vertices with up < 1 the expected sum of squared sizes is at most
`u/(1−up)`. Sum the expected component size at each vertex, bounding reachability
by simple paths of length j with at most `u^j` choices and probability `p^j`.
Use `1−(n−m)pₙ ≥ (T−λ)/(2h)` eventually, and divide by h⁴.

For all n, all graphs, every natural m and every integer K ≥ 1 prove `rank_tail_le`,

    ∑_{i≥K+1} (sizeAt(i)/h²)² ≤ lateMass(m) + (m/h²)²/K.

Deleting the K+1 largest terms minimizes the remainder. Instead delete the unique
crossing block if present and the K largest blocks wholly before or ending at m
(or all if fewer). The remaining early lengths sum to at most m and each is at
most m/K. Include the zero-vertex case separately.

*Needs:* §§1.1–1.3; Mathlib path counting and finite expectation.

**Check.** In a connected graph on n > 1 vertices, `lateMass(1) = 0`. The sole
component is still being processed at step 1. The crossing block accounts for the
additional discarded rank.

## Layer 3: record times and excursions

### 3.1 Measurable enumeration

For a continuous path x set `Rₓ(t) = x(t) − min_{0≤s≤t} x(s)`. A finite excursion
(l,r) has 0 ≤ l < r, Rₓ zero at both endpoints and strictly positive throughout
the interior. Define its duration r−l and area `∫_{(l,r]} Rₓ(t) dt` using Lebesgue
measure ([A, §1.1, pp. 812–813, (1)–(3)]). Prove continuity of reflection on every
compact initial interval with Lipschitz bound 2, constancy of the minimum across each
excursion, disjointness of distinct interiors, countability, and positivity and finiteness
of the area. Prove joint continuity of the integral in the path and the two ordered
finite endpoints, including coincident endpoints, by bounding on a common compact.

Let `Ranks x es` mean that the range of es indexed by ℕ consists of exactly all the
finite excursions and the durations are strictly decreasing. Prove uniqueness whenever
such a sequence exists. The first entry must be longest and the same argument applies
after deleting each initial segment. Define `ranked` by this sequence where it exists
and the constant pair (0,0) everywhere else. Prove `measurable_ranked` including
measurability of the existence set and the coordinate durations and areas.

For the proof build a Borel graph of the relation. Test interior positivity by positive
minima on all closed rational subintervals strictly inside, and endpoint conditions by
continuous evaluation. For exhaustiveness require coverage of every positive rational
time q with `Rₓ(q)>0` **and** some subsequent zero. Existence of that zero can be tested
on compact intervals [q,m] with m integral. Every such q belongs to exactly one finite
excursion by taking the last zero before and first after it. An unbounded terminal
interval has no finite right endpoint. Project the Borel graph by the first coordinate
using the Borel image theorem for injective restrictions, also restricting to any Borel
set of sequences to get measurability on the existence set.

*Needs:* Mathlib continuous maps, compact extrema, integration and standard Borel spaces.

**Checks.** A constant path has no excursions and gets the zero sequence. A path
consisting of two identical positive triangles on [0,1] and [1,2], zero elsewhere,
has two finite excursions of equal length and gets the same default. For the single
triangle of height 1 on [0,1] the area of that interval is 1/2.

### 3.2 Regularity of Brownian motion with parabolic drift

Call a path regular when it satisfies all of the following properties.

- It tends to −∞ and has positive reflected values arbitrarily far out.
- For every δ > 0, `x(t+δ) < x(t)` for all sufficiently large t.
- Any two distinct times at the running minimum with equal path values bound
  an excursion.
- Distinct excursions have distinct durations.

Prove `Regular.ranks`. Every positive point of the reflection lies in a finite
excursion since the path tends to −∞. There are infinitely many excursions, but only
finitely many of duration at least any given δ > 0. Indeed, apply the drop property
with δ/2 at the left endpoint to bound all such starts, then use disjointness. Thus
each excursion has finitely many longer ones and the unique exhaustive ranking exists.

Prove `drifted_regular` for every fixed λ under Wiener measure. Establish a measurable
set of full path law on which all the conditions hold, for transfer to other realizations.
The following route uses only deterministic-time properties of Brownian motion.

1. Almost surely `B(t)/t → 0`, so the negative quadratic dominates and
   `(X(t+δ)−X(t))/t → −δ` for every δ > 0 on the same event. There is almost surely
   no nondegenerate interval of nonincrease. Divide any compact interval with distinct
   rational endpoints into m equal pieces. The drift is Lipschitz there, so each
   Gaussian increment with drift has probability at most 3/4 of being nonpositive
   for all large m. Use independence and a countable union. If the reflection vanished
   throughout a nondegenerate interval, the path would be nonincreasing there.
2. Almost surely the minimum on [0,q] is unique for each positive rational q. For
   rational 0 ≤ a < b ≤ q, the difference between the minima on [0,a] and [b,q]
   contains the independent nondegenerate Gaussian increment across (a,b), after
   separating off the past and the increments from b. Hence equality has probability
   zero. Two minimizers would be separated by such a gap. An interior contact between
   equal record values at l and r would contradict uniqueness at a rational q strictly
   between that contact and r.
3. For any two excursions in time order, choose rational interior points v and q
   respectively. From the path through q one knows the endpoints of the first and the
   left endpoint l of the second. Prove these are measurable on that event using zero
   tests on closed intervals as in §3.1, with a default when the first has not ended.
   Equal lengths force X to return to `X(l)` at the prescribed time `l + duration₁ > q`.
   At fixed q the future increment path is independent of the past. Prove the path
   independence by cylinder sets from independent Gaussian increments, then integrate
   over the past. For each fixed past the required equality has probability zero by
   Gaussian atomlessness. Take the countable union over v,q.

*Needs:* §3.1; Tau Ceti canonical Brownian motion and sublinear growth; Mathlib independent increments, Gaussian laws and product integration.

### 3.3 Matching blocks to excursions

Suppose `nⱼ → ∞`, Gⱼ are deterministic graphs on `nⱼ` vertices and their polygons
converge uniformly on compacts to a regular x. Scale endpoints by dividing by h².
Prove `match_blocks` along every such sequence.

- Every excursion of x is the limit in both endpoints of blocks, choosing any block
  for finitely many exceptional positive graph sizes and allowing (0,0) at size zero.
- If scaled blocks converge to finite endpoints l < r, these bound an excursion of x.
  For every fixed λ the corresponding conditional means
  `pₙ ∑_{i in block} Rᵢ` converge to its area.
- For every T ≥ 0 there is a finite U ≥ 0 such that eventually all blocks with
  scaled start at most T have scaled end at most U.

At the grid times the polygon's reflection equals `Rᵢ/h` by linearity between knots.
At the two boundary times it vanishes and the raw polygon decreases by precisely 1/h
between these endpoints. Passing to the limit gives two equal record values, so
regularity proves the second assertion about endpoints. For the area, the grid sum
`h⁻³ ∑ Rᵢ` is a Riemann sum with mesh `h⁻²` on varying intervals. Use uniform convergence
of reflections and the modulus of continuity of the limit on a containing compact,
then `n pₙ → 1`.

Conversely, fix an interior time of the excursion. At a nearby grid time the reflection
is eventually bounded strictly away from zero. The containing block has bounded scaled
start. Its end is bounded as well. Choose a future time where x lies strictly below
the minimum through the interior time. Compact convergence at nearby grid points
forces a strict record by then. Any subsequential endpoint limit contains the interior
time strictly inside, since both endpoints have zero reflection. Thus it is the desired
excursion by the preceding argument. For the uniform bound choose a time after T
where x drops strictly below the minimum on [0,T]. At a nearby grid point the polygon
is eventually below every possible starting value through T, forcing all those blocks
to end by that grid point. Any fixed U larger than the chosen time works.

*Needs:* §1.1, §1.2, §2.4, §3.1, §3.2; Mathlib compactness and Riemann sums.

**Check.** Between two strict records the discrete reflection can vanish at an
intermediate grid point, as on 0–1–2. The exact endpoint drop is what makes the
regularity condition apply in the limit.

### 3.4 Square summability

For every fixed λ write (lᵢ,rᵢ) for the ranked excursions of X and Lᵢ for their durations.
For every `T > max(0,λ)` prove `excursion_tail`,

    E ∑_{i : lᵢ > T} Lᵢ² ≤ 2/(T−λ),         ∑ᵢ Lᵢ² < ∞ almost surely.

Use a nonnegative extended integral for the first bound. [A, Lemma 25, p. 843] gives
finite expectation of the full squared sum. The cutoff estimate here comes from the
graphs, and almost sure finiteness suffices for the full sum.

Use Skorokhod representation for the polygon laws from §2.4 on the Polish path space.
On a set of full measure every finite polygon belongs to the corresponding finite image.
Choose a measurable representative graph for each image point and a fixed default
elsewhere. Grid evaluation recovers the walk, so all block endpoints, sizes, opportunities
and late masses have the right **joint** law with the polygon. Only these statistics are
recovered. For each finite set of limit ranks with starts strictly after T, §3.3 matches
them to eventually distinct blocks starting at or after `⌊T h²⌋`. Take the supremum of
these finite bounds and apply Fatou and §2.5. No measurable selection of the matching
blocks is needed. The remaining excursions ending by T have total length at most T
and at most one further excursion starts by T and ends after it.

*Needs:* §1.1, §1.2, §2.4, §2.5, §§3.1–3.3; SkorokhodSpace §2.2; Mathlib Fatou lemma.

## Layer 4: joint convergence

### 4.1 Norm convergence of sizes and convergence of areas

Use Mathlib's `lp (fun _ : ℕ ↦ ℝ) 2` with its norm topology and Borel sets. Prove
separability by finite rational sequences, continuity of coordinate projections,
and the truncation and squared tail identities for this norm. For a sequence z,
`pack z` is z bundled in this space when square summable, zero otherwise.
Prove `ranked_sizes_api`. The scaled finite sizes lie in the space without changing
any coordinate and the map `x ↦ pack (lengths x)` is Borel. Square summability is
Borel by boundedness of finite squared sums. Use finite truncations on that set and
zero elsewhere to obtain a pointwise limit of measurable maps. Supply the Borel
product identifications for the joint laws below.

For every fixed λ prove `ranked_limit` in the product of path space, normed ℓ²
and countably many real lines with their product topology,

    (polygon, (sizeAt(i)/h²)ᵢ, (pₙ opportunitiesᵢ)ᵢ) ⇒ (X, (Lᵢ)ᵢ, (Aᵢ)ᵢ),

where Aᵢ is the area of ranked excursion i of X. The area coordinate retains the
conditional means needed to sample the counts.

Work on the representation in §3.4. Prove convergence in probability there.

1. For the first J ≥ 1 ranks choose η > 0 small, then T large, so with arbitrarily
   high probability their limit durations exceed 2η and starts are less than T.
   The chance of **any** finite-graph block starting at or after `⌊T h²⌋` with scaled
   length ≥ η is eventually at most `2/((T−λ)η²)` by §2.5. Increase T to make this small.
2. On the good limit event, match the J intervals by §3.3. Along indices without
   that late-block event they must eventually be the first J in the same order.
   Otherwise a competing block of scaled length ≥ η starts before T, ends in a
   path-dependent bounded interval by §3.3, and along a subsequence converges to an
   excursion at least as long as rank J−1. It must coincide with one of the first J.
   But disjoint blocks cannot both converge to the same positive interval. Strict
   separation of the J limit lengths fixes their order. For any ε > 0 let an error mean
   a size or mean discrepancy of at least ε at one of the first J ranks. The indicator
   of the intersection of the good limit event, an error and absence of the late-block
   event tends almost surely to zero. Apply bounded convergence. Bound the remaining
   error probability by the probability of the bad limit event plus that of the
   late-block event, both arbitrarily small by step 1. This proves convergence in
   probability without assuming almost sure eventual absence of late blocks.
3. For any b > 0, the finite squared tail beyond the first K+1 terms exceeds b with
   probability at most `4/((T−λ)b)` eventually if `T²/K ≤ b/2`. First increase T,
   then K. The Brownian tail tends to zero almost surely by §3.4. Combine with
   finite-rank convergence and the triangle inequality. Coordinate convergence in
   probability suffices for the mean sequence by a summably weighted truncated metric.
   Joint convergence in probability implies the claimed weak convergence by extracting
   almost surely converging subsequences and integrating bounded continuous tests.

*Needs:* §1.2, §1.4, §2.5, §§3.1–3.4; Mathlib sequence spaces and weak convergence.

**Check.** The decreasing finite vectors with m entries `1/√m` and zeros thereafter
tend coordinatewise to zero while their squared norms stay one. Rank convergence
alone would miss this mass.

### 4.2 Sampling and stability of surplus counts

For a probability ρ on ℕ define `draw ρ u` at 0 < u < 1 by the lower quantile of
its image on ℝ, floored to ℕ. Set it to zero at 0 and 1. Prove that under a uniform
level it has law ρ, using `draw ρ u ≤ k ↔ u ≤ ρ[0,k]` on the interior. Prove joint
measurability in a Poisson rate and the level by this test. For a path x put
`marks(x,u)ᵢ = draw(Poisson(Aᵢ(x)),uᵢ)` with Aᵢ defined from `ranked` including
its default. Prove `marks_law`. This function is jointly measurable, and for each
fixed x its law under independent uniform coordinates is the product of those
Poisson laws. The same sampling rule gives independent binomial counts for each
fixed finite walk with its opportunities.

Prove `draw_limit`. For natural mₙ, probabilities pₙ tending to zero and
`mₙ pₙ → r ≥ 0` finite, for almost every uniform level u,

    draw(Bin(mₙ,pₙ),u) = draw(Poisson(r),u)    eventually in n.

For r > 0, mₙ tends to infinity. At fixed k expand the falling factorial in the
binomial mass, multiply by `pₙ^k` and use `(1−pₙ)^(mₙ−k) → exp(−r)` by logarithms.
At r = 0 bound the chance of any success by `mₙ pₙ`. Sum to fixed k and exclude
the countably many levels equal to limiting cumulative probabilities and the two
endpoints. The two inequalities locating the limit sample are then strict, with
only the upper threshold to check at zero.

*Needs:* §3.1; Tau Ceti discrete quantiles and Poisson measurability; Mathlib binomial and Poisson laws, countable product probabilities.

**Check.** When mₙ = 0 there is no need for growing trial counts. Both samples are
zero at every level for the limiting rate zero.

### 4.3 The marked critical window

Prove `critical_limit` for every fixed λ ∈ ℝ,

    (polygon, (sizeAt(i)/h²)ᵢ, (surplusᵢ)ᵢ) ⇒ (X, (Lᵢ)ᵢ, marks(X,U)),

where U is an independent sequence of independent uniform levels and the spaces are
`PathSpace × ℓ² × ℕ^ℕ`, with the product topology on the discrete count coordinates.
The component marginal is [A, Corollary 2, p. 814] with the rank convention of §1.2.
Here the convergence retains the exploration alongside the sizes and counts.

Adjoin one independent uniform sequence to the representation in §4.1. Sample from
the finite binomial laws using the recovered opportunities. By §1.4 this gives exactly
the required joint law, first on all finite cylinders, then on the product. This step
restores the random surplus information lost when taking a representative graph.
From any subsequence extract a further one along which paths, normed sizes and all
mean coordinates converge almost surely. For each such realization apply §4.2 at each
rank, intersect countably many full-measure sets of levels and use Fubini to obtain
almost sure joint convergence along that subsequence. Integrate bounded continuous
tests and use the subsequence criterion.

Prove `size_window`. For every fixed λ, every fixed rank i and every ε > 0, there
exist 0 < a < b such that eventually

    P(a n²ᐟ³ < sizeAt(i) < b n²ᐟ³) > 1−ε.

Use the open interval bound for convergence in law and `0 < Lᵢ < ∞` almost surely.
Taking λ = 0 gives the matching order for §2.2.

*Needs:* §1.2, §1.4, §3.2, §3.4, §4.1, §4.2; Mathlib product integration and weak convergence.

**Check.** At any fixed rank the limiting conditional probability of zero surplus is
`exp(−Aᵢ)`, strictly between zero and one almost surely. The surplus remains unscaled.

## Scope and ownership

The graph theorem concerns every fixed value of λ for the simple independent-edge
graph. Dynamics as λ varies, the multiplicative coalescent, and metric limits of
components are outside this scope.

- RandomGraphs §0.2 owns the static finite patterns and restrictions. Layer 1 uses their
  library implementation to handle a random sequence of queries and untested surplus pairs.
- BranchingProcessesAndRandomGraphs owns the single-cluster comparisons, the subcritical
  maximum and the supercritical giant. Here the walk restarts and encodes **all**
  components. The fluid result concerns that entire walk.
- GraphSearchStructure treats depth-first forests. The current-vertex rule here uses
  waiting labels, with a distributional comparison to breadth-first search in §1.4.
- SpectrallyPositiveLevyProcesses treats excursions of processes with stationary
  independent increments. Layer 3 ranks intervals of continuous paths and proves
  almost sure regularity for time-dependent drift. It uses no excursion intensity
  from the stationary setting.

## Exact supplier contracts

Library paths below are relative to the indicated revision. The roadmap contracts
refer to the corresponding `TauCetiRoadmap/<area>/README.md` and `Suggested.lean` in
[TauCetiRoadmap](https://github.com/TauCetiProject/TauCetiRoadmap/tree/ea07cc6582baff7a8923370189982a17e621396f/TauCetiRoadmap).

### From Mathlib

Use [Mathlib](https://github.com/leanprover-community/mathlib4/tree/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib).

- `Probability/Combinatorics/BinomialRandomGraph/Defs.lean` gives
  `SimpleGraph.binomialRandom`. `Combinatorics/SimpleGraph/Connectivity/Connected.lean`
  supplies `SimpleGraph.connectedComponentMk` and `SimpleGraph.ConnectedComponent.supp`.
- Use `ProbabilityTheory.binomial` and `poissonMeasure` on ℕ from
  `Probability/Distributions/Binomial.lean` and `Probability/Distributions/Poisson/Basic.lean`.
  `Probability/ProductMeasure.lean` and `Probability/Independence/InfinitePi.lean` supply
  `Measure.infinitePi` and `iIndepFun_infinitePi` for the rows and uniforms.
- `Probability/Martingale/OptionalStopping.lean` supplies `MeasureTheory.maximal_ineq`
  for a nonnegative submartingale on a finite measure space. Use
  `Stirling.le_factorial_stirling` from `Analysis/SpecialFunctions/Stirling.lean` in §2.2.
- Use `MeasurableSet.image_of_measurable_injOn` from
  `MeasureTheory/Constructions/Polish/Basic.lean` on the Borel ranking graph,
  `lp.norm_eq_tsum_rpow` from `Analysis/Normed/Lp/lpSpace.lean` for exponent 2,
  and `TendstoInDistribution` with
  `tendstoInDistribution_iff_forall_integral_rclike_tendsto` from
  `MeasureTheory/Function/ConvergenceInDistribution.lean` for measurable variables and
  bounded continuous real tests.

### From Tau Ceti

Use [Tau Ceti's probability library](https://github.com/TauCetiProject/TauCeti/tree/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Probability).

- `Combinatorics/BinomialRandomGraph/Basic.lean` supplies
  `SimpleGraph.binomialRandom_setOf_subset_and_disjoint_edgeSet` for disjoint finite
  off-diagonal patterns and `SimpleGraph.binomialRandom_map_comap` for injections.
- Under `TauCeti.Probability` use `iIndepFun.hasLaw_sum_bernoulli` and
  `variance_id_map_cast_binomial` from `Distributions/Binomial/Basic.lean`,
  `pgf_poissonMeasure` and `variance_id_map_cast_poissonMeasure` from
  `Distributions/Poisson/Basic.lean`, `map_sum_pi_poissonMeasure` from
  `Distributions/Poisson/Sum.lean` and `measurable_poissonMeasure` from
  `Distributions/Poisson/Measurability.lean`. `GaltonWatson/Extinction.lean`
  supplies `Measure.isLeast_extinctionProb` on [0,1] for offspring probabilities.
- `BrownianMotion/WienerMeasure.lean` gives `TauCeti.wienerMeasure` and
  `TauCeti.isBrownianReal_eval_wienerMeasure`. `BrownianMotion/TimeInversion.lean`
  gives `ProbabilityTheory.IsBrownianReal.tendsto_div_atTop` for almost sure
  sublinear growth.
- `Quantile/Discrete.lean` gives `Measure.isLeast_quantile_map_natCast` for
  probabilities on ℕ at interior levels.

### From BranchingProcessesAndRandomGraphs

Import its three graph definitions directly in the prototype. The conventions used
in §§2.1, 3.1 and 3.2 of that roadmap give `componentSize` by cardinality of the
component support, `maxComponentSize` by finite supremum and `edgeProb` by clipping.
For §2.2 use the following results with total progeny Z in `ℕ∞`, starting from one.

- §1.2, `IsGaltonWatson.natCast_mul_measure_totalProgeny_eq`, gives
  `j P(Z=j) = ν^{*j}{j−1}` for offspring probability ν and 1 ≤ j.
- §2.1, `binomialRandom_le_componentSize_le`, bounds a vertex's size tail at k by
  `P_Bin(n,p)(Z≥k)` for all p and k.
- §2.4, `abs_binomial_sub_poisson_totalProgeny_le`, bounds the absolute difference
  of that progeny tail and the Poisson(np) progeny tail by
  `n p² ∑_{s=1}^{k−1} P_Poisson(np)(Z≥s)` for all n,p,k.

### From StochasticCalculus

Use §1.5 of the README for continuous polygons on [0,1]. For independent identically
distributed centred real steps of finite variance σ², σ ≥ 0, the polygon of partial
sums at speed m divided by √m converges in law in the uniform topology to σ times
standard Brownian motion. Section 2.4 uses σ = 1.

### From SkorokhodSpace

Use §2.2, `exists_tendsto_ae_of_tendsto`, for Borel probability measures converging
weakly on a Polish space. It gives measurable realizations on the unit interval with
Lebesgue measure and almost sure convergence. Sections 2.4 and 3.4 use it on continuous
path spaces only.

### From MathematicalStatisticsAsymptotic

Use §1.1, `TendstoInDistribution.of_tendstoInProbability_dist`. On varying probability
spaces, if measurable variables Xₙ converge in law in a Borel pseudometric space and
a.e.-measurable Yₙ on the same spaces satisfy `dist(Yₙ,Xₙ) → 0` in probability, then
Yₙ have the same limit in law. Apply on compact time intervals in §2.4.

## References

- [C] Nicolas Curien, [*A random walk among random graphs*](https://arxiv.org/abs/2412.19752v1),
  arXiv:2412.19752v1 (2024), Chapters VII–VIII.
- [A] David Aldous, [*Brownian excursions, critical random graphs and the multiplicative
  coalescent*](https://doi.org/10.1214/aop/1024404421), Annals of Probability 25 (1997),
  812–854, especially §§1.1–1.3 and Lemma 25.
