# Roadmap: ageing classes and coherent systems

**Summary.** A system of `n` components works or fails according to which components
work. It is described by the family of working sets: the sets of components whose working, with
all others failed, makes the system work. The system is monotone when this family is closed
upwards, the empty set fails and the full set works; it is coherent when the family is closed
upwards and every component is relevant. When the components work independently with
probabilities `p_i`, the system works with probability `h(p)`, its reliability function. When
the components of a monotone system have independent random lifetimes, the system has a
lifetime, and its survival function is `h` applied to the component survival functions. This
roadmap builds this theory and the classes of life distributions by which reliability theory
measures wear: increasing failure rate (IFR: log-concave survival function), increasing failure
rate in average (IFRA: `S(t)^α ≤ S(αt)`), new better than used (NBU: `S(s + t) ≤ S(s) S(t)`), new
better than used in expectation (NBUE) and decreasing failure rate (DFR).

Headline theorems:

- **Esary–Proschan bounds.** For a family of working sets closed upwards and `p ∈ [0, 1]^n`, the
  reliability function lies between the product over minimal cut sets of the probability that
  some component of the cut works, and one minus the product over minimal path sets of the
  probability that some component of the path fails.
- **S-shape.** For a coherent system with at least two components and a common component
  reliability `p`, there is `p₀ ∈ [0, 1]` with `h(p) < p` for `0 < p < p₀` and `h(p) > p` for
  `p₀ < p < 1`; in particular `h(p) = p` has at most one solution in `(0, 1)`.
- **IFRA and NBU closure.** For a system closed upwards, `h(p)^α ≤ h(p^α)` for `0 < α ≤ 1` and
  `h(pq) ≤ h(p) h(q)` on `[0, 1]^n`. Hence a monotone system of independent components with IFRA
  (respectively NBU) lifetimes has an IFRA (respectively NBU) lifetime, while the parallel system
  of two exponential components of rates `1` and `2` is IFRA and not IFR.
- **Convolution and mixtures.** The sum of two independent IFR lifetimes is IFR, and a mixture of
  DFR laws is DFR.

The roadmap takes up the ageing classes that StochasticOrders lists beyond its scope, and rests
on two roadmaps on main: the closure of the hazard-rate order of StochasticOrders under
convolution with an IFR law gives the convolution theorem, and Harris's inequality for product
measures, from ImportanceSamplingAndVarianceReduction, gives the Esary–Proschan bounds.

Layer 1 treats systems and the reliability function, up to the S-shape. Layer 2 defines the
ageing classes and proves the characterisation of IFR by conditional survival, the chain
IFR ⇒ IFRA ⇒ NBU ⇒ NBUE and the convolution and mixture theorems. Layer 3 proves the closure
theorems for systems and the example.

## Conventions

- **Systems.** `ι` is a finite type of components. A system is `W : Finset (Finset ι)`, the
  family of working sets; the component states are the set of working components. `W` is
  "closed upwards" when `IsUpperSet (W : Set (Finset ι))`. `IsMonotoneSystem W` adds `∅ ∉ W` and
  `univ ∈ W`; `IsCoherent W` is closure upwards together with relevance: for every `i` there is
  `s` with `i ∉ s`, `s ∉ W` and `insert i s ∈ W`. A coherent system on a nonempty `ι` is a
  monotone system; on the empty type the two coherent families are `∅` and `{∅}`.
- **Paths and cuts.** `minimalPaths W` is the set of working sets with no working proper subset.
  `dual W` is the family of `s` with `sᶜ ∉ W`: the sets whose failure, with every other component
  working, makes the system fail. `minimalCuts W` is `minimalPaths (dual W)`.
- **Reliability function.** `reliability W p = ∑_{s ∈ W} (∏_{i ∈ s} p i) (∏_{i ∉ s} (1 − p i))`, for
  every `p : ι → ℝ`, written `h(p)` when `W` is fixed; it is a polynomial, and the probability
  interpretation needs `p ∈ [0, 1]^ι`.
  Products and powers of vectors are coordinatewise: `p q` is `i ↦ p i q i` and `p^α` is
  `i ↦ p i ^ α`. The constant vector `i ↦ p` is written `p` in the S-shape.
- **Lifetimes.** Component lifetimes are `x : ι → ℝ`; `aliveSet t x` is the set of `i` with
  `t < x i`. The system lifetime `lifetime W x` is `⨆ P : W, ⨅ i : P, x i`, the largest over
  working sets of the smallest lifetime in the set. For a monotone system every working set is
  nonempty and so is `W`, so the suprema and infima are maxima and minima. Independent lifetimes
  with laws `ν i` have the joint law `Measure.pi ν`; the law of the system lifetime is
  `(Measure.pi ν).map (lifetime W)`.
- **Survival functions.** For a measure `μ` on `ℝ`, `S(t) = μ.real (Ioi t)`, a real number. A life
  distribution is a law with `μ (Iio 0) = 0`; every ageing class below includes this condition.
  `a ^ b` for real `b` is `Real.rpow`, used only for `a ≥ 0`, with `0 ^ b = 0` for `b > 0` and
  `a ^ 0 = 1`.
- **Ageing classes.** `IsIFR μ`: `μ (Iio 0) = 0` and `x ↦ μ (Ioi x)` is `TauCeti.LogConcave` on the
  whole line, with values in `[0, ∞]`. `IsIFRA μ`: `S(t)^α ≤ S(αt)` for `t ≥ 0`, `0 < α ≤ 1`.
  `IsNBU μ`: `S(s + t) ≤ S(s) S(t)` for `s, t ≥ 0`. `IsNBUE μ`: `μ` is integrable and
  `∫ max (x − t) 0 dμ ≤ S(t) ∫ x dμ` for `t ≥ 0`, the cross-multiplied form of "the mean residual
  life at age `t` is at most the mean". `IsDFR μ`: `S(as + bt) ≤ S(s)^a S(t)^b` for `s, t ≥ 0`,
  `a, b ≥ 0`, `a + b = 1`, that is log-convexity of `S` on `[0, ∞)`.
- **Mixtures and convolution.** A mixture of a Markov kernel `κ` over a law `ρ` is `κ ∘ₘ ρ`;
  convolution is `μ ∗ ν`, the law of the sum of independent variables of laws `μ` and `ν`.
- **Namespace.** `Suggested.lean` states the prototypes in
  `TauCetiRoadmap.AgeingClassesAndCoherentSystems`.

