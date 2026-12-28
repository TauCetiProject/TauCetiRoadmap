# Roadmap: the KPZ universality class, a dictionary

**Summary.** This roadmap defines the objects in which research on the Kardar–Parisi–Zhang (KPZ)
universality class states its theorems, in the generality those theorems need, with elementary
facts and computed examples that pin every convention. It has two independent strands. The
zero-temperature strand builds line ensembles, the Airy line ensemble, avoiding Brownian bridges
and the Brownian Gibbs property, directed metrics and last passage values, the Airy sheet, the
directed landscape and its geodesic networks. The positive-temperature strand builds space-time
white noise with the Walsh and L¹ Skorokhod integrals, Robin heat kernels, mild solutions of the
stochastic heat equation, Hopf–Cole solutions of the KPZ equation on the line and on an interval,
the KPZ crossover laws, the Hariya–Yor law and the continuum directed random polymer. Existence
and uniqueness of these random objects are theorems of the field and stay outside, so every main
object is a predicate on a law or on a random field; the headline theorems are what the
definitions carry by themselves.

- **Airy one-point law.** If A is a stationary Airy line ensemble, then
  P(A₁(t) ≤ s) = F₂(s) = det(I − K_Ai) on L²(s, ∞) for all real t and s.
- **Avoiding bridges.** For a < b, a rate θ > 0, strictly decreasing entrance and exit data in ℝᵏ
  and barriers g < f on [a, b], continuous into the extended reals, with the data strictly between
  them at both ends, k independent rate-θ Brownian bridges stay strictly ordered and strictly
  between the barriers with positive probability.
- **Robin heat kernel.** For L > 0 and real μ, ν, the Laplacian on [0, L] with u′(0) = μu(0) and
  u′(L) = νu(L) has an orthonormal basis of eigenfunctions, and the eigenfunction expansion of the
  heat kernel of ∂_t = ½∂²_x with these conditions converges uniformly for t ≥ t₁ > 0 to a
  continuous kernel that does not depend on the basis and has the Chapman–Kolmogorov property;
  for μ = ν = c it multiplies e^(cx) by e^(c²t/2).
- **Skorokhod integrals.** For an isonormal process on a separable infinite-dimensional Hilbert
  space with a fixed orthonormal basis, the L¹ Skorokhod integral is unique; when the noise
  generates the σ-algebra it agrees with the Malliavin divergence on its domain; and a bounded
  functional F of the noise on a subspace, times a deterministic h orthogonal to that subspace,
  has integral F·W(h). For space-time white noise, when F is measurable for the noise before a
  time a and h vanishes before a, F·W(h) is also the Walsh integral of F·h; orthogonality alone
  does not make F·h predictable.

Two further statements pin the geometry and the stationary law. The Dirichlet metric
−(y − x)²/(t − s), extended by 0 on the diagonal and by −∞ off time-increasing pairs, is a
directed metric of negative sign on ℝ² whose geodesics are exactly the straight segments. For
L > 0 and all real u, v, the Hariya–Yor weight (∫₀^L e^(−(B₁ − B₂)))^(−(u+v)) e^(−v(B₁(L) − B₂(L)))
has finite positive mean under independent standard Brownian motions B₁, B₂.

**How it sits in Tau Ceti.** RandomMatrices supplies F₂ and the joint count laws of the Airy
kernel at one time. StochasticCalculus supplies Wiener measure, Brownian bridges, reflection, the
Cameron–Martin theory and the full support of Wiener measure, which makes avoiding laws well
defined. WienerChaosAndMalliavinCalculus supplies isonormal processes, cylinder functionals and the
divergence. DeterminantalPointProcesses supplies determinantal point processes in the count form
that non-Hermitian space-time kernels need.

## How to read the build

Layer 1 defines line ensembles and the Airy line ensemble with its normalisations, Layer 2
avoiding bridge laws and the Brownian Gibbs property, Layer 3 directed metrics and last passage
values, and Layer 4 the Airy sheet, the directed landscape, path length and geodesic networks.
Layer 5 defines space-time white noise and the Walsh and Skorokhod integrals, Layer 6 the heat
kernels, Layer 7 mild solutions of the stochastic heat equation, Layer 8 the KPZ equation, its
one-point laws and the Hariya–Yor law, and Layer 9 the continuum directed random polymer. The order
is forced within each strand and free between the strands, except that Checks of Layer 9 borrow
the bridge map of Layer 2. Each section's `*Needs:*` line lists what its statements and routes use,
item by item.

## Conventions

- **Airy ensembles.** Sources write the same objects with different letters and constants. This
  roadmap fixes the following names.

  | Here | Definition | Brownian Gibbs rate | Names in the sources |
  |---|---|---|---|
  | A, stationary | determinantal with the extended Airy kernel (1.2) | none | A in CH14, AH21, AH23 |
  | R, parabolic | R_i(t) = A_i(t) − t² | 2 | A or 𝒜 in DOV, Dau23, DDV |
  | ℒ, rate one | ℒ_i(t) = 2^(−1/2) R_i(t) | 1 | ℒ in CH14 Theorem 3.1; 𝒮 in AH23 Definition 2.4 |

  AH23's abstract calls 𝒮 = ℒ "parabolic", while DOV call R parabolic. Witness: R₁(0) = A₁(0)
  has the law F₂, and ℒ₁(0) has the law F₂(√2 ·).
- **Indices and time.** Curves are indexed by integers that increase downwards, L₁ > L₂ > ⋯.
  Last passage runs from (x, k) to (y, ℓ) with k ≥ ℓ and x ≤ y: the index decreases as time
  increases, and ℓ is the top line used (DOV (1)).
- **Variance rate.** A Brownian motion of rate θ > 0 has increments of variance θ per unit time.
  A Brownian bridge of rate θ on [a, a + T] is the affine interpolation of its end values plus
  B(t − a) − ((t − a)/T)B(T) for such a motion B, so an increment over a time h has variance
  θh(1 − h/T). R has rate 2 (DOV §1, p. 3), ℒ has rate 1 (CH14 Theorem 3.1; AH23 Lemma 2.5).
  AH23's "variance σ" is rate σ. Witness: a rate-θ bridge on [0, 1] from 0 to 0 has variance
  θ/4 at time ½.
- **Barriers.** In 2.1 and 2.2, f is the upper barrier and g the lower one, as in CH14
  Definition 2.2; AH23 Definition 2.1 names them the other way round.
- **Extended Airy kernel.** K(s, x; t, y) is written as in AH21 Definition 2.6 and AH23
  Definition 2.3. PS02 (4.8) writes the transpose, K_PS(s, x; t, y) = K(t, y; s, x); transposing
  a kernel leaves every determinant det[K(pᵢ, pⱼ)] unchanged, so both define the same processes.
- **Space-time.** A point of space-time is p = (x, s) with x the space and s the time coordinate.
  ℝ⁴↑ = {(x, s; y, t) ∈ ℝ⁴ : s < t} is the set of time-increasing pairs. Metric values lie in the
  extended reals, Mathlib `EReal`. Domains of a space-time noise and of the equations of 7.1 and
  8.1 are written time first, ℝ × D and (t₀, t₀ + T] × D, and so are the arguments of integrands
  g(r, y) on them, of the extended Airy kernel K(s, x; t, y) and of the fields Z(r, x) and
  h(t, x), as in the sources; the Wick-ordered solutions u(x, t) of 7.2 are written space first,
  as in QRV.
- **Heat kernels.** g_t(x) = (2πt)^(−1/2) exp(−x²/(2t)) is the kernel of ∂_t = ½∂²_x; it is
  `ProbabilityTheory.gaussianPDFReal 0 t.toNNReal x`, and `TauCeti.heatKernel (t/2) x`, because
  Tau Ceti's `TauCeti.heatKernel` and `TauCeti.gaussWeierstrass` are written for ∂_t = Δ. With
  diffusivity κ > 0 the kernel of ∂_t = (κ/2)∂²_x is g_(κt). Witness: g₁(0) = (2π)^(−1/2) ≈ 0.399,
  while `TauCeti.heatKernel 1 0` = (4π)^(−1/2) ≈ 0.282.
- **Robin data.** On [0, L] the boundary conditions are u′(0) = μu(0) and u′(L) = νu(L). For the
  open KPZ equation with boundary parameters u, v, BCY Definition 4.1 takes μ = u − ½ and
  ν = ½ − v; CS18 Definition 2.5 writes ∂_x Z(0) = AZ(0) and ∂_x Z(1) = −BZ(1), so μ = A and
  ν = −B with no half shift. Witness: BCY's u = v = ½ is the Neumann problem μ = ν = 0.
- **KPZ constants.** The KPZ equation with constants κ > 0, λ ≠ 0, σ is formally
  ∂_t h = (κ/2)h_xx + (λ/2)(h_x)² + σξ, and Z = exp(λh/κ) formally solves
  ∂_t Z = (κ/2)Z_xx + βZξ with β = λσ/κ. The canonical constants are κ = λ = σ = 1. ACQ take
  κ = 1, λ = −1, σ = 1, so h = −log Z and β = −1 (ACQ (1.1), (1.4)–(1.5)).
- **Filtrations.** Tau Ceti filtrations are indexed by ℝ≥0. A noise or a solution started at time
  t₀ is read on the clock r = t − t₀.
- **Conditioning.** Conditioning a measure on an event of positive measure is
  `ProbabilityTheory.cond`; on an event of measure zero it gives the zero measure, which is never
  a probability measure. Conditional laws given a σ-algebra are conditional expectations of
  bounded measurable functionals.
- **Indexing in `Suggested.lean`.** There the curves of a line ensemble are indexed by ℕ from 0,
  so its curve i is A_(i+1) here; space-time points are pairs (x, s), space first; Robin
  eigenbases, orthonormal bases and the coordinates of test functionals are indexed from 0.

## Layer 1: line ensembles and the Airy line ensemble

### 1.1 Line ensembles

Let Σ ⊆ ℤ be a nonempty set of consecutive integers, finite or infinite, and Λ ⊆ ℝ an interval
with nonempty interior. The configuration space is C(Σ × Λ, ℝ) with the compact-open topology,
which is uniform convergence on compact sets, and its Borel σ-algebra
(`ContinuousMap.measurableSpace`). A Σ-indexed line ensemble on Λ is a measurable map L from a
probability space (Ω, P) to this space; L_i(t) is its value at (i, t), and its law is the image of
P. A configuration is strictly ordered if L_i(t) > L_j(t) for all i < j in Σ and all t ∈ Λ, and a
line ensemble is non-intersecting if it is strictly ordered almost surely (CH14 Definition 2.1).

*Needs:* Mathlib continuous maps with the compact-open topology and their Borel σ-algebra.

- The Borel σ-algebra of C(Σ × Λ, ℝ) is generated by the evaluations at points of Σ × Λ
  (`ContinuousMap.borel_eq_iSup_comap_eval`; Σ × Λ is second countable and locally compact, ℝ is
  second countable and regular). So a line ensemble's law is determined by its finite-dimensional
  laws, and a family of continuous random curves is a line ensemble as soon as each L_i(t) is a
  random variable.
- The strictly ordered configurations form a Borel set. With Λ the union of compact intervals
  K₁ ⊆ K₂ ⊆ ⋯, it is the countable intersection over pairs i < j and over n of the sets
  {L_i > L_j on K_n}, each open in the compact-open topology.
- Restriction to Σ′ × Λ′, for a nonempty subinterval Σ′ ⊆ Σ and a subinterval Λ′ ⊆ Λ with
  nonempty interior, is continuous. So it carries line ensembles to line ensembles and preserves
  strict ordering.
- For c > 0 and a continuous φ on Λ, the map L ↦ cL + φ, acting on every curve, is a
  homeomorphism of C(Σ × Λ, ℝ) that preserves strict ordering.

**Checks.**

- L_i(t) = −i on Σ = ℤ≥1 and Λ = ℝ is strictly ordered.
- Two equal constant curves L₁ = L₂ = 0 form a line ensemble that is not strictly ordered;
  L₁(t) = t and L₂ = 0 on Λ = [−1, 1] are ordered at t > 0 and fail at t = 0 and below.
- On Λ = ℝ strict ordering is not an open condition. L₁(t) = 1/(1 + t²) and L₂ = 0 are strictly
  ordered, while L₁⁽ⁿ⁾(t) = 1/(1 + t²) − max(0, |t| − n) with L₂ = 0 cross before |t| = n + 1
  and converge to (L₁, L₂) uniformly on compact sets. On a compact Λ with Σ finite the condition
  is open: it is the finite intersection over i < j of the sets where L_i − L_j has a positive
  minimum on Λ.
- *Negative control: infinitely many curves.* With Σ infinite strict ordering is not open even on
  a compact Λ. Take Σ = ℤ≥1, Λ = [0, 1] and L_i ≡ −i. A basic neighbourhood of L constrains only
  the curves i ≤ N for some N, and the configuration that agrees with L there and has
  L_(N+1) = L_(N+2) ≡ −(N + 1) lies in it and is not strictly ordered.

### 1.2 The extended Airy kernel and the Airy line ensemble

The extended Airy kernel `extendedAiryKernel` is, for s, t, x, y ∈ ℝ,

- K(s, x; t, y) = ∫₀^∞ e^(−u(s−t)) Ai(x + u) Ai(y + u) du when s ≥ t, and
- K(s, x; t, y) = −∫_(−∞)^0 e^(−u(s−t)) Ai(x + u) Ai(y + u) du when s < t,

with Ai the real Airy function `Real.airyAi` (AH21 Definition 2.6, AH23 Definition 2.3, PS02
(4.8)–(4.10)). The first integral converges absolutely by the decay of Ai at +∞
(SpecialFunctionsAiry §3.6 and §8.5). The second is bounded by C²/(t − s), where C bounds |Ai| on
ℝ: Ai is bounded on (−∞, 0] by its oscillatory expansion (SpecialFunctionsAiry §3.4) and on
[0, ∞) by its decay. At equal times K(t, x; t, y) is the Airy kernel K_Ai(x, y) of
SpecialFunctionsAiry §8.5. The Tracy–Widom distribution function F₂ is that of RandomMatrices
§8.4, F₂(s) = det(I − K_Ai) on L²(s, ∞); `tracyWidomCDF` writes it as its Fredholm series
Σ_k ((−1)^k/k!) ∫_((s,∞)^k) det[K_Ai(xᵢ, xⱼ)] dx, the form in which the statements here use it.

A stationary Airy line ensemble is a ℤ≥1-indexed line ensemble A on ℝ such that

