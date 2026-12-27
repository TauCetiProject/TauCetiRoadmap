# Roadmap: regularized optimal transport

**Summary.** Regularized optimal transport replaces the Kantorovich problem by
`inf_π ∫ c dπ + ε ∫ h(dπ/dP) dP` over couplings `π` of two probability measures `μ` and `ν` that are
absolutely continuous with respect to a reference probability measure `P` on `X × Y` (usually
`μ ⊗ ν`), where `ε > 0` and `h : [0, ∞) → ℝ` is convex, continuous and superlinear
(`h(t)/t → ∞`) with `h(1) = 0`. No sign condition is imposed on `h`: the penalty
`∫ h(dπ/dP) dP` is nonnegative by Jensen's inequality, because `π` and `P` are probability
measures. The cost `c` may change sign and may take the value `+∞`: it is required only to be
bounded below by `a(x) + b(y)` with `a ∈ L¹(μ)` and `b ∈ L¹(ν)`, which covers `c(x, y) = −x · y`
for marginals of finite second moment.
Relative entropy, `h(t) = t log t − t + 1` or equally `h(t) = t log t`, gives entropic transport;
the quadratic function `h(t) = (t − 1)²/2` gives quadratically regularized transport, whose
optimal couplings are sparse;
the power functions `h(t) = (t^p − 1 − p(t − 1))/(p(p − 1))`, `p > 1`, give `L^p` (Tsallis)
regularization. This roadmap develops the theory that holds for every such `h`, with the
hypotheses on `h` that each theorem actually uses.

The headline theorems are these.

- *Existence and uniqueness.* On Polish spaces, for a lower semicontinuous cost bounded below by
  integrable split terms and any Borel probability reference `P`, an optimal coupling exists. If `h` is
  strictly convex and the value is finite, it is unique.
- *Duality.* On measurable spaces, with `P = μ ⊗ ν`, a bounded measurable cost, `ε > 0` and `h`
  strictly convex and differentiable on `(0, ∞)`, the regularized cost equals
  `sup_{f, g} ∫ f dμ + ∫ g dν − ε ∫ h*((f ⊕ g − c)/ε) d(μ ⊗ ν)`, with `h*` the convex conjugate of
  `h`. The supremum is attained by bounded potentials, and the optimal coupling has density
  `(h*)'((f ⊕ g − c)/ε)` with respect to `μ ⊗ ν`. The potentials are unique up to one additive
  constant when `ε (h'(1) − h'(0))` exceeds twice the oscillation of the cost in one variable, in
  particular when `h'(0) = −∞`, and when the cost is continuous and one marginal has connected
  support; but not in general: for quadratic regularization of a two-point problem they form a
  nondegenerate interval.
- *Generalized Sinkhorn.* Alternating the `(c, ε, h)`-transforms, the analogue of the `c`-transform,
  produces measures of the form `(h*)'((φ ⊕ ψ − c)/ε) · (μ ⊗ ν)`, each with one marginal exact, that
  converge to the optimal coupling, under the same hypotheses.
- *Small regularization.* As `ε ↓ 0` the regularized cost decreases to the transport cost for
  continuous costs dominated by integrable split terms (costs of polynomial growth with marginals
  of the matching moment, and `−x · y` with finite second moments), and for costs that are
  uniformly close to constants on the cells of finite partitions. In both cases every coupling is a
  weak limit of couplings of finite penalty with converging costs, so every limit of optimal
  couplings is an optimal transport plan. When some optimal plan has finite penalty, the optimal
  couplings converge in total variation to the unique optimal plan of least penalty and the cost
  converges at rate `O(ε)`; the rate `O(ε)` holds exactly when such a plan exists. For quadratic
  regularization the regularized cost exceeds the transport cost by at most a multiple of
  `ε^{1/(d+1)}`, for a cost that is Lipschitz in a variable ranging over a `d`-dimensional set,
  and by at most `(4dR² + 2^{d−1}) ε^{2/(d+2)}` for the cost `|x − y|²/2` with marginals in a ball
  of radius `R` of `ℝ^d`; the analogous rates hold for the entropic and `L^p` penalties.
- *Quadratic regularization.* For `h(t) = t²/2` up to an affine term, a cost in `L²(P)` bounded
  below by integrable split terms, and a product reference `P = μ̃ ⊗ ν̃` comparable to the
  marginals, strong duality holds and potentials exist, with no boundedness of the cost.
- *Quadratic regularization on Euclidean space.* Take a source with a density bounded above and
  below on a convex compact support, a compactly supported target and a Lipschitz cost. Then the
  dual objective satisfies a Polyak–Łojasiewicz inequality. Gradient ascent, coordinate ascent
  (the Sinkhorn algorithm for this penalty) and coordinate gradient ascent therefore converge
  linearly. The potentials and the optimal coupling, in total variation and in `W₁`, depend
  Lipschitz-continuously on the marginals, the cost and `ε`; so does the support of the optimal
  coupling, in Hausdorff distance, under a nondegeneracy condition.
- *Stability for strongly convex penalties.* When `1/h''(t) ≤ λ₁ + λ₂ t`, as for the quadratic,
  entropic and `L^p` penalties with `p ≤ 2`, optimal couplings are Hölder-stable in `W_q` under
  `W_p`-perturbations of the marginals, with no hypothesis on densities.
- *Sparsity.* In finite problems the quadratically regularized optimal coupling is the optimal
  plan of least penalty for every `ε` below an explicit threshold. For Euclidean data and the
  quadratic cost, it is supported in any neighbourhood of the contact set of the Kantorovich
  potentials for small `ε`. For self-transport its points `(x, y)` satisfy
  `|x − y| ≤ C ε^{1/(d+2)}` when the mass of small balls is bounded below.
- *Sample complexity.* For a bounded measurable cost, `|c| ≤ M`, on any measurable spaces and a
  regular `h`, the empirical regularized cost of `n` samples from each marginal has mean square
  error at most `(64 M² Var(ρ_ε) + 4M²)/n`, where `ρ_ε` is the optimal density. For quadratic
  regularization this is at most `(320 M³/ε + 4M²)/n` in every dimension. The deviations of the
  empirical cost from its mean are sub-Gaussian with variance proxy `2M²/n`. With `ε` tuned to
  `n`, the empirical cost of quadratic regularization estimates the transport cost itself, at
  rate `n^{−1/(d+2)}` for Lipschitz costs and `n^{−2/(d+4)}` for the cost `|x − y|²/2`.

The roadmap builds on OptimalTransport, whose couplings, transport cost with its signed interface,
compactness of coupling sets, lower semicontinuity of the cost functional, dual value, and
Γ-convergence it consumes, and whose entropic theory it generalizes: the entropic transport cost
and its dual value are the case of relative entropy of the objects here, while everything that
depends on the exponential form of the entropic optimizer stays in OptimalTransport. The convex
analysis it needs is one-dimensional and is built here, with one exception: the duality theorem
for general product references uses Tau Ceti's Fenchel–Rockafellar theorem. Mathlib supplies the
Kullback–Leibler divergence, written as an integral of `t log t − t + 1` of the density. Layers 10
and 11 also use OptimalTransport's Wasserstein distance, disintegration and Brenier theory.
The penalty functional is an `f`-divergence: §0.2 identifies it with the `fDiv` of
FDivergencesAndStatisticalInformation and takes that roadmap's general properties of
`f`-divergences through this bridge.
Layer 9 instantiates the gradient method of FirstOrderOptimization, and Layer 12 uses Tau Ceti's
empirical measures and Efron–Stein inequality.

Layer 0 builds penalty functions, their conjugates, and the penalty functional
`π ↦ ∫ h(dπ/dP) dP` with its variational formula, lower semicontinuity and behaviour under images.
Layer 1 defines the regularized problem and proves existence, uniqueness and stability. Layer 2
proves duality and studies the potentials. Layer 3 specializes to finite spaces. Layer 4 is the
generalized Sinkhorn algorithm. Layer 5 is the small-regularization limit, with rates. Layer 6 is quadratic
regularization with unbounded costs. Layer 7 reduces regularized transport on path space to the
static problem. Layer 8 treats quadratic regularization on Euclidean space and proves the
Polyak–Łojasiewicz inequality. Layer 9 proves linear convergence of three dual algorithms, and
convergence of gradient ascent for finite problems with a strongly convex penalty; it also
gives the quadratic transform in closed form and the semi-dual of the finite problem. Layer 10
proves quantitative stability, Layer 11 sparsity, and Layer 12 bounds on the sample complexity,
concentration, and rates for estimating the transport cost.

## How to read the build

The layers are numbered in dependency order. Layers 0 and 1 are the common foundation. Layers 2,
5 and 7 need only Layers 0 and 1 and can proceed in parallel, as can §3.1 and §3.4. §3.2 is a
combinatorial lemma that needs only Mathlib. §3.3 and Layer 4 need Layer 2. Layer 6 needs Layers 0
and 1 and, for its last section, §3.2. Layer 8 needs Layer 6. §§9.1–9.3 need Layer 8 and, for
§9.2, §4.1; §9.4 needs §3.5 and no part of Layer 8. §10.1 needs Layers 0 and 1, and §§10.2–10.3 need Layer 8.
§11.1 needs only §3.1, §11.2 needs Layer 8 and §5.3, and §11.3 needs Layer 8. §§12.1–12.5 need
Layer 2 and §§3.1 and 3.4, and §12.6 also needs §§5.6–5.7. §§5.5–5.7 need only §§0.2–0.3, §1.1
and §5.2. §9.5 needs §2.2, and §9.6 needs §3.5. §§9.1 and 9.4 also use FirstOrderOptimization. A section is complete
only when its definitions carry the basic API it describes.

## Conventions

### The generality contract

1. **All measures are probability measures, and the reference is explicit.** The marginals `μ`,
   `ν`, the couplings `π` and the reference `P` are probability measures in every definition and
   theorem, as are the measures of Layers 0 and 7; measures of other masses are outside the
   roadmap (Scope and ownership). The regularized cost takes the reference `P`, a probability
   measure on `X × Y`, as an argument. Results that need `P = μ ⊗ ν` say so. For relative entropy, replacing
   `μ ⊗ ν` by another product reference `μ̃ ⊗ ν̃` with `μ ∼ μ̃`, `ν ∼ ν̃`, `klDiv μ μ̃ < ∞` and
   `klDiv ν ν̃ < ∞` does not change the optimal coupling; for other `h` it does (Check of §1.1), so
   no theorem here identifies two references.
2. **The penalty is superlinear throughout.** Every coupling of finite penalty is absolutely
   continuous with respect to `P`, so no singular part enters any definition. Penalties of linear
   growth (Hellinger, total variation) are outside the roadmap (Scope and ownership).
3. **Further hypotheses on `h` are stated per theorem.** Besides superlinearity, the properties used
   are *strict convexity* on `[0, ∞)` and *differentiability* on `(0, ∞)`. A *regular* penalty
   function, in this README, is a superlinear one with both; the Lean statements carry the
   hypotheses separately and no bundled predicate is introduced. Existence (§1.3) uses only
   superlinearity; uniqueness (§1.2), the cost derivative (§3.4) and the selection theorem (§5.4)
   add strict convexity; the transform (§2.2), duality for bounded costs (§2.3), uniqueness of
   potentials (§2.4), the Sinkhorn theorem (§4.2) and the sample-complexity bounds (Layer 12) use
   regularity. Quantitative stability (§10.1) adds twice continuous differentiability on `(0, ∞)`
   with `1 ≤ (λ₁ + λ₂ t) h''(t)`, and gradient ascent for finite problems (§9.4) adds strong
   convexity, Mathlib's `StrongConvexOn (Set.Ici 0) m h`.
4. **Costs are extended-real and bounded below by integrable split terms.** The cost is a function
   `c : X × Y → EReal` together with a lower bound `lb : TauCeti.IntegrableSplitLowerBound c μ ν`:
   real functions `lb.fst` on `X` and `lb.snd` on `Y`, integrable for `μ` and `ν`, with
   `lb.fst x + lb.snd y ≤ c (x, y)` for all `x`, `y`. This is the signed interface of
   OptimalTransport §1.1, and this roadmap defines no cost integral of its own; it proves, in
   §§1.1 and 1.3, the lemmas about that interface which it uses and the library lacks. The cost of a
   coupling `π` is Tau Ceti's `TauCeti.planCostBddBelow` (Pinned conventions), written `∫ c dπ`,
   with values in `(−∞, ∞]`; no value or statement depends on the choice of `lb` (§1.1). A real
   cost enters through the coercion `ℝ → EReal`, and a cost `X × Y → ℝ≥0∞` through the coercion
   `ℝ≥0∞ → EReal`, with the lower bound `0`. The value `+∞` is allowed and encodes a constraint.
   The hypothesis holds for a cost bounded below by a constant, and for `c(x, y) = −x · y` on
   `ℝ^d` with marginals of finite second moment (`lb.fst = −|x|²/2`, `lb.snd = −|y|²/2`).
   Measurability or semicontinuity of the cost is a hypothesis of the theorems that use it.
   Duality (Layer 2) is stated for bounded measurable real costs, and Layer 6 for real costs in
   `L²(P)`. Layers 8–11 take real Lipschitz costs on Euclidean space, §10.1 continuous costs of
   polynomial growth, and Layer 12 bounded measurable real costs.
5. **Polish spaces are the most general topological setting.** No theorem needs anything beyond
   a Polish space with its Borel σ-algebra (`[TopologicalSpace X] [PolishSpace X]
   [MeasurableSpace X] [BorelSpace X]`): lower semicontinuity, the weak topology on measures,
   existence, stability, the continuity and connected-support statements of duality, the Sinkhorn
   algorithm, the small-regularization limit and quadratic regularization are stated on Polish
   spaces. §5.7 and Layers 8–11 work on `EuclideanSpace ℝ (Fin d)`, and §§5.6 and 10.1 on Polish
   spaces with compatible metrics. Results whose proofs use no topology are stated without it, which includes the Polish
   case: the definitions, the variational formula over bounded measurable functions, uniqueness
   of the optimal coupling, the elementary properties of the value, the transform, strong duality
   and dual attainment for bounded costs, finite-penalty recovery by partition cells, the
   path-space reduction, and the sample-complexity bounds of Layer 12. The compact metric spaces of §2.5 and the finite types of Layer 3 are
   Polish. On Polish factors the Borel σ-algebra of `X × Y` is the product σ-algebra, so the weak
   topology on `ProbabilityMeasure (X × Y)` is available with no further condition.

### Pinned conventions

* **Penalty functions** are functions `h : ℝ → ℝ`, as Mathlib's `InformationTheory.klFun` is. A
  *penalty function* satisfies `ConvexOn ℝ (Set.Ici 0) h`, `ContinuousOn h (Set.Ici 0)` and
  `h 1 = 0`; it is *superlinear* when `Tendsto (fun t ↦ h t / t) atTop atTop`. Only the values on
  `[0, ∞)` matter. No sign condition is imposed: `t log t` is a penalty function, and it is
  negative on `(0, 1)`. Continuity is a condition only at `0`, since a convex function is
  continuous on `(0, ∞)`; without it `h` can jump up at `0` (for instance `h 0 = 5` above the limit
  `1` of `(t − 1)²` at `0⁺`), and then `h` is not lower semicontinuous and the penalty functional
  of §0.2 is not lower semicontinuous either.
* **A subgradient of `h` at `1`** is a real `a` with `a * (t − 1) ≤ h t` for all `t ≥ 0`. A penalty
  function has one, because `1` is an interior point of `[0, ∞)`. The subgradients form a compact
  interval, which is `{h'(1)}` when `h` is differentiable at `1`, and which contains `0` exactly
  when `h ≥ 0` on `[0, ∞)`.
* **The penalty functional** is
  `TauCeti.densityPenalty h π P = if π ≪ P then ∫⁻ z, ENNReal.ofReal (h (π.rnDeriv P z).toReal) ∂P − ∫⁻ z, ENNReal.ofReal (−h (π.rnDeriv P z).toReal) ∂P else ∞`
  in `ℝ≥0∞`, for probability measures `π` (penalized) and `P` (reference): the integral of the
  positive part of `h(dπ/dP)` minus the integral of its negative part, with the truncated
  subtraction of `ℝ≥0∞`. For probability measures and a penalty function the second integral is
  finite and at most the first, by Jensen's inequality (§0.2), so the subtraction is exact and
  the value is `∫ h(dπ/dP) dP ∈ [0, ∞]`. For `h ≥ 0` the second integral is `0` and the formula
  has the shape of Mathlib's `InformationTheory.klDiv_eq_lintegral_klFun`. The argument order is
  that of `klDiv π P`. For measures that are not probability measures the value is junk and no
  theorem uses it. For superlinear `h` it is the `f`-divergence of `h`, and §0.2 identifies it
  with the `fDiv` of FDivergencesAndStatisticalInformation.
* **The conjugate** is `TauCeti.penaltyConj h s = ⨆ t : Set.Ici (0 : ℝ), s * t − h t`, written
  `h*(s) = sup_{t ≥ 0} (s t − h t)`, a real supremum. For superlinear `h` the family is bounded
  above, so the supremum is a genuine one (§0.1); otherwise the value is junk and no theorem uses
  it. Only nonnegative `t` enter: this is not the conjugate of `h` on all of `ℝ`.
  `TauCeti.penaltyConjDeriv h = deriv (penaltyConj h)`, written `(h*)'`.
* **The slope at zero** is
  `TauCeti.penaltyDerivZero h = ⨅ t : Set.Ioi (0 : ℝ), (((h t − h 0) / t : ℝ) : EReal)`, in `EReal`,
  written `h'(0)`: the infimum of the difference quotients of `h` at `0`. For a penalty function
  the quotients are nondecreasing in `t`, so `h'(0)` is their limit as `t ↓ 0`, the right
  derivative of `h` at `0`, with values in `[−∞, ∞)` (§0.1). It is defined directly because `0`
  is a boundary point of `[0, ∞)`, where Mathlib's lemmas on one-sided derivatives of convex
  functions do not apply, and because the value `−∞` occurs (`klFun`). An inequality `s ≤ h'(0)`
  for real `s` means `(s : EReal) ≤ penaltyDerivZero h`, and `ε (h'(1) − h'(0))`, for `h`
  differentiable at `1`, means `(ε : EReal) * (((deriv h 1 : ℝ) : EReal) − penaltyDerivZero h)`,
  which is `⊤` when `h'(0) = −∞`.
* **The cost of a coupling** is Tau Ceti's
  `TauCeti.planCostBddBelow π hπ lb = (∫⁻ z, lb.residual z ∂π : EReal) + (∫ x, lb.fst x ∂μ : ℝ) + (∫ y, lb.snd y ∂ν : ℝ)`,
  for `hπ : IsCoupling π μ ν` and `lb : IntegrableSplitLowerBound c μ ν`, where
  `lb.residual z = (c z − (lb.fst z.1 + lb.snd z.2 : ℝ)).toENNReal` is the nonnegative part of the
  cost above its lower bound. It is written `∫ c dπ` in this README. It is not the Bochner
  integral of the cost, which is `0` when the cost is not integrable.
* **The regularized cost** is
  `TauCeti.regularizedTransportCost h ε c μ ν P lb = ⨅ (π : Measure (X × Y)) (hπ : IsCoupling π μ ν), planCostBddBelow π hπ lb + ε * densityPenalty h π P`
  in `EReal`, with `ε : ℝ≥0`, `c : X × Y → EReal`, `P : Measure (X × Y)`, and the penalty coerced
  from `ℝ≥0∞`. The product `ε * densityPenalty h π P` is taken in `ℝ≥0∞` and coerced, so `ε`
  reaches `EReal` through `ℝ≥0∞`; every `(ε : EReal)` in this README, as in `ε (h'(1) − h'(0))`, means that
  coercion, so that simp lemmas meet one normal form. Its arguments are ordered as those of Tau Ceti's
  `TauCeti.entropicTransportCost c ε μ ν`, with the penalty function first, and the reference and
  the lower bound last, as in `TauCeti.transportCostBddBelow c μ ν lb`. Probability marginals
  always have a coupling, the product. At `ε = 0` the last term is `0` (`0 * ⊤ = 0` in `EReal`) and the value is
  `transportCostBddBelow c μ ν lb`, the *transport cost*, written `C₀`; for a cost
  `X × Y → ℝ≥0∞` it is the coercion of Tau Ceti's `TauCeti.transportCost c μ ν`.
* **Optimal couplings** are those satisfying the structure
  `TauCeti.IsRegularizedOptimal h ε c π μ ν P lb : Prop`, which extends `IsCoupling π μ ν` by the
  field
  `planCostBddBelow π toIsCoupling lb + ε * densityPenalty h π P = regularizedTransportCost h ε c μ ν P lb`,
  as `TauCeti.IsOptimalCoupling` extends `IsCoupling`. An *optimal plan* is an optimal coupling at
  `ε = 0`.