## Layer 1: systems and the reliability function

### 1.1 Survival of a system

**Definitions:** `IsCoherent`, `IsMonotoneSystem`, `dual`, `minimalPaths`, `minimalCuts`,
`parallelSystem` (the family of nonempty sets), `reliability`, `aliveSet`, `lifetime`, as in the
conventions.

**Theorem** (`measureReal_aliveSet_mem`). For probability measures `ν i` on `ℝ`, every family `W`
and every `t`, the probability under `Measure.pi ν` that `aliveSet t x ∈ W` equals
`reliability W` at the component survival probabilities `i ↦ (ν i).real (Ioi t)`. (Mteza, §2.9,
for coherent systems; proved here.)

**Route.** The event is the disjoint union over `s ∈ W` of the events `aliveSet t x = s`, and
`aliveSet t x = s` is the box whose `i`-th side is `Ioi t` for `i ∈ s` and `Iic t` for `i ∉ s`.
`Measure.pi_pi` gives its measure `∏_{i ∈ s} ν i (Ioi t) · ∏_{i ∉ s} ν i (Iic t)`, and
`ν i (Iic t) = 1 − ν i (Ioi t)` for a probability measure.

**Checks.**

- For nonempty `ι`, where the real minimum and maximum of the `x_i` exist, the series system
  `W = {univ}` gives `P(min_i x_i > t) = ∏ S_i(t)`, and the parallel system gives
  `P(max_i x_i > t) = 1 − ∏ (1 − S_i(t))`.
- The family is arbitrary here: for `W = ∅` both sides are `0`, and for `W` the family of all
  sets both sides are `1`.

*Needs:* Mathlib `MeasureTheory.Measure.pi_pi`.

### 1.2 Monotonicity

**Theorems.**

- `reliability_mono`: if `W` is closed upwards and `0 ≤ p ≤ q ≤ 1` coordinatewise, then
  `reliability W p ≤ reliability W q`.
- `reliability_update_zero_lt_one`: if `W` is coherent and every `p j` lies in `(0, 1)`, then
  `reliability W` at `p` with its `i`-th coordinate set to `0` is strictly smaller than with it set
  to `1`; since the reliability function is affine in each coordinate (the route), it is strictly
  increasing in each coordinate on `[0, 1]`.

(Mteza, §2.3 Lemma 1 and §2.10.2 Corollary 2; Brown–Mol, §1, p. 2, for the strict increase of
the common-`p` reliability of a coherent system.)

**Route.** (Proved here.) *Pivotal decomposition:* splitting the sum defining `reliability W p`
according to `i ∈ s` gives, for every real `p`, `h(p) = p_i h(1_i, p) + (1 − p_i) h(0_i, p)`, where
`h(1_i, p)` and `h(0_i, p)` are the values at `p` with coordinate `i` set to `1` and `0`. Writing
`w(u) = ∏_{j ∈ u} p_j ∏_{j ∉ u, j ≠ i} (1 − p_j)` for `u ⊆ univ \ {i}`,
`h(1_i, p) − h(0_i, p) = ∑_u ([insert i u ∈ W] − [u ∈ W]) w(u)`. For `W` closed upwards every
bracket is `0` or `1`, and for `p ∈ [0, 1]^ι` every `w(u) ≥ 0`, so the difference is nonnegative
and `h` is nondecreasing in coordinate `i` on `[0, 1]`; changing the coordinates of `p` to those of
`q` one at a time gives `reliability_mono`. For a coherent `W`, relevance of `i` supplies `u` with
`u ∉ W` and `insert i u ∈ W`, whose bracket is `1` and whose weight is positive when every `p_j`
lies in `(0, 1)`.

**Checks.**

- Relevance is needed for the strict form: on two components with `W` the family of sets
  containing component `0`, the value does not depend on `p_1`, and `h(p) = p_0`.
- For the series system on two components, `h(1_0, p) − h(0_0, p) = p_1`, positive exactly when
  `p_1 > 0`.

*Needs:* §1.1.

### 1.3 The Esary–Proschan bounds

**Theorem** (`esaryProschan_bounds`). If `W` is closed upwards and `p ∈ [0, 1]^ι`, then

    ∏_{K ∈ minimalCuts W} (1 − ∏_{i ∈ K} (1 − p_i))  ≤  h(p)
      ≤  1 − ∏_{P ∈ minimalPaths W} (1 − ∏_{i ∈ P} p_i).

(Mteza, §3.2 Theorem 7 with Lemmas 2–5, pp. 39–44, after Esary and Proschan.)

**Route.**

1. *Path and cut representation.* (Proved here.) For `W` closed upwards, `s ∈ W` exactly when
   `s` contains a minimal path set: if `s ∈ W`, a `⊆`-minimal element `P` of the nonempty finite
   family `{Q ∈ W | Q ⊆ s}` is a minimal path set, and conversely `W` is closed upwards. Also
   `s ∈ W` exactly when `s` meets every minimal cut set: if `s ∈ W` and a cut `K` missed `s`, then
   `s ⊆ Kᶜ`, so `Kᶜ ∈ W`, contradicting `K ∈ dual W`; if `s ∉ W`, then `sᶜ ∈ dual W`, and a
   `⊆`-minimal element `K` of `{K ∈ dual W | K ⊆ sᶜ}` is a minimal cut set missing `s`. (Mteza,
   §2.4, (2.4) and the cut form below it.)
2. *Lifetime model.* Let `ν i = (1 − p_i) δ_0 + p_i δ_1`, a probability measure on `ℝ`, and
   `t = 1/2`, so `(ν i).real (Ioi t) = p_i`. By 1.1, `h(p)` is the probability under
   `Measure.pi ν` that `aliveSet t x ∈ W`.
3. *Lower bound.* For a minimal cut `K`, `f_K(x) = 1` if some `i ∈ K` has `t < x i` and `0`
   otherwise; `f_K` is monotone for the coordinatewise order, bounded and measurable, hence in
   `L²`, and by step 1 the indicator of the system event is `∏_K f_K`. A product of nonnegative
   monotone functions is nonnegative and monotone, so ImportanceSamplingAndVarianceReduction 4.1
   with Mathlib's `ProbabilityTheory.covariance_eq_sub` gives `∫ f g ≥ ∫ f ∫ g` for any two such
   functions, and induction over the minimal cuts gives `P(system works) ≥ ∏_K ∫ f_K`. By
   `Measure.pi_pi`, `∫ f_K = 1 − ∏_{i ∈ K} (1 − p_i)`.