- A is almost surely strictly ordered, and
- for every m ≥ 1 and times t₁ < ⋯ < t_m, there is a measurable map N from Ω to point measures on
  Fin m × ℝ, equal almost surely to Σ_j Σ_i δ_(j, A_i(t_j)), that is determinantal with kernel
  ((j, x), (j′, y)) ↦ K(t_j, x; t_j′, y) and reference measure counting ⊗ Lebesgue, in the sense
  of `TauCeti.IsDeterminantal` on `TauCeti.PointMeasure` (DeterminantalPointProcesses §2.1).

This is AH21 Definition 2.7 and AH23 Definition 2.4, and `IsStationaryAiryLineEnsemble` states it;
CH14 Theorem 3.1 constructs the ensemble. The parabolic Airy line ensemble is
R_i(t) = A_i(t) − t² (DOV §1), the rate-one ensemble is ℒ_i = 2^(−1/2) R_i (CH14 Theorem 3.1), the
Airy₂ process is A₁, and the parabolic Airy₂ process is R₁.

*Needs:* 1.1; SpecialFunctionsAiry §1.1, §3.4, §3.6, §8.5; DeterminantalPointProcesses §1.1, §2.1,
§2.4; SpatialPointProcessFoundations §1.1; RandomMatrices §8.4, and §8.3 for a Check; Tau Ceti
`Real.airyAi`, `TauCeti.IsDeterminantal`, `TauCeti.PointMeasure`.

- The kernel is jointly measurable, and continuous on {s ≥ t} and on {s < t}. It is unbounded
  near equal times from the side s < t: K(s, x; t, x) behaves like −(4π(t − s))^(−1/2) as t ↓ s,
  from the oscillatory expansion of Ai² at −∞.
- **One-point law** (`IsStationaryAiryLineEnsemble.measure_le`). P(A₁(t) ≤ s) = F₂(s) for all t
  and s. Route:
  - at one time, K(t, x; t, y) = K_Ai(x, y), and K_Ai is positive semidefinite, being a Gram
    kernel: Σ cᵢcⱼ K_Ai(xᵢ, xⱼ) = ∫₀^∞ (Σ cᵢ Ai(xᵢ + u))² du ≥ 0;
  - so the void probability series of DeterminantalPointProcesses §2.4 (a positive semidefinite
    kernel with continuous, hence locally integrable, diagonal) applies to the one-time process
    (m = 1) on the bounded window {0} × (s, R]: P(N(s, R] = 0) is the Fredholm series of K_Ai on
    (s, R];
  - by Hadamard's inequality (DeterminantalPointProcesses §1.1) the k-th term of that series is
    at most (∫_s^∞ K_Ai(x, x) dx)ᵏ/k!, which is finite (RandomMatrices §8.4), so letting R → ∞,
    by continuity of P along the decreasing events and dominated convergence in the series, gives
    P(N(s, ∞) = 0) = F₂(s), and by the ordering {N(s, ∞) = 0} = {A₁(t) ≤ s}.
- The parabolic and rate-one ensembles are line ensembles, almost surely strictly ordered, and R₁
  and ℒ₁ have one-point laws F₂(s + t²) and F₂(√2 s + t²) at time t.

**Checks.**

- At s = t the kernel is the Airy kernel ∫₀^∞ Ai(x + u) Ai(y + u) du of SpecialFunctionsAiry §8.5,
  and the counts of each one-time slice of A on disjoint bounded windows have the joint count laws
  of the Airy kernel (RandomMatrices §§8.3–8.4): both generating functions expand in the same
  factorial moments ∫ det[K_Ai(xᵢ, xⱼ)], absolutely by Hadamard's inequality.
- K depends on the times only through s − t, so a common shift of all times leaves the defining
  property unchanged, and t ↦ A(· + c) is again a stationary Airy line ensemble.
- *Negative control: K is not Hermitian.* For s > t, K(s, x; t, x) = ∫₀^∞ e^(−u(s−t)) Ai(x + u)² du
  > 0 while K(t, x; s, x) = −∫_(−∞)^0 e^(u(s−t)) Ai(x + u)² du < 0. So the Hermitian theory of
  DeterminantalPointProcesses Layers 3–5 does not apply; only the count form of its §2.1 is used,
  in line with that roadmap's scope note on non-Hermitian space-time kernels.
- *Transpose.* With K_PS(s, x; t, y) = K(t, y; s, x) (PS02 (4.8)), det[K_PS(pᵢ, pⱼ)] equals
  det[K(pᵢ, pⱼ)] for every tuple, since the two matrices are transposes.
- The 2 × 2 determinant at (s, x), (t, x) with s ≠ t is K_Ai(x, x)² − K(s, x; t, x)K(t, x; s, x),
  which is positive since the product of the off-diagonal entries is negative; this is the
  `TauCeti.IsDeterminantal.ae_det_nonneg` field of `TauCeti.IsDeterminantal` at two distinct
  times.
- *Fredholm series at its first terms.* The k = 0 term of the series is 1 and the k = 1 term is
  −∫_s^∞ K_Ai(x, x) dx, so 1 − F₂(s) ≤ ∫_s^∞ K_Ai(x, x) dx is the first inclusion–exclusion
  bound P(N(s, ∞) ≥ 1) ≤ E N(s, ∞); a series over (−∞, s) instead would diverge, since
  K_Ai(x, x) grows like √(−x)/π as x → −∞.

### Examples

- The deterministic ensemble L_i(t) = −i, and the non-example of two equal curves.
- The Airy point process at one time, with P(A₁(0) ≤ s) = F₂(s).
- The 2 × 2 kernel matrix at two times, with off-diagonal entries of opposite signs.

### Dependencies

- Mathlib: `ContinuousMap.measurableSpace`, `ContinuousMap.borel_eq_iSup_comap_eval`.
- Tau Ceti: `Real.airyAi`, `TauCeti.IsDeterminantal`, `TauCeti.PointMeasure`.
- SpecialFunctionsAiry §1.1, §3.4, §3.6, §8.5; DeterminantalPointProcesses §1.1, §2.1, §2.4;
  SpatialPointProcessFoundations §1.1; RandomMatrices §8.3 (for a Check), §8.4.

## Layer 2: avoiding bridges and the Brownian Gibbs property

### 2.1 Avoiding Brownian bridge ensembles

Fix k ≥ 1, a < b, a variance rate θ > 0, and

- entrance data x⃗ ∈ ℝᵏ and exit data y⃗ ∈ ℝᵏ, both strictly decreasing;
- an upper barrier f : [a, b] → (−∞, +∞] and a lower barrier g : [a, b] → [−∞, +∞), continuous as
  maps to the extended reals, with f > g on [a, b], f(a) > x₁, f(b) > y₁, g(a) < x_k and
  g(b) < y_k.

The rate-θ Brownian bridge from (a, x) to (b, y) is the image of Tau Ceti's
`TauCeti.standardBrownianBridgeMeasure`, the law on C([0, 1], ℝ) of t ↦ W(t) − tW(1) for a
standard Brownian motion W, under the map `bridgePath`,
X ↦ (t ↦ x + ((t − a)/(b − a))(y − x) + √(θ(b − a)) X((t − a)/(b − a))).
Let Q be the law of k independent such bridges, the i-th from (a, xᵢ) to (b, yᵢ), on
C(⟦1, k⟧ × [a, b], ℝ). The non-crossing event is NC = {f > B₁ > ⋯ > B_k > g on [a, b]}, the
acceptance probability is Z = Q(NC), and the avoiding law is Q conditioned on NC,
`ProbabilityTheory.cond` (CH14 Definitions 2.2 and 2.3).

The continuous carrier is needed: NC constrains the paths at uncountably many times, so in general
it is not measurable for the product σ-algebra that Tau Ceti's `TauCeti.brownianBridgeMeasure`
uses (with one curve and no barriers it is the whole space, which is measurable).

**Weakly ordered data** (AH23 Definition 2.1). When x⃗ and y⃗ are only nonincreasing, or touch a
barrier at an end, the avoiding law is defined as the weak limit, as ε → 0, of the avoiding laws
with data xᵢ − iε, yᵢ − iε and lower barrier g − (k + 1)ε, whenever that limit exists. AH23 §1.8
makes −∞ and +∞ isolated points of the extended reals, so their continuous barriers are
real-valued or constant ±∞. For such barriers the limit exists by AH23 Lemma 21.1 (p. 223), whose
proof needs the monotone coupling of AH23 Lemma 4.8; it stays outside. Barriers that are continuous
only for the order topology, such as f(0) = +∞ and f(t) = 1/t on (0, 1], are not covered, and
the weakly ordered law is defined on the hypothesis that the limit exists.

*Needs:* 1.1; StochasticCalculus §1.4, §6.2 and §8.4 (full support of Wiener measure);
Tau Ceti `TauCeti.standardBrownianBridgeMeasure`, `TauCeti.wienerMeasure`; Mathlib
`ProbabilityTheory.cond`, `MeasureTheory.Measure.pi`.

- NC is open in the uniform topology, since the continuous functions f − B₁, Bᵢ − Bᵢ₊₁ and B_k − g
  attain positive minima on [a, b] (as extended reals); so NC is Borel.
- **Positivity of acceptance** (`avoidingAcceptance_pos`). Z > 0 under the clearance conditions.
  The law of each bridge has full support in the closed set of continuous paths with the given
  endpoints, because Wiener measure has full support on paths starting at 0 (StochasticCalculus
  §8.4), and the bridge map t ↦ ω(t) − tω(1) is continuous and onto the paths vanishing at both
  ends. NC contains a nonempty open subset of that set of k-tuples: piecewise-linear paths strictly
  between the barriers, which exist because f > g and the data clear the barriers at both ends. So
  the avoiding law is a probability measure. The statement holds for k = 0 as well, where the event
  is the whole space.
- **Measurability in the data.** On the set of admissible data (x⃗, y⃗, f, g), with the barriers
  read in C([a, b], [−∞, +∞]), a separable metrizable space under uniform convergence, the
  avoiding law is a measurable kernel. Route: the bridge map is jointly continuous in the data and
  the standard bridges, and NC is jointly open in the barriers and the paths, so for every Borel A
  the map from data to Q(A ∩ NC) is measurable by Tonelli's theorem; then divide by Z > 0.
- Almost every path under the avoiding law has the prescribed endpoints and lies strictly between
  the barriers.

**Checks.**

- k = 1, f ≡ +∞, g ≡ −∞: NC is the whole space, Z = 1, and the avoiding law is the bridge law.
- Translating the data and barriers by c translates every curve by c; multiplying them by c > 0
  maps the rate-θ law to the rate-c²θ law. With c = √2 this carries CH14's rate-1 statement for ℒ
  to the rate-2 statement for R.
- k = 1, θ = 1, [a, b] = [0, 1], x = y = 0, f ≡ +∞, g ≡ −1: Z = 1 − e^(−2) ≈ 0.865. The minimum
  of a standard Brownian bridge on [0, 1] lies below −m with probability e^(−2m²), the ratio
  φ(2m)/φ(0) of Gaussian densities given by the reflection principle (StochasticCalculus §6.2).
- The rate-θ bridge from (a, x) to (b, y) has mean x + ((t − a)/(b − a))(y − x) and variance
  θ(t − a)(b − t)/(b − a) at time t, from the variance t(1 − t) of the standard bridge.
- *The clearance conditions are needed.* With k = 1, x = y = 0, f ≡ +∞ and g ≡ 0, every bridge
  starts on the barrier, so NC contains no path with these end values and Z = 0, although NC is
  not empty: it contains the constant path 1. This is the touching case that the weakly ordered
  definition handles by a limit.

### 2.2 The Brownian Gibbs property

Let Σ ⊆ ℤ and Λ ⊆ ℝ be as in 1.1, θ > 0, and L a non-intersecting Σ-indexed line ensemble on Λ.
L has the Brownian Gibbs property of rate θ if, for every finite set K = ⟦k₁, k₂⟧ ⊆ Σ of
consecutive indices and every a < b in Λ, the following holds. Let 𝓕_ext be the σ-algebra
generated by the values L_i(t) with (i, t) ∉ K × (a, b); it contains the endpoint values. Then for
every bounded measurable F on C(K × [a, b], ℝ),

    E[F(L restricted to K × [a, b]) | 𝓕_ext] = ∫ F dP_avoid

almost surely, where P_avoid is the rate-θ avoiding law of 2.1 on [a, b] with entrance data
(L_i(a))_(i ∈ K), exit data (L_i(b))_(i ∈ K), upper barrier L_(k₁−1) restricted to [a, b] (or
+∞ if k₁ − 1 ∉ Σ) and lower barrier L_(k₂+1) restricted to [a, b] (or −∞ if k₂ + 1 ∉ Σ). This is
CH14 Definition 2.2 for every interval Σ, the missing neighbours of a block being ±∞; AH23
Definition 2.2 is the same with rate σ.

*Needs:* 1.1, 2.1; Mathlib conditional expectation.

- The right-hand side is a well-defined random variable: almost surely the data are admissible,
  by strict ordering, and the avoiding law is measurable in its data (2.1).
- The property passes to restrictions in time: if L has it on Λ, its restriction to a subinterval
  Λ′ has it on Λ′.
- L has the property at rate θ if and only if cL + φ has it at rate c²θ, for c > 0 and an affine
  function φ(t) = α + γt added to every curve: a bridge plus an affine function is the bridge
  between the shifted endpoints, and the barriers and the ordering shift with it.
- The parabolic ensemble R has the property at rate 2 if and only if ℒ = 2^(−1/2)R has it at
  rate 1.

**Checks.**

- *Σ = {1}.* Both barriers are absent, and the resampling law is the bridge law (2.1, first
  Check). A standard Brownian motion on Λ = [0, ∞) has the Brownian Gibbs property of rate 1.
  The process X(t) = B(t) − B(a) − ((t − a)/(b − a))(B(b) − B(a)) on [a, b] has zero covariance
  with every B(r), r ∉ (a, b), by direct computation with min(r, t); the family is jointly
  Gaussian, so X is independent of 𝓕_ext, and X has the law of the rate-1 bridge from 0 to 0.
- The resampled curves agree with L outside K × (a, b), endpoints included, almost surely.
- *Non-example.* The deterministic ensemble L₁ ≡ −1, L₂ ≡ −2 on [0, 1] is non-intersecting, but
  its conditional law given 𝓕_ext is a Dirac mass, not an avoiding bridge law (which gives
  positive variance at every interior time), so it fails the property at every rate.