* **The dual value**, for `ε > 0`, superlinear `h`, bounded measurable real potentials `φ : X → ℝ`,
  `ψ : Y → ℝ` and a bounded measurable real cost `c : X × Y → ℝ`, is
  `TauCeti.regularizedDualValue h ε c μ ν φ ψ = kantorovichDualValue μ ν φ ψ − ε * ∫ z, penaltyConj h ((φ z.1 + ψ z.2 − c z) / ε) ∂(μ.prod ν)`.
  For `h = klFun` the conjugate is `s ↦ exp s − 1`, and for a nonnegative cost this is Tau Ceti's
  `TauCeti.entropicDualValue (ENNReal.ofReal ∘ c) ε μ ν φ ψ`, whose cost argument has values in
  `ℝ≥0∞` (§2.1). The dual constraint of OptimalTransport (`φ ⊕ ψ ≤ c`) has no
  counterpart: the penalty replaces it. At `ε = 0` the formula gives `∫ φ dμ + ∫ ψ dν` (in Lean
  `x / 0 = 0`), with no constraint at all; this value is junk. The bridge to `entropicDualValue`,
  gauge invariance and the dependence on almost-everywhere classes are stated for every `ε` and
  say nothing at `ε = 0` (Tau Ceti's `entropicDualValue` has the same junk value); every other
  statement about the dual value assumes `ε > 0`.
* **Potentials** are a pair `(φ, ψ)` attaining the dual supremum. Their gauge is
  `(φ + a, ψ − a)`, `a : ℝ`. "Unique potentials" means unique up to the gauge, `μ`- and
  `ν`-almost everywhere.
* **The named penalty functions** are Mathlib's `InformationTheory.klFun` (`t log t − t + 1`),
  `TauCeti.quadPenalty` (`(t − 1)²/2`) and `TauCeti.powPenalty p` for `1 < p`
  (`(t^p − 1 − p(t − 1))/(p(p − 1))` with the real power on `[0, ∞)`;
  `powPenalty 2 = quadPenalty` there). All three are nonnegative on `[0, ∞)`, so `0` is a
  subgradient of each at `1`. Layers 6 and 8–11 use Nutz's normalization `t²/2`, which differs
  from `quadPenalty` by an affine term and gives the same optimal couplings (Layer 6).
* **The metric of `E × E`** in §5.7 and Layers 8–11 is the Euclidean one, that of `WithLp 2 (E × E)`. It is
  used for Lipschitz constants of costs, written
  `LipschitzWith L (fun z : WithLp 2 (E × E) ↦ c (WithLp.ofLp z))`, for diameters, for distances to
  sets and Hausdorff distances of subsets of `E × E`, and for the Wasserstein distance of
  couplings. The product metric of `E × E` in Lean is the maximum of the two distances, which
  would change the constants of the sources.

## Layer 0: penalty functions and the penalty functional

### 0.1 Penalty functions and their conjugates

For a superlinear penalty function `h`, prove: the family `t ↦ s t − h t` on `[0, ∞)` is bounded
above, and the supremum defining `penaltyConj h s` is attained, as `s t − h t → −∞` when `t → ∞` and
`h` is continuous; `penaltyConj h` is convex, monotone and continuous; `penaltyConj h s ≥ s` and
`penaltyConj h s ≥ −h 0`; `penaltyConj h s = s` exactly when `s` is a subgradient of `h` at `1`
(Pinned conventions), so that `penaltyConj h 0 = 0` when `h ≥ 0` on `[0, ∞)`; and the
Fenchel–Young inequality
`s t ≤ h t + penaltyConj h s` for `t ≥ 0`, which is the definition of the supremum. For strictly
convex `h`, prove: the supremum defining `penaltyConj h s` is attained at a unique
`t*(s) ≥ 0`; `penaltyConj h` is differentiable on `ℝ` with `(h*)'(s) = t*(s)`; `(h*)'` is
continuous, monotone, nonnegative, tends to `0` at `−∞` and to `∞` at `∞`, and `(h*)'(s) = 1`
exactly when `s` is a subgradient of `h` at `1`, so that `(h*)'(h'(1)) = 1` when `h` is
differentiable at `1`;
equality holds in Fenchel–Young exactly when `t = (h*)'(s)`; and `(h*)'(s) = 0` exactly when
`s ≤ h'(0)` (Pinned conventions). Prove for `h'(0)`, for a penalty function `h`: the difference
quotients `(h t − h 0)/t` are nondecreasing in `t > 0`; `h'(0)` is their limit as `t ↓ 0`; and
when `h'(0) ≠ ⊥`, `h` has right derivative `h'(0)` at `0` (`HasDerivWithinAt` on
`Set.Ioi 0`), so that `h'(0)` is the coercion of `derivWithin h (Set.Ioi 0) 0` and not the junk
value `0` of `derivWithin`. If `h` is also differentiable on
`(0, ∞)`, prove that `(h*)'` is strictly increasing on `{s | 0 < (h*)'(s)}` and inverse there to
the derivative of `h`, in both directions: `h'((h*)'(s)) = s` when `(h*)'(s) > 0`, and
`(h*)'(h'(t)) = t` for `t > 0`. The proof is one-dimensional: for `s < s'` the maximizers satisfy
`t*(s) ≤ t*(s')` by the two optimality inequalities, the maximizer depends continuously on `s` by
uniqueness and compactness of the sets where `s t − h t` is near its supremum, and the difference
quotients of `penaltyConj h` at `s` are squeezed between `t*(s)` and `t*(s + δ)` (Rockafellar,
*Convex Analysis*, Theorem 26.3, for the general statement).

Define `TauCeti.quadPenalty` and `TauCeti.powPenalty p`, and prove that `klFun`, `quadPenalty` and
`powPenalty p` are regular penalty functions; for `klFun` all but superlinearity are Mathlib's
`InformationTheory.strictConvexOn_klFun`, `InformationTheory.continuous_klFun`,
`InformationTheory.klFun_one` and `InformationTheory.hasDerivAt_klFun`. Prove that all three are
nonnegative on `[0, ∞)`, which for `klFun` is Mathlib's `InformationTheory.klFun_nonneg`. Prove
their conjugates, the derivatives of the conjugates,
and their slopes at `0`:

* for `klFun`: `penaltyConj klFun s = exp s − 1`, `(h*)'(s) = exp s`, and `h'(0) = −∞`;
* for `quadPenalty`: `penaltyConj quadPenalty s = s + s²/2` for `s ≥ −1` and `−1/2` for `s ≤ −1`,
  `(h*)'(s) = max (1 + s) 0`, and `h'(0) = −1`;
* for `powPenalty p` with conjugate exponent `q = p/(p − 1)`:
  `penaltyConj (powPenalty p) s = ((max (1 + (p − 1) s) 0)^q − 1)/p`,
  `(h*)'(s) = (max (1 + (p − 1) s) 0)^(q − 1)`, and `h'(0) = −1/(p − 1)`.

*Needs:* Mathlib `ConvexOn`, `StrictConvexOn`, `ConvexOn.monotoneOn_rightDeriv`, `iSup` on `ℝ`,
`InformationTheory.klFun` and the `klFun` lemmas named above.

**Checks.**

* For `klFun` the maximizer of `s t − t log t + t − 1` is `t = exp s`, which is positive for every
  `s`. For `quadPenalty` the maximizer is `max (1 + s) 0`, which vanishes on
  `(−∞, −1] = (−∞, h'(0)]`: this is where sparsity comes from.
* `powPenalty 2 = quadPenalty` on `[0, ∞)`, and the formulas for `powPenalty 2` are those for
  `quadPenalty`.
* The supremum of `s t − (t − 1)²/2` over all of `ℝ` is `s + s²/2` for every `s`, which differs
  from `penaltyConj quadPenalty` for `s < −1`: the restriction to `t ≥ 0` matters.
* The convex function equal to `(t − 1)²` on `(0, ∞)` and to `5` at `0` is not a penalty function:
  it is not continuous at `0`. For `P` uniform on `[0, 1]`, the densities
  `ρ_n = 2(1 − 1/n) 1_{[0,1/2]} + (2/n) 1_{(1/2,1]}` converge in `L¹(P)` to `ρ = 2 · 1_{[0,1/2]}`, while
  `∫ h(ρ_n) dP = (1 − 2/n)²/2 + (1 − 2/n)²/2 → 1` and `∫ h(ρ) dP = h(2)/2 + h(0)/2 = 3`: the
  integral functional is not lower semicontinuous.
* `t log t` is a regular penalty function that is negative on `(0, 1)`. It is `klFun` plus
  `t − 1`; its conjugate is `s ↦ exp (s − 1)`, with derivative `exp (s − 1)`; and its subgradient
  at `1` is `1`, where the conjugate is `exp 0 = 1` and its derivative is `1`.
* For `p > 1`, `(t^p − 1)/(p − 1)` is a regular penalty function that is negative on `[0, 1)`. It
  is `p · powPenalty p` plus `(p/(p − 1))(t − 1)`; its conjugate is
  `((p − 1) s₊/p)^(p/(p − 1)) + 1/(p − 1)`, with derivative `((p − 1) s₊/p)^(1/(p − 1))`; and its
  subgradient at `1` is `p/(p − 1)`, where the conjugate is `p/(p − 1)` and its derivative is `1`.

### 0.2 The penalty functional

Define `TauCeti.densityPenalty h π P` (Pinned conventions) for measures on an arbitrary measurable
space. In this section `π` and `P` are probability measures and `h` is a penalty function. Prove
Jensen's inequality in the form the definition needs: for `π ≪ P` with density `ρ = dπ/dP` and a
subgradient `a` of `h` at `1`, `h(ρ) ≥ a(ρ − 1)` pointwise and `∫ (ρ − 1) dP = 0`, so the negative
part of `h(ρ)` is `P`-integrable and
`∫⁻ z, ENNReal.ofReal (−h (ρ z)) ∂P ≤ ∫⁻ z, ENNReal.ofReal (h (ρ z)) ∂P`. Deduce that the penalty is
finite exactly when `π ≪ P` and `h(dπ/dP)` is `P`-integrable, that then
`densityPenalty h π P = ENNReal.ofReal (∫ h(dπ/dP) dP)` with `0 ≤ ∫ h(dπ/dP) dP`, and that it is
`∞` when `π` is not absolutely continuous with respect to `P`. Prove: `densityPenalty h P P = 0`;
and, for strictly convex `h`, strict convexity of
`π ↦ densityPenalty h π P` on the convex set of probability measures at which it is finite, for
scalars in `ℝ≥0`, over which measures form a module. Prove
the bridge `densityPenalty klFun π P = klDiv π P`. Prove uniform integrability: for superlinear
`h` and `K < ∞`, the densities `dπ/dP` of the probability measures with
`densityPenalty h π P ≤ K` are uniformly integrable with respect to `P`, since
`∫_{ρ > R} ρ dP ≤ (K + h*(0)) sup_{t > R} t / h t` for large `R`, where
`h*(0) = −min_{t ≥ 0} h(t) ≥ 0` (de la Vallée-Poussin's criterion; used in §5.4).

The penalty functional is an `f`-divergence, and its general properties are those of the roadmap
FDivergencesAndStatisticalInformation. For a subgradient `a` of `h` at `1`, the function
`t ↦ h t − a (t − 1)` is nonnegative, convex, continuous and superlinear on `[0, ∞)`, with value
`0` at `1`; it gives the divergence function `DivFunction.ofReal (fun t ↦ h t − a (t − 1))` of that
roadmap (its §1.1), whose slope at infinity is `∞`. Prove the bridge: for probability measures,
`densityPenalty h π P = fDiv (DivFunction.ofReal (fun t ↦ h t − a (t − 1))) π P`. Both sides are
`∞` unless `π ≪ P`, and otherwise they differ by `a ∫ (dπ/dP − 1) dP = 0`. Through the bridge,
monotonicity in `h` (a subgradient of `h` at `1` is one of every penalty function `h' ≥ h`),
additivity and positive homogeneity in `h`, `densityPenalty h π P = 0 ↔ π = P` for strictly convex
`h`, joint convexity, and the inequality for images of §0.3 are that roadmap's §§2.1–2.4, and are not
restated here.

*Needs:* §0.1; FDivergencesAndStatisticalInformation §§1.1–1.2 and 2.1; Mathlib
`MeasureTheory.Measure.rnDeriv`, `MeasureTheory.Measure.AbsolutelyContinuous`,
`MeasureTheory.UnifIntegrable` and `InformationTheory.klDiv_eq_lintegral_klFun`.

**Checks.**

* For `P` uniform on `{0, 1}` and `π = δ₀`: `densityPenalty klFun π P = log 2`, and
  `densityPenalty quadPenalty π P = 1/2`, half the chi-squared divergence `1`.
* For `π = δ₀` and `P = δ₁` both penalties are `∞`, since `π` is not absolutely continuous with
  respect to `P`.
* For probability measures `π ≪ P`, `t log t` and `klFun` give the same penalty, `klDiv π P`: they
  differ by `t − 1`, and `∫ (dπ/dP − 1) dP = 0`. For `P` uniform on `{0, 1}` and
  `π = (3δ₀ + δ₁)/4` the density is `3/2` at `0` and `1/2` at `1`, where `t log t` is
  `(3/2) log (3/2) > 0` and `−(1/2) log 2 < 0`; the two integrals of the definition are
  `(3/4) log (3/2)` and `(1/4) log 2`, and the penalty is `(3/4) log 3 − log 2 > 0`.

### 0.3 The variational formula, lower semicontinuity and images

For probability measures `π`, `P` on a measurable space and superlinear `h`, prove, in `ℝ≥0∞`,
`densityPenalty h π P = ⨆ g, ENNReal.ofReal (∫ g dπ − ∫ penaltyConj h ∘ g dP)`, the supremum over
bounded measurable `g`; the term of a constant `g = a`, with `a` a subgradient of `h` at `1`, is
`a − h*(a) = 0` (§0.1), so the truncation at `0` changes nothing, and
this is the form of Tau Ceti's theorem for relative entropy named below (Liero–Mielke–Savaré,
Theorem 2.7, formula (2.44), p. 19: their entropy functional with
`F'_∞ = ∞` is `densityPenalty`, and their supremum over bounded Borel pairs with `ψ ≤ −h*(φ)`
reduces to the displayed form by taking `ψ = −h*(φ)`; their entropy functions are nonnegative,
and in the proof a penalty function that takes negative values is reduced to that case by
subtracting `a(t − 1)`, which for probability measures changes neither side of the formula). On a Polish space with its Borel
σ-algebra, prove that the supremum may be taken over bounded continuous `g` (their Remark 2.8,
p. 19, for completely regular spaces, which include Polish ones). Deduce, on a Polish space, joint
lower semicontinuity for the weak topology on `ProbabilityMeasure Ω × ProbabilityMeasure Ω`
(their Corollary 2.9, p. 21, which is for pairs of finite measures). The relative-entropy cases are Tau Ceti's
`TauCeti.klDiv_eq_iSup_boundedContinuousFunction_integral_sub_integral_exp_sub_one` and
`TauCeti.lowerSemicontinuous_klDiv_probabilityMeasure`, which these theorems specialize.

For a measurable map `T` and probability measures `π`, `P`, the inequality for images
`densityPenalty h (π.map T) (P.map T) ≤ densityPenalty h π P` is FDivergencesAndStatisticalInformation
§2.3 through the bridge of §0.2 (it also follows from the variational formula, since the supremum
for the images runs over the test functions `g ∘ T`). Prove equality when `π ≪ P` with `dπ/dP = ρ ∘ T`
`P`-almost everywhere for a measurable `ρ`, in which case `π.map T = (P.map T).withDensity ρ`
(Hernández–Tangpi, Lemma A.2, p. 22).

*Needs:* §§0.1–0.2; FDivergencesAndStatisticalInformation §2.3; Mathlib
`MeasureTheory.ProbabilityMeasure` with its weak topology,
`BoundedContinuousFunction`, `MeasureTheory.Measure.map` and `MeasureTheory.Measure.withDensity`.

**Checks.**

* For `klFun` the formula is `sup ∫ g dπ − ∫ (exp g − 1) dP`, the form of the Tau Ceti theorem above.
* For `t log t` the formula is `sup ∫ g dπ − ∫ exp (g − 1) dP`, which is the previous supremum
  after replacing `g` by `g + 1`, as `∫ (g + 1) dπ = ∫ g dπ + 1`.
* `δ_{1/n} → δ₀` weakly while `densityPenalty klFun δ_{1/n} δ₀ = ∞` for every `n` and the limit is
  `0`: lower semicontinuity is only an inequality.

### Examples

The three named penalty functions with their conjugates; the penalty of a Dirac mass against the
uniform law on two points; the reduction of the variational formula to the formula for relative
entropy; the penalty function `t log t`, which changes sign and gives the same penalties as
`klFun`.

### Dependencies

§§0.1–0.3 use Mathlib: measure theory, convex analysis on the line and `InformationTheory.klFun`;
§§0.2–0.3 also use FDivergencesAndStatisticalInformation §§1.1–1.2 and 2.1–2.4, through the bridge
of §0.2.

## Layer 1: the regularized problem

### 1.1 The regularized transport cost

Define `TauCeti.regularizedTransportCost h ε c μ ν P lb` and the structure
`TauCeti.IsRegularizedOptimal h ε c π μ ν P lb` (Pinned conventions). Throughout, `μ`, `ν`, the
couplings and `P` are probability measures (Conventions, item 1).

Prove for the cost of a coupling, Tau Ceti's `planCostBddBelow` (OptimalTransport §1.1), the
lemmas this roadmap uses. For couplings `π`, `π₁`, `π₂` of `μ`, `ν` and a lower
bound `lb`: `∫ lb.fst dμ + ∫ lb.snd dν ≤ planCostBddBelow π hπ lb`; monotonicity in the cost; the
affine identity
`planCostBddBelow πₜ hπₜ lb = t * planCostBddBelow π₁ hπ₁ lb + (1 − t) * planCostBddBelow π₂ hπ₂ lb`
for real `0 ≤ t ≤ 1` and the mixture `πₜ = ENNReal.ofReal t • π₁ + ENNReal.ofReal (1 − t) • π₂`,
which is a coupling; adding integrable split terms `a' ⊕ b'` to the cost adds `∫ a' dμ + ∫ b' dν`;
multiplying the cost by a real `λ > 0` multiplies it by `λ`; for a cost with values in `ℝ≥0∞` it
is the coercion of `∫⁻ z, c z ∂π`; for a real cost integrable for `π` it is the coercion of the
Bochner integral; and it is invariant under `Prod.swap` and under measurable equivalences of the
factors, with the lower bound transported. Each is elementary: the integral of the residual is
linear in `π` and monotone in the cost, and the two marginal integrals are the same for every
coupling. Independence of the lower bound is Tau Ceti's
`TauCeti.planCostBddBelow_congr_lowerBound`.

Prove for the value: it does not depend on `lb`; every coupling bounds it from above, and a lower
bound for the objective of every coupling bounds it from below; monotonicity in `c`, in `ε` and
in `h`; the value at `ε = 0` is `C₀ = transportCostBddBelow c μ ν lb`, and
`C₀ ≤ regularizedTransportCost h ε c μ ν P lb`; the value is at least
`∫ lb.fst dμ + ∫ lb.snd dν`; adding integrable split terms `a' ⊕ b'` to the cost adds
`∫ a' dμ + ∫ b' dν` to the value and does not change the optimal couplings; for a real `λ > 0`,
the cost `z ↦ λ * c z` and the parameter `λ ε` give `λ` times the value; for
`P = μ.prod ν`, the value is at most the cost of `μ.prod ν`, and for `c ≡ 0` it is `0` and
the product coupling is optimal; symmetry under swapping the factors, with `P` mapped by
`Prod.swap`; invariance under measurable equivalences of the factors with `P` transported; and
the exact value for a Dirac marginal, where the only coupling is a product. Prove the bridges for
a cost `c : X × Y → ℝ≥0∞`, coerced to `EReal`: the value is the coercion of
`⨅ π, ⨅ (_ : IsCoupling π μ ν), ∫⁻ z, c z ∂π + ε * densityPenalty h π P`, and
the value for `klFun` and `P = μ.prod ν` is the coercion of `entropicTransportCost c ε μ ν`, from
§0.2's identification of `densityPenalty klFun` with `klDiv`. For `ε > 0`, prove that the value is
less than `⊤` exactly when some coupling has finite cost and finite penalty.

Prove for `IsRegularizedOptimal`: an optimal coupling has objective at most that of every
coupling, and a coupling with this property is optimal; the predicate does not depend on `lb`;
for `ε > 0` and value less than `⊤`, an optimal coupling has finite cost and finite penalty, and
is absolutely continuous with respect to `P`; and for a cost with values in `ℝ≥0∞` and `ε = 0` it
is `TauCeti.IsOptimalCoupling`.

*Needs:* §0.2; OptimalTransport §0.1, §1.1, §13.1; Mathlib `EReal`; Tau Ceti `TauCeti.IsCoupling`,
`TauCeti.IntegrableSplitLowerBound`, `TauCeti.planCostBddBelow`,
`TauCeti.planCostBddBelow_congr_lowerBound`, `TauCeti.transportCostBddBelow`,
`TauCeti.transportCost`, `TauCeti.IsOptimalCoupling` and `TauCeti.entropicTransportCost`.

**Checks.**

* *Sparsity.* For `μ = ν = (δ₀ + δ₁)/2`, `c(x, y) = |x − y|`, `P = μ ⊗ ν` and `quadPenalty`, the
  couplings are `π_s` with mass `s` on each diagonal point and `1/2 − s` on each off-diagonal
  point, of penalty `(4s − 1)²/2`. The optimal coupling is the diagonal coupling `s = 1/2`, of
  value `ε/2`, for every `ε ≤ 1/2`, and `s = 1/4 + 1/(8ε)`, of value `1/2 − 1/(8ε)`, for `ε ≥ 1/2`.
  For `klFun` the optimizer has full support for every `ε > 0` (OptimalTransport §13.1).
* *A cost that changes sign.* For `μ = ν = (δ_{−1} + δ₁)/2` on `ℝ`, `c(x, y) = −x y`, `P = μ ⊗ ν`
  and `quadPenalty`, the coupling `π_s` has cost `1 − 4s`. The optimal coupling is the diagonal
  one, of value `−1 + ε/2`, for `ε ≤ 1`, and `s = 1/4 + 1/(4ε)`, of value `−1/(2ε)`, for `ε ≥ 1`:
  the value is negative. For `ℝ^d` and marginals of finite second moment,
  `|x − y|²/2 = −x · y + |x|²/2 + |y|²/2`, so the value for `|x − y|²/2` is the value for `−x · y`
  plus `(∫ |x|² dμ + ∫ |y|² dν)/2`, with the same optimal couplings; here that constant is `1`.
* *An infinite cost.* For `μ = ν = (δ₀ + δ₁)/2`, `P = μ ⊗ ν`, and `c = 0` on the diagonal and
  `+∞` off it, the diagonal coupling is the only one of finite cost, and the value is
  `ε (h(2) + h(0))/2`: `ε/2` for `quadPenalty` and `ε log 2` for `klFun`.
* *Dependence on the reference.* For `X = Y = {0, 1}`, `c ≡ 0`, `μ = ν = (1 − λ)δ₀ + λδ₁` with
  `0 < λ ≤ 1/4`, `P` the uniform law on the four points and `quadPenalty`, the optimal coupling
  is `(1 − 2λ)δ_{(0,0)} + λδ_{(0,1)} + λδ_{(1,0)}`, which charges no mass at `(1, 1)` and is not
  `μ ⊗ ν` (Nutz, Example A.1, p. 33); the value is `ε (3/2 − 8λ + 12λ²)`, which is positive. For
  `klFun` and any product reference equivalent to `μ ⊗ ν` the optimizer is `μ ⊗ ν`.
* For `c ≡ 0` and `P = μ ⊗ ν`, the value is `0` for every `h` and `ε`,
  attained by `μ ⊗ ν`. For another reference it need not be `0`, by the previous Check.

### 1.2 Uniqueness of the optimal coupling

Let `h` be a strictly convex superlinear penalty function, `P`, `μ`, `ν` probability
measures on arbitrary measurable spaces, `c` a cost with a lower bound `lb`, and `ε > 0`. Prove
that when `regularizedTransportCost h ε c μ ν P lb < ⊤`, at most one coupling is optimal. The
proof: an optimal coupling has finite cost and finite penalty (§1.1); on such couplings the cost
is affine (§1.1) and the penalty strictly convex (§0.2).

*Needs:* §0.2, §1.1.

### 1.3 Existence on Polish spaces

Let `X`, `Y` be Polish with their Borel σ-algebras, `μ`, `ν` probability measures, `P` a probability
measure on `X × Y`, `c : X × Y → EReal` lower semicontinuous with a lower bound `lb`, `ε : ℝ≥0`
and `h` a superlinear penalty function.

Prove that the cost `π ↦ planCostBddBelow π hπ lb` is lower semicontinuous on `Coupling μ ν`.
When `lb.fst` and `lb.snd` are upper semicontinuous this is Tau Ceti's
`TauCeti.lowerSemicontinuous_planCostBddBelow` (OptimalTransport §1.4); the general case follows
by truncation. For `K ≥ 0` the cost `max c (−K)` is lower semicontinuous with the constant lower
bound `−K`, to which that theorem applies, and for every coupling its cost exceeds that of `c` by
at most `∫ (2a⁻ − K)₊ dμ + ∫ (2b⁻ − K)₊ dν`, where `a⁻`, `b⁻` are the negative parts of `lb.fst`,
`lb.snd`; this bound tends to `0` as `K → ∞`, because
`max c (−K) − c ≤ (a⁻ ⊕ b⁻ − K)₊ ≤ (2a⁻ − K)₊ ⊕ (2b⁻ − K)₊`.

Prove that an optimal coupling exists: `∃ π, IsRegularizedOptimal h ε c π μ ν P lb`, with value
possibly `⊤`. The proof is the direct method. The coupling set is compact (OptimalTransport
§1.3), the cost is lower semicontinuous on it by the previous paragraph, and the penalty
`π ↦ densityPenalty h π P` is lower semicontinuous (§0.3).
Bayraktar–Eckstein–Zhang (Lemma 2.1, p. 7) and Lorenz–Mahler (Theorem 3.4, p. 9, compact sets)
state the cases they use.

*Needs:* §0.3, §1.1; OptimalTransport §1.3, §1.4; Tau Ceti
`TauCeti.isCompact_setOfPred_isCoupling_of_polishSpace` and
`TauCeti.lowerSemicontinuous_planCostBddBelow`.

**Checks.**

* On `ℝ^d × ℝ^d` with marginals of finite second moment, `c(x, y) = −x · y` is continuous with the
  continuous lower bound `lb.fst = −|x|²/2`, `lb.snd = −|y|²/2`, so an optimal coupling exists for
  every reference.

### 1.4 Stability under varying data

On Polish `X`, `Y`, let `μs n → μ` and `νs n → ν` in `ProbabilityMeasure`, `Ps n → P` in
`ProbabilityMeasure (X × Y)`, and `ε` fixed. Let `c` be a cost with lower bounds `lbs n` for
`(μs n, νs n)` and `lb` for `(μ, ν)`. Two hypotheses are stated explicitly.

* The *liminf hypothesis*: for every strictly increasing `k : ℕ → ℕ` and couplings `πs j` of
  `(μs (k j), νs (k j))` converging weakly to `π`,
  `planCostBddBelow π hπ lb ≤ liminf_j planCostBddBelow (πs j) (hπs j) (lbs (k j))`.
  It is stated directly, as a hypothesis of the theorems below. Its model is the field
  `le_liminf` of Tau Ceti's `TauCeti.IsCostLiminfStable`, which cannot be used here: that
  structure is for costs with values in `ℝ≥0∞`, along a filter, and has no lower bounds.
* The *recovery hypothesis*: there are couplings `σs n` of `(μs n, νs n)` with
  `limsup_n (planCostBddBelow (σs n) (hσs n) (lbs n) + ε * densityPenalty h (σs n) (Ps n)) ≤ regularizedTransportCost h ε c μ ν P lb`.

Prove the liminf hypothesis in two cases: `c` lower semicontinuous and bounded below by a
constant; and `c` lower semicontinuous with `lbs n = lb` for every `n`, where `lb.fst` and
`lb.snd` are continuous, `∫ lb.fst dμs n → ∫ lb.fst dμ` and `∫ lb.snd dνs n → ∫ lb.snd dν` (for
`c = −x · y`, convergence of the second moments). Prove that couplings `πs n` of `(μs n, νs n)`
are tight and that each of their weak cluster points couples `μ` and `ν`. Under the liminf
hypothesis, prove
`regularizedTransportCost h ε c μ ν P lb ≤ liminf_n regularizedTransportCost h ε c (μs n) (νs n) (Ps n) (lbs n)`,
by the joint lower semicontinuity of the penalty (§0.3). Under both hypotheses, prove convergence
of the values, and, for `ε > 0`, strictly convex `h` and finite limit value, weak convergence of
optimal couplings of the problems with data `(μs n, νs n, Ps n)` to the unique optimal coupling
of the limit problem. The two hypotheses are kept as separate statements, as in
OptimalTransport §1.6.

*Needs:* §0.3, §1.1, §1.2; OptimalTransport §1.3, §1.4; Tau Ceti
`TauCeti.le_liminf_lintegral_of_tendsto_probabilityMeasure`.

### Examples

The two-point sparsity example; the two-point example with the cost `−x y`, whose value is
negative; the two-point example with an infinite cost; the reference-dependence example; the
bridge to the entropic transport cost.

### Dependencies

§§1.1–1.4 use §0.2, §0.3 and OptimalTransport §0.1, §1.1, §1.3, §1.4, §13.1.

## Layer 2: duality and potentials

Throughout §§2.1–2.4, `X` and `Y` are measurable spaces, `μ` and `ν` are
probability measures, `P = μ ⊗ ν`, `ε > 0`, and the cost `c : X × Y → ℝ` is measurable with
`|c| ≤ M` for a real constant `M`. In the primal problem the cost is coerced to `EReal`, with any
lower bound `lb`, for instance the constants `lb.fst = −M`, `lb.snd = 0`; the primal value
`regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb` is written `C_ε`, and the
cost of a coupling is the Bochner integral of `c` (§1.1). Di Marino–Gerolin assume
`h(1) = h'(1) = 0`, which makes `h` nonnegative. Their statements are cited below for a
regular `h` with any value of `h'(1)`: replacing `h` by `h − h'(1)(t − 1)` changes neither the
primal problem nor its optimal coupling, and shifts `φ ⊕ ψ` by the constant `ε h'(1)`. Only the continuity of the
transform (§2.2) and the connected-support theorem (§2.4) use a topology; they take `X` and `Y`
Polish with their Borel σ-algebras.

### 2.1 The dual value and weak duality

Define `TauCeti.regularizedDualValue` (Pinned conventions) for bounded measurable potentials and
superlinear `h`. Prove: invariance under the gauge `(φ + a, ψ − a)`; dependence only on the
almost-everywhere classes of `φ` and `ψ`; and, for a nonnegative cost, the bridge
`regularizedDualValue klFun ε c μ ν φ ψ = entropicDualValue (ENNReal.ofReal ∘ c) ε μ ν φ ψ`. Prove
weak duality in `EReal`: for every coupling `π`,
`(regularizedDualValue h ε c μ ν φ ψ : EReal) ≤ planCostBddBelow π hπ lb + ε * densityPenalty h π (μ.prod ν)`,
so that the dual value is at most `C_ε`.
When `h` is also strictly convex, prove the equality case: for a coupling `π` of finite penalty,
equality holds exactly when `π = (μ.prod ν).withDensity ((h*)' ∘ ((φ ⊕ ψ − c)/ε))` (Di
Marino–Gerolin, Proposition 3.5, p. 7). The dual value can be negative, as the value can (Check of
§1.1). The proof integrates the Fenchel–Young inequality of §0.1 against `μ ⊗ ν`.

*Needs:* §§0.1–0.2, §1.1; OptimalTransport §2.1, §13.3; Tau Ceti
`TauCeti.kantorovichDualValue` and `TauCeti.entropicDualValue`.

### 2.2 The (c, ε, h)-transform

Define, for `φ : X → ℝ`,
`TauCeti.regularizedTransform h ε c μ φ y = sInf {t : ℝ | 1 ≤ ∫ x, penaltyConjDeriv h ((φ x + t − c (x, y)) / ε) ∂μ}`,
a function `Y → ℝ`: the least `t` at which `F_y(t) = ∫ (h*)'((φ x + t − c(x, y))/ε) dμ(x)` reaches
`1`. The transform in the other variable, of `ψ : Y → ℝ`, is the same definition for the swapped
cost, `regularizedTransform h ε (c ∘ Prod.swap) ν ψ : X → ℝ`; there is no second definition.

For regular `h` and bounded measurable `φ`, prove: `F_y` is continuous and nondecreasing in `t`,
strictly increasing where it is positive, with limits `0` and `∞`, so the equation `F_y(t) = 1`
has a unique root and the transform at `y` is that root: `F_y(t) = 1` exactly when `t` is the
transform at `y`. Prove that the transform depends only on the `μ`-almost-everywhere class of `φ`;
this holds for every `h`, `ε` and `c`, since `φ` enters only through integrals against `μ`. For
regular `h` and bounded measurable `φ`, prove further: the transform is measurable and bounded,
with oscillation at most `2M` (Di Marino–Gerolin, Lemma 3.1(i), p. 5), and more generally
`|ψ(y) − ψ(y')| ≤ sup_x |c(x, y) − c(x, y')|` for a transform `ψ` (their Lemma 3.1(ii)), so that,
for `Y` Polish with a compatible metric, it is `L`-Lipschitz when `c` is `L`-Lipschitz in `y`
uniformly in `x`;
for fixed `φ` it is the unique maximizer of `ψ ↦ regularizedDualValue h ε c μ ν φ ψ` up to
`ν`-null sets (their Lemma 3.2, p. 6); the measure `(μ ⊗ ν).withDensity ((h*)' ∘ ((φ ⊕ ψ − c)/ε))`
with `ψ` the transform of `φ` has second marginal `ν`; any bounded measurable pair can be replaced
by a pair of transforms, `φ'` the transform in `x` of a translate `ψ + a` and `ψ'` the
transform of `φ'`, with at least the same dual value and with `φ' − ε h'(1)/2` and `ψ' − ε h'(1)/2` bounded by `2M` (their
Lemma 3.3, p. 6: choose `a` so that the range of `φ'` is centred at `ε h'(1)/2`; the marginal
equation at `y` forces `sup_x (φ'(x) + ψ'(y) − c(x, y)) ≥ ε h'(1)` and
`inf_x (φ'(x) + ψ'(y) − c(x, y)) ≤ ε h'(1)`, since `(h*)' < 1` on `(−∞, h'(1))` and `(h*)' > 1` on
`(h'(1), ∞)`); for `X`, `Y` Polish, the transform is continuous when `y ↦ c(x, y)` is continuous
for every `x`, by dominated convergence in `F_y` and strict monotonicity at the root; and it is
continuous under bounded almost-everywhere convergence: if `sup_n ‖φ_n‖_∞ < ∞`, `φ_n → φ`
`μ`-almost everywhere and `φ` is bounded measurable, the transforms of `φ_n` converge to the
transform of `φ` at every `y`, by bounded convergence in the defining equation and uniqueness of
the root. In particular the graph of the transform is closed under bounded almost-everywhere
convergence. Compactness of the transform, which only the Sinkhorn algorithm uses, is in §4.2.
Di Marino–Gerolin's standing hypotheses on `h` (convex, superlinear, `C¹` on `(0, ∞)`) omit strict
convexity, which their use of `(h*)'` needs; regularity is the hypothesis here.

*Needs:* §0.1, §2.1.

**Checks.**

* For `klFun` the transform is `ψ(y) = −ε log ∫ exp((φ(x) − c(x, y))/ε) dμ(x)`, the soft
  `c`-transform of entropic transport.
* For `quadPenalty` the transform solves `∫ max (1 + (φ(x) + t − c(x, y))/ε) 0 dμ(x) = 1`; for
  `μ = (δ₀ + δ₁)/2`, `φ ≡ 0`, `c(·, y) = (0, 1)` and `ε = 1/4`, the root is `t = 1/4`: the terms are
  `max (1 + 4t) 0 = 2` and `max (4t − 3) 0 = 0`.

### 2.3 Strong duality and dual attainment for bounded costs

For regular `h`, prove: `C_ε.toReal = ⨆ (φ, ψ), regularizedDualValue h ε c μ ν φ ψ` over bounded
measurable pairs; the supremum is attained by a bounded pair; the optimal coupling is
`(μ ⊗ ν).withDensity ((h*)' ∘ ((φ ⊕ ψ − c)/ε))` for every maximizing pair; and for a bounded
measurable pair the following are equivalent: it maximizes the dual value; each potential is
almost everywhere the transform of the other; the displayed measure is a coupling of `μ` and `ν`;
the dual value equals the regularized cost (Di Marino–Gerolin, Theorem 3.4, p. 6, for the
existence of a maximizer, and Theorem 3.6, p. 7; Bayraktar–Eckstein–Zhang, Lemmas 2.1 and 2.3,
pp. 7–8, and Yang–Zhang, Proposition 3, p. 5, under their dual-regularity condition, which §2.4
discusses). The existence proof: given a maximizing sequence, apply the improvement of §2.2,
so that the pairs `(φ_n, ψ_n)` are uniformly bounded. By Mazur's lemma in a Hilbert space, Tau
Ceti's `TauCeti.exists_tendsto_sum_smul_of_isBounded_range`, applied in
`WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν)`, finite convex combinations `Σ_i w_{n,i} (φ_{n+i}, ψ_{n+i})` of
the tails converge in `L²`. They are uniformly bounded, and they still form a maximizing sequence:
the dual value is concave, as `h*` is convex, so the dual value of a combination is at least the
infimum of the dual values of the tail. A subsequence converges almost everywhere, and the dual
value is continuous under bounded almost-everywhere convergence, by dominated convergence, so the
limit, made bounded and measurable, is a maximizer. The proof uses no topology on `X` and `Y`. Di
Marino–Gerolin argue instead by weak-* compactness in `L^∞` and weak lower semicontinuity of
`∫ h*((φ ⊕ ψ − c)/ε)`, which needs the duality between `L¹` and `L^∞`, not available in Mathlib;
the compactness of the transform (§4.2) would also give the limit, at a higher cost. Their
Theorem 3.4 also asserts uniqueness of the maximizer; that part is false in general (§2.4) and is
not a target. For a nonnegative cost, the bounded-cost
entropic case is Tau Ceti's `TauCeti.exists_entropicDualValue_eq_toReal_entropicTransportCost`,
which this specializes. The equality case of §2.1 does not say that the displayed measure is a
coupling; the equivalence above does.

*Needs:* §1.2, §2.2; Tau Ceti `TauCeti.exists_tendsto_sum_smul_of_isBounded_range`.

### 2.4 Uniqueness and non-uniqueness of potentials

A regular `h` is differentiable at `1`, and `h'(1)` is its subgradient at `1`. The slope `h'(0)`
(Pinned conventions) lies in `[−∞, h'(1))`, as `h'(0) ≤ h(1) − h(0) < h'(1)` by strict convexity;
`(h*)'` vanishes exactly on `(−∞, h'(0)]`, is strictly increasing on `(h'(0), ∞)`, and
`(h*)'(h'(1)) = 1` (§0.1). Write
`Δ_X(c) = sup_{x, x'} sup_y |c(x, y) − c(x', y)|` and define `Δ_Y(c)` symmetrically; both are at
most `2M`. Prove, under the hypotheses of §2.3:

1. *Full support.* If `ε (h'(1) − h'(0)) > 2 min {Δ_X(c), Δ_Y(c)}`, and in particular if
   `h'(0) = −∞`, the
   optimal coupling `π*` is equivalent to `μ ⊗ ν`, so
   `φ ⊕ ψ = c + ε h'(dπ*/d(μ ⊗ ν))` holds `μ ⊗ ν`-almost everywhere, with `h'` the derivative of
   `h` on `(0, ∞)`, and the potentials are unique.
   This covers `klFun` for every `ε`. The proof, for `Δ_X`: take `φ` to be everywhere the transform
   of `ψ`, so that `|φ(x) − φ(x')| ≤ Δ_X(c)` (§2.2); for `ν`-almost every `y` the equation
   `∫ (h*)'((φ ⊕ ψ − c)(x, y)/ε) dμ(x) = 1` forces the essential supremum over `x` of
   `(φ ⊕ ψ − c)(x, y)` to be at least `ε h'(1)`, since `(h*)' < 1` on `(−∞, h'(1))`; hence
   `(φ ⊕ ψ − c)(x, y) ≥ ε h'(1) − 2Δ_X(c) > ε h'(0)` for every `x`, and the density is positive.
2. *Connected support.* If `X` and `Y` are Polish, `c` is continuous and the support of `μ` or of
   `ν` (Mathlib's `MeasureTheory.Measure.support`) is connected, the potentials are unique. The
   proof: the transforms are continuous (§2.2), so every pair of
   potentials has a continuous version satisfying both marginal equations at every point; for two
   such pairs the densities agree on `spt μ × spt ν`, so `φ ⊕ ψ = φ' ⊕ ψ'` on the relatively open
   set `A` where the density is positive; every `x ∈ spt μ` has some `y ∈ spt ν` with
   `(x, y) ∈ A`, by its marginal equation, so `φ − φ'` is locally constant on `spt μ`, hence
   constant; and every `y ∈ spt ν` has some `x` with `(x, y) ∈ A`.

Item 1 is Yang–Zhang's Proposition 17 (p. 14), with their Proposition 16 (p. 13) for `h'(0) = −∞`,
and item 2 is their Theorem 14 (p. 12). They assume *dual regularity* (their Definition 1, p. 4;
Bayraktar–Eckstein–Zhang, Definition 2.2, p. 7): `h*` is `C¹`, strictly convex on `[t₀ − δ, ∞)`
with `(h*)'(t₀) = 1`, and `(h*)'(t) ≥ t` for large `t`. For regular `h` the first two conditions
hold with `t₀ = h'(1)` and any `δ < h'(1) − h'(0)`, and their proofs use nothing else; the growth condition,
which fails for `powPenalty p` with `p > 2`, serves their existence theory, which §2.3 replaces.
Dual regularity is therefore not defined here.

Prove that uniqueness fails in general, by the two-point example below. The finite description of
the family of all potentials is §3.3.

*Needs:* §0.1, §2.2, §2.3.

**Checks.**

* In the sparse two-point example of §1.1 with `ε < 1/2`, the pairs `φ = (α, β)`,
  `ψ = (ε − α, ε − β)` are potentials exactly when `|α − β| ≤ 1 − 2ε`: the diagonal entries give
  `α + (ε − α) = ε`, and the off-diagonal entries need `max (1 + (φ_i + ψ_j − 1)/ε) 0 = 0`. The dual
  value of each is `ε/2`, the primal value. With `ε = 3/10`, `(α, β) = (0, 1/2)` violates the
  bound, and its density puts mass `1/12` off the diagonal.
* In the same example `Δ_X(c) = Δ_Y(c) = 1`, `h'(0) = −1` and `h'(1) = 0`, so item 1 gives full support and
  unique potentials for `ε > 2`. The optimal coupling has full support exactly for `ε > 1/2`: the
  condition of item 1 is sufficient, not necessary.
* For `klFun` the same problem has unique potentials for every `ε`, as `(h*)' = exp` is positive.
* For `powPenalty 3`, `(h*)'(t) = (1 + 2t)₊^{1/2}`, which is less than `t` for `t > 1 + √2`: it is
  regular but not dual regular, and items 1 and 2 apply to it.

### 2.5 General product references on compact sets

Let `Ω₁`, `Ω₂` be compact metric spaces, `λ₁`, `λ₂` Borel probability measures with supports `Ω₁` and
`Ω₂`, `c` continuous on `Ω₁ × Ω₂`, `ε > 0`, `h` a superlinear penalty function, and `μ_i ≪ λ_i`
probability measures with `∫ h(dμ_i/dλ_i) dλ_i < ∞`. Prove Lorenz–Mahler's Theorem 3.1 (p. 8) with
`P = λ₁ ⊗ λ₂`: the regularized cost of the coerced cost equals
`sup_{α_i ∈ C(Ω_i)} ∫ α₁ dμ₁ + ∫ α₂ dμ₂ − ε ∫ h*((α₁ ⊕ α₂ − c)/ε) d(λ₁ ⊗ λ₂)`, and the primal
problem has a minimizer when this value is finite. The source takes compact subsets of `ℝⁿ` and
finite measures `λ_i`; its proof uses only compactness, and here the `λ_i` are probability
measures (Conventions, item 1). The integrability hypothesis of the source on the conjugate holds
automatically here, as `c` is bounded and `h*` is finite and continuous. The supremum over
continuous functions is not claimed to be attained (their Remark 3.3, p. 9).

The proof is Fenchel–Rockafellar duality in `C(Ω₁) × C(Ω₂)`, for
`F(α₁, α₂) = −∫ α₁ dμ₁ − ∫ α₂ dμ₂`, the map `(α₁, α₂) ↦ α₁ ⊕ α₂` into `C(Ω₁ × Ω₂)`, and
`G(u) = ε ∫ h*((u − c)/ε) d(λ₁ ⊗ λ₂)`, which is finite and continuous. The dual optimizer is a
continuous linear functional `ℓ` on `C(Ω₁ × Ω₂)`, and three facts identify the dual problem with
the regularized transport problem. The conjugate `G*(ℓ)` is `∞` unless `ℓ` is positive, because
`h*` is nondecreasing and so `G(−t u) ≤ G(0)` for `u ≥ 0` and `t ≥ 0`. A positive `ℓ` is
integration against a finite measure `π`, by the Riesz–Markov–Kakutani theorem. The conjugate
of `F` forces the marginals of `π` to be `μ₁` and `μ₂`, so that `π` is a probability measure. And
for such `π`, `G*(π) = ∫ c dπ + ε densityPenalty h π (λ₁ ⊗ λ₂)`, by the variational formula over
continuous functions (§0.3).

For the powers, on compact subsets of `ℝⁿ` as in the source, with the regularizer
`(1/p) ∫ (dπ/dλ)^p dλ` with weight `γ`, `p > 1` and `dμ_i/dλ_i ∈ L^p(λ_i)` bounded below by a
positive constant (their Assumption 3.6, p. 10, whose lower bound on `c` is automatic for a
continuous cost on a compact set), prove their Proposition 3.12 (p. 13): the relaxed problem
`(P†)` (p. 11), the negative of the dual rescaled and posed over `L¹(λ₁) × L¹(λ₂)`, has a
solution; and, for `p ≥ 2`, their Theorem 3.13 (p. 13): every such solution lies in `L^q(λ_i)`,
`1/p + 1/q = 1`, has bounded negative parts, and gives the optimal density
`((α₁ ⊕ α₂ − c)/γ)₊^{q−1}`. Prove that the optimal value of `(P†)` corresponds to the dual value
over continuous functions — it is at least that value because continuous functions are
admissible, and at most the primal value by weak duality for `L¹` potentials — so that its
solutions are dual optimizers. On couplings this regularizer differs from
`ε densityPenalty (powPenalty p) · (λ₁ ⊗ λ₂)` with `ε = (p − 1)γ` by a constant.

*Needs:* §0.3, §1.1, §1.3; Mathlib `ContinuousMap`, `MeasureTheory.Lp`, `RealRMK.rieszMeasure`
and `RealRMK.integral_rieszMeasure`; Tau Ceti `TauCeti.fenchelRockafellar_of_continuousAt`.

### Examples

The two-point family of potentials; the full-support threshold on two points; the soft
`c`-transform as the entropic case of the `(c, ε, h)`-transform; the bridge to the entropic dual
value.

### Dependencies

§§2.1–2.4 use §0.1, §0.2, §1.1, §1.2, OptimalTransport §2.1, §13.3, and Tau Ceti's Mazur lemma
(§2.3). §2.5 uses §0.3, §1.1, §1.3
and Tau Ceti's Fenchel–Rockafellar theorem.

## Layer 3: finite spaces

### 3.1 The finite problem

For finite types `X`, `Y`, real weights `a : X → ℝ`, `b : Y → ℝ`, a real matrix `C`, `ε : ℝ≥0`
and `h : ℝ → ℝ`, define the objective
`TauCeti.Matrix.regularizedObjective h ε C a b π = ∑ i, ∑ j, C i j * π i j + ε * ∑ i, ∑ j, a i * b j * h (π i j / (a i * b j))`
and the finite program
`TauCeti.Matrix.regularizedValue h ε C a b = sInf (regularizedObjective h ε C a b '' Matrix.transportPolytope a b)`,
a real number, over Tau Ceti's transportation polytope `{π ≥ 0 : π 1 = a, πᵀ 1 = b}`. The weights
are real vectors, as in Tau Ceti's finite entropic theory (`Matrix.entropicTransportValue C ε a b`),
and not vectors of `ℝ≥0`: positivity `0 < a i`, `0 < b j` and total mass `∑ i, a i = 1`,
`∑ j, b j = 1` are hypotheses of the theorems, written "positive weights of mass `1`" below.
Without them the value is junk and no theorem uses it.

The theorems below take `X`, `Y` with measurable singletons, which the definitions do not need.
For positive weights of mass `1`, `ε > 0` and a strictly convex superlinear penalty function `h`,
prove that the infimum is a minimum, attained at a unique `π*(C)` in the polytope, since the
objective is continuous (as `h` is) and strictly convex on the compact polytope. Prove the bridge:
with `μ = ∑ i, ENNReal.ofReal (a i) • Measure.dirac i`, `ν` defined likewise from `b`, and `c` the
cost `(i, j) ↦ C i j` coerced to `EReal` with any lower bound `lb`, the value is
`(regularizedTransportCost h ε c μ ν (μ.prod ν) lb).toReal`, and the measure of weights `π*(C)` is
the optimal coupling. Prove the bridge to the finite entropic theory: for positive weights of
mass `1`, every `ε` (including `0`) and `π` in the polytope,
`regularizedObjective klFun ε C a b π = Matrix.entropicTransportObjective C ε a b π`, with `ε`
coerced to `ℝ` on the right, so that
`regularizedValue klFun ε C a b = Matrix.entropicTransportValue C ε a b`; the identity is
termwise, `a b klFun(π/(a b)) = π log π − π log (a b) − π + a b`, and the last two terms sum to
`0`. OptimalTransport §13.10 is the bridge between that finite theory and the measure-theoretic
one for relative entropy.

*Needs:* §0.2, §1.1; Mathlib `Finset.sum` and `Matrix`; Tau Ceti `Matrix.transportPolytope`,
`Matrix.entropicTransportObjective` and `Matrix.entropicTransportValue`.

### 3.2 Sums `f ⊕ g` with a prescribed image on a bipartite graph

Let `X`, `Y` be nonempty finite types, `w` a real matrix on `X × Y` with nonzero entries, `C` a
real matrix, `ε > 0`, `s₀ ∈ [−∞, ∞)`, and `θ : ℝ → ℝ` a function that vanishes exactly on
`(−∞, s₀]` and is injective on `(s₀, ∞)`. For a real matrix `π`, a pair `(f, g)` of real
functions on `X` and `Y` is *admissible* when `π_{ij} = w_{ij} θ((f_i + g_j − C_{ij})/ε)` for all
`i`, `j`. The pair `(i, j)` is *active* when `π_{ij} ≠ 0`, and `G_1, …, G_N` are the connected
components of the bipartite graph on `X ⊔ Y` whose edges are the active pairs, isolated vertices
included. Prove: if `(f, g)` is admissible, the admissible pairs are exactly
`(f + ∑_k α_k 1_{G_k ∩ X}, g − ∑_k α_k 1_{G_k ∩ Y})` with `α ∈ ℝ^N` satisfying
`f_i + g_j + α_{k(i)} − α_{k(j)} ≤ C_{ij} + ε s₀` for the inactive pairs `(i, j)`, where `k(·)` is
the component of a vertex. These `α` form a convex polyhedron that is invariant under adding a
common constant to all `α_k`, the gauge. When `s₀ = −∞` there are no inactive pairs, the graph is
connected, and the admissible pairs are unique up to the gauge. The proof is that of Nutz's
Theorem 3.5 (p. 14) with his Lemma 3.4, which treat `θ(s) = s₊`: on the active pairs
admissibility fixes `f_i + g_j`, because `θ` is injective where it does not vanish, and a function
of the form `f ⊕ g` is determined on a connected set up to the gauge; on the inactive pairs
admissibility says `(f_i + g_j − C_{ij})/ε ≤ s₀`.

*Needs:* Mathlib `SimpleGraph.ConnectedComponent` and `SimpleGraph.Reachable`.

**Checks.**

* For `X = Y = {0, 1}`, `w ≡ 1/4`, `C_{ij} = |i − j|`, `θ(s) = max (1 + s) 0`, `s₀ = −1`,
  `0 < ε < 1/2` and `π` the matrix with entries `1/2` on the diagonal and `0` off it, the pair
  `f = (0, 0)`, `g = (ε, ε)` is admissible, the active pairs are the two diagonal ones, the graph
  has two components, and the polyhedron is `|α₁ − α₂| ≤ 1 − 2ε`.
* With `θ = exp` and `s₀ = −∞` in the same example, every entry of an admissible `π` is nonzero
  and the admissible pairs are `(f + α, g − α)`.

### 3.3 Potentials of the finite problem

In the setting of §3.1 (positive weights of mass `1`, `ε > 0`) with regular `h`, deduce from §2.3, which applies because a finite discrete
space is Polish and a finite cost is bounded: `π*(C)` is the unique `π` in the polytope for which
there are real `f`, `g` with `π_{ij} = a_i b_j (h*)'((f_i + g_j − C_{ij})/ε)` for all `i`, `j`;
and the pairs `(f, g)` with this property are exactly the maximizers of the finite dual
`∑ a_i f_i + ∑ b_j g_j − ε ∑ a_i b_j h*((f_i + g_j − C_{ij})/ε)`, whose maximum is the minimum of
§3.1; they are the potentials of the measure-theoretic problem.

Prove the description of all potentials: by the previous paragraph they are the admissible pairs
of §3.2 for `w = a ⊗ b`, `θ = (h*)'`, `s₀ = h'(0)` and `π = π*(C)`, where `θ` has the required
properties by §0.1; so they form the polyhedron of §3.2, and they are unique when `h'(0) = −∞`.
Yang–Zhang's Corollary 15 (p. 13) is a sufficient condition of the same kind, for a graph of
strongly active pairs.

*Needs:* §0.1, §2.3, §3.1, §3.2.

**Checks.**

* In the two-point example of §1.1 with `ε < 1/2`, the potentials are the pairs of the first Check
  of §3.2, which is the family computed in §2.4.

### 3.4 Dependence on the cost

In the setting of §3.1 (positive weights of mass `1`, `ε > 0`), with `h` strictly convex and
superlinear (differentiability of `h` is not used), prove that `C ↦ regularizedValue h ε C a b` is
concave and differentiable on the space of real matrices, with derivative
`H ↦ ∑_{i,j} π*_{ij}(C) H_{ij}`; that is, its gradient at `C` for the Frobenius inner product is
`π*(C)`, the form of Tau Ceti's `Matrix.hasGradientAt_entropicTransportValue`. The proof is direct. The value is
concave as a minimum of affine functions of `C`. The minimizer depends continuously on `C`, by
uniqueness and compactness. Using `π*(C)` and `π*(C + H)` as competitors gives
`⟨H, π*(C + H)⟩ ≤ V(C + H) − V(C) ≤ ⟨H, π*(C)⟩`, so the remainder is at most
`‖H‖ ‖π*(C + H) − π*(C)‖ = o(‖H‖)`. For `h = klFun` it specializes to the cost derivative of
OptimalTransport §13.4; the marginal derivatives and Sinkhorn divergences of that section stay
there.

*Needs:* §3.1.

**Checks.**

* In the two-point example with `ε ≤ 1/2`, raising the off-diagonal cost leaves the optimizer and
  the value `ε/2` unchanged, and the derivative in the off-diagonal entries is `0`; raising a
  diagonal entry `C_{00}` by `δ` raises the value by `δ/2` to first order.

### 3.5 The finite dual objective

In the setting of §3.1, for a superlinear penalty function `h`, `ε > 0` and `f : X → ℝ`,
`g : Y → ℝ`, define
`TauCeti.Matrix.regularizedDualObjective h ε C a b f g = ∑ i, a i * f i + ∑ j, b j * g j − ε * ∑ i, ∑ j, a i * b j * penaltyConj h ((f i + g j − C i j) / ε)`,
the function whose maximizers §3.3 describes. For positive weights of mass `1`, prove:

- the bridge `regularizedDualObjective h ε C a b f g = regularizedDualValue h ε c μ ν f g`, with
  `μ`, `ν` and `c` as in §3.1;
- invariance under the gauge `(f + s, g − s)`;
- concavity in `(f, g)`, because `h*` is convex (§0.1);
- weak duality: `regularizedDualObjective h ε C a b f g ≤ regularizedObjective h ε C a b π` for
  every `π` in the polytope, by the Fenchel–Young inequality of §0.1;
- for regular `h`: differentiability in `(f, g)`, with partial derivatives
  `a_i (1 − ∑_j b_j (h*)'((f_i + g_j − C_{ij})/ε))` in `f_i` and
  `b_j (1 − ∑_i a_i (h*)'((f_i + g_j − C_{ij})/ε))` in `g_j`; and the equivalence of three
  properties of `(f, g)`: it maximizes the objective; all these partial derivatives vanish; the
  matrix `a_i b_j (h*)'((f_i + g_j − C_{ij})/ε)` is `π*(C)` (§3.3). The maximum is
  `regularizedValue h ε C a b`.

*Needs:* §0.1, §2.1, §3.1, §3.3.

**Checks.**

* In the two-point example of §1.1 with `quadPenalty` and `ε ≤ 1/2`, the pair
  `f = g = (ε/2, ε/2)` has `∑ a_i f_i + ∑ b_j g_j = ε` and
  `∑ a_i b_j h*((f_i + g_j − C_{ij})/ε) = (1/4)(2 · 3/2 − 2 · 1/2) = 1/2`, since `h*(1) = 3/2` on the
  diagonal and `h*(s) = −1/2` for `s ≤ −1` off it. The objective is `ε − ε/2 = ε/2`, the minimum
  of §3.1.
* For `klFun` the objective is
  `∑ a_i f_i + ∑ b_j g_j − ε ∑ a_i b_j (exp((f_i + g_j − C_{ij})/ε) − 1)`, the finite entropic dual.

### Examples

The two-point sparse problem with its polyhedron of potentials; the finite form of the optimality
system for `klFun`, `π_{ij} = a_i b_j exp((f_i + g_j − C_{ij})/ε)`.

### Dependencies

§3.1 and §3.4 use §0.2 and §1.1. §3.2 uses Mathlib. §3.3 uses §0.1, §2.3, §3.1 and §3.2. §3.5 uses
§0.1, §2.1, §3.1 and §3.3.

## Layer 4: the generalized Sinkhorn algorithm

The setting is that of §§2.1–2.4; §4.2 takes `X` and `Y` Polish with their Borel σ-algebras.

### 4.1 Alternating transforms

Define `TauCeti.regularizedSinkhorn h ε c μ ν ψ₀ n`, the sequence of pairs `(φ_n, ψ_n)`, `n ≥ 0`,
obtained from a bounded measurable `ψ₀` by `φ_n = ` the transform of `ψ_n` in the `x` variable and
`ψ_{n+1} = ` the transform of `φ_n` in the `y` variable (§2.2). Write `π_n` for the candidate
`(μ ⊗ ν).withDensity ((h*)' ∘ ((φ ⊕ ψ − c)/ε))` of the pair `(φ_n, ψ_n)` and `π'_n` for that of
`(φ_n, ψ_{n+1})`. Prove that `π_n` has first marginal `μ` and `π'_n` has second marginal `ν`,
exactly; that the dual values are nondecreasing along
`(φ_0, ψ_0), (φ_0, ψ_1), (φ_1, ψ_1), (φ_1, ψ_2), …`; and that every pair after `(φ_0, ψ_0)` can be
normalized by the gauge so that `φ − ε h'(1)/2` and `ψ − ε h'(1)/2` are bounded by `2M`.

*Needs:* §2.1, §2.2.

**Checks.**

* The first marginal of `π_n` is `μ`, whatever `ψ_n` was.
* For `klFun`, `φ_n(x) = −ε log ∫ exp((ψ_n(y) − c(x, y))/ε) dν(y)`.

### 4.2 Convergence for bounded costs

Prove that the dual values converge to the regularized cost; that the normalized potentials are
precompact in `L^p(μ) × L^p(ν)` for every `1 ≤ p < ∞`, by the compactness of the transform, which is
proved here: the transform is a `1`-Lipschitz compact operator from `L^∞(μ)` to `L^p(ν)` for
every `1 ≤ p < ∞` (Di Marino–Gerolin, Proposition D.1, p. 15, whose compactness proof uses Lusin's
theorem on the Polish space `X × Y`, Tau Ceti's
`Measurable.exists_isClosed_measure_sdiff_lt_continuousOn`);
that each of their limit points is a pair of optimal potentials, by the closed graph of the
transform (§2.2) and the uniqueness of the maximizer in each variable; and that the densities of
`π_n` and `π'_n` converge in `L^p(μ ⊗ ν)` to the density of the optimal coupling (Di
Marino–Gerolin, Theorem 4.1, p. 8, with the proof in their Appendix D, pp. 15–17). When the
potentials are unique (§2.4), the normalized potentials converge. Di Marino–Gerolin state
convergence of the potentials without that hypothesis; the target here is the statement above,
whose coupling part follows from the potential part because the optimal coupling is unique and
`(h*)'` is continuous.

*Needs:* §2.3, §2.4, §4.1; Tau Ceti `Measurable.exists_isClosed_measure_sdiff_lt_continuousOn`.

### 4.3 The entropic case

For `klFun` and `ψ₀ = 0`, let `R = (μ.prod ν).withDensity (fun z ↦ ENNReal.ofReal (exp (−c z / ε)))`
be the Gibbs measure. Prove that `π_0, π'_0, π_1, π'_1, …` are the successive half-steps of
proportional fitting started from `R`, fitting the first marginal first, as built in
OptimalTransport §13.7: `π'_n = R.proportionalFitting μ ν (n + 1)` and
`π_n = (R.proportionalFitting μ ν n).fitLaw Prod.fst μ` for every `n`.

*Needs:* §4.1; OptimalTransport §13.7; Tau Ceti `MeasureTheory.Measure.fitLaw` and
`MeasureTheory.Measure.proportionalFitting`.

### Examples

The soft and quadratic transforms on two points; the coincidence with proportional fitting.

### Dependencies

§§4.1–4.2 use §§2.1–2.4. §4.3 uses §4.1 and OptimalTransport §13.7.

## Layer 5: the small-regularization limit

In this layer `h` is a superlinear penalty function, `μ` and `ν` are probability measures, `c` is
a cost with a lower bound `lb`, and `P` is a probability measure on `X × Y`. Write
`C_ε = regularizedTransportCost h ε c μ ν P lb` and `C₀ = transportCostBddBelow c μ ν lb`, its
value at `ε = 0` (§1.1). An *optimal plan* is a coupling of cost `C₀`.

### 5.1 Monotonicity in ε

Prove that `ε ↦ C_ε` is nondecreasing; that it is less than `⊤` for one `ε > 0` exactly when it
is for every `ε > 0`, namely when some coupling has finite cost and finite penalty; that it is
then concave on `(0, ∞)`, as an infimum of affine functions of `ε`; and that
`⨅ ε > 0, C_ε = ⨅ π, ⨅ (hπ : IsCoupling π μ ν), ⨅ (_ : densityPenalty h π P ≠ ∞), planCostBddBelow π hπ lb`,
the infimum of the cost over the couplings of finite penalty, to which `C_ε` converges as
`ε ↓ 0` and which can exceed `C₀`. For relative entropy and a cost with values in `ℝ≥0∞` these are
Tau Ceti's `TauCeti.iInf_entropicTransportCost` and
`TauCeti.tendsto_entropicTransportCost_nhdsGT_zero`.

*Needs:* §1.1.

**Checks.**

* For `μ = ν` uniform on `[0, 1]`, `P = μ ⊗ ν`, `c = 1` off the diagonal and `0` on it, every
  coupling of finite penalty is absolutely continuous with respect to `μ ⊗ ν`, which gives the
  diagonal measure `0`, so `C_ε = 1 > 0 = C₀` for every `ε > 0`, and the optimal coupling is
  `μ ⊗ ν` for every `ε > 0`, which is not an optimal plan.

### 5.2 Recovery of couplings and convergence of values

In this section `P = μ ⊗ ν`. Define two recovery hypotheses, as `Prop`-valued definitions with
the bodies given.

* *Finite-penalty recovery*, for probability measures `μ`, `ν`:
  `TauCeti.FinitePenaltyRecovery h c μ ν lb` is
  `∀ π (hπ : IsCoupling π μ ν), ∀ δ : ℝ, 0 < δ → ∃ σ (hσ : IsCoupling σ μ ν), densityPenalty h σ (μ.prod ν) ≠ ∞ ∧ planCostBddBelow σ hσ lb ≤ planCostBddBelow π hπ lb + δ`.
  Its model is the hypothesis of Tau Ceti's
  `TauCeti.tendsto_entropicTransportCost_transportCost_of_forall_exists`, which is the case of
  relative entropy and of a cost with values in `ℝ≥0∞`.
* *Weak recovery*, for `μ : ProbabilityMeasure X`, `ν : ProbabilityMeasure Y` on Polish spaces
  with their Borel σ-algebras (Conventions, item 5). `TauCeti.WeakRecovery h c μ ν lb` says that for every
  `π : ProbabilityMeasure (X × Y)` coupling `μ` and `ν` there is a sequence
  `σ : ℕ → ProbabilityMeasure (X × Y)` of couplings of `μ` and `ν` with
  `densityPenalty h (σ k) (μ.prod ν) ≠ ∞` for every `k`, `Tendsto σ atTop (𝓝 π)`, and
  `limsup_k planCostBddBelow (σ k) (hσ k) lb ≤ planCostBddBelow π hπ lb`.
  Its model is the field `exists_recovery` of Tau Ceti's `TauCeti.HasRecoveryPlans`, which cannot
  be used here: that structure is for costs with values in `ℝ≥0∞`, along a filter, and has
  neither a lower bound nor the requirement of finite penalty.

Prove that finite-penalty recovery holds exactly when `C_ε → C₀` as `ε ↓ 0`, by §5.1, and that
weak recovery implies it.

The tool is the block approximation (Carlier–Duval–Peyré–Schmitzer; invoked for general `h` by Di
Marino–Gerolin on p. 14). For measurable maps `p : X → ι`, `q : Y → κ` to finite types with
measurable singletons and a coupling `π` of `μ`, `ν`, the block approximation is
`(μ.prod ν).fitLaw (Prod.map p q) (π.map (Prod.map p q))`: on each cell `p⁻¹(i) × q⁻¹(j)` it is
`μ ⊗ ν` rescaled to the mass that `π` gives the cell. Prove
`π.map (Prod.map p q) ≪ (μ.prod ν).map (Prod.map p q)` for every coupling `π`: a cell of
`μ ⊗ ν`-measure `0` has `μ`- or `ν`-measure `0` in one factor, so `π` does not charge it. This is
the hypothesis of Tau Ceti's `TauCeti.IsCoupling.isCoupling_fitLaw_prodMap`, so the block
approximation is a coupling of `μ` and `ν` with the cell masses of `π`, and no statement of this
section carries an absolute-continuity hypothesis. Prove that its penalty is finite,
`densityPenalty h _ (μ.prod ν) ≠ ∞`, for every function `h : ℝ → ℝ`, because its density with
respect to `μ ⊗ ν` takes finitely many values; this needs no hypothesis on `h` and none of
absolute continuity. For relative entropy these facts are Tau Ceti's
`TauCeti.IsCoupling.exists_isCoupling_klDiv_ne_top_map_prodMap_eq`. On Polish spaces, prove that
for every coupling `π` and every sequence `δ_k > 0` tending to `0` there are compact sets `K_k`,
`L_k` with `μ(K_kᶜ) + ν(L_kᶜ) ≤ 1/k` and measurable maps `p_k`, `q_k` to finite types such that
each cell `p_k⁻¹(i) × q_k⁻¹(j)` meeting `K_k × L_k` has diameter at most `δ_k`; and that the
block approximations of `π` for such maps converge weakly to `π`, by tightness and because a
continuous function is uniformly continuous near a compact set. The maps can be taken to refine
given measurable maps to finite types.

Prove recovery in two regimes:

1. *Partition cells.* For a real cost such that for every `η > 0` there are measurable maps `p`,
   `q` to finite types with `c (x, y) ≤ c (x', y') + η` whenever `p x = p x'` and `q y = q y'`,
   the hypothesis of Tau Ceti's `TauCeti.tendsto_entropicTransportCost_transportCost`; such a cost
   is bounded. The block approximation for `p`, `q` has cost within `η` of that of `π`, which
   gives finite-penalty recovery on arbitrary measurable spaces; on Polish spaces, refining the
   maps as above gives weak recovery.
2. *Continuous costs dominated by split terms.* On Polish spaces, for a continuous real cost with
   `|c (x, y)| ≤ a x + b y` for nonnegative `a`, `b` integrable for `μ` and `ν`, prove weak
   recovery, with convergence of the costs. With `δ_k` small enough that `c` varies by at most
   `1/k` on the cells meeting `K_k × L_k`, the costs of `π` and of its block approximation differ
   by at most `1/k` on those cells, and on the others by at most
   `2 M (μ(K_kᶜ) + ν(L_kᶜ)) + 2 ∫ (2a − M)₊ dμ + 2 ∫ (2b − M)₊ dν` for every `M > 0`, as
   `|c| ≤ M + (2a − M)₊ ⊕ (2b − M)₊`. This covers costs of polynomial growth,
   `|c(x, y)| ≤ K(1 + d(x, x₀)^p + d(y, y₀)^p)` with marginals of finite `p`-th moment, for which
   the convergence of the values is Eckstein–Nutz's Proposition 3.1 (p. 9), proved there by another
   approximation; and it covers `c(x, y) = −x · y` with marginals of finite second moment. Strict
   convexity of `h`, a standing assumption of Eckstein–Nutz, is not needed. For a nonnegative
   cost and relative entropy, finite-penalty recovery in this regime is Tau Ceti's
   `TauCeti.IsCoupling.exists_isCoupling_klDiv_ne_top_lintegral_le_of_le_add`.

*Needs:* §0.2, §5.1; OptimalTransport §13.5; Mathlib `MeasureTheory.IsTightMeasureSet`; Tau Ceti
`MeasureTheory.Measure.fitLaw` and `TauCeti.IsCoupling.isCoupling_fitLaw_prodMap`.

**Checks.**

* The cost of the Check of §5.1 is in neither regime: it is not continuous, and for any finite
  partitions of `[0, 1]` some product cell contains both diagonal and off-diagonal points, on
  which it varies by `1`. Finite-penalty recovery fails for it: the diagonal coupling has cost
  `0` and every coupling of finite penalty has cost `1`.

### 5.3 Optimality of limit couplings

On Polish spaces, let `c` be lower semicontinuous. Prove that if `C_ε → C₀ < ⊤` as `ε ↓ 0`, every
weak cluster point, as `ε ↓ 0`, of couplings `π_ε` optimal for `C_ε` is an optimal plan, by the
lower semicontinuity of the cost on the coupling set (§1.3); for relative entropy
and a cost with values in `ℝ≥0∞` this is Tau Ceti's
`TauCeti.isOptimalCoupling_of_tendsto_of_entropicTransportCost`. For `P = μ ⊗ ν` and under weak
recovery (§5.2), prove that for every sequence `ε_n ↓ 0` the functionals
`π ↦ planCostBddBelow π hπ lb + ε_n * densityPenalty h π (μ.prod ν)` on the compact space
`Coupling μ ν` Γ-converge to `π ↦ planCostBddBelow π hπ lb`, in the sense of Tau Ceti's
`TauCeti.TendstoGamma`, which is stated for sequences of functionals: the lower bound is the lower semicontinuity of the cost, and a recovery
sequence for `π` is `σ_{k(n)}` with `k(n) → ∞` slowly enough that
`ε_n densityPenalty h σ_{k(n)} (μ.prod ν) → 0`. Convergence of the values alone does not give
Γ-convergence (Check). Di Marino–Gerolin's Proposition 3.8 (p. 7, the sentence after its item (b),
with the proof on p. 14) states the convergence of the optimal couplings for bounded costs, with
no continuity hypothesis; in that generality this sentence is false, by the Check of §5.1, where
`π_ε = μ ⊗ ν` for every `ε`. The value statement of that proposition, its item (a), concerns the
debiased value and holds in that example.

*Needs:* §1.3, §5.2; OptimalTransport §1.3, §10.6; Tau Ceti `TauCeti.TendstoGamma` and
`TauCeti.Coupling`.

**Checks.**

* Let `μ = ν` be uniform on `[0, 1]`, `Q = [0, 1/2]² ∪ [1/2, 1]²`, and `c = 0` on `Q`, `c = 1/2` on
  the antidiagonal `{y = 1 − x}` outside `Q`, and `c = 1` elsewhere. The cost is lower
  semicontinuous, and `C_ε → C₀ = 0`, because the coupling with density `2 · 1_Q` has cost `0` and
  finite penalty. The antidiagonal coupling `σ` has cost `1/2`, but couplings `σ_k` of finite
  penalty converging weakly to `σ` have `σ_k(Q) → 0` and give the antidiagonal measure `0`, so
  their costs tend to `1`: finite-penalty recovery holds and weak recovery fails.

### 5.4 Selection and first-order behaviour

On Polish spaces, let `c` be lower semicontinuous, `C₀ < ⊤`, `h` strictly convex, and suppose some
optimal plan `σ` has `densityPenalty h σ P < ∞`. Prove:

1. `C₀ ≤ C_ε ≤ C₀ + ε densityPenalty h σ P`;
2. among optimal plans there is exactly one, `π°`, of least penalty `densityPenalty h π° P`;
3. the couplings `π_ε` optimal for `C_ε` converge weakly to `π°`, and
   `densityPenalty h π_ε P → densityPenalty h π° P`;
4. the densities `dπ_ε/dP` converge to `dπ°/dP` in `L¹(P)`, so `π_ε → π°` in total variation;
5. `(C_ε − C₀)/ε → densityPenalty h π° P`.

Prove also Eckstein–Nutz's Proposition A.1 (p. 27): `C_ε − C₀ = O(ε)` exactly when some optimal
plan has finite penalty. The proof of 3: `∫ c dπ_ε ≥ C₀` and 1 give
`densityPenalty h π_ε P ≤ densityPenalty h π P` for every optimal `π`; cluster points are optimal
(§5.3) with penalty at most the least one, hence equal `π°` by 2 and lower semicontinuity. The
proof of 4: the midpoints `(π_ε + π°)/2` converge weakly to `π°`, so by lower semicontinuity and 3
the convexity gaps `∫ [h(ρ_ε)/2 + h(ρ°)/2 − h((ρ_ε + ρ°)/2)] dP` tend to `0`, where `ρ_ε`, `ρ°` are
the densities; by strict convexity of `h` this forces `ρ_ε → ρ°` in `P`-measure, because for fixed
`b` the gap `h(a)/2 + h(b)/2 − h((a + b)/2)` is nondecreasing in `|a − b|` and positive for
`a ≠ b`; and the densities are uniformly integrable (§0.2), as their penalties are bounded, so
Vitali's theorem gives convergence in `L¹(P)`. For relative entropy on arbitrary measurable
spaces, the corresponding statement is OptimalTransport §13.5, item 3, which this specializes only
on Polish spaces.

*Needs:* §0.2, §0.3, §1.2, §1.3, §5.3; Mathlib
`MeasureTheory.tendsto_Lp_finite_of_tendstoInMeasure`.

**Checks.**

* In the two-point example of §1.1, `π° = (δ_{(0,0)} + δ_{(1,1)})/2` with penalty `1/2`, and
  `C_ε = ε/2 = C₀ + ε densityPenalty h π° P` exactly for `ε ≤ 1/2`: the regularized optimizer is
  the unregularized one for small `ε`. For `klFun` the optimizer has full support for every
  `ε > 0` and is never optimal for `C₀`.

### 5.5 Block products

§§5.5–5.7 make the limit quantitative: they bound `C_ε − C₀` by a power of `ε`. The reference is
`P = μ ⊗ ν`. The tool is a coupling that is a product on each cell of a finite partition, whose
penalty is bounded in terms of the number of cells.

Let `X`, `Y` be measurable spaces, `μ`, `ν` probability measures, `σ` a coupling of `μ`, `ν`, and
`C : κ → Set (X × Y)` a finite measurable partition of `X × Y`: `κ` is a finite type, the cells
are measurable and pairwise disjoint, and their union is the whole space. Define the *block product*
`TauCeti.blockProduct σ C = ∑ k, σ (C k) • ((cond σ (C k)).map Prod.fst).prod ((cond σ (C k)).map Prod.snd)`,
with Mathlib's `ProbabilityTheory.cond`: on each cell, `σ` is replaced by the product of the two
marginals of its conditional law. A cell of measure `0` contributes `0`. Write
`w_k = σ(C_k)` and
`I_h(w) = ∑_k (w_k² h(1/w_k) + w_k (1 − w_k) h(0))`,
in which a term with `w_k = 0` vanishes. `I_h(w)` is the penalty, against `w ⊗ w`, of the
diagonal coupling of the probability vector `w` with itself. Prove, for a penalty function `h`:

- `blockProduct σ C` is a coupling of `μ` and `ν`;
- `densityPenalty h (blockProduct σ C) (μ.prod ν) ≤ ENNReal.ofReal (I_h(w))`. On `κ × κ × X × Y`
  the measure `∑_k w_k δ_{(k,k)} ⊗ α_k ⊗ β_k`, with `α_k`, `β_k` the marginals of `cond σ (C k)`,
  has density `1_{k=l}/w_k` against `∑_{k,l} w_k w_l δ_{(k,l)} ⊗ α_k ⊗ β_l`, so its penalty is
  `I_h(w)`; the images of the two measures on `X × Y` are the block product and `μ ⊗ ν`, and
  the penalty does not increase under images (§0.3);
- with `K` the number of cells of positive measure: `I_h(w) = (K − 1)/2` for `quadPenalty`;
  `I_h(w) = ∑_k w_k log(1/w_k) ≤ log K` for `klFun`; and
  `I_h(w) = (∑_{w_k > 0} w_k^{2−p} − 1)/(p(p − 1))` for `powPenalty p`, which is at most
  `(K^{p−1} − 1)/(p(p − 1))` when `1 < p ≤ 2`;
- for a finite measurable partition of `Y` given by its cell map, a measurable `q : Y → ι` into a
  finite type `ι` with measurable singletons, with cells `B j = q ⁻¹' {j}`, and for the cells
  `X ×ˢ B j` of `X × Y`, the block product is
  `(μ.prod ν).fitLaw (Prod.map id q) (σ.map (Prod.map id q))`, the block approximation of §5.2
  taken in the second variable only, and its weights are `w_j = ν(B_j)`. A partition of `Y` is
  given by its cell map `q` wherever it occurs in §§5.5–5.6; the family `B` is not a separate
  datum.

Eckstein–Nutz's Lemma 2.3(i) (p. 8) is the bound `φ(K)` for penalties `t φ(t)` with `φ`
concave and nondecreasing, for couplings with a marginal supported on `K` points; `I_h(w)` is
its exact form, with no condition on `h`.

*Needs:* §0.2, §0.3, §5.2; Mathlib `ProbabilityTheory.cond`; Tau Ceti
`MeasureTheory.Measure.fitLaw`.

**Checks.**

* For one cell, the block product is `μ ⊗ ν` and `I_h(w) = h(1) = 0`.
* In the two-point example of §1.1, the diagonal coupling with the cells `{(0,0)}`, `{(1,1)}` and
  their complement is its own block product, with `w = (1/2, 1/2, 0)`. Its penalty for
  `quadPenalty` is `1/2 = (2 − 1)/2`: the bound is attained.
* For `powPenalty 3` and `w = (η, 1 − η)`, `I_h(w) = (η^{−1} + (1 − η)^{−1} − 1)/6`, unbounded
  as `η ↓ 0`: for `p > 2` no bound depends on `K` alone.

### 5.6 Rates for costs that are Lipschitz in one variable

Let `X` be a measurable space, `Y` a Polish space with a compatible metric, `P = μ ⊗ ν`, and
`c : X × Y → ℝ` measurable, with a lower bound `lb`, such that
`|c(x, y) − c(x, y')| ≤ L dist(y, y')` for all `x`, `y`, `y'`. Let `B j = q ⁻¹' {j}` be a finite
measurable partition of `Y`, given by its cell map `q : Y → ι` as in §5.5, whose cells of
positive `ν`-measure have diameter at most `δ`
(`Bornology.IsBounded (B j) ∧ Metric.diam (B j) ≤ δ`), with weights `w_j = ν(B_j)`. Prove, for every `ε ≥ 0`,
`C_ε ≤ C₀ + L δ + ε I_h(w)`.
For a coupling `σ` of finite cost, the block product of `σ` for the cells `X ×ˢ B j` has cost at
most `∫ c dσ + L δ`: the measure `∑_j σ|_{X × B_j}(dx, dy) ⊗ cond ν (B j)(dy')` on `X × Y × Y`
has the marginals `σ` in `(x, y)` and the block product in `(x, y')`, and is carried by
`{dist(y, y') ≤ δ}`. Then §5.5 bounds the penalty, and the infimum over `σ` gives the claim.

Prove the rates. Suppose that for every `δ ∈ (0, δ₀]` there is such a partition with at most
`A δ^{−d}` cells of positive measure, for constants `A > 0` and `d > 0`. Then:

- `quadPenalty`: `C_ε ≤ C₀ + (L + A/2) ε^{1/(d+1)}` for `0 < ε ≤ δ₀^{d+1}`, with
  `δ = ε^{1/(d+1)}`;
- `powPenalty p` with `1 < p ≤ 2`: `C_ε ≤ C₀ + (L + A^{p−1}/(p(p − 1))) ε^{1/((p−1)d+1)}` for
  `0 < ε ≤ δ₀^{(p−1)d+1}`;
- `klFun`: `C_ε ≤ C₀ + d ε log(1/ε) + (L + log A) ε` for `0 < ε ≤ δ₀`, with `δ = ε`.

Prove the hypothesis for `ν` carried by a cube `[−R, R]^d` of `EuclideanSpace ℝ (Fin d)` with
`R > 0` and `d ≥ 1`, for `A = (4R√d)^d` and `δ₀ = 2R√d`: the `m^d` subcubes of side `2R/m` have
diameter `2R√d/m`, and `m = ⌈2R√d/δ⌉ ≤ 4R√d/δ`. Both conditions are assumed because without
them the statement is empty: for `R = 0` or `d = 0` the constant `δ₀` is `0`, and there is no
`δ ∈ (0, δ₀]`.

These are Eckstein–Nutz's Theorem 3.3 (p. 11) and Example 3.4, in which the hypothesis on `ν` is
a rate `n^{−1/d}` of approximation in `W_p` by measures on `n` points and the cost satisfies the
condition `(A_L)` of §10.1; the exponents are the same. Only one marginal carries a hypothesis
(their Remark 3.5, p. 12). With the roles of `X` and `Y` exchanged the same holds for a cost that
is Lipschitz in `x`.

*Needs:* §1.1, §5.5; Mathlib `Metric.diam` and `EuclideanSpace`.

**Checks.**

* `Y = [0, 1]`: the intervals of length `1/⌈1/δ⌉` give at most `2 δ^{−1}` cells for `δ ≤ 1`, so
  `A = 2`, `d = 1` and, for `quadPenalty`, `C_ε ≤ C₀ + (L + 1) ε^{1/2}`.
* For `ν = δ_{y₀}` the partition `{y₀}`, `Y \ {y₀}` has one cell of positive measure, of diameter
  `0`, and the bound reads `C_ε ≤ C₀`: the only coupling is the product, of penalty `0`.

### 5.7 Rate for the quadratic cost

Let `E = EuclideanSpace ℝ (Fin d)` with `d ≥ 1`, let `μ`, `ν` be probability measures on `E`
with finite second moments, `P = μ ⊗ ν`, and `c(x, y) = ‖x − y‖²/2`, with the lower bound `0`.
The metric of `E × E` is Euclidean (Pinned conventions). Prove:

1. *Block products move the quadratic cost to second order.* For a coupling `σ` and a finite
   measurable partition `C` of `E × E` whose cells of positive `σ`-measure have diameter at most
   `δ`, `|∫ c d(blockProduct σ C) − ∫ c dσ| ≤ δ²/4`. Both couplings have the marginals `μ`, `ν`,
   so the difference is `∑_k w_k ∫ (x − m_k) · (y − n_k) d(cond σ (C k))`, with `(m_k, n_k)` the
   mean of `cond σ (C k)`. It is at most half the sum of the variances, and the variance of a law
   carried by a set of diameter `δ` is at most `δ²/2`. Hence
   `C_ε ≤ ∫ c dσ + δ²/4 + ε I_h(w)`.
2. *Optimal plans are carried by Lipschitz graphs.* An optimal plan `π₀` exists
   (OptimalTransport §1.5) and is carried by a measurable set `Γ` with
   `⟨x' − x, y' − y⟩ ≥ 0` for all `(x, y), (x', y') ∈ Γ` (OptimalTransport §2.7). In the
   coordinates `u = (x + y)/√2`, `v = (x − y)/√2` this reads `‖v' − v‖ ≤ ‖u' − u‖`, so
   `‖(x', y') − (x, y)‖ ≤ √2 ‖u' − u‖` on `Γ` (Eckstein–Nutz, Lemma 3.13, p. 18).
3. *The bound.* Let `μ` and `ν` be carried by `Metric.closedBall 0 R`. Then `‖u‖ ≤ √2 R` on
   `Γ`. For an integer `m ≥ 1`, the `m^d` subcubes of side `2√2R/m` of the cube
   `[−√2R, √2R]^d` in the `u` coordinates cut `Γ` into at most `m^d` cells of diameter at most
   `4√d R/m`. So, by 1 for `σ = π₀`, `C_ε ≤ C₀ + 4dR²/m² + ε I_h(w)`, with at most `m^d`
   weights.
4. *Rates*, for `0 < ε ≤ 1`:
   `quadPenalty`: `C_ε ≤ C₀ + (4dR² + 2^{d−1}) ε^{2/(d+2)}`, with `m = ⌈ε^{−1/(d+2)}⌉`;
   `powPenalty p` with `1 < p ≤ 2`:
   `C_ε ≤ C₀ + (4dR² + 2^{d(p−1)}/(p(p − 1))) ε^{2/((p−1)d+2)}`, with `m = ⌈ε^{−1/((p−1)d+2)}⌉`;
   `klFun`: `C_ε ≤ C₀ + (d/2) ε log(1/ε) + (4dR² + d log 2) ε`, with `m = ⌈ε^{−1/2}⌉`.

The exponents are those of Eckstein–Nutz's Theorem 3.8 (p. 14) and Corollary 3.14 (p. 19), who
assume moments of order greater than `2` and no bound on the supports. Their proof quantizes
the optimal plan in `W₂` and uses that optimal quantizers are conditional means (their
Lemma 3.9, p. 15). Here the conditional means on the cells of a partition give the same
cancellation of the first-order term, which is item 1. The exponent `2/(d+2)` improves on the
`1/(d+1)` of §5.6, and that improvement is special to the quadratic cost (Statements that must
not enter the library).

*Needs:* §1.1, §5.5; OptimalTransport §1.5, §2.7; Mathlib `EuclideanSpace` and
`ProbabilityTheory.variance`.

**Checks.**

* For `μ = ν = δ₀`, `R = 0` and `C_ε = C₀ = 0`.
* In item 1, a single cell gives the product coupling, and
  `∫ c d(μ ⊗ ν) − ∫ c dσ = ∫ (x − m) · (y − n) dσ` is the covariance of the coupling. For
  `σ = (id, id)_# μ` with `μ` uniform on `{−1, 1} ⊂ ℝ` it is `1`, while the support
  `{(−1, −1), (1, 1)}` has diameter `δ = 2√2` and `δ²/4 = 2`.
* For `d = 1` and `R = 1` the rate for `quadPenalty` reads `C_ε ≤ C₀ + 5 ε^{2/3}`.

### Examples

The two-point example, where quadratic regularization is exact below `ε = 1/2`; the diagonal
counterexample, where regularization never reaches `C₀`; the antidiagonal example, where the
values converge and Γ-convergence fails.

### Dependencies

§5.1 uses §1.1. §§5.2–5.4 use §0.2, §0.3, §1.2, §1.3 and OptimalTransport §1.3, §10.6, §13.5.
§5.5 uses §0.2, §0.3 and §5.2. §5.6 uses §1.1 and §5.5. §5.7 uses §1.1, §5.5 and OptimalTransport
§1.5, §2.7.

## Layer 6: quadratic regularization

In this layer `X`, `Y` are Polish probability spaces `(X, μ)`, `(Y, ν)`, and `μ̃`, `ν̃` are probability
measures with `μ ∼ μ̃`, `ν ∼ ν̃`, `dμ/dμ̃ ∈ L²(μ̃)`, `(dμ/dμ̃)⁻¹ ∈ L^∞(μ̃)`, and likewise for `ν`
(Nutz, (2.1), p. 5); `P = μ̃ ⊗ ν̃`. The cost is a measurable `c : X × Y → ℝ` in `L²(P)` with
`c ≥ c₁ ⊕ c₂` for `c₁ ∈ L¹(μ) ∩ L¹(μ̃)` and `c₂ ∈ L¹(ν) ∩ L¹(ν̃)` (Nutz, (2.3), p. 5); coerced to
`EReal`, it has the lower bound `lb` with `lb.fst = c₁` and `lb.snd = c₂`.

The primal value is `C_ε = regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν P lb`.
On couplings, `(ε/2) ‖dπ/dP‖²_{L²(P)} = ε densityPenalty quadPenalty π P + ε/2`, as `π` and `P` are
probability measures, so Nutz's value `inf_π ∫ c dπ + (ε/2) ‖dπ/dP‖²` is `C_ε + ε/2`, with the
same optimal coupling. The dual value, for `f` and `g` integrable for `μ` and `ν`, is
`TauCeti.quadraticDualValue ε c μ ν μ̃ ν̃ f g = (∫ f dμ + ∫ g dν : EReal) − (1/(2ε)) * ∫⁻ z, ENNReal.ofReal ((f z.1 + g z.2 − c z)₊²) ∂P`,
in Nutz's normalization. When `(μ̃, ν̃) = (μ, ν)`, for bounded `f`, `g`, `c` it is
`regularizedDualValue quadPenalty ε c μ ν (f − ε/2) (g − ε/2) + ε/2`, because
`ε h*((u − ε)/ε) = u₊²/(2ε) − ε/2` for `h = quadPenalty`: potentials in Nutz's normalization are
then the potentials of §2.1 shifted by `ε/2` each. For another reference there is no such
identity: `regularizedDualValue` integrates the conjugate against `μ ⊗ ν`, and
`quadraticDualValue` against `μ̃ ⊗ ν̃`.

### 6.1 Projection and duality for square-integrable costs

Define `TauCeti.quadraticDualValue` (above) and prove: invariance under the gauge
`(f + a, g − a)`; dependence only on the almost-everywhere classes of `f` and `g`; the identity
with `regularizedDualValue quadPenalty` stated above, for bounded `f`, `g`, `c` and
`(μ̃, ν̃) = (μ, ν)`; and weak duality,
`quadraticDualValue ε c μ ν μ̃ ν̃ f g ≤ planCostBddBelow π hπ lb + ε * densityPenalty quadPenalty π P + ε/2`
for every coupling `π`, by Young's inequality `s t ≤ s₊²/(2ε) + ε t²/2` for `t ≥ 0`.

Prove Nutz's Theorem 2.2 (p. 7), with the general `ε` of his Remark 2.3 (p. 8): strong duality,
`C_ε + ε/2 = ⨆ (f, g), quadraticDualValue ε c μ ν μ̃ ν̃ f g` over `f ∈ L¹(μ)`, `g ∈ L¹(ν)`,
that is, between `inf_π ∫ c dπ + (ε/2) ‖dπ/dP‖²` and
`sup ∫ f dμ + ∫ g dν − (1/(2ε)) ∫ (f ⊕ g − c)₊² dP`; the unique optimal density is the
`L²(P)`-projection of `−c/ε` onto the closed convex set of coupling densities, characterized by
the variational inequality; there exist measurable potentials, and for measurable `f`, `g` the
following are equivalent: `(f ⊕ g − c)₊/ε` is the optimal density; it is the density of some
coupling; `(f, g)` solves the dual problem; `(f, g)` satisfies the two marginal equations
`∫ (f(x) + g(y) − c(x, y))₊ dν̃(y) = ε (dμ/dμ̃)(x)` and
`∫ (f(x) + g(y) − c(x, y))₊ dμ̃(x) = ε (dν/dν̃)(y)` almost everywhere. The proof of existence
approximates the constraint set by finitely many linear constraints (Nutz, Lemma 5.4, p. 25,
Lemma 5.5, p. 26, Proposition 5.8, p. 28). In the symmetric case `(X, μ, μ̃) = (Y, ν, ν̃)` with
symmetric `c`, prove that the potentials can be taken equal.

*Needs:* §0.2, §1.1, §1.2; Mathlib `MeasureTheory.Lp`,
`exists_norm_eq_iInf_of_complete_convex` and `norm_eq_iInf_iff_real_inner_le_zero`.

**Checks.**

* For `c ≡ 0`, `μ = ν = (1 − λ)δ₀ + λδ₁` and `μ̃ = ν̃` uniform on `{0, 1}`, with `0 < λ ≤ 1/4`, the
  potentials `f = g = (2 − 4λ, −2 + 8λ)` at `ε = 1` give the optimal density `(f ⊕ f)₊`, equal to
  `4 − 8λ`, `4λ`, `4λ` and `0` at `(0, 0)`, `(0, 1)`, `(1, 0)`, `(1, 1)` (Nutz, Example A.1, p. 33),
  the coupling of the Check of §1.1.
* For `X = Y = ℝ^d`, `(μ̃, ν̃) = (μ, ν)` with finite second moments and `c(x, y) = −x · y`, the cost
  is in `L²(P)`, as `∫ |x · y|² d(μ ⊗ ν) ≤ ∫ |x|² dμ ∫ |y|² dν`, and it is bounded below by
  `−|x|²/2 − |y|²/2`, so the layer applies.

### 6.2 Potentials

Prove that one potential determines the other (Nutz, Lemma 2.4, p. 9).

Prove uniqueness under connectedness. Let `c` be continuous on `spt μ × spt ν`, and let `(f, g)`,
`(f', g')` be potentials that are continuous on `spt μ` and `spt ν`, such that every `x ∈ spt μ`
has some `y ∈ spt ν` with `f(x) + g(y) > c(x, y)`, and every `y ∈ spt ν` has some such `x`. If
`spt μ` or `spt ν` is connected, then `f − f'` and `g' − g` are equal to one constant on the
supports. The argument is that of §2.4, item 2: the two continuous densities agree on
`spt μ × spt ν`, so `f ⊕ g = f' ⊕ g'` on the relatively open set where they are positive, and
`f − f'` is locally constant on `spt μ`. Prove that potentials have versions with these properties
when `c(·, y)` and `c(x, ·)` are uniformly continuous, uniformly in the other variable, and either
`(μ̃, ν̃) = (μ, ν)` (Nutz, Lemma 2.5) or the densities `dμ/dμ̃`, `dν/dν̃` and their inverses are
bounded and Lipschitz with `c` bounded and Lipschitz (Nutz, Lemma 2.6): the continuous versions
satisfy the marginal equations of §6.1 at every point of the supports, by continuity of both
sides, and the right sides are positive. Nutz's Theorem 3.7 (p. 16) is the case `X = Y = ℝ^d`
with `μ` equivalent to Lebesgue measure on its support and `c` Lipschitz and differentiable near
`spt μ × spt ν`, when `spt μ` is the closure of its connected interior; its proof goes through
Rademacher's theorem, which this argument does not need.

Prove, for finitely supported marginals and a product reference `μ̃ ⊗ ν̃` with positive weights,
that the family of all potentials is the polytope of Nutz's Theorem 3.5 (p. 14): by §6.1 the
potentials are the admissible pairs of §3.2 for `w = μ̃ ⊗ ν̃`, `θ(s) = s₊`, `s₀ = 0` and `π` the
optimal coupling, and §3.2 describes them.

*Needs:* §3.2, §6.1.

### Dependencies

§6.1 uses §0.2, §1.1 and §1.2. §6.2 uses §3.2 and §6.1.

## Layer 7: path-space formulation

### 7.1 Reduction to the static problem

Let `Ω` be a measurable space, `e : Ω → X × Y` measurable, `R` a probability measure on `Ω`, `ε > 0`,
`h` a superlinear penalty function, `μ`, `ν` probability measures and `c` a cost with a lower bound
`lb`. Define
`TauCeti.dynamicRegularizedTransportCost h ε c R e μ ν lb = ⨅ (Q : Measure Ω) (hQ : IsCoupling (Q.map e) μ ν), planCostBddBelow (Q.map e) hQ lb + ε * densityPenalty h Q R`
in `EReal`: the cost of `Q` is the cost of the coupling `Q.map e`. Prove that it does not depend
on `lb`; that it equals `regularizedTransportCost h ε c μ ν (R.map e) lb`; that `Q ↦ Q.map e`
sends optimal `Q` to optimal couplings; and that for every coupling `π ≪ R.map e`, the measure
`Q_π = R.fitLaw e π`, which is `R` reweighted by `(dπ/d(R.map e)) ∘ e`, has `Q_π.map e = π` and
`densityPenalty h Q_π R = densityPenalty h π (R.map e)`, so that `Q_π` is optimal when `π` is. For
strictly convex `h` and value less than `⊤`, prove that at most one `Q` is optimal, by the
argument of §1.2 on `Ω` (the constraint set `{Q | IsCoupling (Q.map e) μ ν}` is convex and the
cost is affine on it), and that `Q` is optimal exactly when `Q = Q_π` for an optimal coupling
`π`; so an optimal `Q` exists exactly when an optimal coupling does, which §1.3 gives on Polish
`X`, `Y` for a lower semicontinuous cost. The proof of the reduction is the behaviour of the
penalty under images with its equality case (§0.3): every admissible `Q` has objective at least
that of `Q.map e`, and `Q_π` has the same objective as `π`. Prove the bridge to relative entropy:
for `c ≡ 0` and `klFun`, the value at `ε = 1` is the coercion of Tau Ceti's
`TauCeti.dynamicSchroedingerValue R e μ ν`, so that the reduction specializes to
`TauCeti.dynamicSchroedingerValue_eq_schroedingerValue` (OptimalTransport §13.11).

*Needs:* §0.3, §1.1, §1.2; OptimalTransport §13.11; Tau Ceti `MeasureTheory.Measure.fitLaw`,
`TauCeti.dynamicSchroedingerValue` and `TauCeti.schroedingerValue`.

**Checks.**

* For `Ω = X × Y` and `e` the identity, the dynamic problem is the static one.
* The optimal `Q` has density a function of the endpoints only; for relative entropy, the
  factorization `f(X₀) g(X₁)` of that density is a further property of the exponential
  (OptimalTransport §13.11), which does not hold for `quadPenalty`.

### Dependencies

§7.1 uses §0.3, §1.1, §1.2 and OptimalTransport §13.11.

## Layer 8: quadratic regularization on Euclidean space

Layers 8–11 use *Euclidean data*: `E = EuclideanSpace ℝ (Fin d)` with `d ≥ 1` and its Borel
σ-algebra, probability measures `μ`, `ν` on `E` with supports `Ω_μ = μ.support` and
`Ω_ν = ν.support` (`MeasureTheory.Measure.support`), `ε > 0`, and a cost `c : E × E → ℝ`. The
*hypotheses (E)* are González-Sanz–Nutz–Riveros Valdevenito's (PL paper, Assumptions 2.1 and 2.3,
pp. 4–5), which are also González-Sanz–Nutz's (stability paper, Assumptions 2.1 and 2.3,
pp. 5–6):