4. *Upper bound.* For a minimal path `P`, `g_P(x) = 1 − ∏_{i ∈ P} [t < x i]` is antitone; by step
   1 the indicator of system failure is `∏_P g_P`. The covariance of two antitone functions equals
   that of their negatives, which are monotone, so the same induction gives
   `P(system fails) ≥ ∏_P (1 − ∏_{i ∈ P} p_i)`.

**Checks.**

- The bridge on five components with minimal paths `{0, 3}`, `{1, 4}`, `{0, 2, 4}`, `{1, 2, 3}`
  and minimal cuts `{0, 1}`, `{3, 4}`, `{0, 2, 4}`, `{1, 2, 3}` has, at common `p`,
  `h(p) = 2p² + 2p³ − 5p⁴ + 2p⁵`; at `p = 1/2` the bounds are `441/1024 ≤ 1/2 ≤ 583/1024`
  (Mteza, Example 9).
- The 2-out-of-3 system (working sets of size at least two) at `p = 1/2`: minimal paths and cuts
  are the three pairs, and the bounds read `27/64 ≤ 1/2 ≤ 37/64`.
- For a series system the lower bound is exact (the minimal cuts are the singletons, so the bound
  is `∏ p_i`), and for a parallel system the upper bound is exact.
- The degenerate families: for `W = ∅` the only minimal cut is `∅` and there are no minimal paths,
  so both bounds are `0`; when `∅ ∈ W` there are no minimal cuts and the only minimal path is
  `∅`, so both bounds are `1`.

*Needs:* §1.1; ImportanceSamplingAndVarianceReduction §4.1; Mathlib
`ProbabilityTheory.covariance_eq_sub`, `MeasureTheory.Measure.pi_pi`.

### 1.4 The power inequality

**Theorem** (`rpow_reliability_le`). If `W` is closed upwards, `p ∈ [0, 1]^ι` and `0 < α ≤ 1`,
then `h(p)^α ≤ h(p^α)`. (Enger, Hjälpsats 1 and 2.)

**Route.** Induction on the number of components; the statement is proved for every family closed
upwards, since the two families obtained by pivoting are closed upwards on the remaining
components. With no components `h` is the constant `0` or `1` and `c^α = c`. For the induction
step pivot on a component `i` (1.2): with `A = h(1_i, p)` and `B = h(0_i, p)`, which satisfy
`0 ≤ B ≤ A ≤ 1`, the induction hypothesis gives
`h(p^α) ≥ p_i^α A^α + (1 − p_i^α) B^α`, and it remains to prove the two-variable inequality

    λ^α A^α + (1 − λ^α) B^α ≥ (λ A + (1 − λ) B)^α   for 0 ≤ B ≤ A, 0 ≤ λ ≤ 1, 0 < α ≤ 1.

(Proved here.) If `B = 0` both sides are `λ^α A^α`. Otherwise divide by `B^α` and put
`c = A/B − 1 ≥ 0`; the claim is `(1 + λc)^α − 1 ≤ λ^α ((1 + c)^α − 1)`, trivial for `λ = 0` or
`c = 0`. For `c > 0` let `ψ(c) = ((1 + c)^α − 1)/c^α = (1 + s)^α − s^α` with `s = 1/c`; the
derivative of `s ↦ (1 + s)^α − s^α` is `α((1 + s)^(α−1) − s^(α−1)) ≤ 0` because `α − 1 ≤ 0`, so
`ψ` is nondecreasing in `c`. Then
`(1 + λc)^α − 1 = (λc)^α ψ(λc) ≤ (λc)^α ψ(c) = λ^α ((1 + c)^α − 1)`, since `λc ≤ c`.
(Enger's Hjälpsats 1 is the same inequality, `z^α + u^α − v^α ≥ (z + u − v)^α`, with
`z = λA`, `u = B`, `v = λB`.)

**Checks.**

- Closure upwards is needed: on one component, the family `{∅}` (working exactly when the
  component fails) has `h(p) = 1 − p`, and at `p = 1/4`, `α = 1/2`,
  `h(p)^α = √3/2 ≈ 0.866 > h(p^α) = 1/2`.
- For the series system `h(p^α) = (∏ p_i)^α = h(p)^α`: equality.
- For the parallel system of two components at `p = (1/4, 1/4)`, `α = 1/2`:
  `h(p)^α = √7/4 ≈ 0.661 ≤ h(p^α) = 3/4`.

*Needs:* §1.2.

### 1.5 The product inequality

**Theorem** (`reliability_mul_le`). If `W` is closed upwards and `p, q ∈ [0, 1]^ι`, then
`h(pq) ≤ h(p) h(q)`. (Proved here.)

**Route.** Induction as in 1.4. With no components `c ≤ c²` for `c ∈ {0, 1}`. In the step, pivot
on `i` with `A = h(1_i, p)`, `B = h(0_i, p)`, `A' = h(1_i, q)`, `B' = h(0_i, q)`; the induction
hypothesis gives `h(pq) ≤ p_i q_i A A' + (1 − p_i q_i) B B'`, and

    p_i q_i A A' + (1 − p_i q_i) B B' − (p_i A + (1 − p_i) B)(q_i A' + (1 − q_i) B')
      = p_i (1 − q_i) B' (B − A) + (1 − p_i) q_i B (B' − A') ≤ 0,

since all factors other than `B − A ≤ 0` and `B' − A' ≤ 0` are nonnegative.

**Checks.**

- The parallel system of two components at `p = q = (1/2, 1/2)`: `h(pq) = 7/16 ≤ h(p) h(q) = 9/16`;
  the reverse inequality fails.
- Closure upwards is needed: for `W = {∅}` on one component and `p = q = 1/2`,
  `h(pq) = 3/4 > h(p) h(q) = 1/4`.

*Needs:* §1.2.

### 1.6 The S-shape

**Theorem** (`reliability_sShape`). If `W` is coherent and `ι` has at least two elements, there is
`p₀ ∈ [0, 1]` such that `h(p) < p` for `0 < p < p₀` and `h(p) > p` for `p₀ < p < 1`, where `h(p)`
is the reliability function at the constant vector `p`. (Brown–Mol, §1, p. 2, stating the results
of Birnbaum, Esary and Saunders; Brown–Mol's coherent set systems are our monotone systems, and
relevance is needed, see the Checks below; the proof below is written here.)