- Rate matters: a Brownian motion B of rate 2 from 0 on Λ = [0, ∞) does not have the property at
  rate 1. With a = 0 and b = 1, the residual B(½) − B(1)/2 is independent of 𝓕_ext and has
  variance 2 · ¼ = ½, so the conditional variance of B(½) given 𝓕_ext is ½; the rate-1 bridge
  between the same end values has variance ¼ at time ½.

### Examples

- The bridge law as the avoiding law of one curve without barriers.
- Acceptance probability 1 − e^(−2) for one bridge above a flat barrier at depth 1.
- Brownian motion as a one-curve ensemble with the Brownian Gibbs property, and a deterministic
  ensemble without it.

### Dependencies

- Layer 1.
- StochasticCalculus §1.4 (bridge law and covariance), §6.2 (reflection) and §8.4
  (full support of Wiener measure).
- Tau Ceti: `TauCeti.standardBrownianBridgeMeasure`, `TauCeti.wienerMeasure`.
- Mathlib: `ProbabilityTheory.cond`, `MeasureTheory.Measure.pi`, conditional expectation.

## Layer 3: directed metrics and last passage

### 3.1 Directed metrics

Let X be a set. A function e : X × X → (−∞, +∞] that vanishes on the diagonal, e(x, x) = 0, and
satisfies the triangle inequality e(x, z) ≤ e(x, y) + e(y, z) for all x, y, z is called a directed
metric of positive sign on X; neither symmetry nor nonnegativity is asked. Reversing the sign
gives the negative notion: e is a directed metric of negative sign when −e is of positive sign,
that is, when e takes values in [−∞, +∞), vanishes on the diagonal and satisfies the reverse
triangle inequality e(x, z) ≥ e(x, y) + e(y, z) (DDV Definition 3.1; DV21 §1.3).
`IsNegativeDirectedMetric` states the negative sign. Values lie in Mathlib's `EReal`; excluding ⊥
(positive sign) or ⊤ (negative sign) keeps every sum in the triangle inequality away from ⊤ + ⊥.

**Space-time extension.** A function e on ℝ⁴↑ with the reverse triangle inequality on chains
s < r < t extends to a directed metric of negative sign on ℝ² by setting e(p; p) = 0 and
e(p; q) = −∞ for every other pair that is not time-increasing (DDV §3, p. 17; DV21 Example 1.6).

**The space E.** E is the set of continuous e : ℝ⁴↑ → ℝ with the reverse triangle inequality, with
the topology of uniform convergence on bounded subsets of ℝ⁴↑ (DDV §1). The Dirichlet metric is
d(x, s; y, t) = −(y − x)²/(t − s) on ℝ⁴↑ (DDV (1.1)); it lies in E, and `dirichletMetric` is its
space-time extension to ℝ².

*Needs:* Mathlib `EReal` and uniform convergence on a family of sets.

- The extension rule gives a directed metric of negative sign: when one of the two pairs on the
  right of the reverse triangle inequality leaves ℝ⁴↑ without being diagonal, it contributes −∞;
  a diagonal pair contributes 0 and the inequality is an equality.
- **The Dirichlet metric** (`isNegativeDirectedMetric_dirichletMetric`). The extension of d is a
  directed metric of negative sign on ℝ²: for a < b < c in time, with space increments α and β,
  α²/(b − a) + β²/(c − b) ≥ (α + β)²/(c − a) by the Cauchy–Schwarz inequality.
- Directed metrics of positive sign on X are closed under sums, under multiplication by c ≥ 0,
  and under pointwise suprema of nonempty families; those of negative sign under sums,
  multiplication by c ≥ 0 and infima of nonempty families. The empty family is excluded: its
  supremum is the constant −∞ and its infimum the constant +∞, neither 0 on the diagonal.
- The topology of E is finer than uniform convergence on compact subsets of ℝ⁴↑.

**Checks.**

- Every metric is a directed metric of positive sign. e(x, y) = y − x on ℝ is one too, with
  equality in the triangle inequality, and it is neither symmetric nor nonnegative.
- On ℝ, e(s, t) = (t − s)² for s ≤ t and −∞ otherwise is of negative sign, since
  (α + β)² ≥ α² + β² for α, β ≥ 0.
- d is of negative sign after extension: α²/a + β²/b ≥ (α + β)²/(a + b) for a, b > 0 (the
  Cauchy–Schwarz inequality), with equality exactly when α/a = β/b. For p = (0, 0), q = (1, 1),
  r = (2, 2): d(p; r) = −2 = d(p; q) + d(q; r); with q = (0, 1) instead, d(p; q) + d(q; r) = −4 < −2.
- *Pairs going back in time.* The extension gives −∞ from (0, 1) to (5, ½). A rule giving 0 to
  such pairs fails the reverse triangle inequality: with p = (0, 0), q = (0, 1) and r = (5, ½) it
  would give d(p; q) + d(q; r) = 0 + 0 = 0 > −50 = d(p; r).
- *E is strictly finer than compact convergence.* With f_n(r) = max(0, 1 − nr), which is
  subadditive and vanishes for r ≥ 1/n, e_n = d − f_n(t − s) lies in E and converges to d uniformly
  on compact subsets of ℝ⁴↑, but sup |e_n − d| = 1 on the bounded set {|x|, |y|, |s|, |t| ≤ 1},
  so e_n does not converge to d in E.

### 3.2 Last passage values

Let I ⊆ ℤ be a nonempty set of consecutive integers, J ⊆ ℝ an interval, and f = (f_i)_(i ∈ I)
continuous functions on J. For k ≥ ℓ in I and x ≤ y in J, the last passage value is

    f[(x, k) → (y, ℓ)] = sup Σ_(i=ℓ)^k [f_i(t_(i−1)) − f_i(t_i)],

the supremum over x = t_k ≤ t_(k−1) ≤ ⋯ ≤ t_(ℓ−1) = y (Dau23 (13); DOV (1) is the same value for
x < y, written with prescribed endpoint values). Line i is used on [t_i, t_(i−1)]. Equivalently
it is the supremum over all nonincreasing càdlàg π : [x, y] → ⟦ℓ, k⟧
of the increments of f_π along π, with jump times t_(i−1) = inf{r ∈ [x, y] : π(r) < i}, and
t_(i−1) = y when no such r exists (Dau23 (13)); no endpoint values are prescribed. Brownian last
passage percolation is the case where the f_i, i ∈ ℤ≥1, are independent two-sided standard
Brownian motions on ℝ (DOV §1). A two-sided motion is read as f_i(t) = B_i(t) for t ≥ 0 and
f_i(t) = B′_i(−t) for t < 0, with all B_i, B′_i independent and each a Brownian motion on ℝ≥0
(`ProbabilityTheory.IsBrownianReal`), on the almost sure event where all of them are continuous
and vanish at 0.

*Needs:* 3.1; Mathlib compactness and Brownian motion (`ProbabilityTheory.IsBrownianReal`).

- The objective is continuous on the compact set of admissible jump times, so the supremum is a
  maximum.
- **Composition.** f[(x, k) → (z, m)] ≥ f[(x, k) → (y, j)] + f[(y, j) → (z, m)] for x ≤ y ≤ z and
  k ≥ j ≥ m. So ((x, k), (y, ℓ)) ↦ f[(x, k) → (y, ℓ)], set to −∞ when k < ℓ or x > y, is a
  directed metric of negative sign on J × I (its diagonal values are f_k(x) − f_k(x) = 0), the
  semidiscrete metric of DV21 Example 1.5, with (1.2) the length of a path.
- **Recursion.** For k > m, f[(x, k) → (z, m)] = max over y ∈ [x, z] of
  f[(x, k) → (y, m + 1)] + f_m(z) − f_m(y): the last segment runs on line m from y to z.
- **Continuity.** The value is unchanged by f_i ↦ f_i + c_i, and
  |f[(x, k) → (y, ℓ)] − h[(x, k) → (y, ℓ)]| ≤ 2 Σ_(i=ℓ)^k sup over [x, y] of |f_i − h_i|. So the
  value is continuous, hence measurable, on C(I × J, ℝ), and Brownian last passage values are
  random variables.

**Checks.**

- k = ℓ: the value is f_k(y) − f_k(x).
- f_i(t) = c_i t: the value is (y − x) max_(ℓ ≤ i ≤ k) c_i.
- Adding a constant c_i to each f_i changes no value.
- Two lines, f₂ = f₁ = id on [0, 1]: f[(0, 2) → (1, 1)] = 1 for every switching time; with
  f₂(t) = 2t and f₁(t) = t it is 2, attained by switching at time 1, and with f₂(t) = t and
  f₁(t) = 2t it is 2, attained by switching at time 0.
- *Endpoint convention.* Three lines on [0, 1] with f₃ = f₂ = 0 and f₁(t) = 2t:
  f[(0, 3) → (1, 1)] = 2, attained by the constant path π ≡ 1, whose jump times are
  t₃ = t₂ = t₁ = 0, and f[(0, 3) → (0, 2)] = 0, as the Recursion needs at y = x. A path form that
  prescribed π(x) = k and π(y) = ℓ would admit no path from (0, 3) to (0, 2), giving −∞ there,
  and would leave the value 2 unattained.
- Brownian last passage at t ≥ 0: for one line, f[(0, 1) → (t, 1)] = B₁(t) − B₁(0) has variance t;
  for two lines it is max over 0 ≤ r ≤ t of B₂(r) + B₁(t) − B₁(r), which is at least
  max(B₁(t), B₂(t)), so its mean is at least E max(B₁(t), B₂(t)) = √(t/π), positive for t > 0; at
  t = 0 the value is 0.

### Examples

- The Dirichlet metric and the reverse triangle inequality along a straight segment, with equality.
- Last passage across linear functions, and the semidiscrete metric of DV21 Example 1.5, with (1.2)
  the length of a path.

### Dependencies

- Mathlib: `EReal`, `UniformOnFun`, `ProbabilityTheory.IsBrownianReal`, compactness.

## Layer 4: the Airy sheet, the directed landscape and geodesics

### 4.1 The Airy sheet

A probability law on C(ℝ × ℝ, ℝ) is an Airy sheet law if a random S with this law satisfies both of
the following (DOV Definition 1.2).

1. S(· + c, · + c) has the law of S for every c ∈ ℝ.
2. There is a coupling of S with a parabolic Airy line ensemble R (1.2) in which S(0, ·) = R₁ and,
   for every (x, y, z) ∈ ℚ>0 × ℚ², almost surely there is a random K with
   R[(−√(k/(2x)), k) → (z, 1)] − R[(−√(k/(2x)), k) → (y, 1)] = S(x, z) − S(x, y) for all k ≥ K,
   the last passage values of 3.2 across the curves of R.

The Airy sheet of scale σ > 0 is S_σ(x, y) = σ S(x/σ², y/σ²) (DOV §1, p. 5).
Existence and uniqueness of the law are DOV Theorem 1.3 and Proposition 8.2. The Busemann form
of the coupling (DOV Remark 8.1) and the construction of the sheet from a parabolic Airy line
ensemble by limits of last passage differences, with the reflected ensemble for negative x (Dau23
Definition 2.11; DV21 Definition 1.22), together with its agreement with the two conditions above,
are theorems; all stay outside.

*Needs:* 1.2, 3.2; Mathlib laws on C(ℝ × ℝ, ℝ).

- S_σ is a continuous random function, and (S_σ)_τ = S_(στ).
- **One-point law.** S(x, y) + (y − x)² has the law F₂, for every x, y: by condition 1,
  S(x, y) has the law of S(0, y − x) = R₁(y − x) = A₁(y − x) − (y − x)², and A₁ has the one-point
  law F₂ (1.2).

**Checks.**

- S₁ = S and (S_σ)_τ = S_(στ): σ τ S(x/(σ²τ²), y/(σ²τ²)) both ways.
- The defining difference vanishes for y = z, and it telescopes through an intermediate endpoint.
- Under the coupling, the row x = 0 has the law of R₁, so S(0, 0) has the law F₂.
- At x = 2, k = 4: the starting point is −√(4/4) = −1, so the condition compares last passage
  values from (−1, 4) to (z, 1) and (y, 1).

### 4.2 The directed landscape

A random continuous function L : ℝ⁴↑ → ℝ is a directed landscape if all three of the following
hold (DOV Definition 1.4 and Definition 10.1; DDV Definition 3.2; Dau23 Definition 2.1).

1. For every t ∈ ℝ and s > 0, (x, y) ↦ L(x, t; y, t + s³) has the law of an Airy sheet of scale s.
2. For time intervals (t₁, t₁′), …, (t_n, t_n′) with pairwise disjoint interiors, the random
   functions (x, y) ↦ L(x, t_i; y, t_i′) are independent.
3. Almost surely, L(x, r; y, t) = max_z [L(x, r; z, s) + L(z, s; y, t)] for all r < s < t and all
   x, y.

Condition 2 is DOV's form: disjoint open time intervals, which admits abutting intervals. DDV
Definition 3.2 asks independence only for disjoint closed intervals, a weaker condition.

**Rescalings.** For ε > 0, L_ε(x, s; y, t) = εL(ε^(−1/2)x, s; ε^(−1/2)y, t) (DDV (1.2)); for
q > 0 the 1:2:3 transform is qL(q^(−2)x, q^(−3)s; q^(−2)y, q^(−3)t) (DOV Lemma 10.2, item 5;
Dau23 Lemma 2.2, item 5). That the directed landscape is invariant in law under the 1:2:3
transform and the skew transformations (DOV Lemma 10.2), and that L_ε → d uniformly on bounded
sets as ε → 0 (DDV §1, after (1.2); it follows from the bound of DOV Corollary 10.7), are theorems
and stay outside.

*Needs:* 3.1, 4.1; Mathlib independence of σ-algebras and continuous maps on ℝ⁴↑.

- **One-point law.** L(x, s; y, t) has the law of (t − s)^(1/3) T − (y − x)²/(t − s) with T of
  law F₂, which is DDV (1.1): by condition 1 with scale (t − s)^(1/3) and the one-point law of 4.1.
- Almost surely the extension of L by 3.1 is a directed metric of negative sign on ℝ², and L lies
  in E.
- The rescalings and the 1:2:3 transform carry continuous functions on ℝ⁴↑ with the reverse
  triangle inequality to such functions, and compose as (L_ε)_δ = L_(εδ).

**Checks.**

- The composition law gives L(x, r; y, t) ≥ L(x, r; z, s) + L(z, s; y, t) for every fixed z.
- L₁ = L and (L_ε)_δ = L_(εδ).
- The slice of duration one, (x, y) ↦ L(x, t; y, t + 1), has the Airy sheet law.
- The Dirichlet metric is fixed by both rescalings: εd(ε^(−1/2)x, s; ε^(−1/2)y, t) = d(x, s; y, t),
  and q · (−q^(−4)(y − x)²/(q^(−3)(t − s))) = d(x, s; y, t).