1. `Ω_μ` is convex and compact, `μ ≪ volume`, and for constants `0 < λ ≤ Λ`,
   `λ ≤ (μ.rnDeriv volume x).toReal ≤ Λ` for `volume`-almost every `x ∈ Ω_μ`;
2. `Ω_ν` is compact;
3. `c` is `L`-Lipschitz, `L > 0`, for the Euclidean norm of `E × E` (Pinned conventions).

The constants `λ`, `Λ`, `L` are those of (E) wherever they appear. Item 1 makes `Ω_μ` of positive
volume, so it has nonempty interior. Write `B_r(x)` for `Metric.ball x r`, `diam` for
`Metric.diam`, and `q_ν(r) = inf_{y ∈ Ω_ν} ν(B_r(y))`. A *ball constant* of `μ` is a
`δ_μ ∈ (0, 1]` with `μ(B_r(x)) ≥ δ_μ min(r^d, 1)` for all `x ∈ Ω_μ` and `r > 0` (PL paper,
Remark 2.2, p. 5). It is a hypothesis of the statements that use it, written as this inequality;
no predicate is introduced.

The sources take the cost on a product of subsets of `ℝ^d` that contain the supports. Here the
cost is a function on all of `E × E`. Nothing is lost: a function that is `L`-Lipschitz on a
subset extends to the whole space with the same constant (`LipschitzOnWith.extend_real`), and the
values of the cost outside `Ω_μ × Ω_ν` change neither the regularized problem nor the potentials
on the supports.