"S-shape" here means that `h(p) − p` changes sign at most once on `(0, 1)`, from negative to
positive; `p₀` may be `0` or `1`, as for the parallel and series systems in the Checks. Brown–Mol
call `h` S-shaped when the crossing is interior; see the last Check for when it is.

**Route.** (Proved here.)

1. *Duality.* For every `W` and every real vector `p`,
   `reliability (dual W) p = 1 − reliability W (1 − p)`: the substitution `u = sᶜ` turns the sum
   over `dual W` into the sum of the weights of `1 − p` over the sets `u ∉ W`, and the weights of
   any vector over all sets sum to `∏_i (p_i + (1 − p_i)) = 1` (Mathlib `Finset.prod_add`).
   `dual W` is closed upwards when `W` is.
2. *Up-set.* Let `A = {p ∈ (0, 1) | h(p) ≥ p}`. If `p ∈ A` and `p < q < 1`, then `q = p^α` with
   `α = log q / log p ∈ (0, 1)`, and 1.4 gives `h(q) ≥ h(p)^α ≥ p^α = q` (`Real.rpow_le_rpow`), so
   `q ∈ A`.
3. *Down-set.* Applying step 2 to `dual W` with step 1, `{p ∈ (0, 1) | h(p) ≤ p}` is a down-set
   of `(0, 1)`: `h_dual(1 − p) ≥ 1 − p` is `h(p) ≤ p`.
4. *Not the identity.* `h(p) − p` is a polynomial in `p`. Suppose it vanishes identically. Since
   `W` is coherent and `ι` is nonempty, `∅ ∉ W` (otherwise `W` contains every set and no
   component is relevant). Differentiating `∑_k N_k p^k (1 − p)^(n−k)`, where `N_k` counts the
   working sets of size `k` and `N_0 = 0`, at `p = 0` gives `N_1 = 1`: exactly one singleton
   `{i}` works, so every set containing `i` works, `univ` among them. By step 1 the dual also has
   `h_dual(p) = p`, and `∅ ∉ dual W` because `univ ∈ W`, so the same computation gives exactly
   one singleton `{j}` in `dual W`: exactly one set `univ \ {j}` fails. It does not contain `i`,
   so `j = i`, and every set without `i`, being contained in `univ \ {i}`, fails.
   Then `W` is the family of sets containing `i`, and a component `k ≠ i`, which exists
   because `ι` has at least two elements, is not relevant: a contradiction.
5. *Conclusion.* By steps 2 and 3 the roots of `h(p) = p` in `(0, 1)` form an interval
   (`A ∩ {h ≤ p}` is an intersection of an up-set and a down-set); by step 4 and
   `Polynomial.eq_of_infinite_eval_eq` the interval has at most one point. Put `p₀ = inf A`
   (`p₀ = 1` when `A` is empty). Below `p₀`, `h(p) < p`. Above `p₀`, `p ∈ A`; if `h(p) = p` there,
   every point of `(p₀, p]` would lie in `A` and in the down-set, an infinite set of roots.

**Checks.**

- The 2-out-of-3 system has `h(p) = 3p² − 2p³` and `p₀ = 1/2`; the bridge has `p₀ = 1/2` as well.
- The series system of two components has `h(p) = p² < p` on `(0, 1)`, so `p₀ = 1`; the parallel
  system has `p₀ = 0`.
- Two components are needed: the coherent system with one component has `h(p) = p` on `[0, 1]`.
  Relevance is needed: on two components, the family of sets containing component `0` has
  `h(p) = p`.
- The interior case. If no singleton is a working set and every set of `n − 1` components is
  one (`n = card ι`), then `0 < p₀ < 1`. (Proved here.) As in step 4, `∅ ∉ W` and `univ ∈ W`, so
  `h(p) = ∑_{k ≥ 2} N_k p^k (1 − p)^(n−k) ≤ |W| p²` on `[0, 1]`, and `h(p) < p` for
  `0 < p < 1/|W|`; hence `p₀ ≥ 1/|W| > 0`. The dual has no singleton (`{j} ∈ dual W` says
  `univ \ {j} ∉ W`), `∅ ∉ dual W` and `univ ∈ dual W`, so the same bound and step 1 give
  `1 − h(p) = h_dual(1 − p) < 1 − p` for `1 − 1/|dual W| < p < 1`, and `p₀ < 1`. The 2-out-of-3
  system and the bridge are of this kind; an exact check over the coherent systems on two to four
  components confirms the two bounds on `p₀` for the 61 systems of this kind.
- An exact computation over the 125 coherent systems with two to four components (among the
  families closed upwards, which number 6, 20 and 168 for `n = 2, 3, 4`) finds at most one root
  of `h(p) = p` in `(0, 1)` and the sign pattern above: `p₀ = 0` for 32 of them, `p₀ = 1` for 32
  and `0 < p₀ < 1` for 61.

*Needs:* §§1.2, 1.4; Mathlib `Polynomial.eq_of_infinite_eval_eq`, `Finset.prod_add`,
`Real.rpow_le_rpow`.

### Examples

Series, parallel, 2-out-of-3 and the five-component bridge (1.1, 1.3, 1.6); the one-component
non-monotone family `{∅}` as the negative control of 1.4 and 1.5.

### Dependencies

§1.3 uses ImportanceSamplingAndVarianceReduction §4.1; the other sections use only Layer 1 and
Mathlib.

## Layer 2: ageing classes

### 2.1 IFR through conditional survival

**Definition:** `IsIFR`, as in the conventions.

**Theorem** (`isIFR_iff`). For a finite measure `μ` on `ℝ`, `IsIFR μ` holds exactly when
`μ (Iio 0) = 0` and, for all `x ≤ y` and `h ≥ 0`,
`S(y + h) S(x) ≤ S(x + h) S(y)`: for every `h ≥ 0` the conditional survival `S(x + h)/S(x)` is
nonincreasing in `x`, stated without division. (Proved here.)

**Route.**

- `⇒`: if `x = y + h` the inequality is an equality. Otherwise `x < y + h` and the two inner
  points are convex combinations of the outer ones: `x + h = λx + (1 − λ)(y + h)` and
  `y = (1 − λ)x + λ(y + h)` with `λ = (y − x)/(y + h − x) ∈ [0, 1]`. Log-concavity gives
  `S(x + h) ≥ S(x)^λ S(y + h)^(1−λ)` and `S(y) ≥ S(x)^(1−λ) S(y + h)^λ`; multiply.