- The one-point law is compatible with the 1:2:3 transform: q(q^(−3)(t − s))^(1/3) = (t − s)^(1/3),
  so the transformed value has the same law (t − s)^(1/3) T + d(x, s; y, t).
- *Skew sign.* The skew transformation L(x + ct, t; y + ct + sc, t + s) + s^(−1)[(x − y − sc)² − (x − y)²]
  of DOV Lemma 10.2, item 4, has the one-point law of L(x, t; y, t + s). At x = y = t = 0, s = c = 1
  it is L(0, 0; 1, 1) + 1, of law F₂ like L(0, 0; 0, 1). Dau23 Lemma 2.2, item 4, prints the
  correction with the opposite sign, which gives L(0, 0; 1, 1) − 1, of law F₂(· + 2): a slip.

### 4.3 Path length, geodesics and geodesic networks

Let e be a real-valued function on ℝ⁴↑ with the reverse triangle inequality, for instance the
directed landscape or the Dirichlet metric, and π : [s, t] → ℝ continuous with s < t. Write
π̄(r) = (π(r), r). The length of π is

    |π|_e = inf Σ_(i=1)^n e(π̄(t_(i−1)); π̄(t_i)),

the infimum over partitions s = t₀ < ⋯ < t_n = t (DDV (1.3); Dau23 (2)); `pathLength` defines it.
π is a geodesic from p = π̄(s) to q = π̄(t) if |π|_e = e(p; q) (`IsGeodesic`). Both definitions
take e as a function on pairs of space-time points with values in the extended reals, such as the
extension of 3.1, read it only on time-increasing pairs, and make sense for every function π,
continuous or not; the facts below use that e is real-valued on ℝ⁴↑. The geodesic network Γ(p; q)
is the union of the graphs of all geodesics from p to q. When there are finitely many geodesics,
the network graph G(p; q) is the multigraph whose vertices are p, q and the points where two
geodesics meet and then separate or separate and then meet, and whose edges are the distinct
geodesic segments between consecutive vertices (Dau23 §1, p. 3). That Γ(p; q) is such a finite
network for all p, q in the landscape is a theorem and stays outside.

*Needs:* 3.1; 4.2 for the main example.

- Refining a partition does not increase the sum, so |π|_e is the limit along refining partitions,
  and |π|_e ≤ e(p; q).
- π is a geodesic if and only if e(p; q) = Σ e(π̄(t_(i−1)); π̄(t_i)) for every partition (Dau23
  (10)).
- Restrictions of geodesics to subintervals are geodesics, and the concatenation of a geodesic
  from p to q and one from q to r is a geodesic from p to r when e(p; r) = e(p; q) + e(q; r).
- For the Dirichlet metric and a C¹ path, |π|_d = −∫_s^t π′(r)² dr.
- **Dirichlet geodesics** (`isGeodesic_dirichletMetric_iff`). For s < t, a function π is a
  geodesic of the Dirichlet metric on [s, t] if and only if it is affine there,
  π(r) = π(s) + ((r − s)/(t − s))(π(t) − π(s)). Along an affine path every partition sum equals
  d(p; q); off it, the partition at one point r where π leaves the segment makes the sum strictly
  smaller, by the equality case of the Cauchy–Schwarz step of 3.1.

**Checks.**

- If exactly one geodesic exists, Γ(p; q) is its graph and G(p; q) is one edge.
- π(r) = r² on [0, 1] under d: the uniform partition into n pieces gives −(4n² − 1)/(3n²), which
  decreases to the length −4/3 = −∫₀¹ (2r)² dr, while d((0, 0); (1, 1)) = −1. So π is not a
  geodesic.
- *Negative control.* e(x, s; y, t) = t − s satisfies the reverse triangle inequality with
  equality, so every continuous path is a geodesic: Γ(p; q) is the whole open strip between the
  times of p and q together with p and q, and there is no network graph.
- *Negative control: the value −∞.* Let e be −∞ on pairs starting before time 0 and the Dirichlet
  metric on the others. It has the reverse triangle inequality, since a chain that starts before
  time 0 gives −∞ on both sides. Every path on [−1, 1] has length −∞ = e(p; q) and is a geodesic,
  but the restriction of π(r) = r² to [0, 1] has length −4/3 < −1 = d((0, 0); (1, 1)) and is not:
  restrictions of geodesics need e real-valued.

### Examples

- The Dirichlet metric with its straight geodesics and the length −4/3 of the parabola.
- The one-point laws of the Airy sheet and of the directed landscape, both given by F₂.

### Dependencies

- Layers 1 and 3.
- Mathlib: `EReal`, uniform convergence on bounded sets, independence of σ-algebras.

## Layer 5: white noise and stochastic integrals

### 5.1 White noise and space-time white noise

White noise on a σ-finite measure space (R, μ) whose L² space is separable is an isonormal process
W on the Hilbert space L²(μ) = `MeasureTheory.Lp ℝ 2 μ`, in the sense of `TauCeti.IsIsonormal`
(QRV §2.1; WienerChaosAndMalliavinCalculus §1.1). W(φ) is the integral of φ against the noise, and
a white noise exists on every such space (`TauCeti.exists_isIsonormal`).

Space-time white noise on ℝ × D, with D ⊆ ℝ a closed interval (ℝ itself or [0, L]), is white
noise for Lebesgue measure on ℝ × D, time first. Given t₀ ∈ ℝ and a filtration 𝓕 = (𝓕_r)_(r ≥ 0),
W is a space-time white noise relative to 𝓕 after t₀ if, for all 0 ≤ r ≤ r′ and every
φ ∈ L²(ℝ × D) vanishing outside (t₀ + r, t₀ + r′] × D, W(φ) is 𝓕_r′-measurable and independent
of 𝓕_r. The natural filtration after t₀ is generated by the W(φ) with φ vanishing outside
(t₀, t₀ + r] × D (DQS §2.1). An initial datum measurable for 𝓕₀ is then independent of the noise
after t₀.

- The martingale measure is M_r(A) = W(1 on (t₀, t₀ + r] × A), for Borel A ⊆ D of finite
  measure (DQS (2.5)).
- The cylindrical Wiener process is W_r(φ) = W(1 on (t₀, t₀ + r] times φ), for φ ∈ L²(D) (DQS
  Definition 2.1 and Proposition 2.5, with covariance the identity).

*Needs:* WienerChaosAndMalliavinCalculus §1.1; StochasticCalculus §1.1 and §1.3; Tau Ceti
`TauCeti.IsIsonormal`, `TauCeti.exists_isIsonormal`, `TauCeti.isonormalSigma`,
`TauCeti.Probability.IsFilteredPreBrownianReal`; Mathlib `MeasureTheory.Lp`, filtrations.

- W is linear almost surely and an isometry into L²(P) with centred Gaussian values; a family
  W(φ₁), …, W(φ_n) is independent when the φᵢ are pairwise orthogonal.
- Every space-time white noise is a space-time white noise relative to its natural filtration
  after every t₀.
- For φ ∈ L²(D) of norm 1, r ↦ W_r(φ) is a filtered pre-Brownian motion for 𝓕
  (`TauCeti.Probability.IsFilteredPreBrownianReal`), with a continuous modification
  (StochasticCalculus §1.1). For an orthonormal family (v_j) in L²(D) these Brownian motions are
  independent.
- Restricting a space-time white noise on ℝ × ℝ to the functions vanishing outside ℝ × [0, L]
  gives a space-time white noise on ℝ × [0, L], relative to the same filtration; shifting time by
  c gives a space-time white noise relative to the shifted filtration after t₀ + c.

**Checks.**

- E[W_r(φ)W_r′(ψ)] = min(r, r′)⟨φ, ψ⟩. For φ = 1 on [0, 1], ψ = 1 on [0, 2], r = 1, r′ = 3:
  the covariance is 1.
- W(1 on (0, 1] × [0, 1]) and W(1 on (1, 2] × [0, 1]) are independent standard normal variables,
  and W(1 on (0, 2] × [0, 1]) is their sum, of variance 2.
- *M_r is not a measure.* M_r(A ∪ B) = M_r(A) + M_r(B) almost surely for disjoint A and B, and
  Var M_r(A) = r|A|. But over the 2ⁿ dyadic intervals I of [0, 1], Σ|M₁(I)| has mean
  2^(n/2)√(2/π) → ∞ and variance 1 − 2/π, and it increases with n by additivity, so A ↦ M₁(A) has
  almost surely unbounded variation along dyadic partitions.

### 5.2 The Walsh integral

Let W be a space-time white noise on ℝ × D relative to 𝓕 after t₀, T > 0, and
g : ℝ≥0 × D × Ω → ℝ measurable for the product of the predictable σ-algebra of 𝓕
(`MeasureTheory.Filtration.predictable`, on ℝ≥0 × Ω) with the Borel σ-algebra of D. A random
variable I is a Walsh integral of g over (t₀, t₀ + T] × D if there are elementary integrands

    g_n(r, y) = Σ_j a_(n,j) 1(r_(n,j) < r ≤ r′_(n,j)) 1(y ∈ A_(n,j)),

finite sums with 0 ≤ r_(n,j) ≤ r′_(n,j) ≤ T, a_(n,j) 𝓕_(r_(n,j))-measurable and A_(n,j) ⊆ D
Borel of finite measure, such that ∫₀^T ∫_D |g_n − g|² dy dr → 0 in probability and
Σ_j a_(n,j)(M_(r′_(n,j))(A_(n,j)) − M_(r_(n,j))(A_(n,j))) → I in probability. The heights need
not be bounded: clipping them at ±m, with m large, changes g_n and its sum only on an event of
small probability, so bounded heights, as in DQS §2, give the same integrals. This is the
space-time form of Tau Ceti's `TauCeti.Probability.IsItoIntegral`, and Walsh's martingale-measure
integral as presented by DQS §2 (DQS Proposition 2.6(a) gives the agreement with the series form
below).

*Needs:* 5.1; StochasticCalculus §§3.1–3.2; Tau Ceti `TauCeti.Probability.IsItoIntegral`,
`TauCeti.BrownianIntegrable.exists_isItoIntegral`, `TauCeti.Probability.isItoIntegral_unique`;
Mathlib `MeasureTheory.Filtration.predictable`.

- **Uniqueness.** Two Walsh integrals of the same g agree almost surely, by the argument of
  `TauCeti.Probability.isItoIntegral_unique`: elementary integrals of integrands with small energy
  are small in probability.
- **Existence and isometry.** If E ∫₀^T ∫_D g² < ∞, a Walsh integral exists, with mean 0 and
  second moment E ∫₀^T ∫_D g². If ∫₀^T ∫_D g² < ∞ almost surely, a Walsh integral exists by
  localisation.
- **Series form** (DQS (2.1)). For an orthonormal basis (v_j) of L²(D) and E ∫∫ g² < ∞, the
  integral is Σ_j ∫₀^T ⟨g(r, ·), v_j⟩ dW_r(v_j), a series of Itô integrals against the independent
  filtered Brownian motions W(v_j) of 5.1 (`TauCeti.BrownianIntegrable.exists_isItoIntegral`),
  converging in L²(P); it does not depend on the basis.
- Linearity in g, and for a bounded 𝓕_r-measurable F and g vanishing at times ≤ r, F I is a Walsh
  integral of F g.

**Checks.**

- Elementary integrand: for g = F 1(a < r ≤ b) 1(y ∈ A) with F bounded and 𝓕_a-measurable,
  I = F(M_b(A) − M_a(A)).
- Deterministic g ∈ L²((0, T] × D): I = W(g(· − t₀, ·)), the white-noise value.
- D = [0, 1], T = 1, g(r, y) = M_r([0, 1]) taken in its continuous modification (5.1), made
  predictable as the almost sure limit, along dyadic partitions, of the step integrands equal to
  M_(r_i)([0, 1]) on (r_i, r_(i+1)]: the elementary sums Σ M(r_i)(M(r_(i+1)) − M(r_i))
  equal ½(M₁² − Σ (ΔM)²), and Σ (ΔM)² → 1 in L², so I = ½(M₁([0, 1])² − 1). It has mean 0 and
  variance ½ = ∫₀¹ r dr, as the isometry requires; the pathwise guess ½M₁² has mean ½.

### 5.3 The Skorokhod integral in L¹ form

Let W be an isonormal process on an infinite-dimensional separable real Hilbert space H, in the
sense of `TauCeti.IsIsonormal`, and fix an orthonormal basis (e_n)_(n ≥ 1) of H; the basis is
part of the data. For white noise on (R, μ), H = L²(μ), and the data fix bounded Borel functions
e_n on R whose classes form the basis (QRV Definition 10): the measure form below integrates these
functions, and a measure with atoms sees their values on μ-null sets. Write ξ_n = W(e_n). A test
functional is F(ξ₁, …, ξ_n) with n ≥ 1 and F a bounded C¹ function on ℝⁿ with bounded gradient.
QRV Definition 8 admits every bounded differentiable F with bounded gradient; the C¹ class gives
the same integrals, since it contains the smooth compactly supported functions, to which QRV
Remark 9 reduces the test class.

- *Sequences* (QRV Definition 8; `IsSkorokhodIntegral`). A random sequence G = (G_n) with each
  G_n integrable and σ(W)-measurable is Skorokhod integrable, with integral S, if S is integrable
  and σ(W)-measurable and E[S F(ξ₁, …, ξ_n)] = E[Σ_(j ≤ n) G_j ∂_jF(ξ₁, …, ξ_n)] for every test
  functional. Here σ(W) is `TauCeti.isonormalSigma W`.
- *Measures* (QRV Definition 10). For white noise on (R, μ), a random signed measure Ĝ on R that
  is measurable for the noise, meaning that Ĝ(A) is σ(W)-measurable for every Borel A, of almost
  surely finite total variation, with G_n = ∫ e_n dĜ integrable, is Skorokhod integrable, with
  integral S, when its coordinate sequence (G_n) is. Measurability of the coordinates alone does
  not suffice: on R = [0, 1] with every e_n vanishing at 0, the measure Bδ₀, for a fair bit B
  independent of W, has all coordinates 0, while its mass B is not a functional of the noise.
- *Functions* (QRV Definition 10, its last sentence). A random function g, measurable for the
  product of the Borel σ-algebra of R and σ(W), with ∫|g| dμ < ∞ almost surely is read as the
  random measure gμ.