Quadratic regularization here has reference `μ ⊗ ν` and Nutz's normalization: this is Layer 6
with `(μ̃, ν̃) = (μ, ν)`. The value
`QOT_ε(μ, ν) = inf_π ∫ c dπ + (ε/2) ‖dπ/d(μ ⊗ ν)‖²_{L²(μ⊗ν)}` is `C_ε + ε/2`, where
`C_ε = regularizedTransportCost quadPenalty ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb`. The lower
bound can be `lb.fst x = c(0, 0) − L‖x‖` and `lb.snd y = −L‖y‖`, which are integrable when `μ` and
`ν` have finite first moments. The dual objective, for `f ∈ L²(μ)` and `g ∈ L²(ν)`, is
`Γ(f, g) = (quadraticDualValue ε c μ ν μ ν f g).toReal`, that is,
`∫ f dμ + ∫ g dν − (1/(2ε)) ∫ (f ⊕ g − c)₊² d(μ ⊗ ν)`. Potentials in Layers 8–11 are maximizers of
`Γ`, and `π_ε` is the optimal coupling.

### 8.1 Potentials on Euclidean data

For probability measures `μ`, `ν` on `E` with finite second moments, an `L`-Lipschitz cost `c`
and `ε > 0`, prove (González-Sanz–Nutz, stability paper, Proposition 2.2, p. 5, from Layer 6):