- `⇐`: let `x < y` and `0 < a < 1`, `z = ax + (1 − a)y`; the claim is
  `S(x)^a S(y)^(1−a) ≤ S(z)`. If `S(y) = 0` the left side is `0`. Otherwise `S > 0` on
  `(−∞, y]`. For rational `a = k/m`, take the list of `m` points with `k` copies of `x` and
  `m − k` copies of `y`; while some point `u` lies below `z` and some `v` above it, move both
  towards `z` by `h = min(z − u, v − z)`. The hypothesis, with the pair `(u, v)` and the shift `h`
  (here `u ≤ v − h`), says the product of the values of `S` does not decrease; after at most `m`
  moves every point is `z`, so `S(x)^k S(y)^(m−k) ≤ S(z)^m`. For irrational `a`, take rationals
  `a_n ↑ a` with `a_n < a`: the points `z_n = a_n x + (1 − a_n) y` decrease to `z` and
  `z_n − z = (a − a_n)(y − x) > 0`, so the sets `Ioi z_n` increase to `Ioi z` and
  `μ (Ioi z_n) → μ (Ioi z)` by continuity from below
  (`MeasureTheory.tendsto_measure_iUnion_atTop`); since `μ (Ioi z)` is finite,
  `S(z_n) → S(z)` (`ENNReal.tendsto_toReal`). This holds for every finite measure, not only for
  probability measures. The left sides converge by continuity of `Real.rpow` in the exponent for
  positive bases (`Real.continuousAt_const_rpow`). Convert between `μ (Ioi x)` and
  `μ.real (Ioi x)` through finiteness of `μ`.

**Checks.**

- The exponential law of rate `r > 0` has `S(t) = e^(−rt)` for `t ≥ 0` and `1` for `t < 0`; it is
  IFR, and the conditional survival `e^(−rh)` does not depend on `x ≥ 0`.
- `δ_0` is IFR: `x ↦ δ_0 (Ioi x)` is the indicator of `(−∞, 0)`, a convex set.
- Log-concavity on the whole line excludes a partial atom at `0`: `(1/2) δ_0 + (1/2) δ_1` has
  `S = 1` on `(−∞, 0)`, `1/2` on `[0, 1)` and `0` from `1` on, and at `x = −1`, `y = 1/2` with
  weights `1/3`, `2/3` (combination `0`) the product `S(−1)^(1/3) S(1/2)^(2/3) = 2^(−2/3) ≈ 0.630`
  exceeds `S(0) = 1/2`.

*Needs:* Tau Ceti `TauCeti.LogConcave`; Mathlib `MeasureTheory.tendsto_measure_iUnion_atTop`,
`ENNReal.tendsto_toReal`, `Real.continuousAt_const_rpow`.

### 2.2 IFR ⇒ IFRA ⇒ NBU ⇒ NBUE

**Definitions:** `IsIFRA`, `IsNBU`, `IsNBUE`, as in the conventions.

**Theorems.** For a probability measure `μ` on `ℝ`:

- `IsIFR.isIFRA`: IFR implies IFRA (Enger, Sats 1 and Sats 3).
- `IsIFRA.isNBU`: IFRA implies NBU.
- `IsNBU.isNBUE`: NBU together with `Integrable id μ` implies NBUE.

**Route.** (Proved here; Enger proves the first implication for laws with a hazard rate.)

- IFR ⇒ IFRA. First, `S(0) ∈ {0, 1}`: if `S(0) > 0`, the sets `Ioi (1/(k + 1))` increase to
  `Ioi 0`, so continuity from below gives `t' > 0` with `S(t') > 0`; for `δ > 0`, `0` is the
  combination of `−δ` and `t'` with weights `t'/(t' + δ)` and `δ/(t' + δ)`, and `S(−δ) = 1`, so
  `S(0) ≥ S(t')^(δ/(t' + δ)) → 1`. If `S(0) = 0` then `S(t) = 0` for `t ≥ 0` and the IFRA
  inequality reads `0 ≤ S(αt)`. If `S(0) = 1`, log-concavity at `t` and `0` with weights `α` and
  `1 − α` gives `S(αt) ≥ S(t)^α`.
- IFRA ⇒ NBU. At `t = 0`, `S(0)^α ≤ S(0)` for all `α ∈ (0, 1]` forces `S(0) ∈ {0, 1}`, which
  settles the case `s = 0` or `t = 0`. For `s, t > 0` and `S(s + t) > 0`, IFRA at `s + t` with
  `α = s/(s + t)` and with `α = t/(s + t)` gives `S(s) ≥ S(s + t)^(s/(s+t))` and
  `S(t) ≥ S(s + t)^(t/(s+t))`; multiply. If `S(s + t) = 0` there is nothing to prove.
- NBU ⇒ NBUE. By the layer-cake formula
  (`MeasureTheory.Integrable.integral_eq_integral_meas_lt`) applied to `x ↦ max (x − t) 0` and to
  the identity, which are integrable and almost everywhere nonnegative because
  `μ (Iio 0) = 0`, `∫ max (x − t) 0 dμ = ∫_{u > 0} S(t + u) du`, which is at most
  `S(t) ∫_{u > 0} S(u) du = S(t) ∫ x dμ`.

**Checks.**

- The atom at `0` in IFRA: the law `(1/2) δ_0 + (1/2) δ_1` is not IFRA, since at `t = 1/2`,
  `α = 1/2`, `S(t)^α = 1/√2 > S(αt) = 1/2`.

*Needs:* §2.1; Tau Ceti `TauCeti.LogConcave`; Mathlib
`MeasureTheory.tendsto_measure_iUnion_atTop`,
`MeasureTheory.Integrable.integral_eq_integral_meas_lt`, `Real.rpow_add`.

### 2.3 Convolution

**Theorem** (`IsIFR.conv`). If `μ` and `ν` are IFR probability measures, `μ ∗ ν` is IFR.
(Proved here from StochasticOrders 3.4.)