Only integrability of the integrand is asked, which is what the Wick-ordered heat equation of 7.2
needs. QRV work on the canonical space of the noise, where σ(W)-measurability of S is automatic.
On a general probability space it is part of the definition: without it, S + Y with Y centred,
integrable and independent of W would satisfy the same identities.

*Needs:* 5.1, and 5.2 for the Walsh Check; WienerChaosAndMalliavinCalculus §1.1, §§4.1–4.3, §5.1;
Tau Ceti `TauCeti.isonormalSigma`, `TauCeti.gaussianL2`, `TauCeti.cylinderGrad`; Mathlib
`HilbertBasis`, conditional expectation and Lévy's upward theorem.

- **Uniqueness** (QRV Proposition 12, item 1; `IsSkorokhodIntegral.ae_eq`). Two integrals S, S′
  of the same G agree almost surely. The difference is σ(W)-measurable, integrable and orthogonal
  to every test functional, so its conditional expectation given σ(ξ₁, …, ξ_n) vanishes for every
  n; σ(ξ_n : n ≥ 1) is σ(W) up to null sets, since W(φ) = Σ ⟨φ, e_n⟩ξ_n in L², and Lévy's upward
  theorem gives S = S′.
- **A past functional times a future integrand** (`isSkorokhodIntegral_mul`). Let K be a subspace
  of H, F a bounded random variable measurable for the noise on K, that is for
  σ(W(k) : k ∈ K), and h ∈ H orthogonal to K. Then the sequence G_n = F⟨e_n, h⟩ is Skorokhod
  integrable with integral F W(h). Route: for a test functional Φ(ξ) and
  F = f(W(k₁), …, W(k_m)) with kᵢ ∈ K and f smooth, bounded and with bounded derivatives, FΦ(ξ)
  lies in 𝔻¹,² by the chain rule (WienerChaosAndMalliavinCalculus §4.3), and Gaussian integration
  by parts (WienerChaosAndMalliavinCalculus §4.1, extended to 𝔻¹,² in §4.2) gives
  E[F W(h) Φ(ξ)] = E[⟨D(FΦ(ξ)), h⟩] = E[F Σ_j ⟨e_j, h⟩ ∂_jΦ(ξ)], since the derivative of F lies in
  K and is orthogonal to h; a bounded F measurable for the noise on K is an L² limit of such
  functionals, and both sides pass to the limit because W(h)Φ(ξ) and Σ_j ⟨e_j, h⟩∂_jΦ(ξ) are
  square integrable.
- Linearity in G, and the measure and function forms agree with the sequence form through
  G_n = ∫ e_n dĜ.

**Checks.**

- Mean zero: F ≡ 1 gives E[S] = 0.
- Deterministic g ∈ L¹(μ) ∩ L²(μ) has integral W(g), by Gaussian integration by parts:
  E[W(g)F(ξ)] = Σ_j ⟨g, e_j⟩E[∂_jF(ξ)]. It is the case K = 0, F ≡ 1 of the product theorem.
- *Wick square.* For deterministic h ∈ L¹ ∩ L² with ‖h‖ = 1, the random function W(h)h has
  integral W(h)² − 1; integration by parts applied to W(h)F(ξ) gives
  E[W(h)²F] = E[F] + E[W(h) Σ_j ⟨h, e_j⟩∂_jF]. The product W(h)·W(h) has mean 1, so it is not the
  integral. Here F = W(h) is an unbounded functional of the noise on the span of h, which is not
  orthogonal to h, so the product theorem does not apply, and its value F W(h) = W(h)² would be
  wrong by 1.
- *Agreement with the divergence* (QRV Lemma 25). If `TauCeti.gaussianL2 W P = ⊤`, that is if
  the noise generates the σ-algebra up to null sets, and u lies in the domain of the divergence δ
  of WienerChaosAndMalliavinCalculus §5.1, then the coordinates ⟨u, e_n⟩ and δ(u) have
  σ(W)-measurable versions, and with G_n and S such versions, G is Skorokhod integrable with
  integral S. Each test functional lies in 𝔻¹,² with derivative Σ_j ∂_jF e_j, by the chain
  rule (WienerChaosAndMalliavinCalculus §4.3; the gradient formula `TauCeti.cylinderGrad`), and
  ⟨u, Σ_j ∂_jF e_j⟩ = Σ_j G_j ∂_jF. Without the generation hypothesis a divergence is not
  determined by u: on a space carrying a fair sign ε independent of W, both 0 and ε are
  divergences of u = 0, since ε is orthogonal to every functional of W, and the δ(0) of
  WienerChaosAndMalliavinCalculus §5.1 may be either. Only 0 is σ(W)-measurable, so only 0 is the
  Skorokhod integral of the zero sequence.
- *Agreement with the Walsh integral.* For space-time white noise on ℝ × D, F bounded and
  measurable for the noise on (t₀, a] × D, and deterministic h ∈ L¹ ∩ L² vanishing outside
  (a, b] × D, the random function F h is Skorokhod integrable with integral F W(h): this is the
  product theorem with K the functions vanishing outside (t₀, a] × D. By 5.2 (the last bullet and
  the deterministic Check), F W(h) is also the Walsh integral of F h. The time order is needed
  for the Walsh statement, not for the Skorokhod one: with D = [0, 1], t₀ = 0, h = 1 on
  (0, 1] × D, K spanned by k = 1 on (1, 2] × D and F = 1(W(k) > 0), h is orthogonal to K, but a
  predictable version of F h would make F, for almost every r ≤ 1, measurable for 𝓕_r up to null
  sets; F is independent of 𝓕_r in the natural filtration, so it would equal E[F] = ½ almost
  surely, which a variable with values 0 and 1 does not.

### Examples

- The martingale measure and its unbounded variation along dyadic partitions.
- The Walsh integral ½(M₁² − 1) of the martingale measure against itself.
- The Wick square W(h)² − 1 as an L¹ Skorokhod integral.

### Dependencies

- WienerChaosAndMalliavinCalculus §1.1, §§4.1–4.3, §5.1; StochasticCalculus §1.1, §1.3,
  §§3.1–3.2.
- Tau Ceti: `TauCeti.IsIsonormal`, `TauCeti.exists_isIsonormal`, `TauCeti.isonormalSigma`,
  `TauCeti.gaussianL2`, `TauCeti.cylinderGrad`, `TauCeti.Probability.IsFilteredPreBrownianReal`,
  `TauCeti.Probability.IsItoIntegral`, `TauCeti.BrownianIntegrable.exists_isItoIntegral`,
  `TauCeti.Probability.isItoIntegral_unique`.
- Mathlib: `MeasureTheory.Lp`, `MeasureTheory.Filtration.predictable`, `MeasureTheory.condExp`,
  `HilbertBasis`.

## Layer 6: heat kernels

### 6.1 Heat kernels on the line and Robin heat kernels on an interval

On the line the heat kernel is p_t(x, y) = g_t(x − y) for t > 0, the kernel of ∂_t = ½∂²_x
(Conventions).

On [0, L], with L > 0 and μ, ν ∈ ℝ:

- H¹(0, L) is `TauCeti.W1p` of Lebesgue measure on the open interval (0, L) with exponent 2, a
  Hilbert space; J : H¹(0, L) → L²(0, L) is the value map, and the endpoint values u(0) and u(L)
  are the components of `TauCeti.W1p.intervalTraceL`, the values at 0 and L of the continuous
  representative `TauCeti.W1p.intervalRepresentativeL`.
- The Robin form is q(u, w) = ∫₀^L u′w′ + μu(0)w(0) − νu(L)w(L).
- The trace inequality |u(x)|² ≤ (1/L + 1/ε)‖u‖² + ε‖u′‖² for x ∈ [0, L] and ε > 0 (average
  u(x)² − u(y)² = ∫_y^x 2uu′ over y) makes q + c⟨Ju, Jw⟩ coercive for
  c ≥ ½ + (|μ| + |ν|)(1/L + 1/ε) with (|μ| + |ν|)ε ≤ ½.
- J is compact, by Rellich–Kondrachov
  (`TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith_of_affineIsometryEquiv`, applied
  through an affine isometry to the slab (0, L) × {0}, a Lipschitz domain by
  `TauCeti.isLipschitzDomainWith_setOf_fst_mem_Ioo`), and has dense range.
- The Robin Laplacian A is the form operator of q (`IsCoercive.formOperator`): self-adjoint with
  compact resolvent, with domain {u ∈ H²(0, L) : u′(0) = μu(0), u′(L) = νu(L)} and Au = −u″.
  `IsCoercive.exists_hilbertBasis_formOperator` gives an orthonormal basis (φ_n) of L²(0, L) of
  eigenfunctions in H¹(0, L), with eigenvalues λ_n > −c, finitely many below every bound, and
  q(φ_n, w) = λ_n⟨φ_n, w⟩ for every w ∈ H¹(0, L).

**Robin eigenbases.** An eigenfunction of A with eigenvalue λ lies in H²(0, L) and solves
−u″ = λu on (0, L), so it is a combination of cos(√λ x) and sin(√λ x) (of 1 and x when λ = 0, of
cosh and sinh of √(−λ) x when λ < 0); it extends to a smooth function on ℝ and satisfies the Robin
conditions classically. A Robin eigenbasis of [0, L] for (μ, ν), `IsRobinEigenbasis`, is a
sequence of C² functions φ_n on ℝ with reals λ_n such that −φ_n″ = λ_nφ_n on [0, L],
φ_n′(0) = μφ_n(0) and φ_n′(L) = νφ_n(L), and the φ_n agree almost everywhere on [0, L] with an
orthonormal basis of L²(0, L). The basis of `IsCoercive.exists_hilbertBasis_formOperator`, read
through these smooth representatives, is one, so a Robin eigenbasis exists for every L > 0 and all
real μ, ν (`exists_isRobinEigenbasis`). Conversely, by integration by parts, every Robin
eigenbasis consists of eigenfunctions of A, with q(φ_n, w) = λ_n⟨φ_n, w⟩; for L ≤ 0 there is none,
since L²(0, L) is then zero.

The Robin heat kernel of a Robin eigenbasis is p_t(x, y) = Σ_n e^(−λ_n t/2) φ_n(x) φ_n(y) for
t > 0 and x, y ∈ [0, L] (`robinHeatKernel`); it is the kernel of the semigroup e^(−tA/2), the heat
flow of ∂_t = ½∂²_x with these boundary conditions. In BCY's notation it is
p(s, y; t, x) = p_(t−s)(x, y) (BCY Definition 4.1 and (100)–(101)), and CS18 Definition 2.5 uses
it on [0, 1]. For diffusivity κ the kernel is p_(κt). BCY (101) characterises the kernel as the
unique solution of the boundary value problem with δ initial data; that uniqueness, and the
positivity of the kernel, are theorems and stay outside.

*Needs:* Tau Ceti `TauCeti.W1p`, `TauCeti.W1p.intervalTraceL`,
`TauCeti.W1p.intervalRepresentativeL`, `IsCoercive.formOperator`,
`IsCoercive.exists_hilbertBasis_formOperator`, Rellich–Kondrachov on Lipschitz domains,
`TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty`, `TauCeti.heatKernel`; Mathlib
`ProbabilityTheory.gaussianPDFReal`, `jacobiTheta₂_functional_equation`, `HilbertBasis`,
`iteratedDeriv`.

- **Convergence** (`IsRobinEigenbasis.tendstoUniformlyOn_robinHeatKernel`). Point evaluation is
  bounded on H¹(0, L) by the trace inequality, so Bessel's inequality in the inner product
  q + c⟨J·, J·⟩, for which the φ_n/√(λ_n + c) are orthonormal, gives Σ_n φ_n(x)²/(λ_n + c) ≤ C for
  all x. Hence, for t ≥ t₁ > 0 and Λ ≥ 0, the sum of e^(−λ_n t/2)|φ_n(x)φ_n(y)| over the n with
  λ_n ≥ Λ is at most C times the supremum over λ ≥ Λ of e^(−λt₁/2)(λ + c), which tends to 0 as
  Λ → ∞, and only finitely many n have λ_n < Λ. So the series converges absolutely and uniformly on
  [t₁, ∞) × [0, L]², and p is continuous on (0, ∞) × [0, L]².
- **Independence of the basis** (`IsRobinEigenbasis.robinHeatKernel_eq`). ∫₀^L p_t(x, y) f(y) dy
  = (e^(−tA/2)f)(x) for every f ∈ L²(0, L), and the kernel is continuous; so two Robin eigenbases
  of the same data give the same p on (0, ∞) × [0, L]².
- **Chapman–Kolmogorov** (`IsRobinEigenbasis.integral_robinHeatKernel_mul`). The symmetry
  p_t(x, y) = p_t(y, x) holds term by term, and ∫₀^L p_r(x, z)p_t(z, y) dz = p_(r+t)(x, y) for
  r, t > 0, from orthonormality and uniform convergence.
- **The exponential eigenfunction** (`IsRobinEigenbasis.integral_robinHeatKernel_mul_exp`). For
  μ = ν = c, ∫₀^L p_t(x, y)e^(cy) dy = e^(c²t/2)e^(cx) for t > 0 and x ∈ [0, L]: u(x) = e^(cx)
  satisfies u′ = cu at both ends and −u″ = −c²u, so it is an eigenfunction of A with eigenvalue
  −c², orthogonal to the φ_n with λ_n ≠ −c², and the eigenvalue −c² has a finite-dimensional
  eigenspace. At c = 0 this is conservation of mass for the Neumann kernel.
- **Small times.** For T > 0, sup over x ∈ [0, L] of ∫₀^T ∫₀^L p_r(x, y)² dy dr is finite: by
  Chapman–Kolmogorov and symmetry ∫₀^L p_r(x, y)² dy = Σ_n e^(−λ_n r) φ_n(x)², the n with
  λ_n ≥ c contribute at most 2C after integration in r, by the Bessel bound of the convergence
  bullet, and the finitely many others contribute bounded functions. For f ∈ H¹(0, L),
  ∫₀^L p_r(·, y) f(y) dy → f uniformly on [0, L] as r → 0: in the eigenbasis, e^(−rA/2)f → f in
  the norm of q + c⟨J·, J·⟩ by dominated convergence, and the trace inequality makes the
  convergence uniform.
- On the line, ∫ g_r(x − z)g_t(z − y) dz = g_(r+t)(x − y), and g_t = `TauCeti.heatKernel (t/2)`.

**Checks.**

- *Neumann, μ = ν = 0.* φ₀ = L^(−1/2) and φ_k = (2/L)^(1/2) cos(kπx/L) with λ_k = (kπ/L)², the
  eigenvalues of `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty`, form a Robin
  eigenbasis. By Poisson summation (`jacobiTheta₂_functional_equation`),
  p_t(x, y) = Σ_(n ∈ ℤ) [g_t(x − y + 2nL) + g_t(x + y + 2nL)], the method of images, and
  ∫₀^L p_t(x, y) dy = 1.