- strong duality, `QOT_ε(μ, ν) = sup Γ` over `L²(μ) × L²(ν)`;
- there are potentials `(f, g)` with `L`-Lipschitz versions `f, g : E → ℝ` satisfying the
  first-order conditions `∫ (f(x) + g(y) − c(x, y))₊ dν(y) = ε` for every `x ∈ E` and
  `∫ (f(x) + g(y) − c(x, y))₊ dμ(x) = ε` for every `y ∈ E`. These versions are called the
  potentials from here on;
- `dπ_ε/d(μ ⊗ ν) = (f ⊕ g − c)₊/ε`, `μ ⊗ ν`-almost everywhere;
- `spt π_ε` is the closure of `{(x, y) ∈ Ω_μ × Ω_ν : f(x) + g(y) > c(x, y)}`, because the density
  is continuous;
- for sets `𝒳 ⊇ Ω_μ` and `𝒴 ⊇ Ω_ν` on which `c` is bounded, with `K = sup_{𝒳×𝒴} |c|`: the
  oscillations of `f` on `𝒳` and of `g` on `𝒴` are at most the oscillation of `c` on `𝒳 × 𝒴`,
  hence at most `2K`, and `−5K + ε ≤ f(x) + g(y) ≤ 5K + ε` for `x ∈ 𝒳`, `y ∈ 𝒴` (their (10)).

Under (E), prove further: the potentials are unique up to translation `(f + a, g − a)`, by §6.2
(`Ω_μ` is convex, so it is connected); and a ball constant `δ_μ` exists and `q_ν(r) > 0` for
every `r > 0` (PL paper, Remark 2.2). The first holds because a compact convex set with nonempty
interior satisfies a uniform interior cone condition and the density of `μ` is at least `λ`. The
second holds because `y ↦ ν(B_r(y))` is lower semicontinuous and positive on the compact `Ω_ν`.
The stability paper's (12) writes the support without the closure. That set is relatively open
in `Ω_μ × Ω_ν` and need not be closed.

*Needs:* §6.1, §6.2; Mathlib `MeasureTheory.Measure.support`, `LipschitzWith`, `WithLp`,
`Convex` and `MeasureTheory.Measure.addHaar_ball`.

**Checks.**

* For `c ≡ 0` the potentials are `f = g = ε/2`, `π_ε = μ ⊗ ν`, and
  `Γ(ε/2, ε/2) = ε − ε/2 = ε/2 = QOT_ε(μ, ν)`, as `C_ε = 0`.

### 8.2 The dual gradient

For measurable spaces `X`, `Y`, probability measures `μ`, `ν`, `ε > 0`, a measurable `c` and
functions `f : X → ℝ`, `g : Y → ℝ`, define
`TauCeti.quadraticDualGradient ε c μ ν f g : (X → ℝ) × (Y → ℝ)` as the pair
`x ↦ 1 − (1/ε) ∫ (f(x) + g(y) − c(x, y))₊ dν(y)` and `y ↦ 1 − (1/ε) ∫ (f(x) + g(y) − c(x, y))₊ dμ(x)`
(PL paper, (9), p. 5). For a measurable `c ∈ L²(μ ⊗ ν)`, which Lipschitz costs with marginals of
finite second moment are, prove:

- `Γ` is finite, concave and Fréchet differentiable on `L²(μ) × L²(ν)`, and its gradient is the
  class of `quadraticDualGradient`;
- the quadratic bound
  `0 ≥ Γ(f + u, g + v) − Γ(f, g) − ⟨DΓ(f, g), (u, v)⟩ ≥ −(1/ε) ‖(u, v)‖²` (PL paper, (50), p. 21),
  where `‖(u, v)‖² = ‖u‖²_{L²(μ)} + ‖v‖²_{L²(ν)}`. The first inequality is concavity. The second
  holds because `s ↦ s₊²/2` has a `1`-Lipschitz derivative and
  `‖u ⊕ v‖²_{L²(μ⊗ν)} ≤ 2 ‖(u, v)‖²`;
- the direct sums `{u ⊕ v : (u, v) ∈ L²(μ) × L²(ν)}` form a closed subspace `H` of
  `L²(μ ⊗ ν)` (stability paper, p. 7). For `∫ u dμ = 0` and `∫ v dν = 0`,
  `‖u ⊕ v + a‖²_{L²(μ⊗ν)} = ‖u‖²_{L²(μ)} + ‖v‖²_{L²(ν)} + a²`, so `H` is the isometric image of a
  complete space;
- `Γ(f, g)` depends only on `f ⊕ g`, and the `H`-gradient of `f ⊕ g ↦ Γ(f, g)` has norm at most
  `‖DΓ(f, g)‖` (PL paper, Lemma 3.8, p. 19);
- `DΓ(f, g) = 0` exactly when `(f, g)` satisfies the two first-order conditions almost
  everywhere, so the potentials are the critical points of `Γ`.

*Needs:* §6.1; Mathlib `MeasureTheory.Lp`, `WithLp 2` and `HasFDerivAt`.

**Checks.**

* For `c ≡ 0` and constant `f ⊕ g = s`, both components of the gradient are `1 − s₊/ε`, which
  vanishes exactly at `s = ε`.

### 8.3 A nonlocal Poincaré inequality on convex sets

For a bounded convex measurable `Ω ⊂ E`, `ϱ > 0` and `h ∈ L²(Ω)` with Lebesgue measure, prove
`∫_Ω ∫_Ω (h(x) − h(z))² dz dx ≤ ⌈diam(Ω)/ϱ⌉^{d+2} ∫_Ω ∫_{B_ϱ(x) ∩ Ω} (h(x) − h(z))² dz dx`
(PL paper, Lemma 3.3, p. 11). The proof sets `m = ⌈diam(Ω)/ϱ⌉` and `x_k = x + (k/m)(z − x)`,
telescopes `h(x) − h(z)` along the `x_k` with the Cauchy–Schwarz inequality, and uses for each
`k` the linear change of variables `(x, z) ↦ (x_{k+1}, x_k)` of Jacobian `m^{−d}`. It maps
`Ω × Ω` into `Ω × Ω` by convexity, and the image points are at distance at most `ϱ`; the pairs
at distance exactly `ϱ` form a null set.

*Needs:* Mathlib `Convex`, `MeasureTheory.Measure.addHaar_image_linearMap` and `Metric.diam`.

### 8.4 The error bound and the Polyak–Łojasiewicz inequality

Under (E) with a ball constant `δ_μ` and potentials `(f*, g*)`, set
`γ_ε = 16 δ_μ^{−1} max(8L/ε, 1)^d (Λ²/λ²) ⌈8L diam(Ω_μ)/ε⌉^{d+2} / q_ν(ε/(8L))` (PL paper, (13),
p. 6; stability paper, Theorem 2.5, p. 7). For `f`, `g` bounded and measurable, write
`M = ‖f ⊕ g − f* ⊕ g*‖_{L^∞(μ⊗ν)}`, the essential supremum (`eLpNorm _ ∞ (μ.prod ν)`). Prove the
error bound
`‖f ⊕ g − f* ⊕ g*‖_{L²(μ⊗ν)} ≤ γ_ε max(M, ε) ‖DΓ(f, g)‖`
and the Polyak–Łojasiewicz inequality
`‖DΓ(f, g)‖² ≥ (QOT_ε(μ, ν) − Γ(f, g)) / (γ_ε max(M, ε))`
(PL paper, Theorem 2.5, p. 6, proved in its §3 as Theorem 3.1, p. 10). The source states
the theorem with the supremum of `|f ⊕ g − f* ⊕ g*|`. The two forms are equivalent: every other
term depends only on the almost-everywhere classes of `f` and `g`, and clipping `f − f*` and
`g − g*` to their essential ranges gives versions whose supremum is the essential supremum,
because the essential supremum of a sum `w(x) + v(y)` under a product measure is the sum of the
essential suprema. The proof
expands `Γ` along the segment from `(f, g)` to `(f*, g*)` to second order. It bounds the
second derivative below by coercivity of the bilinear form
`(u ⊕ v, ũ ⊕ ṽ) ↦ ∫_{f_r ⊕ g_r ≥ c} (u ⊕ v)(ũ ⊕ ṽ) d(μ ⊗ ν)` on `H`, at the points
`(f_r, g_r) = (f*, g*) + r ((f, g) − (f*, g*))` with `0 ≤ r ≤ min(ε/(2M), 1)` (for `M > 0`):
coordinate-wise coercivity from §8.3 (their Lemma 3.2, p. 10), then uniform coercivity with
constant `β_ε` (their Theorem 3.7, p. 17), using the lower bounds `μ(T) ≥ δ_μ min((ε/(8L))^d, 1)`
and `ν(S) ≥ q_ν(ε/(8L))` for the sections of `{f* ⊕ g* − c ≥ ε/2}`, which hold by the first-order
conditions and the Lipschitz bound of §8.1.

The inequality is local: its constant grows with the distance `M` to the potentials. Tau Ceti's
predicate `TauCeti.PolyakLojasiewicz μ f`
(`TauCeti/Analysis/Optimization/PolyakLojasiewicz/Basic.lean`, the target of
FirstOrderOptimization §1.4) asks for one constant on the whole space and is not instantiated.

*Needs:* §8.1, §8.2, §8.3.

**Checks.**

* For `c ≡ 0` and a constant sum `f ⊕ g = s ≥ 0`, `QOT_ε − Γ = (s − ε)²/(2ε)` and
  `‖DΓ‖² = 2(1 − s/ε)²`, so the inequality reads `γ_ε max(|s − ε|, ε) ≥ ε/4`. It holds because
  `γ_ε ≥ 16`.

### Dependencies

§8.1 uses §§6.1–6.2. §8.2 uses §6.1. §8.3 uses Mathlib. §8.4 uses §§8.1–8.3.

## Layer 9: algorithms for quadratic regularization

§§9.1–9.3 take Euclidean data satisfying (E) (Layer 8), with a ball constant `δ_μ`, potentials
`(f*, g*)`, the constant `γ_ε` of §8.4, and the suboptimality gap
`Δ_n = QOT_ε(μ, ν) − Γ(f_n, g_n)` of the iterates. Each algorithm is proved to converge linearly,
which means `Δ_n ≤ (1 − q)^n Δ_0` for an explicit `q ∈ (0, 1)` (PL paper, §2.3, pp. 6–9). §9.4 is
the finite problem with any positive weights, for strongly convex penalty functions. §9.5 gives
the transform of quadratic regularization in closed form, and §9.6 the semi-dual objective of
the finite problem, which practical solvers maximize.

### 9.1 Gradient ascent

Define `TauCeti.quadraticGradientAscent ε c μ ν η f₀ g₀ : ℕ → (X → ℝ) × (Y → ℝ)` by
`(f_{n+1}, g_{n+1}) = (f_n, g_n) + η · quadraticDualGradient ε c μ ν f_n g_n` (PL paper, (14),
p. 7). Prove its Corollary 2.6 (p. 7). For bounded measurable `(f₀, g₀)`, `η ∈ (0, ε)` and
`n ≥ 1`, with `M₀ = ‖f₀ ⊕ g₀ − f* ⊕ g*‖_{L^∞(μ⊗ν)}`: the iterates satisfy
`‖f_n ⊕ g_n − f* ⊕ g*‖_{L^∞(μ⊗ν)} ≤ 2M₀`; and `Δ_n ≤ (1 − q)^n Δ_0` with
`q = η(1 − η/ε)/(γ_ε max(2M₀, ε))`. Moreover
`‖f_n ⊕ g_n − f* ⊕ g*‖²_{L²(μ⊗ν)} ≤ γ_ε² max(2M₀, ε)² Δ_0 (1 − q)^n / (η(1 − η/ε))`. The proof
combines the quadratic bound of §8.2 with the inequality of §8.4, once the iterates are
bounded (their §4.1).

Prove the bridge to FirstOrderOptimization. On the Hilbert space
`WithLp 2 (Lp ℝ 2 μ × Lp ℝ 2 ν)`, `Γ` is the function `u ↦ Γ(f, g)` for representatives `f`, `g`
of the two components of `u`. It is well defined because `Γ` depends only on the
almost-everywhere classes of `f` and `g` (§6.1). By the quadratic bound of §8.2, `−Γ` is
`LipschitzSmoothWith ℝ (2/ε)` on this space, and the classes of `(f_n, g_n)` are the iterates
`gradientDescent (−Γ) η` of that roadmap started at the class of `(f₀, g₀)`. The step of the
proof that gives `Γ(f_{n+1}, g_{n+1}) ≥ Γ(f_n, g_n) + η(1 − η/ε) ‖DΓ(f_n, g_n)‖²` is its
sufficient decrease.

`Suggested.lean` takes `LipschitzSmoothWith` and `gradientDescent` from
`TauCetiRoadmap.FirstOrderOptimization.Suggested`, which it imports; a rename there must be
followed here and in §9.4.

*Needs:* §6.1, §8.2, §8.4; FirstOrderOptimization §1.1, §2.1.

**Checks.**

* For `c ≡ 0` and `f₀ = g₀ = 0`, the sums `s_n = f_n + g_n` are constant functions with
  `s_{n+1} = s_n + 2η(1 − s_n/ε)` while `s_n ≥ 0`, so `s_n = ε(1 − (1 − 2η/ε)^n)`. They stay in
  `[0, 2ε)` and tend to `ε` linearly for every `η ∈ (0, ε)`.

### 9.2 Coordinate ascent

Coordinate ascent maximizes `Γ` alternately in `f` and in `g`. It defines `f_n(x)` by
`∫ (f_n(x) + g_n(y) − c(x, y))₊ dν(y) = ε` and then `g_{n+1}(y)` by
`∫ (f_n(x) + g_{n+1}(y) − c(x, y))₊ dμ(x) = ε` (PL paper, (16)–(18), p. 8). It is the generalized
Sinkhorn algorithm of §4.1 for `quadPenalty`, shifted by `ε/2`. Prove that
`(φ_n, ψ_n) = regularizedSinkhorn quadPenalty ε c μ ν (g₀ − ε/2) n` gives
`(f_n, g_n) = (φ_n + ε/2, ψ_n + ε/2)`. The reason is that `(quadPenalty*)'(s) = (1 + s)₊`, so the
defining equation of the transform (§2.2) is `∫ (φ(x) + t + ε − c(x, y))₊ dμ(x) = ε`. Its root
exists and is unique for every `y ∈ E`, because `c(·, y)` is bounded on the compact `Ω_μ`; the
boundedness of the cost on the whole space, which Layers 2 and 4 assume, is not needed for this.
Prove Corollary 2.7 (p. 8). For bounded measurable `g₀`:
`‖g_{n+1} − g*‖_{L^∞(ν)} ≤ ‖f_n − f*‖_{L^∞(μ)} ≤ ‖g_n − g*‖_{L^∞(ν)} ≤ ‖g₀ − g*‖_{L^∞(ν)}`; `Δ_n ≤ (1 − q)^n Δ_0` with
`q = ε/(2γ_ε max(2‖g₀ − g*‖_{L^∞(ν)}, ε))`; and
`‖f_n ⊕ g_n − f* ⊕ g*‖²_{L²(μ⊗ν)} ≤ 2γ_ε² max(2‖g₀ − g*‖_{L^∞(ν)}, ε)² Δ_0 (1 − q)^n / ε`. The bound holds
for every pair of potentials, so `‖g₀ − g*‖_{L^∞(ν)}` can be replaced by `inf_a ‖g₀ − g* + a‖_{L^∞(ν)}`. Under
(E) this is a linear rate for the Sinkhorn algorithm of Layer 4 with quadratic regularization;
§4.2 proves convergence without a rate, for bounded costs.

*Needs:* §2.2, §4.1, §8.2, §8.4.

### 9.3 Coordinate gradient ascent

Define `TauCeti.quadraticCoordinateGradientAscent ε c μ ν η f₀ g₀ : ℕ → (X → ℝ) × (Y → ℝ)` by
`f_{n+1} = f_n + η D₁Γ(f_n, g_n)` and `g_{n+1} = g_n + η D₂Γ(f_{n+1}, g_n)`, with `D₁Γ` and `D₂Γ`
the components of `quadraticDualGradient` (PL paper, (20), p. 8). Prove Corollary 2.8 (p. 9).
For bounded measurable `(f₀, g₀)`, `η ∈ (0, ε/√2)` and `M₀` as in §9.1:
`max(‖f_{n+1} − f*‖_{L^∞(μ)}, ‖g_{n+1} − g*‖_{L^∞(ν)}) ≤ max(‖f_n − f*‖_{L^∞(μ)}, ‖g_n − g*‖_{L^∞(ν)})`;
`Δ_n ≤ (1 − q)^n Δ_0` with `q = η(1 − η/(2ε))/(2γ_ε max(2M₀, ε))`; and
`‖f_n ⊕ g_n − f* ⊕ g*‖²_{L²(μ⊗ν)} ≤ 2γ_ε² max(2M₀, ε)² Δ_0 (1 − q)^n / (η(1 − η/(2ε)))`.

*Needs:* §8.2, §8.4.

### 9.4 Gradient ascent for finite problems

In the setting of §3.5 (finite types, positive weights `a`, `b` of mass `1`, `ε > 0`), let `h` be
a regular penalty function that is strongly convex on `[0, ∞)` with modulus `m > 0`:
`StrongConvexOn (Set.Ici 0) m h`. Prove that `(h*)'` is `(1/m)`-Lipschitz,
`LipschitzWith (Real.toNNReal (1/m)) (penaltyConjDeriv h)`: for `s₁ ≤ s₂` the
maximizers `t₁ ≤ t₂` of `t ↦ s t − h(t)` on `[0, ∞)` satisfy `m (t₂ − t₁)² ≤ (s₂ − s₁)(t₂ − t₁)`,
by their first-order conditions and strong convexity.

Let `F : EuclideanSpace ℝ (X ⊕ Y) → ℝ` be `F(u) = −regularizedDualObjective h ε C a b f g` with
`f_i = u_i/√a_i` and `g_j = u_j/√b_j`, so that `‖u‖² = ∑ a_i f_i² + ∑ b_j g_j²`. Prove that `F`
is convex and `LipschitzSmoothWith ℝ (Real.toNNReal (2/(mε))) F` (FirstOrderOptimization §1.1).
The constant of `LipschitzSmoothWith` is in `ℝ≥0` and the modulus `m` of `StrongConvexOn` is
real, hence `Real.toNNReal`, here and for `1/m` above. The smoothness holds since
`∑ a_i b_j (u_i + v_j)² ≤ 2 (∑ a_i u_i² + ∑ b_j v_j²)`, and that its minimizers are the images of
the potentials of §3.3, so that one exists. Deduce from FirstOrderOptimization §2.2, for
`0 < η ≤ mε/2` and `u_k = gradientDescent F η u₀ k`: `F(u_k) − min F ≤ ‖u₀ − u⋆‖²/(2ηk)` for
every minimizer `u⋆` and `k ≥ 1`, and `u_k` converges to a minimizer. In the variables `(f, g)`
the iteration is
`f_i ← f_i + η (1 − ∑_j b_j (h*)'((f_i + g_j − C_{ij})/ε))` and
`g_j ← g_j + η (1 − ∑_i a_i (h*)'((f_i + g_j − C_{ij})/ε))`, both computed from the same `(f, g)`.
Prove that the matrices `a_i b_j (h*)'((f_{k,i} + g_{k,j} − C_{ij})/ε)` converge to the optimal
coupling `π*(C)` of §3.1, by §3.3 and the continuity of `(h*)'`.

`quadPenalty` is strongly convex with `m = 1`, and its `(h*)'(s) = (1 + s)₊` vanishes for
`s ≤ −1`, so the matrices above can have many zero entries. `klFun` is not strongly convex on
`[0, ∞)`, as `klFun''(t) = 1/t`, and its `(h*)' = exp` is not Lipschitz. The smooth dual of a
strongly convex regularization is Blondel–Seguy–Rolet's.

As in §9.1, `LipschitzSmoothWith` and `gradientDescent` are the declarations of
`TauCetiRoadmap.FirstOrderOptimization.Suggested`, which `Suggested.lean` imports.

*Needs:* §3.3, §3.5; FirstOrderOptimization §1.1, §2.2; Mathlib `StrongConvexOn`.

**Checks.**

* In the two-point example of §1.1 (`a = b = (1/2, 1/2)`, `C = [[0, 1], [1, 0]]`) with
  `quadPenalty` and `ε ≤ 1/2`, the pair `f = g = (ε/2, ε/2)` is a fixed point of the iteration.
  The density `(1 + (f_i + g_j − C_{ij})/ε)₊` is `2` on the diagonal and `0` off it, as
  `1 + (ε − 1)/ε ≤ 0`, so its matrix is the diagonal coupling, which is optimal for `ε ≤ 1/2`.

### 9.5 The quadratic transform in closed form

In the setting of §2.2 (`μ` a probability measure on a measurable space `X`, `c` measurable with
`|c| ≤ M`, `φ` bounded and measurable, `ε > 0`), let
`T = regularizedTransform quadPenalty ε c μ φ`, so that `T(y)` is the root `t` of
`∫ (ε + φ(x) + t − c(x, y))₊ dμ(x) = ε`. Prove, for every `y`:

- *The formula.*
  `T(y) = min_A [ μ(A)^{−1} ∫_A (c(x, y) − φ(x)) dμ(x) + ε (μ(A)^{−1} − 1) ]`
  over the measurable sets `A` with `μ(A) > 0`. The minimum is attained at
  `A_y = {x : c(x, y) − φ(x) < T(y) + ε}`, the set where the density
  `(1 + (φ(x) + T(y) − c(x, y))/ε)₊` is positive. For every `A` and `t`,
  `∫_A (ε + φ + t − c(·, y)) dμ ≤ ∫ (ε + φ + t − c(·, y))₊ dμ`, with equality for
  `A = {ε + φ + t − c(·, y) > 0}`; at `t = T(y)` the right side is `ε`.
- *Bounds and monotonicity.* `essInf (c(·, y) − φ) ≤ T(y) ≤ ∫ (c(x, y) − φ(x)) dμ(x)`; `T(y)` is
  concave in `φ`, as a minimum of affine functions; it is nondecreasing in `ε`; and as `ε ↓ 0`
  it decreases to `essInf (c(·, y) − φ)`, the `μ`-essential infimum, which is the `c`-transform
  of OptimalTransport §2.2 with the infimum taken up to `μ`-null sets.
- *Finite spaces.* Let `X` be finite with positive weights `a` of mass `1` (§3.1),
  `v_i = C_{ij} − φ_i`, `a(I) = ∑_{i ∈ I} a_i`, and
  `t(I) = a(I)^{−1} ∑_{i ∈ I} a_i v_i + ε (a(I)^{−1} − 1)` for nonempty `I ⊆ X`. Then
  `T_j = min_{s ∈ X} t(L_s)` with `L_s = {i : v_i ≤ v_s}`: only the `|X|` sublevel sets of `v`
  compete. With `G(u) = ∑_i a_i (u − v_i)₊`, the minimum is attained at every `s` with
  `G(v_s) < ε` and `G(v_{s'}) ≥ ε` for all `s'` with `v_{s'} > v_s`, and such an `s` exists.

So the transform is computed by sorting. With `v_{(1)} ≤ ⋯ ≤ v_{(n)}`, the partial sums
`A_k = ∑_{i ≤ k} a_{(i)}` and `S_k = ∑_{i ≤ k} a_{(i)} v_{(i)}` give `G(v_{(k)}) = A_k v_{(k)} − S_k`,
which is nondecreasing in `k`; the last `k` with `G(v_{(k)}) < ε` gives
`T_j = (S_k + ε)/A_k − ε`. One step of coordinate ascent (§9.2) on finite spaces is one such
computation for each point. For the quadratic regularization `(γ/2) ∑ π_{ij}²` of
Blondel–Seguy–Rolet, which is `quadPenalty` against uniform weights up to constants, this is
the projection onto the simplex (their Table 1, p. 4, and Appendix B, p. 16, after Michelot and
Duchi et al.).