**Route.** For `s ∈ ℝ` let `μ_s = μ ∗ δ_s`, the law of `X + s` (`Measure.conv_dirac`). By 2.1
(`⇒`) applied to `μ`, for `s ≤ t` the laws `μ_s` and `μ_t` are in the hazard-rate order of
StochasticOrders 3.1: its inequality `μ_s(Ioi y) μ_t(Ioi x) ≤ μ_s(Ioi x) μ_t(Ioi y)` for `x ≤ y` is
`S(y − s) S(x − t) ≤ S(x − s) S(y − t)`, which is the inequality of 2.1 at `x − t ≤ y − t` with
shift `t − s`. The survival function of `ν` is log-concave, so StochasticOrders 3.4
(`HazardRateLE.conv`) gives the hazard-rate order of `μ_s ∗ ν` and `μ_t ∗ ν`. By
`Measure.conv_assoc` and `Measure.conv_comm`, `μ_s ∗ ν = (μ ∗ ν) ∗ δ_s`, so the same translation
gives the inequality of 2.1 for `μ ∗ ν` at every `x ≤ y` and `h ≥ 0`, and 2.1 (`⇐`) gives
log-concavity. `(μ ∗ ν)(Iio 0) = 0` because both laws live on `[0, ∞)`.

**Checks.**

- Two exponential laws of rate `1` give `Gamma(2, 1)` with `S(t) = (1 + t) e^(−t)` for `t ≥ 0`,
  IFR.

*Needs:* §2.1; StochasticOrders §§3.1, 3.4; Mathlib `MeasureTheory.Measure.conv_dirac`,
`MeasureTheory.Measure.conv_assoc`, `MeasureTheory.Measure.conv_comm`.

### 2.4 Mixtures

**Definition:** `IsDFR`, as in the conventions.

**Theorem** (`isDFR_bind`). For a probability measure `ρ` on a measurable space and a Markov kernel
`κ` into `ℝ` with `κ a` DFR for `ρ`-almost every `a`, the mixture `κ ∘ₘ ρ` is DFR. (Proved here.)

**Route.** The survival function of the mixture is `S(x) = ∫ S_a(x) dρ(a)` with
`S_a(x) = (κ a).real (Ioi x)` (`MeasureTheory.Measure.bind_apply`, `Kernel.measurable_coe`), and
`(κ ∘ₘ ρ)(Iio 0) = 0`. For `a, b > 0` with `a + b = 1`, almost every `S_a` satisfies
`S_a(as + bt) ≤ S_a(s)^a S_a(t)^b`; integrate and apply Hölder's inequality with exponents `1/a` and
`1/b` (`MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`) to the bounded nonnegative functions
`S_a(s)^a` and `S_a(t)^b`, giving `S(as + bt) ≤ S(s)^a S(t)^b`. The weights `a = 0` and `b = 0` are
trivial.

**Checks.**

- The equal mixture of exponential laws of rates `1` and `2` has `S(t) = (e^(−t) + e^(−2t))/2`; it
  is DFR, and it is not IFR: `S(2) S(0) − S(1)² = e^(−2)(1 − e^(−1))²/4 > 0`, which violates the
  inequality of 2.1 at `x = 0`, `y = 1`, `h = 1`.
- DFR is not closed under convolution: the exponential law of rate `1` is DFR, and the
  convolution of two copies, `Gamma(2, 1)` with `S(t) = (1 + t) e^(−t)` for `t ≥ 0`, is not, since
  `S(1) = 2/e ≈ 0.7358` exceeds `√(S(0) S(2)) = √3/e ≈ 0.6372`.