- *Mass is not conserved when μ = ν = c ≠ 0.* By the exponential eigenfunction,
  ∫₀^L p_t(x, y)e^(cy) dy = e^(c²t/2)e^(cx) grows in t, and A has the negative eigenvalue −c².
  With the sign at L reversed (ν = −c), e^(cx) is not in the domain, since
  ce^(cL) ≠ −ce^(cL): this fixes the sign convention at L.
- *Weak form.* For u = e^(cx), integration by parts gives
  ∫₀^L u′w′ = ce^(cL)w(L) − cw(0) − c²∫₀^L uw, so q(u, w) = −c²⟨u, w⟩ exactly when μ = ν = c.
- BCY's boundary parameters u = v = ½ give μ = ν = 0, the Neumann kernel; CS18's A = B = 0 do too.
- *An eigenbasis is not unique.* Replacing φ_n by −φ_n, or reordering the sequence, gives another
  Robin eigenbasis with the same kernel, since each term φ_n(x)φ_n(y) and the absolutely
  convergent sum are unchanged.

### Examples

- The Neumann kernel by cosine series and by images.
- The exponential eigenfunction e^(cx) for μ = ν = c, with eigenvalue −c².

### Dependencies

- Tau Ceti: `TauCeti.W1p`, `TauCeti.W1p.intervalTraceL`, `TauCeti.W1p.intervalRepresentativeL`,
  `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith_of_affineIsometryEquiv`,
  `TauCeti.isLipschitzDomainWith_setOf_fst_mem_Ioo`, `IsCoercive.formOperator`,
  `IsCoercive.exists_hilbertBasis_formOperator`,
  `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty`, `TauCeti.heatKernel`.
- Mathlib: `ProbabilityTheory.gaussianPDFReal`, `jacobiTheta₂_functional_equation`,
  `HilbertBasis`.

## Layer 7: mild solutions of the stochastic heat equation

### 7.1 Itô–Walsh mild solutions

The data are:

- a domain D = ℝ with kernel p^κ_t(x, y) = g_(κt)(x − y), or D = [0, L] with Robin data (μ, ν)
  and kernel p^κ_t = p_(κt) of 6.1;
- a diffusivity κ > 0, a coupling β ∈ ℝ, an initial time t₀ ∈ ℝ and a horizon T > 0;
- a space-time white noise W on ℝ × D relative to a filtration 𝓕 after t₀ (5.1);
- an initial datum Z₀: a random locally finite Borel measure on D with each Z₀(A), A bounded
  Borel, measurable for 𝓕₀. On D = ℝ it has Gaussian growth: ∫ e^(−cy²) Z₀(dy) < ∞ almost
  surely for every c > 0. A nonnegative function f₀ is read as f₀(y) dy.

A mild solution of ∂_t Z = (κ/2)∂²_x Z + βZξ on (t₀, t₀ + T] × D is a random field Z(r, x),
r ∈ (0, T], x ∈ D, at time t₀ + r, measurable for the predictable σ-algebra of 𝓕 times the Borel
σ-algebra of D, such that for every r ∈ (0, T] and x ∈ D

- ∫₀^r ∫_D p^κ_(r−s)(x, y)² Z(s, y)² dy ds < ∞ almost surely, and
- Z(r, x) = ∫_D p^κ_r(x, y) Z₀(dy) + β I(r, x) almost surely, where I(r, x) is a Walsh integral
  (5.2) of (s, y) ↦ 1(s < r) p^κ_(r−s)(x, y) Z(s, y) over (t₀, t₀ + r] × D.

This is BCY Definition 4.1 with (100) on [0, L], CS18 Definition 2.5, ACQ (1.5) and AKQ (14) on
the line, and QRV (18). CS18 ask Z adapted to the σ-algebras generated by Z₀ and the noise; here
the initial datum is measurable at time t₀, hence independent of the later noise, which covers
random data such as the Hariya–Yor law of 8.3. BCY Definition 4.1 asks in addition that Z be
continuous and positive. The definition here fixes each value Z(r, x) only almost surely: if Z is
a positive continuous solution and 𝓕₀ carries a random point U of D with a density, then
Z(r, x)(1 + 1(x = U)) is again a predictable solution with the same second moments, and it is not
continuous. So the existence and uniqueness theorems quoted below identify solutions up to
modification, that is at each (r, x) almost surely, and apply only under their sources'
hypotheses.

**Four-parameter field** (AKQ (14)–(15); QRV Theorem 6). Given a space-time white noise W on
ℝ × D, κ > 0 and β ∈ ℝ, a four-parameter field is a jointly measurable random field Z(x, s; y, t),
s < t, x, y ∈ D, such that for every (x, s) the field (y, t) ↦ Z(x, s; y, t) is, for every horizon,
a mild solution from the initial datum δ_x at time s, relative to the natural filtration of W after
s. A jointly continuous and positive version, and the Chapman–Kolmogorov identity
∫ Z(x, s; z, r)Z(z, r; y, t) dz = Z(x, s; y, t), are AKQ Theorem 3.1 on the line, for the field
whose sections lie in the weighted second-moment class below, and stay outside.

**Second-moment classes.** Existence of mild solutions, and their uniqueness up to modification
for a given noise and datum, stay outside, and the sources prove uniqueness only among solutions
with a second-moment bound. For continuous data on [0, L] the class is sup over r ≤ T and x of
E Z(r, x)² < ∞: CS18 Proposition 2.7 gives existence and uniqueness in it (its class (2.11)) on
[0, 1], for data with sup over x of E Z₀(x)^p < ∞ for every p > 0 and for A, B ≥ 0, that is
μ ≥ 0 ≥ ν; for all real Robin data on [0, L], BCY §4.1 after (101) quotes existence and
uniqueness subject to a finite second-moment condition. From δ_x on the line no solution has
bounded second moments: they would give it the mean g_(κr)(0) at x (the mean bullet below), so
E Z(r, x)² ≥ (2πκr)^(−1), unbounded as r → 0. There the weighted second-moment class consists of
the solutions for which some constant C gives

    E Z(r, y)² ≤ C g_(κr)(y − x)²   for all r ∈ (0, T] and y ∈ ℝ.

This is AKQ (18), written there with κ = T = 1; it implies the heat-kernel-weighted second-moment
condition AKQ (19), within which AKQ quote uniqueness, and the field AKQ construct satisfies it.

*Needs:* 5.1, 5.2, 6.1; Tau Ceti `TauCeti.gaussWeierstrass`.

- Linearity: solutions with data Z₀ and Z₀′ driven by the same noise add to a solution with data
  Z₀ + Z₀′, and cZ solves with cZ₀ for c ≥ 0.
- Time shift: a solution from t₀ driven by W, shifted by c in time, is a solution from t₀ + c
  driven by the shifted noise.
- Mean: if Z₀ is deterministic and E ∫₀^r ∫ p^κ_(r−s)(x, y)² Z(s, y)² dy ds < ∞, then
  E Z(r, x) = ∫ p^κ_r(x, y) Z₀(dy).

**Checks.**

- β = 0, D = ℝ, Z₀ = δ_(x₀): Z(r, x) = (2πκr)^(−1/2) exp(−(x − x₀)²/(2κr)).
- β = 0, D = [0, L], μ = ν = 0, Z₀ = c dy: Z ≡ c, by the mass of the Neumann kernel (6.1).
- β = 0, μ = ν = c, Z₀ = e^(cy) dy: Z(r, x) = e^(c²κr/2) e^(cx).
- D = ℝ, κ = 1, β = 0: Z(r, x) = `TauCeti.gaussWeierstrass Z₀ (r/2) x`, since
  g_r = `TauCeti.heatKernel (r/2)`; the same expression at time r instead of r/2 is the kernel of
  ∂_t = ∂²_x, of variance 2r. Gaussian growth for every c > 0 makes it finite for every r.
- *The weighted class at β = 0.* The solution g_(κr)(y − x) from δ_x has E Z² = g_(κr)(y − x)², so
  C = 1 works, while sup over y of E Z(r, y)² = (2πκr)^(−1) is unbounded as r → 0.

### 7.2 Wick-ordered mild solutions

**Planar equation** (QRV Definition 1 with (2)–(4); (18) for the constants). Let α > 0, β ∈ ℝ,
T > 0, ς a finite Borel measure on ℝ², W a white noise on ℝ² for Lebesgue measure, not depending
on time, with a fixed orthonormal basis of bounded functions as in 5.3, and
q_t(z) = (2πt√α)^(−1) exp(−z₁²/(2αt) − z₂²/(2t)), the kernel of ∂_t = ½(α∂²₁ + ∂²₂). A
σ(W)-measurable u ∈ L¹(ℝ² × (0, T] × Ω) is a solution of the planar Wick-ordered heat equation
∂_t u = ½(α∂²₁ + ∂²₂)u + βuξ with initial measure ς if, for almost every (x, t) ∈ ℝ² × (0, T],
the random function K_(x,t)u(y) = ∫₀^t q_(t−s)(x − y) u(y, s) ds is Skorokhod integrable (5.3) and
u(x, t) = ∫ q_t(x − y) dς(y) + β S(x, t) almost surely, S(x, t) being its integral. QRV's
Definition 1 is the case α = β = 1.

**One-dimensional space-time equation** (QRV Definition 34). The same with W a space-time white
noise on ℝ × ℝ (5.1 with D = ℝ; no filtration is involved, and only its values on functions
vanishing outside (0, T] × ℝ enter), a finite Borel measure ς on ℝ, the kernel g_(t−s)(x − y), and
K_(x,t)u(y, s) = 1(s < t) g_(t−s)(x − y) u(y, s), a random function of (y, s). For ς = δ₀ and
β = 1, that the Itô–Walsh solution of 7.1 with κ = 1, t₀ = 0 and Z₀ = δ₀ is a version of its
solution is QRV Theorem 4 and stays outside; the agreement with the Walsh integral in 5.3 is its
one-step case.

**Versions.** A solution is an element of L¹, and the equation, the mean and the β = 0 Checks
below hold for almost every (x, t). A solution does not fix u at a given point: changing a planar
solution on the null set {x₁ = 0} gives the same solution and changes every value u((0, a), t).
A statement at fixed points, such as the evaluation at ((0, N^(3/2)t), Nt) in QRV (16), is about a
specified version: for ς = δ₀, QRV Theorem 2 gives one at each (x, t), as an almost sure limit.

*Needs:* 5.1, 5.3, 6.1.

- Solutions are linear in ς for a fixed noise and basis (QRV, after Definition 1).
- A solution has mean E u(x, t) = ∫ q_t(x − y) dς(y), by the mean-zero Check of 5.3.

**Checks.**

- β = 0: u(x, t) = ∫ q_t(x − y) dς(y), the heat flow of ς.
- α = 1, ς = δ₀, β = 0: u(x, t) = (2πt)^(−1) exp(−|x|²/(2t)), QRV (2).
- *First order in β.* With u⁽⁰⁾(x, t) = ∫ q_t(x − y) dς(y), the order-β term of a solution is the
  integral of the deterministic function k = K_(x,t)u⁽⁰⁾, which is W(k) by the deterministic Check
  of 5.3 when k ∈ L¹ ∩ L² (for instance ς = δ₀): centred Gaussian of variance ‖k‖². At order β²
  the integrand is random, and its integral is centred by the mean-zero Check of 5.3 (testing
  against F ≡ 1), which is why E u(x, t) stays the heat flow of ς. Unlike the Wick square of 5.3,
  it is not a pathwise product minus a finite mean. For α = 1, ς = δ₀, x = 0 and t = 1 the
  integrand is y ↦ W(H(y, ·)) with H(y, z) = ∫_(0<r<s<1) q_(1−s)(y) q_(s−r)(y − z) q_r(z) dr ds,
  and its diagonal contraction, with v = s − r, is
  ∫ H(y, y) dy = ∫₀¹ (1 − v) q_v(0) q_(1−v)(0) dv = (4π²)^(−1) ∫₀¹ dv/v, which diverges. QRV
  Proposition 12(2) obtains Skorokhod integrals instead, under its absolute continuity
  hypotheses, as L¹ limits of the finite sums (27), Σ_(j ≤ n) (G_j ξ_j − ∂_(ξ_j) G_j), each
  centred by Gaussian integration by parts.

### Examples

- The deterministic heat flows at β = 0, on the line, on [0, L] and in the plane.
- The exponential solution e^(c²κr/2)e^(cx) of the Robin problem with μ = ν = c.

### Dependencies

- Layers 5 and 6.
- Tau Ceti: `TauCeti.gaussWeierstrass`, `TauCeti.heatKernel`.

## Layer 8: the KPZ equation

### 8.1 Hopf–Cole solutions

Let κ > 0, λ ≠ 0 and σ ∈ ℝ, and let D, t₀, T, W and Z₀ be as in 7.1. A random field h on
(t₀, t₀ + T] × D is a Hopf–Cole solution of the KPZ equation
∂_t h = (κ/2)h_xx + (λ/2)(h_x)² + σξ with initial datum Z₀ if Z = exp(λh/κ) is a mild solution
(7.1) with diffusivity κ, coupling β = λσ/κ and initial datum Z₀ (BCY §1.4 and Definition 4.1;
ACQ (1.1)–(1.6); CS18 (2.5)–(2.6); QRV (12)–(13)). Positivity of Z is built in, since h is
real-valued; that a positive solution exists is a theorem (from δ data on the line, Mueller's
positivity as AKQ Theorem 3.1(iv) records it; on [0, 1], CS18 Proposition 2.7; for all real Robin
data, BCY §4.1 after (101)) and stays outside.

- *Initial data.* An initial profile h₀, a continuous random function measurable at time t₀,
  gives Z₀ = exp(λh₀/κ) dy; on D = ℝ the profile must give Z₀ the Gaussian growth of 7.1, which
  h₀(y) = y² with λ = κ = 1 fails at c = 1. The narrow wedge at x₀ is Z₀ = δ_(x₀); then h is
  defined only after t₀.
- *Open KPZ equation.* On [0, L] with boundary parameters u, v ∈ ℝ (formally ∂_x h(t, 0) = u and
  ∂_x h(t, L) = −v), with the canonical constants κ = λ = σ = 1 and Robin data μ = u − ½ and
  ν = ½ − v (BCY Definition 4.1). CS18 Remark 2.6 identifies the Robin parameters with the slopes
  without the half shift at a formal level; BCY's shift is the one used here.