*Needs:* §2.2, §3.1; Mathlib `essInf`.

**Checks.**

* For `μ = (δ₀ + δ₁)/2`, `φ ≡ 0`, `c(·, y) = (0, 1)` and `ε = 1/4` (Check of §2.2): the sets `{0}`,
  `{1}`, `{0, 1}` give `0 + 1/4`, `1 + 1/4` and `1/2 + 0`, so `T(y) = 1/4`, attained at `{0}`. By
  sorting, `G(0) = 0 < 1/4 ≤ G(1) = 1/2`, so `k = 1` and `T = (0 + 1/4)/(1/2) − 1/4 = 1/4`.
* If `c(·, y) − φ` is constant, equal to `κ`, every set gives `κ + ε(μ(A)^{−1} − 1)`, so `T(y) = κ`,
  attained at `A = X`: the density is `1`.
* For `klFun` the transform is `−ε log ∫ exp((φ − c(·, y))/ε) dμ`, which is not a minimum of
  finitely many affine functions of `φ` on a finite space.

### 9.6 The semi-dual of the finite problem

In the setting of §3.5 with regular `h`, let `T f : Y → ℝ` be the transform of `f : X → ℝ` in
the second variable (§2.2 for the measures of §3.1): `(T f)_j` is the root `t` of
`∑_i a_i (h*)'((f_i + t − C_{ij})/ε) = 1`. Its Lean body is that of `regularizedTransform`
(§2.2) with the integral written as a sum,
`T f j = sInf {t : ℝ | 1 ≤ ∑ i, a i * penaltyConjDeriv h ((f i + t − C i j) / ε)}`. It is written
inside the definition below, and `T` gets no declaration of its own. Define the *semi-dual
objective*
`TauCeti.Matrix.regularizedSemiDualObjective h ε C a b f = regularizedDualObjective h ε C a b f (T f)`.
Prove:

- for positive weights of mass `1`, `T f j = regularizedTransform h ε c μ f j` with `μ` and `c`
  as in §3.1, and `(T f)_j` is the root above;
- it is the maximum of `g ↦ regularizedDualObjective h ε C a b f g`, attained only at `g = T f`
  (§2.2);
- it is invariant under `f ↦ f + s` for constants `s`, because `T(f + s) = T f − s`, and it is
  concave, as a maximum in `g` of a function that is concave in `(f, g)`;
- it is at most `regularizedValue h ε C a b`, with equality exactly when `(f, T f)` is a pair of
  potentials (§3.5);
- it is differentiable, with partial derivatives
  `a_i (1 − ∑_j b_j (h*)'((f_i + (T f)_j − C_{ij})/ε))`. The matrix
  `a_i b_j (h*)'((f_i + (T f)_j − C_{ij})/ε)` has second marginal `b`, and the gradient is `a`
  minus its first marginal. The proof is that of Danskin's theorem for a unique maximizer: the
  objective is concave and differentiable in `f` for fixed `g`, and `T` is continuous;
- for `klFun`, `(T f)_j = −ε log ∑_i a_i exp((f_i − C_{ij})/ε)` and the semi-dual objective is
  `∑_i a_i f_i + ∑_j b_j (T f)_j`.

For `quadPenalty` the transform `T f` is computed by sorting (§9.5). This is the smoothed
semi-dual of Blondel–Seguy–Rolet (§3.2, Proposition 2, p. 4), who maximize it with a
quasi-Newton method.

*Needs:* §2.2, §3.5.

**Checks.**

* In the two-point example of §1.1 with `quadPenalty` and `ε ≤ 1/2`, `f = (ε/2, ε/2)` has
  `T f = (ε/2, ε/2)`, the semi-dual objective is `ε/2`, the value, and the gradient is `0`.
* For `C ≡ 0`, `T f` is constant, and for constant `f = s` it is `ε h'(1) − s`: the matrix is
  `a ⊗ b` and the semi-dual objective is `ε h'(1) − ε h*(h'(1)) = 0`, the value.

### Dependencies

§9.1 uses §6.1, §8.2, §8.4 and FirstOrderOptimization §1.1, §2.1. §9.2 uses §2.2, §4.1, §8.2
and §8.4. §9.3 uses §8.2 and §8.4. §9.4 uses §3.3, §3.5 and FirstOrderOptimization §1.1, §2.2.
§9.5 uses §2.2 and §3.1. §9.6 uses §2.2 and §3.5.

## Layer 10: quantitative stability

§10.1 holds for strongly convex penalties on Polish spaces, with no condition on densities
(Bayraktar–Eckstein–Zhang). §§10.2–10.3 are Lipschitz estimates for quadratic regularization
on Euclidean data (González-Sanz–Nutz, stability paper). They rest on the error bound of §8.4.

### 10.1 Stability for strongly convex penalties

Let `X`, `Y` be Polish spaces with compatible metrics, `p ∈ [1, ∞)`, and `μ`, `μ̃` on `X` and `ν`,
`ν̃` on `Y` probability measures with finite `p`-th moments. For `r ∈ [1, ∞)`, `W_r` is
OptimalTransport's Wasserstein distance (§3.1, `TauCeti.wassersteinEDist`), and on `X × Y` it is
taken for the metric `(d_X^r + d_Y^r)^{1/r}` (`WithLp r (X × Y)`), which depends on `r`. In
Lean the measures on `X × Y` are carried to that space: `W_r(π, π̃)` is
`wassersteinEDist r (π.map (WithLp.toLp r)) (π̃.map (WithLp.toLp r))`, with Mathlib's
`WithLp.measurableSpace` on `WithLp r (X × Y)`, whose metric needs `[Fact (1 ≤ r)]`. Set
`W_p((μ, ν), (μ̃, ν̃)) = (W_p(μ, μ̃)^p + W_p(ν, ν̃)^p)^{1/p}` (Bayraktar–Eckstein–Zhang, p. 6), a
value in `ℝ≥0∞`.
Let `ε > 0` and let `c` be continuous with growth of order `p`:
`|c(x, y)| ≤ K₀ (1 + d_X(x₀, x)^p + d_Y(y₀, y)^p)`. The cost satisfies `(A_L)` when
`|∫ c dπ − ∫ c dπ̃| ≤ L W_p(π, π̃)` for all couplings `π` of `(μ, ν)` and `π̃` of `(μ̃, ν̃)` (their
Definition 2.5, p. 9). The penalty function `h` is superlinear, twice continuously differentiable
on `(0, ∞)`, and satisfies `1 ≤ (λ₁ + λ₂ t) h''(t)` for all `t > 0`, with `λ₁, λ₂ ≥ 0`. This is
their condition `1/h''(t) ≤ λ₁ + λ₂ t` (Definition 3.1, p. 10) written without a division, so
that it forces `h'' > 0`; it makes `h` strictly convex. It is a hypothesis of the statements
below, with no new predicate. The reference is the product of the marginals throughout.
Bayraktar–Eckstein–Zhang put `ε` into `h`, and `ε h` satisfies the hypothesis with
`(λ₁/ε, λ₂/ε)`. An optimal coupling exists by §1.3 and is unique by §1.2.

Prove the following.

1. *Strong convexity at the optimizer* (their Lemma 3.2, p. 10). Let `π*` be optimal for
   `C_ε(μ, ν)`, `π` a coupling, `F` the objective `∫ c dπ + ε densityPenalty h π (μ ⊗ ν)`, and
   `ρ ≥ 0` measurable. Then
   `(∫ ρ d|π − π*|)² ≤ (4 max(λ₁, λ₂)/ε) (∫ ρ² d(μ ⊗ ν + π + π*)) (F(π) − F(π*))`, where
   `|π − π*|` is the total variation measure, of mass at most `2`, in Lean
   `(π.toSignedMeasure − π*.toSignedMeasure).totalVariation`. The proof is a
   second-order Taylor expansion of `h` along the segment, the first-order optimality of `π*`
   along it, and the Cauchy–Schwarz inequality with the weight `1/h''`.
2. *Shadows* (their Definition 2.4, p. 9). For every coupling `π` of `(μ, ν)` there is a coupling
   `π̃` of `(μ̃, ν̃)` with `W_p(π, π̃) ≤ W_p((μ, ν), (μ̃, ν̃))` and
   `densityPenalty h π̃ (μ̃ ⊗ ν̃) ≤ densityPenalty h π (μ ⊗ ν)`. Take `W_p`-optimal couplings
   `μ ⊗ K₁` of `(μ, μ̃)` and `ν ⊗ K₂` of `(ν, ν̃)` (OptimalTransport §§0.3 and 1.5), and let `π̃` be
   the second marginal of `π ⊗ (K₁ ∥ K₂)`. The penalty bound is the inequality for images (§0.3):
   `π̃` and `μ̃ ⊗ ν̃` are the images of `π ⊗ (K₁ ∥ K₂)` and `(μ ⊗ ν) ⊗ (K₁ ∥ K₂)` under the same map,
   and the first has the density `dπ/d(μ ⊗ ν)` composed with the first projection relative to the
   second.
3. *Stability of the value* (their Lemma 2.6, p. 10). Under `(A_L)`,
   `|C_ε(μ, ν) − C_ε(μ̃, ν̃)| ≤ L W_p((μ, ν), (μ̃, ν̃))`, from 2.
4. *Weighted total variation* (Villani, *Topics in Optimal Transportation*, Proposition 7.10,
   cited by Bayraktar–Eckstein–Zhang on p. 12). For probability measures `σ`, `σ'` on a Polish
   space with a compatible metric, a point `z₀` and `q ≥ 1`,
   `W_q(σ, σ')^q ≤ 2^{q−1} ∫ d(z₀, ·)^q d|σ − σ'|`. The proof couples the common part
   `σ ∧ σ'` to itself and the rest by the product coupling.
5. *Stability of the optimizers* (their Theorem 3.3, p. 12). Let `π*` and `π̃*` be the optimal
   couplings, `Δ = W_p((μ, ν), (μ̃, ν̃))` and `q ∈ [1, p]`, and let `μ`, `ν` have finite `2q`-th
   moments. Then `W_q(π*, π̃*) ≤ 2^{1/q − 1/p} Δ + K (L Δ)^{1/(2q)}`, with `K` depending only on
   `p`, `q`, `λ₁/ε`, `λ₂/ε` and the `2q`-th moments `∫ d_X(x₀, ·)^{2q} dμ` and
   `∫ d_Y(y₀, ·)^{2q} dν` about the base points of the growth condition: `K` is a function of
   the last four quantities, fixed before the measures and the cost. The factor
   `2^{1/q − 1/p}` compares the metrics of `W_q` and `W_p` on `X × Y`. The proof applies 1 to
   the shadow `π` of `π̃*` with `ρ = d(z₀, ·)^q`, `z₀ = (x₀, y₀)`, then 3 and 4.

*Needs:* §0.3, §1.1, §1.2, §1.3; OptimalTransport §0.3, §1.5, §3.1; Mathlib
`ProbabilityTheory.Kernel.parallelComp` and `WithLp`; Tau Ceti `TauCeti.wassersteinEDist`.

**Checks.**

* `quadPenalty` has `h'' = 1` and satisfies the hypothesis with `(λ₁, λ₂) = (1, 0)`. `klFun` has
  `h''(t) = 1/t`, so `(0, 1)`. `powPenalty p` for `1 < p ≤ 2` has `h''(t) = t^{p−2}`, and
  `t^{2−p} ≤ (p − 1) + (2 − p) t` by Young's inequality, so `(p − 1, 2 − p)`.
* `h(t) = (t − 1)⁴` is strictly convex with `h''(1) = 0`. It fails `1 ≤ (λ₁ + λ₂ t) h''(t)` at
  `t = 1` for every `(λ₁, λ₂)`, while `1 / h''(1) ≤ λ₁ + λ₂` holds in Lean, where `1 / 0 = 0`.
* For `μ̃ = μ` and `ν̃ = ν`, `Δ = 0` and 5 gives `π̃* = π*`, which is §1.2.

### 10.2 Lipschitz stability of the potentials

In §§10.2–10.3 there are two data `(μ, ν, c, ε)` and `(μ', ν', c', ε')` on `E`, with `c` and `c'`
both `L`-Lipschitz, and bounded sets `𝒳, 𝒴 ⊆ E` with `Ω_μ ∪ Ω_μ' ⊆ 𝒳` and `Ω_ν ∪ Ω_ν' ⊆ 𝒴`. For
a function `w`, `‖w‖_𝒳`, `‖w‖_𝒴` and `‖w‖_{𝒳×𝒴}` are suprema over these sets; they play the role
of the sets on which the stability paper defines its costs. The paper allows unbounded sets (for
a cost that is Lipschitz on all of `E × E`, `𝒳 = 𝒴 = E`). There `‖c − c'‖_{𝒳×𝒴}` and the norms
in the conclusions can be infinite, and a real supremum is then `0` in Lean, which makes the
statements false. Boundedness loses nothing: the constants below do not depend on `𝒳`, `𝒴`, so the
estimates for `𝒳 ∩ B_R(0)` and `𝒴 ∩ B_R(0)` give, as `R → ∞`, those for unbounded sets whenever
`‖c − c'‖_{𝒳×𝒴}` is finite. `W_1` is OptimalTransport's
Wasserstein distance, on `E × E` for the Euclidean norm (Pinned conventions). Let `(μ, ν, c, ε)`
satisfy (E) with a ball constant `δ_μ`, and let `μ'`, `ν'` have finite second moments. Let
`(f, g)` be the potentials of the first datum, `(f', g')` any potentials of the second (§8.1),
`h = f ⊕ g` and `h' = f' ⊕ g'`. Prove the stability paper's Theorem 3.1 (p. 7), with
`Δ = 2L (W_1(μ, μ')² + W_1(ν, ν')²)^{1/2} + ‖c − c'‖_{L²(μ⊗ν)} + |ε − ε'|`:

- (i) `‖h − h'‖_{L²(μ⊗ν)} ≤ (γ_ε/ε) max(‖h − h'‖_{Ω_μ×Ω_ν}, ε) Δ`, where the norm is the
  supremum over `Ω_μ × Ω_ν`;
- (ii) for `δ > 0`, with
  `ϑ_δ = δ_μ min((δ/(8L))^d, 1) q_ν(δ/(8L))`, the inequality
  `Δ < min(δ, ε) √ϑ_δ / (2γ_ε)` implies `‖h − h'‖_{Ω_μ×Ω_ν} < δ`;
- (iii) `‖h − h'‖_{L²(μ⊗ν)} ≤ γ_ε Δ` whenever `Δ < ε √ϑ_ε / (2γ_ε)`.

Prove its Theorem 4.1 (p. 9), the uniform estimate. Set
`Δ_* = 2L (W_1(μ, μ')² + W_1(ν, ν')²)^{1/2} + ‖c − c'‖_{𝒳×𝒴} + |ε − ε'|`,
`q̂_ε = q_ν(ε/(4L))`, `κ̂_ε = δ_μ min((ε/(4L))^d, 1)` and
`η̂_ε = min(ε√ϑ_ε/(2γ_ε), ε q̂_ε/(2(1 + γ_ε)), ε κ̂_ε/(2(1 + γ_ε)))`. If `Δ_* < η̂_ε`, then with
`a = ∫ (g' − g) dν`, `‖f − f' − a‖_𝒳 ≤ (1 + γ_ε) q̂_ε^{−1} Δ_*`,
`‖g − g' + a‖_𝒴 ≤ (1 + γ_ε) κ̂_ε^{−1} Δ_*` and
`‖h − h'‖_{𝒳×𝒴} ≤ (1 + γ_ε)(q̂_ε^{−1} + κ̂_ε^{−1}) Δ_*`. The
proof is a self-bound for the potentials, obtained by a monotonicity argument from the
first-order conditions once `h` and `h'` are close in `L²` (Step 3 of their proof).

The uniform forms are stated on a class of data. For constants `ε₀, D > 0`, `0 < λ₀ ≤ Λ₀` and
`0 < δ₀, q₀ ≤ 1`, the class `𝔇 = 𝔇(ε₀, D, L, λ₀, Λ₀, δ₀, q₀)` consists of the quadruples
`(μ, ν, c, ε)` with: `ε ≥ ε₀`; `c` `L`-Lipschitz; `Ω_μ` compact and convex with
`diam(Ω_μ) ≤ D`; `λ₀ ≤ dμ/dvolume ≤ Λ₀` on `Ω_μ`; `μ(B_r(x)) ≥ δ₀ min(r^d, 1)` for `x ∈ Ω_μ`
and `r > 0`; and `Ω_ν` compact with `q_ν(ε₀/(8L)) ≥ q₀` (their Definition 3.2, p. 8). These
conditions are hypotheses on each datum; no structure is introduced. Its constants are
`γ_𝔇 = 16 δ₀^{−1} max(8L/ε₀, 1)^d (Λ₀²/λ₀²) ⌈8LD/ε₀⌉^{d+2} / q₀`,
`ϑ_𝔇 = δ₀ min((ε₀/(8L))^d, 1) q₀`, `η_𝔇 = ε₀ √ϑ_𝔇 / (2γ_𝔇)`,
`κ_𝔇 = δ₀ min((ε₀/(4L))^d, 1)`,
`η*_𝔇 = min(η_𝔇, ε₀ q₀/(2(1 + γ_𝔇)), ε₀ κ_𝔇/(2(1 + γ_𝔇)))` and
`C_𝔇 = (1 + γ_𝔇)(q₀^{−1} + κ_𝔇^{−1})`. For two data in `𝔇`, let `Δ'` be `Δ` with the norm of
`L²(μ' ⊗ ν')`, and `Δ̄` be `Δ` with the norm of `L²(μ̄)`, `μ̄ = (μ ⊗ ν + μ' ⊗ ν')/2`. Prove:

- Corollary 3.3 (p. 8): if `max(Δ, Δ') < η_𝔇`, then `‖h − h'‖_{L²(μ⊗ν)} ≤ γ_𝔇 Δ`,
  `‖h − h'‖_{L²(μ'⊗ν')} ≤ γ_𝔇 Δ'` and `‖h − h'‖_{L²(μ̄)} ≤ γ_𝔇 Δ̄`;
- Corollary 4.2 (p. 10): if `Δ_* < η*_𝔇`, then `‖h − h'‖_{𝒳×𝒴} ≤ C_𝔇 Δ_*`.

*Needs:* §8.1, §8.4; OptimalTransport §3.1; Tau Ceti `TauCeti.wassersteinEDist`.

### 10.3 Stability of the optimal coupling and of its support

Let both data be in a class `𝔇` of §10.2, with the notation there. Let `ζ = (h − c)₊/ε` and
`ζ' = (h' − c')₊/ε'` be the optimal densities, `π`, `π'` the optimal couplings,
`Δ_W = (W_1(μ, μ')² + W_1(ν, ν')²)^{1/2}` and `Δ_TV = ‖μ − μ'‖_TV + ‖ν − ν'‖_TV`, with
`‖σ − σ'‖_TV = sup_A |σ(A) − σ'(A)|`. Let `G = (Ω_μ ∪ Ω_μ') × (Ω_ν ∪ Ω_ν')`,
`A = 1 + 6 sup_G |c| / ε`, `A' = 1 + 6 sup_G |c'| / ε'`, let `D_*` be the diameter of
`(Ω_μ × Ω_ν) ∪ (Ω_μ' × Ω_ν')`, and
`Δ̂ = min((γ_𝔇 Δ̄ + ‖c − c'‖_{L²(μ̄)} + A' |ε − ε'|)/ε, (γ_𝔇 Δ̄ + ‖c − c'‖_{L²(μ̄)} + A |ε − ε'|)/ε')`.
Prove the stability paper's Theorem 5.1 (p. 11): if `max(Δ, Δ') < η_𝔇`, then

- `‖ζ − ζ'‖_{L²(μ̄)} ≤ Δ̂`;
- `‖π − π'‖_TV ≤ Δ̂/2 + ((A + A')/2) Δ_TV`;
- `W_1(π, π') ≤ D_* Δ̂/2 + √2 ((A + A')/2 + ((√2 + 1) L D_*/4)(1/ε + 1/ε')) Δ_W`.

Prove its Theorem 6.1 (p. 13). Let `Σ = spt π`, `Σ' = spt π'`, `σ = h − c` and `σ' = h' − c'`.
Assume the exterior nondegeneracy `σ(z) ≤ −a · infDist z Σ` for `z ∈ (Ω_μ × Ω_ν) \ Σ` with
`a > 0`, and the same for the primed data. Let
`Δ_Ω = (hausdorffDist Ω_μ Ω_μ'² + hausdorffDist Ω_ν Ω_ν'²)^{1/2}` and
`δ_* = C_𝔇 Δ_* + ‖c − c'‖_{𝒳×𝒴}`. If `Δ_* < η*_𝔇`, then
`hausdorffDist Σ Σ' ≤ (1 + (√2 + 1) L/a) Δ_Ω + δ_*/a`. Distances in `E × E` are Euclidean
(Pinned conventions).

Prove its Proposition 6.3 (p. 15): if `x ↦ σ(x, y)` is concave on the convex `Ω_μ` for every
`y ∈ Ω_ν`, then the nondegeneracy holds with `a = ε/diam(Ω_μ)` when `diam(Ω_μ) > 0`. This is the
case when `c(x, y) = ‖x − y‖²/2` on `Ω_μ × Ω_ν`. Its Corollary 6.4 (p. 15) follows. Let `c = c'`
be `L`-Lipschitz with `c(x, y) = ‖x − y‖²/2` on `𝒳 × 𝒴`, for bounded `𝒳`, `𝒴`, and `ε = ε'`. Then
`hausdorffDist Σ Σ' ≤ (1 + (√2 + 1)LD/ε) Δ_Ω + (2LD C_𝔇/ε) Δ_W` when `2L Δ_W < η*_𝔇`.

*Needs:* §8.1, §10.2; OptimalTransport §3.1; Mathlib `Metric.hausdorffDist`, `Metric.infDist` and
`LipschitzOnWith.extend_real`; Tau Ceti `TauCeti.wassersteinEDist`.

**Checks.**

* For `c ≡ 0`, `π = μ ⊗ ν` and `h ≡ ε`, so the potentials do not see the supports of the
  marginals. This is why Theorem 6.1 takes `Δ_Ω` as an input (stability paper, p. 3).

### Dependencies

§10.1 uses §0.3, §§1.1–1.3 and OptimalTransport §§0.3, 1.5, 3.1. §10.2 uses §8.1, §8.4 and
OptimalTransport §3.1. §10.3 uses §8.1, §10.2 and OptimalTransport §3.1.

## Layer 11: sparsity

Quadratic regularization gives sparse optimal couplings. In finite problems the optimal coupling
is exactly an optimal transport plan for all small `ε` (§11.1). In the continuous Euclidean
problem it is supported near the graph of Brenier's map (§11.2), at an explicit rate for
self-transport (§11.3). For `klFun`, by contrast, the optimal coupling has full support for every
`ε > 0` (§2.4).

### 11.1 Exact sparsity of finite problems

Let `V` be a finite-dimensional real inner product space, `S ⊂ V` finite and nonempty,
`P = convexHull ℝ S`, and `c ∈ V`. Let `M` be the set of minimizers of `⟨c, ·⟩` on `P`, `x*` its
point of least norm, and `x^η` the minimizer of `⟨c, x⟩ + ‖x‖²/η` on `P` for `η > 0`. Prove the
following results of González-Sanz–Nutz (linear programs paper), who take for `S` the set of
extreme points of a polytope:

- `x^η` is unique and is the projection of `−ηc/2` onto `P` (Lemma 2.1, p. 4);
- `⟨c, x^η − x*⟩ ≤ (‖x*‖² − ‖x^η‖² − ‖x* − x^η‖²)/η` (Lemma 2.2, p. 4);
- *the threshold* (Theorem 2.5(a), p. 5): `x^η = x*` exactly when
  `2 ⟨x*, x* − x⟩ ≤ η ⟨c, x − x*⟩` for every `x ∈ S`. For `x ∈ S ∩ M` this always holds, and for
  `x ∈ S \ M` the right side is positive. So `x^η = x*` for every `η > 0` when `S ⊆ M`, and
  otherwise exactly when `η ≥ η*`, with
  `η* = 2 max_{x ∈ S \ M} ⟨x*, x* − x⟩/⟨c, x − x*⟩`;
- *stationary convergence* (Lemma 2.4, p. 5): `η ↦ x^η` is piecewise affine on `(0, ∞)` with
  finitely many breakpoints, and constant equal to `x*` from the threshold on;
- *the last segment* (Theorem 2.5(b), p. 5): if `η* > 0`, `η₀ < η*` and `η ↦ x^η` is affine on
  `[η₀, η*]`, then for `η ∈ [η₀, η*)`,
  `⟨c, x^η − x*⟩ ≤ (η* − η) ⟨c, x^{η₀} − x*⟩² / (2 ‖x* − x^{η₀}‖²) ≤ (η* − η) ‖c‖²/2`;
- when `S ⊄ M`, `η* ≤ 2BD/Δ`, with `B = sup_{x ∈ P} ‖x‖`, `D = diam P` and
  `Δ = min_{x ∈ S \ M} ⟨c, x − x*⟩` (Corollary 2.6, p. 6);
- `‖x^η − x₀‖ ≤ ‖c‖ η/2`, where `x₀` is the projection of `0` onto `P` (Proposition 2.7, p. 6).

Prove that the transport polytope is of this form: for positive weights `a`, `b` of mass `1`,
`Matrix.transportPolytope a b` is compact and convex, it has finitely many extreme points, and it
is their convex hull. It is a polyhedron in the sense of Tau Ceti's `TauCeti.polyhedron`, cut out
by the constraints `π_{ij} ≥ 0` and the two inequalities for each marginal equation, so the
finiteness is `TauCeti.finite_extremePoints_polyhedron` and the hull is
`IsCompact.convexHull_extremePoints`.

The finite problem of §3.1 for `quadPenalty` with positive weights `a`, `b` of mass `1` is then
such a program. On `V = ℝ^{X×Y}` take `⟨x, y⟩_w = ∑ x_{ij} y_{ij}/(a_i b_j)`, the polytope
`Matrix.transportPolytope a b`, `c_{ij} = a_i b_j C_{ij}` and `η = 2/ε`. Then
`regularizedObjective quadPenalty ε C a b π = ⟨c, π⟩_w + ‖π‖²_w/η − ε/2`, so
`π*(C) = x^{2/ε}`. Prove the transport statements, which extend their Proposition 3.1 (p. 7),
stated for uniform weights:

- `π*(C)` is optimal for the unregularized finite problem exactly when it is the optimal plan
  `x*` of least `‖·‖_w`, that is, of least penalty, since
  `ε densityPenalty quadPenalty π (μ ⊗ ν) = (ε/2)(‖π‖²_w − 1)`;
- this holds for every `ε > 0` when every extreme point is optimal, and otherwise exactly when
  `ε ≤ 2/η*`, where `η* > 0` is the threshold for `S` the set of extreme points;
- `‖π*(C) − a ⊗ b‖_w ≤ ‖c‖_w/ε`, with `‖c‖²_w = ∑ a_i b_j C_{ij}²`: the product `a ⊗ b` is the
  projection `x₀` of `0`, and `π*(C)` tends to it as `ε → ∞`.

On finite spaces the optimal plan of least penalty is the plan `π°` of §5.4.

*Needs:* §3.1; Mathlib `convexHull`, `Set.extremePoints` and
`exists_norm_eq_iInf_of_complete_convex`; Tau Ceti `TauCeti.polyhedron`,
`TauCeti.finite_extremePoints_polyhedron` and `IsCompact.convexHull_extremePoints`.

**Checks.**

* In the two-point example of §1.1, the extreme points are the diagonal coupling `D` and the
  antidiagonal coupling `A`, `x* = D`, `⟨D, D − A⟩_w = 2` and `⟨c, A − D⟩_w = 1`. So `η* = 4`, and
  the optimal coupling is the diagonal one exactly for `ε ≤ 1/2`, as the Check of §1.1 computes.
* For `P = [0, 1] ⊂ ℝ` and `c = −1`, `x^η = η/2` for `η ≤ 2` and `x^η = 1` for `η ≥ 2`, so
  `η* = 2`. Lemma 2.2 is an equality for every `η`, and Proposition 2.7 for `η ≤ 2` (their
  Remarks 2.3 and 2.8).
* For `P = [1, 2] ⊂ ℝ` and `c = 1`, `x^η = 1 = x*` for every `η > 0`, while the quotient in the
  formula for `η*` is `−1`: the threshold is the criterion, and `η*` is not a point of `(0, ∞)`
  in general.

### 11.2 Localization near the Brenier graph

Let `(μ, ν)` satisfy items 1 and 2 of (E), and let `c` be `L`-Lipschitz with
`c(x, y) = ‖x − y‖²/2` on `Ω_μ × Ω_ν`. Let `π₀` be the unique optimal plan (OptimalTransport
§5.5). A *Kantorovich pair* is a pair of continuous functions `φ₀` on `Ω_μ` and `ψ₀` on `Ω_ν`
with `φ₀ ⊕ ψ₀ ≤ c` on `Ω_μ × Ω_ν` and `∫ φ₀ dμ + ∫ ψ₀ dν = C₀`. Its *contact set* is
`Z = {(x, y) ∈ Ω_μ × Ω_ν : φ₀(x) + ψ₀(y) = c(x, y)}`, which is closed and carries `π₀`, so
`spt π₀ ⊆ Z`. Prove, following Nutz's proof of his Theorem 4.1 (pp. 19–20):