*Needs:* Mathlib `MeasureTheory.Measure.bind_apply`, `ProbabilityTheory.Kernel.measurable_coe`,
`MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

### Examples

Exponential laws (IFR and DFR), `Gamma(2, 1)` (IFR, not DFR), mixtures of exponentials (DFR, not
IFR) (2.1, 2.3, 2.4).

### Dependencies

§2.3 uses StochasticOrders §§3.1, 3.4; the sections use Tau Ceti `TauCeti.LogConcave` and Mathlib.
Layer 1 is not used.

## Layer 3: closure under the formation of systems

### 3.1 IFRA closure

**Theorem** (`isIFRA_map_lifetime`). If `W` is a monotone system and the `ν i` are IFRA
probability measures, the law of the system lifetime under `Measure.pi ν` is IFRA. (Enger, Sats 4,
for monotone systems.)

**Route.**

1. *Lifetime event.* (Proved here.) For a monotone system, `t < lifetime W x` exactly when
   `aliveSet t x ∈ W`: the supremum and infima are a maximum and minima, so `t < lifetime W x`
   says that some `P ∈ W` has `t < x i` for all `i ∈ P`, that is `P ⊆ aliveSet t x`, which gives
   `aliveSet t x ∈ W` by closure upwards; conversely `aliveSet t x` itself is such a `P`.
   `lifetime W` is measurable (`Measurable.iSup`, `Measurable.iInf` over finite index types), so
   by `Measure.map_apply` and 1.1 the system survival function is `t ↦ h(S_1(t), …, S_n(t))`.
2. *Support.* `univ ∈ W`, so `lifetime W x ≥ min_i x_i ≥ 0` for almost every `x`.
3. *Inequality.* For `t ≥ 0` and `0 < α ≤ 1`, IFRA of the components gives
   `S_i(αt) ≥ S_i(t)^α`, so by 1.2 and 1.4
   `S_sys(αt) = h(S_i(αt)) ≥ h(S_i(t)^α) ≥ h(S_i(t))^α = S_sys(t)^α`.

*Needs:* §§1.1, 1.2, 1.4, 2.2; Mathlib `Measurable.iSup`, `Measurable.iInf`,
`MeasureTheory.Measure.map_apply`.

### 3.2 NBU closure

**Theorem** (`isNBU_map_lifetime`). If `W` is a monotone system and the `ν i` are NBU probability
measures, the law of the system lifetime under `Measure.pi ν` is NBU. (Proved here.)

**Route.** Steps 1 and 2 of 3.1, then for `s, t ≥ 0`, by NBU of the components, 1.2 and 1.5:
`S_sys(s + t) = h(S_i(s + t)) ≤ h(S_i(s) S_i(t)) ≤ h(S_i(s)) h(S_i(t)) = S_sys(s) S_sys(t)`.

*Needs:* §§1.1, 1.2, 1.5, 2.2; Mathlib `MeasureTheory.Measure.map_apply`.

### 3.3 IFR is not closed under systems

**Theorem** (`isIFRA_and_not_isIFR_parallel_exp`). For the parallel system of two independent
components with exponential laws of rates `1` and `2`, the system lifetime is IFRA and not IFR.
(Enger, the example before Definition 1.) It shows that the first implication of 2.2 is
strict.

**Route.** IFRA by 3.1, since exponential laws are IFRA by 2.2: for `r > 0` the survival function
of `expMeasure r` is `x ↦ exp (−r max x 0)`, the exponential of a concave function, hence IFR.
The lifetime is the larger of the two lifetimes, with survival function
`S(t) = e^(−t) + e^(−2t) − e^(−3t)` for `t ≥ 0` (1.1 and
`TauCeti.Probability.measureReal_Ioi_expMeasure`). With `u = e^(−1)`,

    S(4) S(2) − S(3)² = −u⁸ (1 − u)² (1 + u) (u⁵ − u⁴ + 2u³ + u − 1),

and `u⁵ − u⁴ + 2u³ + u − 1 < 0` at `u = e^(−1)`, so `S(4) S(2) > S(3)²` (about `9.98 · 10⁻⁵`),
which violates the inequality of 2.1 at `x = 2`, `y = 3`, `h = 1`.

**Checks.**

- The hazard rate `(e^(2t) + 2e^t − 3)/(e^(2t) + e^t − 1)` increases on `[0, log(2 + √5)]` and
  decreases after (Enger); `log(2 + √5) ≈ 1.4436`.

*Needs:* §§1.1, 2.1, 2.2, 3.1; Mathlib `ProbabilityTheory.expMeasure`; Tau Ceti
`TauCeti.Probability.measureReal_Ioi_expMeasure`.

### Examples

The parallel system of two exponential components (3.3); series systems, whose closure follows
from that of products of log-concave functions (Scope).

### Dependencies

§§3.1–3.3 use Layers 1 and 2 and Mathlib; §3.3 uses Tau Ceti
`TauCeti.Probability.measureReal_Ioi_expMeasure`.

## Scope and ownership

**Owned here.** Monotone and coherent systems as families of working sets, the reliability
function, the system lifetime and the identity between them; monotonicity and strict
monotonicity; the Esary–Proschan bounds; the power and product inequalities; the S-shape (Layer 1).
The ageing classes IFR, IFRA, NBU, NBUE and DFR as defined in the conventions, the
characterisation of IFR by conditional survival, the chain of implications, closure of IFR under
convolution and of DFR under mixtures (Layer 2). Closure of IFRA and NBU under monotone systems and
the failure of closure for IFR (Layer 3).

**Used from other roadmaps.** StochasticOrders: the hazard-rate order (3.1) and its closure under
convolution with a law of log-concave survival function (3.4) give 2.3; the convex transform
order and the characterisation of IFR and IFRA through it and the star order stay on that
roadmap's list of further work, and its Layer 5 owns the star order.
ImportanceSamplingAndVarianceReduction 4.1, Harris's inequality for product measures on
`ι → ℝ`, gives 1.3; association of random variables is not restated.

**Not treated.** The derivative form `p(1 − p) h′(p) ≥ h(1 − h)` of the Moore–Shannon inequality;
the characterisation of IFRA as the smallest class containing the exponential laws that is closed
under monotone systems and limits; strictness witnesses for NBU ⇒ NBUE and IFRA ⇒ NBU; closure of
IFRA and NBU under convolution; multistate systems; dependent components; component importance
measures beyond 1.2. Series systems need no separate target: the survival function of a minimum of
independent lifetimes is the product of the survival functions, and Tau Ceti's
`TauCeti.LogConcave.mul` keeps log-concavity under products.

**Prior formalization.** google-deepmind/formal-papers (PaperLib, commit `91adefe64`, Apache-2.0)
proves, without `sorry`, the elementary theory of ageing classes on `Measure ℝ` in
`PaperLib/Statistics/Survival/`: `Defs.lean` (`ProbabilityTheory.IsNBU`), `MonotoneHazard.lean`
(`ProbabilityTheory.IsIFR` and `ProbabilityTheory.IsDFR` in cross-multiplied residual form on
`[0, ∞)`, `ProbabilityTheory.isNBU_of_isIFR`, `ProbabilityTheory.isIFR_iff_convexOn_cumHazardFun`,
`ProbabilityTheory.isIFR_min_indep` for series systems, `ProbabilityTheory.not_isIFR_twoExpMixture`)
and `HazardAging.lean` (`ProbabilityTheory.IsIFRA`, `ProbabilityTheory.isIFRA_of_isIFR` under
`survivalFun μ 0 = 1`, `ProbabilityTheory.isNBU_of_isIFRA`, `ProbabilityTheory.isIFRA_min_indep`);
`Defs.lean` also proves the NBUE inequality for integrable NBU laws on `[0, ∞)` in mean residual
life form (`ProbabilityTheory.meanResidualLife_le_integral_of_isNBU`) and NBU closure under
independent minima (`ProbabilityTheory.isNBU_min_indep`), without an NBUE class. It has no
coherent systems, and no closure under convolution, mixtures or systems other than series
systems. Its `PaperLib/Statistics/Dependence/Correlation.lean` proves the association of
product measures on `Fin n → ℝ` (`ProbabilityTheory.isAssociated_id_pi`), the fact that
ImportanceSamplingAndVarianceReduction 4.1 states for 1.3 here.
That library is not a dependency of Tau Ceti; the three implications of 2.2 restate for Tau
Ceti results PaperLib has in Lean. facebookresearch/atlas-lean (commit `9b10bd321`) has, in
`MathlibExt/Probability/Reliability/`, the event identity of step 1 of 3.1 for increasing events
and lifetimes in `[0, ∞]` (`SystemLifetime.lean`, `lt_systemLifetime_iff`), the reliability of
series, parallel and k-out-of-n systems (`FiniteSystemReliability.lean`,
`series_parallel_system_reliability`, `kOutOfN_system_reliability`) and IFR ⇒ NBU in a
ratio form (`FailureRate.lean`, `increasingFailureRate_implies_newBetterThanUsed`).
jdhart81/viridis-canon (commit `302754b3a`), `series/PCS/ViridisRun124.lean`, has the reliability
of a structure function on `ι → Bool` with its pivotal decomposition
(declarations reliability_condition and reliability_derivative_eq_pivotal_probability), the
computation in the route of 1.2.

**Relation to PaperLib.** (1) IFR is log-concavity of `x ↦ μ (Ioi x)` on the whole line, the
hypothesis under which StochasticOrders 3.4 is stated, together with `μ (Iio 0) = 0`; PaperLib's
`IsIFR` is the cross-multiplied residual form on `[0, ∞)`; 2.1 proves ours equivalent to that
inequality on the whole line together with the support clause, which excludes a partial atom
at `0` that PaperLib's class admits. Under our
definition an IFR probability law has `S(0) ∈ {0, 1}`, so PaperLib's hypothesis
`survivalFun μ 0 = 1` in its IFR ⇒ IFRA is not needed in 2.2. (2) DFR is log-convexity of `S`
on `[0, ∞)` written with `Real.rpow`; PaperLib uses the residual form. (3) IFRA and NBU are the
inequalities `S(t)^α ≤ S(αt)` and `S(s + t) ≤ S(s) S(t)`, as in PaperLib. The coincidence is
forced: the NBU inequality is the definition of the class, and the IFRA inequality is the
characterisation of Enger's Sats 3 through which the closure theorem 3.1 is proved, so any other
form would be converted to it at once. Here they are predicates that also carry `μ (Iio 0) = 0`,
with `μ.real (Ioi t)` for the survival function where PaperLib has its own `survivalFun`.
(4) The ageing classes are predicates, not type classes.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure.pi_pi` (`[∀ i, SigmaFinite (μ i)]`): `Measure.pi μ (univ.pi s) =
  ∏ i, μ i (s i)`, `Mathlib/MeasureTheory/Constructions/Pi.lean`.