- *Stationarity.* Let ρ be a law of continuous functions h₀ on [0, L] with h₀(0) = 0 and
  sup over x of E e^(p h₀(x)) < ∞ for every p > 0, the data condition of CS18 Proposition 2.7.
  It is stationary for the open KPZ equation with parameters u, v if, for every horizon T and every
  Hopf–Cole solution h of it on (t₀, t₀ + T] with initial profile h₀ of law ρ measurable at time
  t₀ and with Z = e^h in the second-moment class of 7.1, sup over t₀ < t ≤ t₀ + T and x of
  E e^(2h(t, x)) < ∞, the finite-dimensional laws of x ↦ h(t, x) − h(t, 0) are those of ρ for
  every t (BCY §1.4). In that class a solution exists and is unique up to modification for a
  given noise and datum
  (on [0, 1] for u, v ≥ ½, that is A, B ≥ 0, by CS18 Proposition 2.7 with its class (2.11); for all
  real u, v as quoted in BCY §4.1 after (101)), so "for every" is BCY's "the solution"; these
  theorems stay outside.

*Needs:* 7.1; 5.2 (linearity of the Walsh integral, for the bullet on h + (κ/λ) log c); 6.1
(small times, for a Check); Mathlib
`Real.log` and derivatives.

- h ↦ exp(λh/κ) is a bijection from Hopf–Cole solutions with constants (κ, λ, σ) to positive
  mild solutions with β = λσ/κ.
- h is a Hopf–Cole solution with constants (κ, λ, σ) if and only if −h is one with (κ, −λ, −σ),
  and if and only if h is one with (κ, λ, −σ) for the noise −W.
- h + (κ/λ) log c is a Hopf–Cole solution with datum cZ₀, for a constant c > 0 and, more
  generally, for a positive random variable c measurable at time t₀: cZ is predictable, and c times
  the Walsh integral is the Walsh integral of c times the integrand (5.2, on the events {c ≤ n}).
- *Recentring.* Let h₀ be a profile on [0, L] measurable at time t₀ whose recentred profile
  h₀ − h₀(0) has a stationary law ρ, and h a Hopf–Cole solution of the open KPZ equation from h₀
  with e^(h − h₀(0)) in the second-moment class of 7.1. Then x ↦ h(t, x) − h(t, 0) has the
  finite-dimensional laws of ρ for every t: by the previous bullet with c = e^(−h₀(0)), h − h₀(0)
  is a solution from h₀ − h₀(0), and recentring removes the constant.

**Checks.**

- *Deterministic.* For σ = 0 and a positive classical solution of ∂_t Z = (κ/2)Z_xx,
  h = (κ/λ) log Z satisfies ∂_t h = (κ/2)h_xx + (λ/2)(h_x)²: with h_x = (κ/λ)Z_x/Z the
  terms ∓(κ²/(2λ))(Z_x/Z)² cancel. A smooth deterministic forcing ζ in place of ξ adds σζ, with no
  Itô correction.
- Zero noise on ℝ, narrow wedge at 0 from t₀ = 0: h(t, x) = (κ/λ)[−½ log(2πκt) − x²/(2κt)].
- *ACQ convention.* κ = 1, λ = −1, σ = 1 gives h = −log Z and β = −1, so ∂_t Z = ½Z_xx − Zξ; with
  the noise −W this is the canonical equation, so the laws agree.
- *The half shift is a noise effect.* With κ = λ = 1, σ = 0, t₀ = 0, μ = ν = c and h₀(x) = cx on
  [0, L], the solution is h(t, x) = cx + c²t/2 (7.1), whose slope at 0 is c = u − ½, not the
  formal u: the
  Robin data of BCY match the formal slopes only after the renormalisation the noise brings.
- *The data condition is needed.* Take L > ¼ and h₀(x) = xN² with N standard normal and
  measurable at time t₀, so that E e^(2h₀(x)) = E e^(2xN²) = ∞ for x ≥ ¼. For a solution in the
  class, with E Z(s, y)² ≤ M, the expected Walsh energy at (r, x) is at most M times the
  small-time bound of 6.1, so the Walsh integral is square integrable and centred given time t₀
  (5.2: its product with a bounded datum measurable at time t₀ is again a Walsh integral, of mean
  0), and E Z(r, x)² ≥ E(∫ p_r(x, y) e^(h₀(y)) dy)². Pathwise e^(h₀) = e^(N²·) lies in H¹(0, L),
  so ∫ p_r(x, y) e^(h₀(y)) dy → e^(h₀(x)) as r → 0 (6.1, small times), and Fatou's lemma bounds
  the liminf of the right side below by E e^(2h₀(x)) = ∞ at every interior x ≥ ¼. So no solution
  lies in the class, and without the data condition this law would be stationary by default.

### 8.2 KPZ one-point laws

Let z be a positive mild solution on ℝ with κ = 1, β = 1, t₀ = 0 and Z₀ = δ₀, so that log z is a
Hopf–Cole solution with the canonical constants and narrow-wedge datum. Then:

- F_KPZ(t, a) = P(z(t, 0) ≤ a) for t > 0 and a ∈ ℝ (QRV Theorem 5);
- the crossover distribution is F_T(s) = P(log(z(T, 0)/p(T, 0)) + T/24 ≤ s), with
  p(T, X) = g_T(X) (ACQ (1.9)–(1.13)), and its scaled form is s ↦ F_T(T^(1/3)s) (ACQ
  Corollary 1.3).

ACQ write F_T at a general position X; that it does not depend on X is a theorem (ACQ
Proposition 1.4), so it is defined here at X = 0. Both laws are defined as functions of a given
solution z; that all narrow-wedge solutions in the weighted second-moment class of 7.1 have the
same law rests on their uniqueness in that class and stays outside.

*Needs:* 7.1, 8.1.

- F_KPZ(t, ·) and F_T are distribution functions.
- F_T(s) = F_KPZ(T, p(T, 0) e^(s − T/24)) for all s: the two forms are monotone
  reparametrisations of each other, given z > 0.
- The laws are the same for ACQ's sign convention, since −W is a white noise.

**Checks.**

- T = 1: p(1, 0) = (2π)^(−1/2) ≈ 0.399, and F₁(s) = F_KPZ(1, (2π)^(−1/2) e^(s − 1/24)); the
  identity is exact with the constant (2π)^(−1/2), not with its rounding 0.399.
- If E ∫∫ g_(T−s)(y)² z(s, y)² dy ds < ∞, then E z(T, 0) = p(T, 0) (7.1), so by Jensen's inequality
  E[log(z(T, 0)/p(T, 0))] ≤ 0, and the crossover law has mean at most T/24 whenever it is
  integrable.

### 8.3 The Hariya–Yor law

Let L > 0 and u, v ∈ ℝ, and let (B₁, B₂) be two independent standard Brownian motions on [0, L],
with law the product of two copies of `TauCeti.wienerMeasure` restricted to [0, L]. Set

    𝒲(B₁, B₂) = (∫₀^L e^(−(B₁(s) − B₂(s))) ds)^(−(u+v)) e^(−v(B₁(L) − B₂(L))),

the weight `hariyaYorWeight`, read on pairs of paths in C(ℝ≥0, ℝ) through their values on [0, L].
P^(u,v)_KPZ is the probability measure with density 𝒲/E[𝒲] with respect to that product law, and
the Hariya–Yor law with parameters (u, v) on [0, L] is the law of B₁ under P^(u,v)_KPZ (BCY
Definition 1.7, (8)–(10)). That it is stationary for the open KPZ equation with parameters u, v
(8.1) is BCY Theorem 1.8, proved there for all real u, v modulo their Conjecture 4.2, and
unconditional for u + v ≥ 0 and L = 1 by the earlier work BCY cite; it stays outside.

*Needs:* 8.1 (the stationarity notion it serves); StochasticCalculus §1.2 and Layer 8; Tau Ceti
`TauCeti.wienerMeasure`, `TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_sub_mul_min_tilted_mul_eval`;
Mathlib `MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.tilted`.

- **Integrability** (`integrable_hariyaYorWeight`). 0 < E[𝒲] < ∞ for every L > 0 and all real
  u, v. With A = ∫₀^L e^(−(B₁ − B₂)) and m = −(u + v), Cauchy–Schwarz gives
  E𝒲 ≤ (E A^(2m))^(1/2)(E e^(−2v(B₁(L) − B₂(L))))^(1/2), and the second factor is e^(2v²L). For
  2m ≥ 1 or 2m ≤ 0, Jensen's inequality for the convex x ↦ x^(2m) on (0, ∞) gives
  E A^(2m) ≤ L^(2m−1) ∫₀^L e^(4m²s) ds < ∞, since B₁(s) − B₂(s) has variance 2s; for 0 < 2m < 1,
  A^(2m) ≤ 1 + A. Positivity holds because 𝒲 > 0 everywhere.
- P^(u,v)_KPZ is a probability measure on pairs of continuous paths from 0, and the Hariya–Yor law
  a probability measure on continuous paths on [0, L] from 0.
- **Drift form** (BCY (9)). P^(u,v)_KPZ has density proportional to
  (∫₀^L e^(−(B₁ − B₂)))^(−(u+v)) with respect to the law of independent Brownian motions with drifts
  −v and v. The Cameron–Martin densities of the drifts are e^(−vB₁(L) − v²L/2) and
  e^(vB₂(L) − v²L/2), so the two normalising constants differ by the factor e^(v²L).
- **Moments.** The Hariya–Yor law meets the data condition of the stationarity notion of 8.1: for
  p > 0 and x ∈ [0, L], Cauchy–Schwarz gives E[e^(pB₁(x)) 𝒲] ≤ e^(p²x)(E[𝒲²])^(1/2), and 𝒲² is the
  weight of the parameters (2u, 2v), of finite mean by the integrability bullet; so the exponential
  moments of B₁(x) under P^(u,v)_KPZ are at most e^(p²L)(E[𝒲²])^(1/2)/E[𝒲].

**Checks.**

- u = v = 0: 𝒲 ≡ 1, and the Hariya–Yor law is Brownian motion on [0, L].
- u + v = 0: 𝒲 = e^(uB₁(L)) e^(−uB₂(L)) with E𝒲 = e^(u²L). The tilt factorises, and by
  `TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_sub_mul_min_tilted_mul_eval`
  (W_t − θ min(t, T) is Brownian under the tilt by e^(θW_T)), B₁ is Brownian motion with drift u
  and B₂ Brownian motion with drift −u, independent.
- E[A] = ∫₀^L E e^(−(B₁ − B₂)(s)) ds = ∫₀^L e^s ds = e^L − 1; so at u = 1, v = 0 Jensen's
  inequality gives E𝒲 = E[1/A] ≥ 1/(e^L − 1).

### Examples

- The zero-noise narrow-wedge profile and the ACQ sign convention.
- The relation F_T(s) = F_KPZ(T, p(T, 0)e^(s − T/24)) at T = 1.
- The Hariya–Yor law at u + v = 0, a Brownian motion with drift.

### Dependencies

- Layer 7; 5.2 (for 8.1); 6.1 (small times, for a Check of 8.1).
- StochasticCalculus §1.2 and Layer 8.
- Tau Ceti: `TauCeti.wienerMeasure`,
  `TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_sub_mul_min_tilted_mul_eval`.
- Mathlib: `MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.tilted`, `Real.log`.

## Layer 9: the continuum directed random polymer

### 9.1 The continuum directed random polymer

Let β ∈ ℝ and let Z be a four-parameter field (7.1) on D = ℝ with κ = 1 and coupling β, driven by
a space-time white noise W, almost surely continuous on {(x, s; y, t) : s < t} and positive. For
(x, s) and (y, t) with s < t, the point-to-point continuum directed random polymer from (x, s) to
(y, t) is a random probability measure P_W on C([s, t], ℝ), a measurable kernel from the noise,
such that, almost surely, P_W-almost every path π has π(s) = x and π(t) = y, and for all
s < s₁ < ⋯ < s_k < t the law of (π(s₁), …, π(s_k)) under P_W has density

    ∏_(i=1)^(k+1) Z(x_(i−1), s_(i−1); x_i, s_i) / Z(x, s; y, t),

with (x₀, s₀) = (x, s) and (x_(k+1), s_(k+1)) = (y, t) (AKQ §5.1, stated there from the origin
to (x, 1)). The point-to-line polymer on [0, 1] from (x, 0) (AKQ Definition 4.1, stated there from
the origin; §5.2 for general length) is defined when the normaliser Z(x, 0; 1, ∗) is almost
surely finite, where Z(x, s; t, ∗) = ∫ Z(x, s; y, t) dy; it is positive because Z is. It has,
almost surely, at all times 0 < s₁ < ⋯ < s_k < 1 and with (x₀, s₀) = (x, 0), the densities
∏_(i=1)^k Z(x_(i−1), s_(i−1); x_i, s_i) · Z(x_k, s_k; 1, ∗)/Z(x, 0; 1, ∗).

The consistency of these densities rests on positivity and the Chapman–Kolmogorov identity of Z
(AKQ Theorem 3.1, for the field whose sections lie in the weighted second-moment class of 7.1), so
the polymer is a predicate on a random measure and its existence stays outside, as does its
description as a Gaussian multiplicative chaos over Brownian bridges (QRV Theorem 4 and (15)).

*Needs:* 7.1, and 2.1 and 5.1 for the Checks; StochasticCalculus §1.4; Tau Ceti
`TauCeti.standardBrownianBridgeMeasure`; Mathlib `ContinuousMap.borel_eq_iSup_comap_eval`.

- **Consistency.** If almost surely Z satisfies the Chapman–Kolmogorov identity
  ∫ Z(x, s; z, r)Z(z, r; y, t) dz = Z(x, s; y, t) for all s < r < t and all x, y, then almost
  surely the point-to-point densities at every finite set of times are probability densities and
  form a consistent family: integrating out x_j gives the density at the other times. The same
  holds for the point-to-line densities when Z(x, 0; 1, ∗) is finite, since Tonelli's theorem and
  Chapman–Kolmogorov give ∫ Z(x′, r; z, s′)Z(z, s′; 1, ∗) dz = Z(x′, r; 1, ∗) for r < s′ < 1.
- Two random measures with these finite-dimensional densities agree almost surely: off the union
  of their two null events they have the same finite-dimensional laws, and the Borel σ-algebra of
  C([s, t], ℝ) is generated by evaluations.
- Time shifts and spatial translations of the noise act on the polymer by the corresponding shifts
  of paths.

**Checks.**