- a Kantorovich pair exists and is unique up to the gauge `(φ₀ + a, ψ₀ − a)`. Uniqueness is
  OptimalTransport §5.6 applied on `int Ω_μ`, which is open and connected, has `μ`-measure `1`
  because the frontier of a convex set is Lebesgue-null (`Convex.addHaar_frontier`), and on which
  `μ` is equivalent to Lebesgue measure by the density bounds; the pair is determined on the
  supports by continuity;
- the potentials `(f_ε, g_ε)` of §8.1, normalized by `f_ε(x₀) = 0` at a fixed `x₀ ∈ Ω_μ`,
  converge uniformly on `Ω_μ × Ω_ν`, as `ε ↓ 0`, to the Kantorovich pair with `φ₀(x₀) = 0`.
  They are `L`-Lipschitz and uniformly bounded on the supports, so the Arzelà–Ascoli theorem
  gives uniformly convergent subsequences. A limit `(f, g)` satisfies `f ⊕ g ≤ c` on
  `Ω_μ × Ω_ν`, since otherwise the densities `(f_ε ⊕ g_ε − c)₊/ε` tend to `∞` on a set of positive
  `μ ⊗ ν`-measure. It has `∫ f dμ + ∫ g dν ≥ C₀`, because
  `∫ f_ε dμ + ∫ g_ε dν ≥ Γ(f_ε, g_ε) = C_ε + ε/2 ≥ C₀` (§5.1), and at most `C₀` by integrating
  `f ⊕ g ≤ c` against `π₀`. So every limit is the Kantorovich pair, which also proves existence;
- *outer bound*: for every open `U ⊇ Z`, `spt π_ε ⊆ U` for all sufficiently small `ε > 0`. By
  compactness `{(x, y) ∈ Ω_μ × Ω_ν : φ₀(x) + ψ₀(y) ≥ c(x, y) − δ} ⊆ U` for some `δ > 0`, and
  `spt π_ε ⊆ {f_ε ⊕ g_ε ≥ c}` (§8.1);
- *inner bound*: `π_ε → π₀` weakly (§5.3 and the uniqueness of `π₀`), so every open set that
  meets `spt π₀` meets `spt π_ε` for all sufficiently small `ε`;
- hence, when `Z = spt π₀`, `hausdorffDist (spt π_ε) (spt π₀) → 0`.

Nutz assumes only `μ ≪ volume` and that the interior of `spt μ` is connected, and states the
outer bound for open `U ⊇ spt π₀` (p. 19), using `spt π₀ = Z`. He gives a one-line reason for the
inclusion `Z ⊆ spt π₀`: the section `{y : φ₀(x) + ψ₀(y) = c(x, y)}` is a singleton for
`μ`-almost every `x`. The targets here are the contact-set form, which his argument proves, and
the Hausdorff convergence under the hypothesis `Z = spt π₀`. Item 1 of (E) is assumed so that the
uniqueness of the Kantorovich pair is OptimalTransport §5.6.

*Needs:* §5.1, §5.3, §8.1; OptimalTransport §5.5, §5.6; Mathlib
`BoundedContinuousFunction.arzela_ascoli`, `Convex.addHaar_frontier` and `Metric.hausdorffDist`.

**Checks.**

* For `ν = δ_{y₀}`, `π₀ = μ ⊗ δ_{y₀}`, the Kantorovich pair is `φ₀ = c(·, y₀)`, `ψ₀(y₀) = 0` up to
  the gauge, `Z = Ω_μ × {y₀} = spt π₀`, and `π_ε = π₀` for every `ε`: the only coupling is the
  product.

### 11.3 Rates for self-transport

Let `μ = ν` with `μ ≪ volume`, `spt μ ⊆ Metric.closedBall 0 1` and `int spt μ` connected
(Wiesel–Xu, Assumption 2.1, p. 4). Let `c` be `L`-Lipschitz and symmetric with
`c(x, y) = ‖x − y‖²/2` on the closed unit ball; the extension of §8 can be taken symmetric. Take
potentials with `f_ε = g_ε` (§6.1, symmetric case). Set
`ρ(r) = inf_{x ∈ spt μ} μ(B_r(x))` and `δ_ST(ε) = inf {r > 0 : r ρ(√r) > ε}`. The optimal plan is
the identity coupling `π⋆ = (id, id)_# μ`. Prove, following Wiesel–Xu:

- `x ↦ f_ε(x) − ‖x‖²/2` is concave on the closed unit ball, from the first-order condition at
  its points (Lemma 2.2, p. 5);
- `ε ↦ δ_ST(ε)` is nondecreasing, `δ_ST(ε) ≥ ε`, and `δ_ST(Cε) ≤ max(C, 1) δ_ST(ε)` (Lemma 3.2,
  p. 6);
- *upper bound* (Theorem 3.1, p. 6): there is a universal constant `C_ub` with
  `sup_{(x, y) ∈ spt π_ε} ‖x − y‖ ≤ C_ub min(δ_ST(ε)^{1/2}, diam(spt μ))`;
- *lower bound* (Theorem 3.4, p. 6): there is a universal constant `C_lb > 0` and a point
  `(x, y) ∈ spt π_ε` with `‖x − y‖ ≥ √2 C_lb min(δ_ST(ε)^{1/2}, diam(spt μ))`. In both bounds
  "universal" means a number that depends neither on the dimension `d`, nor on `μ`, nor on `ε`;
  Wiesel–Xu's proofs give `C_ub = 8` and `√2 C_lb = 1/16` (pp. 6–8);
- *explicit rate*: if `μ(B_r(x)) ≥ δ_μ min(r^d, 1)` for `x ∈ spt μ` and `r > 0`, as under
  item 1 of (E) (§8.1), then `δ_ST(ε) ≤ (ε/δ_μ)^{2/(d+2)}` for `ε < δ_μ`, because
  `r ρ(√r) ≥ δ_μ r^{(d+2)/2}` for `r ≤ 1`. Then
  `sup_{(x, y) ∈ spt π_ε} ‖x − y‖ ≤ C_ub (ε/δ_μ)^{1/(d+2)}`. Wiesel–Xu's Corollary 3.3 (p. 6)
  has the same rate for a density bounded below on a support with Lipschitz boundary.

*Needs:* §6.1, §8.1; Mathlib `Metric.closedBall`.

**Checks.**

* `δ_ST(ε) = ε` for `ε ≥ 4`, since `ρ(r) = 1` for `r > 2` when the support has diameter at most
  `2` (Wiesel–Xu, Lemma 3.2).

### Dependencies

§11.1 uses §3.1. §11.2 uses §5.1, §5.3, §8.1 and OptimalTransport §§5.5, 5.6. §11.3 uses §6.1 and
§8.1.

## Layer 12: sample complexity

Throughout, `X` and `Y` are measurable spaces, `μ` and `ν` probability measures, `ε > 0`, `h` a
regular penalty function, and `c : X × Y → ℝ` measurable with `|c| ≤ M`, as in Layer 2. The
empirical cost is the regularized cost of the empirical measures of `n` independent samples from
each marginal. It converges to `C_ε` at the parametric rate `n^{−1/2}` in every dimension. For the
squared distance in dimension `d ≥ 5`, the unregularized empirical cost converges only at the rate
`n^{−2/d}`, under regularity conditions (González-Sanz–Eckstein–Nutz, Introduction, p. 1, citing
Manole–Niles-Weed). For `quadPenalty` the constant is polynomial in `1/ε`, while for `klFun` it is
exponential (González-Sanz–Nutz–Stromme, §3.1, pp. 10–11). §§12.1–12.5 use no topology. §12.6
combines them with the rates of §§5.6–5.7 to estimate the transport cost itself.

The *law of the sample* is the probability measure
`(Measure.pi fun _ ↦ μ).prod (Measure.pi fun _ ↦ ν)` on `(Fin n → X) × (Fin n → Y)`, for `n ≥ 1`:
`n` independent points with law `μ` and `n` with law `ν`. `Ĉ` is the empirical cost of §12.1 as
a function of the sample, and `E`, `Var` and `P` are the expectation, the variance
(`ProbabilityTheory.variance`) and the probability under the law of the sample, throughout
§§12.2–12.6. The values `C_ε` and `C₀` are finite, since the cost is bounded, and in this layer
they are the real numbers
`(regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb).toReal` and
`(transportCostBddBelow (fun z ↦ (c z : EReal)) μ ν lb).toReal`, for any lower bound `lb`. `X`
and `Y` lie in one universe (`X Y : Type u`), because §12.3 carries the sample to a product over
one index type, whose factors share a universe.

### 12.1 The empirical regularized cost

For `xs : Fin n → X` and `ys : Fin n → Y` with `n ≥ 1`, define
`TauCeti.empiricalRegularizedCost h ε c xs ys = Matrix.regularizedValue h ε (fun i j ↦ c (xs i, ys j)) (fun _ ↦ 1/n) (fun _ ↦ 1/n)`,
the finite program of §3.1 on `Fin n × Fin n` with uniform weights. Prove the bridge to the
measure-theoretic value of the empirical measures, Tau Ceti's
`TauCeti.Probability.empiricalMeasureOfFintype`, for every sample, repeated points included: with
`μ̂ = empiricalMeasureOfFintype xs`, `ν̂ = empiricalMeasureOfFintype ys` and any lower bound `lb`,
`empiricalRegularizedCost h ε c xs ys = (regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ̂ ν̂ (μ̂.prod ν̂) lb).toReal`.
The image of a matrix coupling under `(i, j) ↦ (xs i, ys j)` is a coupling of `μ̂` and `ν̂` with
the same cost and at most its penalty (§0.3). Conversely, a coupling of `μ̂` and `ν̂` with density
`ρ̂` gives the matrix `ρ̂(xs i, ys j)/n²`, with the same cost and the same penalty; its marginals
are right because a `μ̂`-null measurable set contains no sample point. Prove that
`(xs, ys) ↦ empiricalRegularizedCost h ε c xs ys` is measurable, since the finite value is
continuous in the matrix (§3.4). Prove also that it lies in `[−M, M]`: the product coupling has
penalty `0`, and the penalty is nonnegative.

*Needs:* §0.3, §3.1, §3.4; Tau Ceti `TauCeti.Probability.empiricalMeasureOfFintype`.

**Checks.**

* For `n = 1`, the only coupling of two Dirac masses is their product, of penalty `h(1) = 0`, so
  the empirical cost is `c(xs 0, ys 0)`.

### 12.2 The bias

Let `(X_i)` and `(Y_j)`, `1 ≤ i, j ≤ n`, be the points of the sample: they are independent with
laws `μ` and `ν` under the law of the sample (introduction to this layer).
Let `(φ, ψ)` be population potentials, normalized as in §2.2, and let
`ρ = (h*)'((φ ⊕ ψ − c)/ε)` be the optimal density. Prove
`0 ≤ E Ĉ − C_ε ≤ 8M (Var_{μ⊗ν}(ρ)/n)^{1/2}`. This is González-Sanz–Nutz–Stromme's
Proposition 3.1 (p. 10), with the potentials bounded by §2.2 instead of their
Proposition 2.3(vi). The proof needs no measurable choice of empirical potentials. Write `D̂` for
the dual value `regularizedDualValue h ε c μ̂ ν̂` of the empirical measures (§2.1).

- The lower bound: `Ĉ ≥ D̂(φ, ψ)` by weak duality (§2.1), and `D̂(φ, ψ)` has expectation
  `regularizedDualValue h ε c μ ν φ ψ = C_ε`, by the independence of `X_i` and `Y_j` and strong
  duality (§2.3).
- The upper bound: fix a sample. By §§2.2–2.3 for the empirical measures there are potentials
  `(f̂, ĝ)` with `Ĉ = D̂(f̂, ĝ)`, normalized as in §2.2, so that `|f̂ − φ| ≤ 4M` and
  `|ĝ − ψ| ≤ 4M`. By concavity of `D̂`,
  `Ĉ − D̂(φ, ψ) ≤ ∫ (f̂ − φ) m_X dμ̂ + ∫ (ĝ − ψ) m_Y dν̂`, with `ξ = 1 − ρ`,
  `m_X(x) = (1/n) ∑_j ξ(x, Y_j)` and `m_Y(y) = (1/n) ∑_i ξ(X_i, y)`. The Cauchy–Schwarz inequality
  bounds the first term by `4M ((1/n) ∑_i m_X(X_i)²)^{1/2}`, a measurable function of the sample
  that does not involve `f̂`. In expectation, `E m_X(X_i)² = E ξ(X_1, Y_1)²/n = Var(ρ)/n`: the
  cross terms vanish because `∫ ξ(x, y) dν(y) = 0` for `μ`-almost every `x`, the first-order
  condition (§2.3). The second term is bounded in the same way.

*Needs:* §2.1, §2.2, §2.3, §12.1.

### 12.3 The variance

Prove `Var Ĉ ≤ 4M²/n` (González-Sanz–Nutz–Stromme, Proposition 3.3, p. 11). Replacing one sample
point changes `Ĉ` by at most `2M/n`: it changes one row or one column of the cost matrix, by at
most `2M` in each entry, the polytope of §3.1 does not change, and every row and every column of
a matrix in it has sum `1/n`. So the objective of every such matrix changes by at most `2M/n`,
and so does the minimum. The Efron–Stein inequality, Tau Ceti's `TauCeti.Probability.efronStein`,
is stated for `Measure.pi` over one index type. Mathlib's `MeasurableEquiv.sumPiEquivProdPi`
carries the `2n` independent coordinates indexed by `Fin n ⊕ Fin n`, with factor `X` on the left
summand and `Y` on the right, to the sample, and it preserves the measures
(`MeasureTheory.measurePreserving_sumPiEquivProdPi`). `efronStein` bounds
`ProbabilityTheory.evariance` and takes `MemLp Ĉ 2`, which holds because `|Ĉ| ≤ M` (§12.1). It
gives the bound: the variance in each coordinate is at most `(2M/n)²/2`. The constant `4` is not
sharp: a function with values in an interval of length `2M/n` has variance at most `(2M/n)²/4`,
which gives `Var Ĉ ≤ 2M²/n`, the variance proxy of §12.5. The source's proof of the bounded
difference goes through the potentials; this one does not.

*Needs:* §3.1, §12.1; Tau Ceti `TauCeti.Probability.efronStein`; Mathlib
`ProbabilityTheory.variance`, `MeasureTheory.Measure.pi` and
`MeasurableEquiv.sumPiEquivProdPi`.

### 12.4 Rates

Prove `E (Ĉ − C_ε)² ≤ (64 M² Var_{μ⊗ν}(ρ) + 4M²)/n`, by §§12.2–12.3 (González-Sanz–Nutz–Stromme,
Corollary 3.2, p. 11, with the constants of §2.2). Since `ρ ≥ 0` and `∫ ρ d(μ ⊗ ν) = 1`,
`Var(ρ) ≤ ‖ρ‖_{L^∞(μ⊗ν)} − 1`. Prove the following instances.

- `quadPenalty`: `(h*)'(s) = (1 + s)₊` and `|φ ⊕ ψ| ≤ 4M`, so `ρ ≤ 1 + 5M/ε`, `Var(ρ) ≤ 5M/ε` and
  `E (Ĉ − C_ε)² ≤ (320 M³/ε + 4M²)/n`.
- `klFun`: `(h*)'(s) = exp s`, so `ρ ≤ exp(5M/ε)` and
  `E (Ĉ − C_ε)² ≤ (64 M² (exp(5M/ε) − 1) + 4M²)/n`.
- *Semi-discrete*: if `μ = ∑_{k ≤ N} p_k δ_{x_k}` with `p_k > 0`, then `Var(ρ) ≤ N − 1` for every
  `h` and `ε`, so `E (Ĉ − C_ε)² ≤ (64 M² (N − 1) + 4M²)/n`. The second marginal condition gives
  `∑_k p_k ρ(x_k, y) = 1` for `ν`-almost every `y`, so `ρ(x_k, ·) ≤ 1/p_k`. The first gives
  `∫ ρ(x_k, y) dν(y) = 1`. Hence `∫ ρ² d(μ ⊗ ν) ≤ N`. González-Sanz–Nutz–Stromme's
  Corollary 3.9 (p. 13) is the same bound with their constants, derived from an estimate for
  Lipschitz costs.

*Needs:* §12.2, §12.3.

**Checks.**

* For `n = 1`, `Ĉ = c(X_1, Y_1)` (§12.1), so `E Ĉ = ∫ c d(μ ⊗ ν)`. In the two-point example of
  §1.1 this is `1/2`, while `C_ε = ε/2` for `ε ≤ 1/2`: the empirical cost is biased upward.
* For `c ≡ 0`, `ρ ≡ 1`, `Var(ρ) = 0` and `Ĉ = 0 = C_ε` for every sample.

### 12.5 Concentration

By §12.3, changing one point of the sample changes `Ĉ` by at most `2M/n`, and the sample is the
image of `2n` independent coordinates, indexed by `Fin n ⊕ Fin n`, under a measure-preserving
equivalence. Prove, under the law of the sample, by McDiarmid's inequality on those coordinates
(Tau Ceti's `TauCeti.Probability.hasSubgaussianMGF_of_bounded_differences` and
`ProbabilityTheory.iIndepFun.measureReal_abs_sub_integral_ge_le_of_bounded_differences`):

- `Ĉ − E Ĉ` is sub-Gaussian with variance proxy `2M²/n`,
  `ProbabilityTheory.HasSubgaussianMGF (Ĉ − E Ĉ) (Real.toNNReal (2M²/n))` under the law of the
  sample, as `∑ (2M/n)²/4 = 2M²/n` over the `2n` coordinates;
- for `t ≥ 0`, `P(Ĉ − E Ĉ ≥ t) ≤ exp(−n t²/(4M²))`, the same for `E Ĉ − Ĉ`, and
  `P(|Ĉ − E Ĉ| ≥ t) ≤ 2 exp(−n t²/(4M²))`;
- with §12.2: `P(Ĉ ≤ C_ε − t) ≤ exp(−n t²/(4M²))` and
  `P(Ĉ ≥ C_ε + 8M (Var(ρ)/n)^{1/2} + t) ≤ exp(−n t²/(4M²))`. The lower tail has no bias term,
  because `E Ĉ ≥ C_ε`;
- for `0 < δ < 1`, with probability at least `1 − δ`,
  `−2M (log(2/δ)/n)^{1/2} ≤ Ĉ − C_ε ≤ 8M (Var(ρ)/n)^{1/2} + 2M (log(2/δ)/n)^{1/2}`.

*Needs:* §12.2, §12.3; Tau Ceti `TauCeti.Probability.hasSubgaussianMGF_of_bounded_differences`
and `ProbabilityTheory.iIndepFun.measureReal_abs_sub_integral_ge_le_of_bounded_differences`;
Mathlib `ProbabilityTheory.HasSubgaussianMGF`.

**Checks.**

* For `n = 1`, `Ĉ = c(X_1, Y_1)` takes values in `[−M, M]` and the proxy is `2M²`, the sum of the
  Hoeffding proxies `(2M)²/4` of its two arguments.
* For `c ≡ 0`, `M = 0` and `Ĉ = 0`. The bounds hold, with `exp(−n t²/0) = 1` in Lean.

### 12.6 Estimating the transport cost with quadratic regularization

Here `h = quadPenalty`, `C₀` is the transport cost of `c`, `π_ε` is the optimal coupling and
`ρ_ε` its density. The empirical cost `Ĉ_ε` estimates `C₀` with two errors: the sampling error
of Layer 12 and the regularization error `C_ε − C₀` of §§5.6–5.7. For this penalty the second
controls the first. Prove:

- `Var(ρ_ε) = 2 densityPenalty quadPenalty π_ε (μ ⊗ ν) ≤ 2 (C_ε − C₀)/ε`. The identity is
  `∫ (ρ − 1)² d(μ ⊗ ν) = Var(ρ)`. The inequality holds because
  `C_ε = ∫ c dπ_ε + ε densityPenalty quadPenalty π_ε (μ ⊗ ν)` and `∫ c dπ_ε ≥ C₀`;
- `E (Ĉ_ε − C_ε)² ≤ (128 M² (C_ε − C₀)/ε + 4M²)/n`, by §12.4, and hence
  `E |Ĉ_ε − C₀| ≤ (C_ε − C₀) + ((128 M² (C_ε − C₀)/ε + 4M²)/n)^{1/2}`;
- *tuning.* If `C_ε − C₀ ≤ K ε^θ` for `0 < ε ≤ ε₀`, with `K > 0` and `0 < θ ≤ 1`, then for
  `n ≥ ε₀^{−(1+θ)}` and `ε_n = n^{−1/(1+θ)}`,
  `E |Ĉ_{ε_n} − C₀| ≤ (K + 8√2 M √K) n^{−θ/(1+θ)} + 2M n^{−1/2}`. In Lean `ε_n` is
  `Real.toNNReal (n ^ (−1/(1+θ)))`, because `ε : ℝ≥0`.

Prove the two instances.

- *Costs Lipschitz in one variable.* Under the hypotheses of §5.6 with its covering condition,
  `θ = 1/(d+1)`, `K = L + A/2` and `ε₀ = δ₀^{d+1}`, with `A` the constant of that condition. The
  rate is `n^{−1/(d+2)}`, with `ε_n = n^{−(d+1)/(d+2)}` (González-Sanz–Nutz–Stromme,
  Corollary 3.21 and Remark 3.22, p. 16, for a Lipschitz cost on sets of Minkowski dimension
  less than `d`).
- *The quadratic cost.* Let `μ`, `ν` be carried by `Metric.closedBall 0 R` in
  `EuclideanSpace ℝ (Fin d)`, and let `c(x, y) = min(‖x − y‖²/2, 2R²)`, which is `‖x − y‖²/2` on
  the product of the balls, so that `M = 2R²` and the values `C_ε`, `C₀` are those of the
  quadratic cost. By §5.7, `θ = 2/(d+2)`, `K = 4dR² + 2^{d−1}` and `ε₀ = 1`. The rate is
  `n^{−2/(d+4)}`, with `ε_n = n^{−(d+2)/(d+4)}` (their Proposition 3.23, p. 17).

The rate of the unregularized empirical cost for the quadratic cost is `n^{−2/d}` for `d ≥ 5`
(introduction to this layer). The exponent `2/(d+4)` approaches it for large `d`, and the
constants here are explicit.

*Needs:* §5.6, §5.7, §12.4.

**Checks.**

* In the two-point example of §1.1 with `ε ≤ 1/2`, `C₀ = 0`, `C_ε = ε/2`, and `ρ_ε` is `2` on the
  diagonal and `0` off it, so `Var(ρ_ε) = 1 = 2 (C_ε − C₀)/ε`: the inequality is an equality.
* `θ = 1/(d+1)` gives `θ/(1+θ) = 1/(d+2)`, and `θ = 2/(d+2)` gives `2/(d+4)`.
* For `klFun` the first inequality fails. For `μ = ν` uniform on four points and `c = 1` off the
  diagonal, `π_ε` tends to the diagonal coupling as `ε ↓ 0`, so `Var(ρ_ε) → 3` and
  `(C_ε − C₀)/ε → log 4`, and `3 > 2 log 4`. At `ε = 1/10` the two sides are `2.999` and `2.772`.

### Dependencies

§12.1 uses §0.3, §3.1 and §3.4. §12.2 uses §§2.1–2.3 and §12.1. §12.3 uses §3.1 and §12.1. §12.4
uses §§12.2–12.3. §12.5 uses §§12.2–12.3. §12.6 uses §§5.6–5.7 and §12.4.

## Statements that must not enter the library

* The potentials of regularized transport are unique up to one additive constant. False for
  `quadPenalty` (§2.4); true under the conditions of §2.4, in particular when `h'(0) = −∞`.
* The optimal coupling is equivalent to the reference measure. False in general when `h'(0) > −∞`:
  the two-point example of §1.1 for `ε < 1/2`, and Nutz's Example A.1 (Check of §1.1) with constant
  cost. For `P = μ ⊗ ν` and a bounded cost it holds when `ε (h'(1) − h'(0)) > 2 min {Δ_X(c), Δ_Y(c)}`, in
  particular when `h'(0) = −∞` (§2.4).
* The optimal coupling does not depend on the choice of product reference equivalent to `μ ⊗ ν`.
  True for relative entropy; false for `quadPenalty` (§1.1; Nutz, Remark 2.1(a), p. 6).
* The regularized cost is a penalty projection of a Gibbs measure. Only relative entropy turns the
  cost into a change of reference (OptimalTransport §13.1).
* The optimal density factorizes as `a(x) b(y) K(x, y)`. Only for relative entropy.
* The cost of a coupling is the Bochner integral of the cost. The Bochner integral is `0` for a
  cost that is not `π`-integrable, so couplings of infinite cost would cost nothing; the cost of
  a coupling is `TauCeti.planCostBddBelow` (Pinned conventions).
* The cost of a coupling is defined for every measurable real cost. Without an integrable split
  lower bound it can be `∞ − ∞`: for `c(x, y) = x − y` and `μ = ν` a Cauchy law, the diagonal
  coupling has cost `0` and the product coupling has no cost.
* A penalty function is nonnegative, or `∫ h(dπ/dP) dP` is nonnegative for finite measures of any
  mass. `t log t` is a penalty function and is negative on `(0, 1)`; for it, `P = 2 P₀` and
  `π = P₀` with `P₀` a probability measure, the density is `1/2` and the integral is `−log 2`.
  Jensen's inequality needs equal masses. Every measure in this roadmap is a probability measure,
  and `densityPenalty` returns a junk value otherwise (Pinned conventions).
* The regularized cost is nonnegative, or its dual value can be truncated at `0`. Both can be
  negative for a signed cost (Check of §1.1).
* The regularized cost tends to the transport cost as `ε ↓ 0` for every bounded measurable cost,
  and limits of optimal couplings are optimal plans. False for the diagonal cost of §5.1; the
  values converge exactly under finite-penalty recovery (§5.2). The sentence of Di Marino–Gerolin's
  Proposition 3.8 after its item (b) states the convergence of the optimal couplings without a
  continuity or recovery hypothesis.
* Convergence of the values `C_ε → C₀` gives Γ-convergence of the regularized functionals to the
  transport functional. False (Check of §5.3); it needs weak recovery (§5.2).
* The debiased value `C_ε(μ, ν) − (C_ε(μ, μ) + C_ε(ν, ν))/2` is nonnegative for general `h`.
  Di Marino–Gerolin (p. 7) record this as open; the positive-kernel proof of Feydy et al. is special
  to relative entropy.
* The penalty satisfies a chain rule with equality under disintegration. Only the inequality for
  images holds in general (§0.3); the composition-product identity of relative entropy
  (OptimalTransport §11.1) is special to it, and Hernández–Tangpi (Definition 3.3, p. 5,
  Assumptions 3.5 and 3.10) have to assume super- or subadditivity to replace it.
* Strong duality with dual attainment holds for unbounded costs and general `h`. Proved here only for
  bounded costs (Layer 2) and for quadratic regularization with costs in `L²(P)` (Layer 6).
* The Sinkhorn potentials converge. Proved here only up to subsequences, and for the whole sequence
  when the potentials are unique (§4.2); Di Marino–Gerolin's Theorem 4.1 asserts it in general.
* `C_ε − C₀` behaves like `ε log(1/ε)` for every `h`. The rate depends on `h`; for `powPenalty p` it
  is a power of `ε` (§§5.6–5.7; Eckstein–Nutz, Corollary 3.14, p. 19).
* For quadratic regularization, `C_ε − C₀ = O(ε^{2/(d+2)})` for every Lipschitz cost on `ℝ^d`.
  This is the rate of the cost `|x − y|²/2` (§5.7). For `c(x, y) = ∑_i |x_i − y_i|` and uniform
  marginals on `[0, 1]^d`, `C_ε − C₀ ≥ K ε^{1/(d+1)} + O(ε)` with `K > 0` (Eckstein–Nutz,
  Proposition 4.2, p. 24), the exponent of §5.6.
* `Var(ρ_ε) ≤ 2 (C_ε − C₀)/ε` for every penalty. True for `quadPenalty` (§12.6), false for `klFun`
  (Check of §12.6).
* For small `ε` the quadratically regularized optimal coupling is an optimal transport plan.
  True for finite problems (§11.1). False when every optimal plan is singular with respect to
  `μ ⊗ ν`, as for Euclidean data with the quadratic cost (§11.2). There `π₀` is concentrated on the
  graph of Brenier's map, while every coupling of finite penalty is absolutely continuous with
  respect to `μ ⊗ ν` (Conventions, item 2).
* The empirical regularized cost is an unbiased estimator of `C_ε`. Its expectation is at least
  `C_ε` (§12.2), and strictly larger for one sample in the two-point example (Check of §12.4).

## Scope and ownership

This roadmap owns penalty functions, the penalty functional `π ↦ ∫ h(dπ/dP) dP` for superlinear `h`
with what FDivergencesAndStatisticalInformation does not state about it (the reduction for a
sign-changing `h`, strict convexity in `π`, uniform integrability, the variational formula, lower
semicontinuity and the equality case for images), and optimal transport
regularized by it against an explicit reference, for extended-real costs bounded below by
integrable split terms: existence, uniqueness and stability of optimizers, duality and potentials,
the `(c, ε, h)`-transform, the generalized Sinkhorn algorithm, the finite problem, the
small-regularization limit with the selection of the least-penalty optimal plan, quadratic
regularization with square-integrable costs, and the reduction of the path-space problem. For
quadratic regularization it also owns: on Euclidean space, the error bound and
Polyak–Łojasiewicz inequality, the linear convergence of three dual algorithms, quantitative
stability of potentials, couplings and supports, and sparsity; and exact sparsity of finite
programs. It owns the finite dual objective and its smoothness for strongly convex penalties,
the semi-dual of the finite problem, and the closed form of the quadratic transform. It owns
quantitative stability for strongly convex penalties, and block products of couplings with the
rates they give for `C_ε − C₀` on compact subsets of Euclidean space. It owns the
parametric-rate bounds on the sample complexity of the regularized cost, the concentration of
the empirical cost, and the estimation of the transport cost by the empirical cost of quadratic
regularization. It also proves the lemmas about OptimalTransport's signed cost of a coupling that it uses and that
the library lacks: its elementary algebra (§1.1) and its lower semicontinuity without upper
semicontinuity of the split terms (§1.3). The definitions stay OptimalTransport's.