- `ProbabilityTheory.covariance_eq_sub` (`IsProbabilityMeasure μ`, `MemLp X 2 μ`, `MemLp Y 2 μ`),
  `Mathlib/Probability/Moments/Covariance.lean`.
- `Polynomial.eq_of_infinite_eval_eq` (over a domain, polynomials agreeing on an infinite set are
  equal), `Mathlib/Algebra/Polynomial/Roots.lean`.
- `Finset.prod_add`, `Mathlib/Algebra/BigOperators/Ring/Finset.lean`.
- `Real.rpow_le_rpow` (`0 ≤ x`, `x ≤ y`, `0 ≤ z`), `Real.rpow_add` (positive base).
- `MeasureTheory.tendsto_measure_iUnion_atTop` (monotone family of sets, countably generated
  `atTop`): continuity from below, `Mathlib/MeasureTheory/Measure/MeasureSpace.lean`;
  `ENNReal.tendsto_toReal` (finite limit); `Real.continuousAt_const_rpow` (nonzero base).
- `MeasureTheory.Integrable.integral_eq_integral_meas_lt` (integrable, almost everywhere
  nonnegative), `Mathlib/MeasureTheory/Integral/Layercake.lean`.
- `MeasureTheory.Measure.conv_dirac`, `MeasureTheory.Measure.conv_assoc`,
  `MeasureTheory.Measure.conv_comm` (s-finite measures),
  `Mathlib/MeasureTheory/Group/Convolution.lean`.
- `MeasureTheory.Measure.bind_apply` (measurable set, `AEMeasurable` kernel map),
  `ProbabilityTheory.Kernel.measurable_coe`.
- `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg` (Hölder conjugate exponents, almost
  everywhere nonnegative functions in the matching `Lp`),
  `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`.
- `Measurable.iSup`, `Measurable.iInf` (countable index), `MeasureTheory.Measure.map_apply`
  (measurable map, measurable set).
- `ProbabilityTheory.expMeasure`, `Mathlib/Probability/Distributions/Exponential.lean`.

### From Tau Ceti

- `TauCeti.LogConcave` (`f x ^ a * f y ^ b ≤ f (a • x + b • y)` for `a, b ≥ 0`, `a + b = 1`, values
  in `[0, ∞]`) and `TauCeti.LogConcave.mul`, `TauCeti/Analysis/Convex/LogConcave.lean`.
- `TauCeti.Probability.measureReal_Ioi_expMeasure` (`0 < r`: the survival function of
  `expMeasure r` is `exp (−(r x))` for `x ≥ 0` and `1` otherwise),
  `TauCeti/Probability/Distributions/Exponential/Basic.lean`.

### From TauCetiRoadmap.StochasticOrders

- 3.1, `HazardRateLE μ ν`: `μ.real (Ioi y) * ν.real (Ioi x) ≤ μ.real (Ioi x) * ν.real (Ioi y)` for
  `x ≤ y`.
- 3.4, `HazardRateLE.conv`: for probability measures `μ`, `ν` with `HazardRateLE μ ν` and a
  probability measure `ρ` with `TauCeti.LogConcave fun x ↦ ρ (Ioi x)`,
  `HazardRateLE (μ ∗ ρ) (ν ∗ ρ)`. Used in 2.3.

### From TauCetiRoadmap.ImportanceSamplingAndVarianceReduction

- 4.1, `covariance_nonneg_of_monotone`: for a finite type `ι`, probability measures `ν i` on `ℝ` and
  `f, g : (ι → ℝ) → ℝ` monotone for the coordinatewise order with `MemLp f 2` and `MemLp g 2` under
  `Measure.pi ν`, `0 ≤ covariance f g (Measure.pi ν)`. Used in 1.3.

## References

- J. Enger, *Om IFRA-fördelningar*, course note, Matematisk statistik, KTH (SF2937), 3 pp.,
  https://www.math.kth.se/matstat/gru/sf2937/ifra.pdf:
  the example of a parallel system, Definition 1, Sats 1–4, Hjälpsats 1–2.
- P. Y. Mteza, *Bounds for the reliability of binary coherent systems*, MSc dissertation,
  University of the Witwatersrand, 2013, http://hdl.handle.net/10539/13430:
  §2.2–2.4, §2.9, §2.10.2 Corollary 2, §3.2 Lemmas 2–5 and Theorem 7, Example 9.
- J. Brown, L. Mol, *The shape of node reliability*, arXiv:1703.10573v1, §1, p. 2.
- J. D. Esary, F. Proschan, *Coherent structures of non-identical components*, Technometrics 5
  (1963) 191–209, https://doi.org/10.1080/00401706.1963.10490075 (as cited by Mteza, §3.2).
- Z. W. Birnbaum, J. D. Esary, S. C. Saunders, *Multi-component systems and structures and their
  reliability*, Technometrics 3 (1961) 55–77 (as cited by Brown–Mol).