- β = 0: almost surely Z(x, s; y, t) = g_(t−s)(y − x) for all arguments, by continuity, and the
  densities are those of the Brownian bridge from (x, s) to (y, t). The constant kernel, equal for
  every noise to the image of `TauCeti.standardBrownianBridgeMeasure` under the map of 2.1 with
  θ = 1, is a polymer, and every polymer agrees with it almost surely, not for every noise: the
  kernel changed to the unit mass on the straight path on a null event of the noise, such as
  {W(k) = 0} for a unit vector k, is a polymer too.
- Point-to-line at β = 0: almost surely Z(x, 0; 1, ∗) = 1, and almost surely the polymer is
  Brownian motion from x on [0, 1].
- *Mean* (the point-to-point analogue of AKQ Lemma 4.2). If E Z(x, s; y, t) = g_(t−s)(y − x)
  for all arguments (the mean of 7.1), then E[Z(x, s; y, t) P_W] is g_(t−s)(y − x) times the
  Brownian bridge law: the factors over disjoint time intervals are measurable for the noise on
  disjoint slabs, hence independent (5.1), and each has the heat-kernel mean.

### Examples

- The Brownian bridge and Brownian motion as the polymers of the zero environment.

### Dependencies

- Layer 7; 2.1 and 5.1 for the Checks.
- StochasticCalculus §1.4; Tau Ceti `TauCeti.standardBrownianBridgeMeasure`.
- Mathlib: `ContinuousMap.borel_eq_iSup_comap_eval`.

## Downstream consumers

No roadmap on main consumes these definitions. DysonBrownianMotion names the Airy line ensembles
as outside its scope, and RandomMatrices stops at the joint count laws of the Airy kernel at one
time. Roadmaps on the following results would state their theorems in this vocabulary:

- geodesic networks of the directed landscape use 3.1, 4.2 and 4.3 (Dau23);
- upper-tail large deviations of the directed landscape use 3.1 and 4.2 with the space E (DDV);
- characterisations and edge limits of the Airy line ensemble by the Brownian Gibbs property use
  Layers 1–2 (AH21, AH23);
- KPZ fluctuations of the planar stochastic heat equation use 5.3, 7.2 and 8.2 (QRV);
- stationary measures of the open KPZ equation use 6.1, 7.1, 8.1 and 8.3 (BCY);
- the continuum directed random polymer and its crossover laws use 7.1, 8.2 and 9.1 (AKQ, ACQ).

## Scope and ownership

**Owned here.** The nineteen sections above: line ensembles and the Airy line ensemble with its
normalisations (Layer 1); avoiding Brownian bridge ensembles and the Brownian Gibbs property
(Layer 2); directed metrics, the space E and last passage values (Layer 3); the Airy sheet, the
directed landscape and its rescalings, path length, geodesics and geodesic networks (Layer 4);
space-time white noise with its filtration, martingale measure and cylindrical Wiener process, the
Walsh integral and the L¹ Skorokhod integral (Layer 5); Robin eigenbases and the Robin heat kernel
(Layer 6); Itô–Walsh and Wick-ordered mild solutions of the multiplicative stochastic heat
equation, their second-moment classes and the four-parameter field (Layer 7); Hopf–Cole solutions,
the open KPZ equation and its stationarity notion, the KPZ one-point laws and the Hariya–Yor law
(Layer 8); the continuum directed random polymer (Layer 9). No other roadmap defines any of these.

**Cited, not redefined.**

- The Airy function and the Airy kernel: SpecialFunctionsAiry and Tau Ceti `Real.airyAi`; F₂ and
  the joint count laws of the Airy kernel at one time: RandomMatrices §§8.3–8.4. `Suggested.lean`
  writes F₂ as its Fredholm series only to state the one-point law against the pinned libraries.
- Determinantal point processes in count form and point measures: DeterminantalPointProcesses §2.1,
  SpatialPointProcessFoundations §1.1, Tau Ceti.
- Wiener measure, Brownian bridges, filtered Brownian motion, the Itô integral, reflection,
  Cameron–Martin theory and the full support of Wiener measure: StochasticCalculus (§8.4 for the
  support) and Tau Ceti.
- Isonormal processes, cylinder functionals, the Malliavin derivative and the divergence on its L²
  domain: WienerChaosAndMalliavinCalculus and Tau Ceti.
- Sobolev spaces on intervals, the operators of coercive forms and the Neumann eigenvalues of an
  interval: Tau Ceti.
- The heat kernel for ∂_t = Δ and Gauss–Weierstrass integrals of measures: Tau Ceti; on the line
  HeatEquationOnTheLineAndWidder owns Widder's theory and is a comparison only.

**Comparison only.** GeneralEllipticBoundaryProblems §5.2 (the Robin problem, as an index example);
HamiltonJacobiAndConservationLaws §6.3 (the deterministic Hopf–Cole transform for Burgers'
equation); LorentzianGeometry §6.1 (the time separation, another reverse triangle inequality);
GaussianMarkovRandomFieldsAndTheSPDELink (white noise as an isonormal process, without a
space-time integral).

**Outside this roadmap.** The theorems of the field: existence and uniqueness of the Airy line
ensemble, the Airy sheet, the directed landscape, mild solutions of the stochastic heat equation
(uniqueness up to modification in the second-moment classes of 7.1), the four-parameter field and
the polymer; positivity, continuity and the Chapman–Kolmogorov identity of the four-parameter
field; the Brownian Gibbs property of the Airy line ensemble; the existence of weakly ordered
avoiding laws (AH23 Lemma 21.1, for barriers that are real-valued or constant ±∞); the symmetries
of the directed landscape and the limit L_ε → d; finiteness of geodesic networks; uniqueness of
the Robin kernel as the solution of its boundary value problem and its positivity; agreement of
Wick-ordered and Itô solutions (QRV Theorem 4); basis independence of Wick-ordered solutions (QRV
Theorem 2); the randomized-shift description of the polymer (QRV Theorem 4 and (15));
independence of the crossover law from the position; stationarity of the Hariya–Yor law (BCY
Theorem 1.8); and all fluctuation, scaling-limit and large-deviation results.
Also outside: the half-line open KPZ equation, whose Robin heat kernel on [0, ∞) needs its own
construction, and Gaussian multiplicative chaos over path measures.

## Exact supplier contracts

### From Mathlib

- `ContinuousMap.measurableSpace`, `ContinuousMap.borel_eq_iSup_comap_eval`: Borel σ-algebras of
  configuration spaces and their generation by evaluations (1.1, 4.1, 4.2, 9.1).
- `ProbabilityTheory.cond`: the avoiding law (2.1).
- `MeasureTheory.Measure.pi`: the law of k independent bridges (2.1).
- `MeasureTheory.condExp`: the Brownian Gibbs property (2.2) and uniqueness of the Skorokhod
  integral (5.3).
- `EReal`, `UniformOnFun`: directed metrics and the topology of E (3.1).
- `ProbabilityTheory.IsBrownianReal`, `ProbabilityTheory.IsPreBrownianReal`: Brownian last passage
  (3.2) and the cylindrical Wiener process (5.1).
- `MeasureTheory.Lp`, `MeasureTheory.Filtration.predictable`, `HilbertBasis`: white noise, the
  Walsh integral and the bases of the Skorokhod integral (5.1, 5.2, 5.3).
- `ProbabilityTheory.gaussianPDFReal`, `jacobiTheta₂_functional_equation`, `iteratedDeriv`: the
  heat kernel on the line, the method of images and Robin eigenbases (6.1).
- `MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.tilted`, `Real.log`: the Hariya–Yor
  law and Hopf–Cole solutions (8.1, 8.3).

### From Tau Ceti

- `Real.airyAi`: the extended Airy kernel (1.2).
- `TauCeti.IsDeterminantal`, `TauCeti.PointMeasure`: the Airy line ensemble (1.2); the kernel may
  be non-Hermitian, and the `TauCeti.IsDeterminantal.ae_det_nonneg` field is part of the
  definition.
- `TauCeti.standardBrownianBridgeMeasure`, `TauCeti.wienerMeasure`: bridges (2.1, 9.1), Brownian
  motions (8.3).
- `TauCeti.IsIsonormal`, `TauCeti.exists_isIsonormal`, `TauCeti.isonormalSigma`,
  `TauCeti.gaussianL2`, `TauCeti.cylinderGrad`: white noise and the Skorokhod integral (5.1, 5.3).
- `TauCeti.Probability.IsFilteredPreBrownianReal`, `TauCeti.Probability.IsItoIntegral`,
  `TauCeti.BrownianIntegrable.exists_isItoIntegral`, `TauCeti.Probability.isItoIntegral_unique`:
  the Walsh integral (5.2).
- `TauCeti.W1p`, `TauCeti.W1p.intervalTraceL`, `TauCeti.W1p.intervalRepresentativeL`,
  `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith_of_affineIsometryEquiv`,
  `TauCeti.isLipschitzDomainWith_setOf_fst_mem_Ioo`, `IsCoercive.formOperator`,
  `IsCoercive.exists_hilbertBasis_formOperator`,
  `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty`: the Robin heat kernel (6.1).
- `TauCeti.heatKernel`, `TauCeti.gaussWeierstrass`: convention Checks of 6.1 and 7.1.
- `TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_sub_mul_min_tilted_mul_eval`: the
  drift of the Hariya–Yor law at u + v = 0 (8.3).

### From TauCetiRoadmap.StochasticCalculus

- §1.1 (continuous modifications): the cylindrical Wiener process (5.1).
- §1.2 (Wiener space) and §1.3 (filtered Brownian motion): the noise filtration and the
  Hariya–Yor law (5.1, 8.3).
- §1.4 (bridge law, covariance and endpoint kernel): avoiding bridges and the polymer at β = 0
  (2.1, 9.1).
- §§3.1–3.2 (predictable measure and Brownian integral): the series form of the Walsh integral
  (5.2).
- §6.2 (reflection): the acceptance probability in a Check of 2.1.
- Layer 8 (Cameron–Martin and Wiener translations): the drift form of the Hariya–Yor law (8.3).
- §8.4 (full support of Wiener measure): every open set of paths in C(ℝ≥0, ℝ), for the
  compact-open topology, that contains a path starting at 0 has positive Wiener measure, and so
  the standard Brownian bridge law has full support among the paths vanishing at both ends. Used
  by 2.1, and through 2.1 by 2.2.

### From TauCetiRoadmap.WienerChaosAndMalliavinCalculus

- §1.1 (isonormal processes, existence and laws): white noise (5.1).
- §§4.1–4.3 (smooth cylinder functionals and Gaussian integration by parts, its extension to 𝔻¹,²
  with the Malliavin derivative, and the chain rule) and §5.1
  (the divergence on its domain): the L¹ Skorokhod integral, its value on a past functional times
  a future integrand, and its agreement with δ (5.3).

### From TauCetiRoadmap.DeterminantalPointProcesses

- §1.1 (Hadamard's inequality) and §2.1 (the count form of the definition; that roadmap's scope
  section excludes the theory of non-Hermitian kernels, none of which is used here): the Airy line
  ensemble and its one-point law (1.2).
- §2.4 (the void probability series on a bounded window, for a positive semidefinite kernel with
  locally integrable diagonal), applied at one time, where the kernel is K_Ai: the one-point law
  (1.2).

### From TauCetiRoadmap.SpatialPointProcessFoundations

- §1.1 (locally finite measures, point measures and counts): the counting processes of the Airy
  line ensemble (1.2).

### From TauCetiRoadmap.SpecialFunctionsAiry

- §1.1 (definitions), §3.4 (oscillatory expansions, for boundedness on (−∞, 0]), §3.6 (decay on
  the real line) and §8.5 (the Airy kernel and its bounds): the extended Airy kernel (1.2).

### From TauCetiRoadmap.RandomMatrices

- §8.4 (F₂ = det(I − K_Ai) on L²(s, ∞) and the trace bound ∫_s^∞ K_Ai(x, x) dx < ∞): the
  one-point law of the Airy line ensemble (1.2).
- §8.3 (joint count laws of continuous kernels) with the Airy kernel limits of §8.4: a Check of
  1.2.

## References

- I. Corwin, A. Hammond, *Brownian Gibbs property for Airy line ensembles*, Invent. Math. 195
  (2014); arXiv:1108.2291v2 (CH14).
- A. Aggarwal, J. Huang, *Edge statistics for lozenge tilings of polygons, II: Airy line
  ensemble*, Forum Math. Pi 13 (2025); arXiv:2108.12874v3 (AH21).
- A. Aggarwal, J. Huang, *Strong characterization for the Airy line ensemble*, Invent. Math. 243
  (2026); arXiv:2308.11908v2 (AH23).
- M. Prähofer, H. Spohn, *Scale invariance of the PNG droplet and the Airy process*, J. Stat. Phys.
  108 (2002); arXiv:math/0105240v3 (PS02).
- D. Dauvergne, J. Ortmann, B. Virág, *The directed landscape*, Acta Math. 229 (2022);
  arXiv:1812.00309v7 (DOV).
- D. Dauvergne, B. Virág, *The scaling limit of the longest increasing subsequence*,
  arXiv:2104.08210v4 (DV21).
- D. Dauvergne, *The 27 geodesic networks in the directed landscape*, Invent. Math. 242 (2025);
  arXiv:2302.07802v2 (Dau23).
- S. Das, D. Dauvergne, B. Virág, *Upper tail large deviations of the directed landscape*, Duke
  Math. J. 175 (2026); arXiv:2405.14924v1 (DDV).
- J. Quastel, A. Ramírez, B. Virág, *KPZ fluctuations in the planar stochastic heat equation*,
  Duke Math. J. 174 (2025); arXiv:2210.13607v3 (QRV).
- R. C. Dalang, L. Quer-Sardanyons, *Stochastic integrals for spde's: a comparison*, Expo. Math.
  29 (2011); arXiv:1001.0856v1 (DQS).
- T. Alberts, K. Khanin, J. Quastel, *The continuum directed random polymer*, J. Stat. Phys. 154
  (2014); arXiv:1202.4403v1 (AKQ).
- G. Amir, I. Corwin, J. Quastel, *Probability distribution of the free energy of the continuum
  directed random polymer in 1 + 1 dimensions*, Comm. Pure Appl. Math. 64 (2011);
  arXiv:1003.0443v4 (ACQ).
- G. Barraquand, I. Corwin, Z. Yang, *Stationary measures for integrable polymers on a strip*,
  Invent. Math. 237 (2024); arXiv:2306.05983v2 (BCY).
- I. Corwin, H. Shen, *Open ASEP in the weakly asymmetric regime*, Comm. Pure Appl. Math. 71
  (2018); arXiv:1610.04931v2 (CS18).