OptimalTransport owns couplings, transport costs, the signed cost of a coupling (its §1.1),
Kantorovich duality, Γ-convergence and, in its Layer 13, everything specific to relative
entropy: the Gibbs-measure identity and the static Schrödinger problem, the exponential form and integrability of Schrödinger potentials, Sinkhorn
divergences and their positivity, entropic barycenters, iterative proportional fitting with its
Pythagorean identities, matrix scaling and Hilbert's projective metric, and Brownian Schrödinger
bridges with Schilder's principle. The general theorems here specialize to `klFun` through the
bridges of §§1.1, 2.1, 4.3 and 7.1. Where a general theorem here contains an entropic theorem of
OptimalTransport as a special case (§§2.3, 3.4, 5.1–5.3 and 5.4 against §§13.3, 13.4 and 13.5),
the entropic statement is that roadmap's and is not restated; where the entropic theorem is
stronger (§13.5's total-variation convergence on arbitrary measurable spaces), it stays there.
Mathlib owns the Kullback–Leibler divergence. The convex analysis used here is one-dimensional,
finite-dimensional or on `L²` spaces and is built here (§§0.1, 3.4, 3.5 and 8.2); the only
convex-analysis result consumed is Tau Ceti's Fenchel–Rockafellar theorem, in §2.5. Wasserstein
distances, disintegration and Brenier's theorem are OptimalTransport's. Smooth functions and the
gradient method, with its rates, are FirstOrderOptimization's; §§9.1 and 9.4 instantiate them and
prove only what is specific to the dual of regularized transport. Cyclical monotonicity of
optimal plans is OptimalTransport's (its §2.7). The empirical measures, the Efron–Stein
inequality, the bounded-differences inequality and the extreme points of polyhedra are Tau Ceti's.

FDivergencesAndStatisticalInformation owns general `f`-divergences; the penalty functional is one
of them by the bridge of §0.2, and its monotonicity and linearity in `h`, positivity, joint
convexity and inequality for images are that roadmap's.

Outside this roadmap: general `f`-divergences and regularization by penalties of linear growth,
such as the squared Hellinger distance and total variation (Terjék–González-Sánchez);
convergence rates as `ε ↓ 0` for marginals of unbounded support, by quantization in
Wasserstein distance, and for costs other than those of §§5.6–5.7 (Eckstein–Nutz, Theorems 3.3
and 3.8 in their generality); lower bounds on `C_ε − C₀` (Eckstein–Nutz, Propositions 4.2 and
4.4) and its exact asymptotics (Cardoso-Perelló–González-Sanz–Nutz); central limit theorems and fast rates
for the empirical cost, potentials and couplings (González-Sanz–del Barrio–Nutz;
González-Sanz–Nutz–Stromme, Theorems 1.2, 1.3, 3.4, 4.5 and 4.8; Yang–Zhang; Klatt–Tameling–Munk);
sample-complexity bounds that use a Lipschitz cost or an intrinsic dimension
(González-Sanz–Nutz–Stromme, §§3.2–3.4, beyond §§12.4 and 12.6); the geometry and regularity of optimal supports and
potentials beyond §§11.2–11.3, including sparsity for general `h` (González-Sanz–Nutz's geometry
papers and scalar case; Wiesel–Xu's Theorems 5.1–5.3 and support monotonicity paper; Gvalani–Koch;
Cheng–Koch–Xiao; González-Sanz–Gvalani–Koch; Garriz-Molina–González-Sanz–Mordant); graph
Laplacians built from regularized couplings (Mordant–Zhang); multi-marginal and barycentric
problems; measures and references that are not probability measures; unbalanced transport with
penalties on the marginals (Liero–Mielke–Savaré); convergence rates of algorithms other than those
of Layer 9, including Newton and quasi-Newton methods (Essid–Solomon; Lorenz–Manns–Meyer;
Blondel–Seguy–Rolet) and the spectral analysis of gradient descent
(González-Sanz–Nutz–Riveros Valdevenito, linear convergence paper); and quantum transport.

## Exact supplier contracts

### From Mathlib

* `InformationTheory.klDiv`, `InformationTheory.klFun`, `InformationTheory.klDiv_eq_lintegral_klFun`
  (`Mathlib/InformationTheory/KullbackLeibler/Basic.lean`): for finite measures,
  `klDiv μ ν = if μ ≪ ν then ∫⁻ x, ENNReal.ofReal (klFun (μ.rnDeriv ν x).toReal) ∂ν else ∞`.
* `InformationTheory.strictConvexOn_klFun`, `InformationTheory.continuous_klFun`,
  `InformationTheory.klFun_one`, `InformationTheory.klFun_nonneg`,
  `InformationTheory.hasDerivAt_klFun` (`Mathlib/InformationTheory/KullbackLeibler/KLFun.lean`).
* `MeasureTheory.Measure.rnDeriv`, `MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.map`,
  `MeasureTheory.Measure.prod`.
* `ConvexOn`, `StrictConvexOn`, the right derivative `derivWithin f (Set.Ioi x) x`, and
  `ConvexOn.monotoneOn_rightDeriv` (`Mathlib/Analysis/Convex/Deriv.lean`), which is for interior
  points; the slope `h'(0)` at the boundary point `0` is defined in this roadmap (Pinned
  conventions).
* `MeasureTheory.ProbabilityMeasure` with the topology of weak
  convergence, `BoundedContinuousFunction`, `MeasureTheory.IsTightMeasureSet` and Prokhorov's
  theorem `isCompact_closure_of_isTightMeasureSet` (`Mathlib/MeasureTheory/Measure/Prokhorov.lean`),
  `MeasureTheory.Lp` and `ContinuousMap`.
* `MeasureTheory.UnifIntegrable` and `MeasureTheory.tendsto_Lp_finite_of_tendstoInMeasure`
  (`Mathlib/MeasureTheory/Function/UniformIntegrable.lean`): uniform integrability and Vitali's
  convergence theorem, used in §§0.2 and 5.4.
* `EReal`, for the values of signed costs (§1.1).
* `RealRMK.rieszMeasure` and `RealRMK.integral_rieszMeasure`
  (`Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean`): the Riesz–Markov–Kakutani
  theorem for positive linear functionals on continuous functions, used in §2.5.
* `SimpleGraph.ConnectedComponent` and `SimpleGraph.Reachable`
  (`Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`), used in §3.2.
* `exists_norm_eq_iInf_of_complete_convex` and `norm_eq_iInf_iff_real_inner_le_zero`
  (`Mathlib/Analysis/InnerProductSpace/Projection/Minimal.lean`): existence of the nearest point of
  a complete convex set and its variational inequality, used in §6.1.
* `WithLp 2 (E × F)` with its inner product (`Mathlib/Analysis/InnerProductSpace/ProdL2.lean`),
  `MeasureTheory.tendstoInMeasure_of_tendsto_eLpNorm` and
  `MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae`
  (`Mathlib/MeasureTheory/Function/ConvergenceInMeasure.lean`), used in §2.3;
  `MeasureTheory.Measure.support` (`Mathlib/MeasureTheory/Measure/Support.lean`), used in §2.4 and
  Layers 8–11.
* `EuclideanSpace`, `WithLp.ofLp`, `LipschitzWith` and `LipschitzOnWith.extend_real`
  (`Mathlib/Topology/MetricSpace/Lipschitz.lean`), `HasFDerivAt`, `Convex.addHaar_frontier`
  (`Mathlib/Analysis/Convex/Measure.lean`), `MeasureTheory.Measure.addHaar_ball` and
  `MeasureTheory.Measure.addHaar_image_linearMap`
  (`Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean`), used in Layers 8–11.
* `BoundedContinuousFunction.arzela_ascoli`
  (`Mathlib/Topology/ContinuousMap/Bounded/ArzelaAscoli.lean`), used in §11.2;
  `Metric.hausdorffDist` and `Metric.infDist` (`Mathlib/Topology/MetricSpace/HausdorffDistance.lean`),
  used in §§10.3 and 11.2.
* `convexHull` and `Set.extremePoints` (`Mathlib/Analysis/Convex/Extreme.lean`), used in §11.1;
  `ProbabilityTheory.Kernel.parallelComp`
  (`Mathlib/Probability/Kernel/Composition/ParallelComp.lean`), used in §10.1;
  `ProbabilityTheory.variance` (`Mathlib/Probability/Moments/Variance.lean`),
  `MeasureTheory.Measure.pi`, and `MeasurableEquiv.sumPiEquivProdPi`
  (`Mathlib/MeasureTheory/MeasurableSpace/Embedding.lean`) with
  `MeasureTheory.measurePreserving_sumPiEquivProdPi`
  (`Mathlib/MeasureTheory/Constructions/Pi.lean`), which carries `Measure.pi` over `ι ⊕ ι'` to
  the product of the two `Measure.pi`, used in Layer 12;
  `StrongConvexOn` (`Mathlib/Analysis/Convex/Strong.lean`), used in §9.4.
* `ProbabilityTheory.cond` (`Mathlib/Probability/ConditionalProbability.lean`), used in §5.5;
  `Metric.diam`, used in §§5.6–5.7; `essInf` (`Mathlib/MeasureTheory/Function/EssSup.lean`), used
  in §9.5; `ProbabilityTheory.HasSubgaussianMGF` (`Mathlib/Probability/Moments/SubGaussian.lean`),
  used in §12.5.

### From Tau Ceti

* `TauCeti/Analysis/Convex/FenchelRockafellar.lean`: `TauCeti.fenchelRockafellar_of_continuousAt`,
  Fenchel–Rockafellar duality on real normed spaces under a continuity qualification, with dual
  attainment, used in §2.5 only.
* `TauCeti/MeasureTheory/Function/Lusin.lean`:
  `Measurable.exists_isClosed_measure_sdiff_lt_continuousOn`, Lusin's theorem, used in §4.2.
* `TauCeti/Analysis/InnerProductSpace/Projection/Minimal.lean`:
  `TauCeti.exists_tendsto_sum_smul_of_isBounded_range` and
  `TauCeti.exists_tendsto_mem_convexHull_image_Ici`, Mazur's lemma in a complete real inner
  product space (finite convex combinations of the tails of a bounded sequence converge in norm),
  used in §2.3.
* `TauCeti/MeasureTheory/OptimalTransport/Coupling.lean`: `TauCeti.IsCoupling π μ ν` and the
  bundled `TauCeti.Coupling μ ν`.
* `TauCeti/MeasureTheory/OptimalTransport/Cost/Basic.lean`: `TauCeti.transportCost`,
  `TauCeti.IsOptimalCoupling`.
* `TauCeti/MeasureTheory/OptimalTransport/Cost/BoundedBelow.lean`:
  `TauCeti.IntegrableSplitLowerBound c μ ν`, a structure with fields `fst`, `snd`,
  `integrable_fst`, `integrable_snd` and `le_cost`; `TauCeti.planCostBddBelow π hπ lb` and
  `TauCeti.transportCostBddBelow c μ ν lb`, both in `EReal`;
  `TauCeti.planCostBddBelow_congr_lowerBound` and `TauCeti.transportCostBddBelow_congr_lowerBound`,
  independence of the lower bound; `TauCeti.transportCostBddBelow_coe_eq_transportCost`, agreement
  with `transportCost`; and `TauCeti.lowerSemicontinuous_planCostBddBelow`, lower semicontinuity on
  `Coupling μ ν` for a lower semicontinuous cost with upper semicontinuous split terms.
* `TauCeti/MeasureTheory/OptimalTransport/Duality/Basic.lean`: `TauCeti.kantorovichDualValue`.
* `TauCeti/MeasureTheory/OptimalTransport/Compactness.lean`:
  `TauCeti.isCompact_setOfPred_isCoupling_of_polishSpace`.
* `TauCeti/MeasureTheory/Measure/LowerSemicontinuousLintegral.lean`:
  `TauCeti.lowerSemicontinuous_lintegral_probabilityMeasure` and
  `TauCeti.le_liminf_lintegral_of_tendsto_probabilityMeasure`.
* `TauCeti/MeasureTheory/OptimalTransport/Entropic/Basic.lean`: `TauCeti.entropicTransportCost`,
  `TauCeti.schroedingerValue`.
* `TauCeti/MeasureTheory/OptimalTransport/Entropic/Duality.lean`: `TauCeti.entropicDualValue`,
  `TauCeti.exists_entropicDualValue_eq_toReal_entropicTransportCost`.
* `TauCeti/MeasureTheory/OptimalTransport/Entropic/ZeroTemperature.lean`:
  `TauCeti.iInf_entropicTransportCost`, `TauCeti.tendsto_entropicTransportCost_nhdsGT_zero`,
  `TauCeti.tendsto_entropicTransportCost_transportCost_of_forall_exists`,
  `TauCeti.tendsto_entropicTransportCost_transportCost`,
  `TauCeti.IsCoupling.isCoupling_fitLaw_prodMap`,
  `TauCeti.IsCoupling.exists_isCoupling_klDiv_ne_top_map_prodMap_eq`,
  `TauCeti.IsCoupling.exists_isCoupling_klDiv_ne_top_lintegral_le_of_le_add` and
  `TauCeti.isOptimalCoupling_of_tendsto_of_entropicTransportCost`: the entropic statements that
  Layer 5 generalizes, and the block approximation it reuses.
* `TauCeti/MeasureTheory/OptimalTransport/Entropic/Dynamic.lean`: `TauCeti.dynamicSchroedingerValue`,
  `TauCeti.dynamicSchroedingerValue_eq_schroedingerValue`.
* `TauCeti/InformationTheory/KullbackLeibler/Projection.lean`: `MeasureTheory.Measure.fitLaw`.
* `TauCeti/Data/Matrix/EntropicTransport.lean`: `Matrix.entropicTransportObjective`,
  `Matrix.entropicTransportValue` and `Matrix.hasGradientAt_entropicTransportValue`, for real
  weights `a : ι → ℝ`, `b : κ → ℝ` and a real `ε`, with Tau Ceti's `Matrix.transportPolytope a b`:
  the finite entropic theory whose conventions §3.1 follows.
* `TauCeti/MeasureTheory/OptimalTransport/ProportionalFitting.lean`:
  `MeasureTheory.Measure.proportionalFittingStep` and `MeasureTheory.Measure.proportionalFitting`.
* `TauCeti/InformationTheory/KullbackLeibler/Variational.lean`:
  `TauCeti.klDiv_eq_iSup_boundedContinuousFunction_integral_sub_integral_exp_sub_one`,
  `TauCeti.lowerSemicontinuous_klDiv_probabilityMeasure`.
* `TauCeti/Topology/Semicontinuity/GammaConvergence.lean`: `TauCeti.TendstoGamma`.
* `TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Basic.lean`: `TauCeti.wassersteinEDist`, the
  `p`-Wasserstein distance of OptimalTransport §3.1, used in Layer 10.
* `TauCeti/Probability/Process/EmpiricalMeasure.lean`:
  `TauCeti.Probability.empiricalMeasureOfFintype`, the empirical probability measure of a finite
  family, used in §12.1.
* `TauCeti/Probability/Concentration/EfronStein.lean`: `TauCeti.Probability.efronStein`, the
  Efron–Stein inequality on `Measure.pi` over a finite index type, for a measurable `f` with
  `MemLp f 2`; it bounds `ProbabilityTheory.evariance f`. Used in §12.3.
* `TauCeti/Probability/McDiarmid/Basic.lean`:
  `TauCeti.Probability.hasSubgaussianMGF_of_bounded_differences`, a function of independent
  variables with bounded differences `c i` is sub-Gaussian with variance proxy `(∑ i, c i ^ 2)/4`;
  `TauCeti/Probability/McDiarmid/Independent.lean`:
  `ProbabilityTheory.iIndepFun.measureReal_sub_integral_ge_le_of_bounded_differences` and
  `ProbabilityTheory.iIndepFun.measureReal_abs_sub_integral_ge_le_of_bounded_differences`, the
  one-sided and two-sided tail bounds. Used in §12.5.
* `TauCeti/Analysis/Convex/Polyhedron/Extreme.lean`: `TauCeti.polyhedron f c`, the set
  `{x | ∀ j, c j ≤ f j x}`, and `TauCeti.finite_extremePoints_polyhedron`, finiteness of its
  extreme points for finitely many constraints; `TauCeti/Analysis/Convex/MinkowskiCaratheodory.lean`:
  `IsCompact.convexHull_extremePoints`, a compact convex set in a finite-dimensional space is the
  convex hull of its extreme points. Both are used in §11.1.

### From other roadmaps

* [OptimalTransport](../OptimalTransport/README.md): §0.1 couplings; §1.1 the transport cost and
  the signed cost of a coupling; §1.3 compactness of coupling sets; §1.4 lower semicontinuity of
  the cost functional, with the signed cost for upper semicontinuous split terms; §2.1 the
  Kantorovich dual value; §10.6 Γ-convergence;
  §13.1 the entropic transport cost; §13.3 the entropic dual value; §13.5 the block
  approximation; §13.7 proportional fitting; §13.11 the dynamic Schrödinger value; §0.3
  disintegration of couplings, §1.5 primal attainment and §3.1 the Wasserstein distance, for
  Layer 10; §1.5 and §2.7, an optimal plan is concentrated on a measurable `c`-cyclically
  monotone set, for §5.7; §5.5 Brenier's theorem and §5.6 uniqueness of potentials, for §11.2. §§1.6, 11.1,
  13.4 and 13.10 are cited for comparison only.
* [FDivergencesAndStatisticalInformation](../FDivergencesAndStatisticalInformation/README.md):
  §1.1 divergence functions and `DivFunction.ofReal`, §1.2 the slope at infinity and §2.1 `fDiv`,
  for the bridge of §0.2; through it, §2.1 linearity in `f`, §2.2 positivity and monotonicity in
  `f`, §2.3 the inequality for measurable maps (used for images in §§0.3, 5.5, 7.1, 10.1 and 12.1)
  and §2.4 joint convexity.
* [FirstOrderOptimization](../FirstOrderOptimization/README.md): §1.1 `LipschitzSmoothWith` with
  its sufficient decrease; §2.1 the iteration `gradientDescent`; §2.2 the rate
  `‖x₀ − x⋆‖²/(2ηk)` for convex smooth functions and the convergence of the iterates in finite
  dimension. §9.1 uses §§1.1 and 2.1, and §9.4 uses §§1.1 and 2.2. §1.4 is cited for comparison
  only.

## Existing Lean work and coordination

* **Tau Ceti's optimal-transport library** implements OptimalTransport, including its signed
  cost interface and its entropic layer: `TauCeti.entropicTransportCost`,
  `TauCeti.entropicDualValue`, entropic duality, the zero-temperature limit, proportional fitting
  and the dynamic Schrödinger value. Each entropic declaration is a specialization target or a
  model for a general one here; none is restated. Its stability hypotheses
  `TauCeti.IsCostLiminfStable` and `TauCeti.HasRecoveryPlans`
  (`TauCeti/MeasureTheory/OptimalTransport/Stability.lean`) are for costs with values in `ℝ≥0∞`
  along a filter; §§1.4 and 5.2 state their analogues for a signed cost directly and do not
  instantiate them.
* **Tau Ceti's convex analysis** implements the Legendre–Fenchel conjugate
  `TauCeti.fenchelConjugate` and, for real-valued strictly convex superlinear functions on a whole
  finite-dimensional space, differentiability of their Legendre transform
  (`TauCeti/Analysis/Convex/Superlinear.lean`). This roadmap needs only the one-dimensional
  conjugate of a function on `[0, ∞)`, which those theorems do not cover, and builds it directly in
  §0.1. The one result of Tau Ceti's convex analysis it uses is Fenchel–Rockafellar duality,
  `TauCeti.fenchelRockafellar_of_continuousAt`, in §2.5.
* **Tau Ceti's optimization library** has `TauCeti.PolyakLojasiewicz μ f`
  (`TauCeti/Analysis/Optimization/PolyakLojasiewicz/Basic.lean`), a Polyak–Łojasiewicz inequality
  with one constant on a whole Hilbert space, from which FirstOrderOptimization §2.3 deduces a
  linear rate for gradient descent. The inequality of §8.4 has a constant that grows with the
  distance to the potentials, so it is stated directly and the rates of §§9.1–9.3 are proved from
  it; the smoothness and the iteration are that roadmap's (§9.1).
* **Mathlib** has `InformationTheory.klDiv`, `InformationTheory.klFun` with its convexity,
  derivative and nonnegativity, and `InformationTheory.klDiv_eq_lintegral_klFun`. It has no
  general `f`-divergence; the roadmap FDivergencesAndStatisticalInformation owns them, and §0.2
  identifies `densityPenalty` with its `fDiv`. For a nonnegative `h`,
  `densityPenalty` has the shape of `klDiv_eq_lintegral_klFun`, so that its bridge to `klDiv` is
  that lemma.
* **Statlib** (`https://github.com/stat-lib/statlib`, Apache 2.0), into which the
  TestingLowerBounds project was migrated, formalizes general `f`-divergences: `ProbabilityTheory.fDiv f μ ν`
  for a bundled `f : DivFunction` with values in `ℝ≥0∞`, equal to
  `∫⁻ x, f ((∂μ/∂ν) x) ∂ν + f.derivAtTop * μ.singularPart ν univ`, including divergences of
  linear growth, with convexity and data processing. For a nonnegative superlinear penalty function
  `h`, `derivAtTop = ∞`, and `densityPenalty h π P` and `fDiv (DivFunction.ofReal h _ _) π P` are
  the same quantity for probability measures. This roadmap develops independently the much smaller part
  it needs and adapts none of that code.

## References

Theorem, equation and page numbers of a source refer to the arXiv version listed here.

* Erhan Bayraktar, Stephan Eckstein and Xin Zhang, *Stability and sample complexity of divergence
  regularized optimal transport*, Bernoulli 31(1) (2025), 213–239; arXiv:2212.00367v2.
* Mathieu Blondel, Vivien Seguy and Antoine Rolet, *Smooth and sparse optimal transport*,
  AISTATS 2018, PMLR 84, 880–889; arXiv:1710.06276v2.
* Carlos Cardoso-Perelló, Alberto González-Sanz and Marcel Nutz, *Sharp asymptotics for
  regularized optimal transport*, arXiv:2607.18191v1 (2026).
* Guillaume Carlier, Vincent Duval, Gabriel Peyré and Bernhard Schmitzer, *Convergence of entropic
  schemes for optimal transport and gradient flows*, SIAM J. Math. Anal. 49(2) (2017), 1385–1418;
  arXiv:1512.02783.
* Xiaopeng Cheng, Lukas Koch and Haotian Xiao, *Global regularity and sparsity for regularised
  optimal transport*, arXiv:2610.01928v2 (2026).
* Simone Di Marino and Augusto Gerolin, *Optimal transport losses and Sinkhorn algorithm with
  general convex regularization*, arXiv:2007.00976v1 (2020).
* John Duchi, Shai Shalev-Shwartz, Yoram Singer and Tushar Chandra, *Efficient projections onto
  the ℓ₁-ball for learning in high dimensions*, ICML 2008, 272–279.
* Stephan Eckstein and Marcel Nutz, *Convergence rates for regularized optimal transport via
  quantization*, Math. Oper. Res. 49(2) (2024), 1223–1240; arXiv:2208.14391v3.
* Montacer Essid and Justin Solomon, *Quadratically regularized optimal transport on graphs*,
  SIAM J. Sci. Comput. 40(4) (2018), A1961–A1986; arXiv:1704.08200.
* Jean Feydy, Thibault Séjourné, François-Xavier Vialard, Shun-ichi Amari, Alain Trouvé and
  Gabriel Peyré, *Interpolating between optimal transport and MMD using Sinkhorn divergences*,
  AISTATS 2019, PMLR 89, 2681–2690; arXiv:1810.08278.
* Alejandro Garriz-Molina, Alberto González-Sanz and Gilles Mordant, *Infinitesimal behavior of
  quadratically regularized optimal transport and its relation with the porous medium equation*,
  SIAM J. Math. Anal., to appear; arXiv:2407.21528v1 (2024).
* Alberto González-Sanz, Eustasio del Barrio and Marcel Nutz, *Sample complexity of quadratically
  regularized optimal transport*, arXiv:2511.09807v1 (2025).
* Alberto González-Sanz, Stephan Eckstein and Marcel Nutz, *Sparse regularized optimal transport
  without curse of dimensionality*, arXiv:2505.04721v1 (2025).
* Alberto González-Sanz, Rishabh S. Gvalani and Lukas Koch, *Sharp local sparsity of regularized
  optimal transport*, arXiv:2604.00843v2 (2026).
* Alberto González-Sanz and Marcel Nutz, *Geometry and convergence of quadratically regularized
  optimal transport I*, arXiv:2609.20400v2 (2026), and *II*, arXiv:2610.02077v1 (2026);
  "geometry papers".
* Alberto González-Sanz and Marcel Nutz, *Quantitative convergence of quadratically regularized
  linear programs*, Appl. Math. Optim. 91(3) (2025), article 68; arXiv:2408.04088v2;
  "linear programs paper".
* Alberto González-Sanz and Marcel Nutz, *Sparsity of quadratically regularized optimal
  transport: scalar case*, SIAM J. Math. Anal. 58(4) (2026), 4162–4183; arXiv:2410.03353v2;
  "scalar case".
* Alberto González-Sanz and Marcel Nutz, *Stability of quadratically regularized optimal
  transport*, arXiv:2605.27883v1 (2026); "stability paper".
* Alberto González-Sanz, Marcel Nutz and Andrés Riveros Valdevenito, *Linear convergence of
  gradient descent for quadratically regularized optimal transport*, arXiv:2509.08547v3 (2026);
  "linear convergence paper".
* Alberto González-Sanz, Marcel Nutz and Andrés Riveros Valdevenito, *Polyak–Łojasiewicz
  inequality for quadratically regularized optimal transport*, SIAM J. Optim. 36(4) (2026),
  2587–2616; arXiv:2605.27175v1; "PL paper".
* Alberto González-Sanz, Marcel Nutz and Austin J. Stromme, *Finite-sample bounds for regularized
  optimal transport*, arXiv:2606.25947v1 (2026).
* Rishabh S. Gvalani and Lukas Koch, *Sparsity and uniform regularity for regularised optimal
  transport*, arXiv:2601.05130v2 (2026).
* Camilo Hernández and Ludovic Tangpi, *Marginal flows of non-entropic weak Schrödinger bridges*,
  arXiv:2512.21261v2 (2026).
* Marcel Klatt, Carla Tameling and Axel Munk, *Empirical regularized optimal transport:
  statistical theory and applications*, SIAM J. Math. Data Sci. 2(2) (2020), 419–443;
  arXiv:1810.09880.
* Matthias Liero, Alexander Mielke and Giuseppe Savaré, *Optimal entropy-transport problems and a
  new Hellinger–Kantorovich distance between positive measures*, Invent. Math. 211(3) (2018),
  969–1117; arXiv:1508.07941v2.
* Dirk Lorenz and Hinrich Mahler, *Orlicz space regularization of continuous optimal transport
  problems*, Appl. Math. Optim. 85(2) (2022), article 14; arXiv:2004.11574v5.
* Dirk A. Lorenz, Paul Manns and Christian Meyer, *Quadratically regularized optimal transport*,
  Appl. Math. Optim. 83(3) (2021), 1919–1949; arXiv:1903.01112.
* Tudor Manole and Jonathan Niles-Weed, *Sharp convergence rates for empirical optimal transport
  with smooth costs*, Ann. Appl. Probab. 34(1B) (2024), 1108–1135; arXiv:2106.13181.
* C. Michelot, *A finite algorithm for finding the projection of a point onto the canonical
  simplex of ℝⁿ*, J. Optim. Theory Appl. 50(1) (1986), 195–200.
* Gilles Mordant and Stephen Zhang, *Quadratically regularized optimal transport: nearly optimal
  potentials and convergence of discrete Laplace operators*, arXiv:2212.00103v1 (2022).
* Marcel Nutz, *Quadratically regularized optimal transport: existence and multiplicity of
  potentials*, SIAM J. Math. Anal. 57(3) (2025), 2622–2649; arXiv:2404.06847v3.
* R. Tyrrell Rockafellar, *Convex Analysis*, Princeton Mathematical Series 28, Princeton
  University Press (1970).
* Dávid Terjék and Diego González-Sánchez, *Optimal transport with f-divergence regularization and
  generalized Sinkhorn algorithm*, AISTATS 2022, PMLR 151, 5135–5165; arXiv:2105.14337v2.
* Cédric Villani, *Topics in Optimal Transportation*, Graduate Studies in Mathematics 58, American
  Mathematical Society (2003).
* Johannes Wiesel and Xingyu Xu, *Sparsity of quadratically regularized optimal transport: bounds
  on concentration and bias*, SIAM J. Math. Anal. 57(6) (2025), 6498–6521; arXiv:2410.03425v1.
* Johannes Wiesel and Xingyu Xu, *Support monotonicity for quadratically regularized optimal
  transport*, arXiv:2611.30214v1 (2026); "support monotonicity paper".
* Jiaping Yang and Yunxin Zhang, *General divergence regularized optimal transport: sample
  complexity and central limit theorems*, arXiv:2510.02489v2 (2026).
