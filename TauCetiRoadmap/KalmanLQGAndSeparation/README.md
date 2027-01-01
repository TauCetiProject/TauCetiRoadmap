# Roadmap: linear-quadratic-Gaussian control and the separation principle

**Summary.** This roadmap treats the linear-quadratic-Gaussian problem in discrete time over a
finite horizon `N`. The plant is `x(k+1) = A(k) x(k) + B(k) u(k) + w(k)`, observed through
`y(k) = C(k) x(k) + v(k)`, with time-varying matrices, a Gaussian initial state and independent
centred Gaussian noises, and positive definite observation-noise covariances. A policy chooses
the input at time `k` as a measurable function of the observations up to time `k`. The cost is
the expected sum of `x(k)ᵀ Q(k) x(k) + u(k)ᵀ R(k) u(k)` over `k < N` plus `x(N)ᵀ S x(N)`, with
`Q(k)` and `S` positive semidefinite and `R(k)` positive definite. No design procedure is specified.

The headline theorems:

- *The estimation error does not depend on the policy.* Under every policy, the error of the
  Kalman filter run with the known inputs, and the innovations, are those of the uncontrolled
  system driven by the same noises; the controlled observations carry the same information as
  the uncontrolled ones, and the conditional law of the state given them is Gaussian with the
  filtered mean of the filter with inputs and the filtered covariance of the uncontrolled filter.
- *The separation theorem.* The least expected cost over all policies is
  `m₀ᵀ P(0) m₀ + tr(P(0) P₀) + Σ tr(P(k+1) W(k)) + Σ tr(K(k)ᵀ M(k) K(k) Σ(k))`, where `P(k)` are
  the cost-to-go matrices of the deterministic regulator, `K(k)` its gains,
  `M(k) = R(k) + B(k)ᵀ P(k+1) B(k)`, `W(k)` the process-noise covariances and `Σ(k)` the filtered
  covariances. Every policy costs this value plus the mean of
  `(u(k) − K(k) x̂(k))ᵀ M(k) (u(k) − K(k) x̂(k))` summed over `k < N`, where `x̂(k)` is the
  filtered mean; so the certainty-equivalent policy `u(k) = K(k) x̂(k)` is optimal, and a policy
  is optimal exactly when it agrees with it almost surely at every time.
- *The stationary controller.* For constant coefficients, a state weight `CqᵀCq` with `(A, Cq)`
  detectable, a process-noise covariance `GGᵀ` with `(A, G)` stabilizable, positive definite
  input weight and observation-noise covariance, and positive semidefinite solutions `P` of the
  control and `Pf` of the filter algebraic Riccati equations, the closed loop of the plant, the
  steady-state regulator and the steady-state Kalman filter is Schur stable; if moreover the
  terminal weight and the initial covariance are positive semidefinite, the optimal cost over
  the horizon `N`, divided by `N`, tends to `tr(P GGᵀ) + tr(Kᵀ M K Σ)`, where `K` and `M` are the
  gain and `R + Bᵀ P B` of `P` and `Σ` is the measurement update of `Pf`.

The roadmap is a capstone. The pinned Tau Ceti library supplies the model and the Kalman filter;
KalmanFiltering supplies the conditional law of the state and the innovation; LinearQuadraticControl
supplies the regulator's cost-to-go matrices and gains,
stabilizability, detectability, the stabilizing Riccati solutions and the convergence of the
Riccati iterates. Added here is the controlled system with its filter, cost and closed loop.

Layer 1 builds the controlled system and the filter with inputs; Layer 2 the cost identity, the
cost decomposition and the separation theorem; Layer 3 the stationary problem.

## Conventions

- **Spaces and matrices.** States lie in `EuclideanSpace ℝ ι`, observations in
  `EuclideanSpace ℝ κ` and inputs in `EuclideanSpace ℝ ν`, for finite types with decidable
  equality. A matrix acts through `Matrix.toEuclideanLin`; `Mᵀ` is the transpose; `⟪a, b⟫` is the
  inner product, and `⟪x, M x⟫` is the quadratic form `xᵀ M x`. Positive semidefinite and positive
  definite are Mathlib's `Matrix.PosSemidef` and `Matrix.PosDef`; symmetric is
  `Matrix.IsHermitian`.
- **Library definitions.** From the pinned Tau Ceti library: the covariance recursion
  `Matrix.innovationCov`, `Matrix.kalmanGain`, `Matrix.measurementUpdate`, `Matrix.timeUpdate` and
  `Matrix.riccatiMap`; the model `TauCeti.StateSpaceModel` with its filter
  `TauCeti.StateSpaceModel.predCov`, `TauCeti.StateSpaceModel.filtCov`,
  `TauCeti.StateSpaceModel.predMean` and `TauCeti.StateSpaceModel.filtMean`; the Gaussian model
  `TauCeti.StateSpaceModel.IsLinearGaussianModel`; and `TauCeti.obsWindow`. Below they are written
  without their namespaces (`kalmanGain`, `predCov M k`, `IsLinearGaussianModel M P x y w v`).
  KalmanFiltering (1.1, 2.1–2.3) defines the same objects, with the same fields and the same
  values, and its theorems are read on these.
- **Copied definitions.** From KalmanFiltering 4.1: `innovation`. From LinearQuadraticControl
  (1.1, 2.1): `IsSchurStable` (itself copied there from LinearSystemsAndControl 5.1),
  `valueMatrix`, `lqrGain`, `IsSchurStabilizable` and `IsSchurDetectable`. All are copied verbatim
  into `Suggested.lean`. In a `StateSpaceModel`, `Q` and `R` are the noise covariances; the cost
  weights are written `Qc`, `Rc` and `S`.
- **The regulator.** `P(k) = valueMatrix A B Qc Rc S N k`, so `P(N) = S` and
  `P(k) = A(k)ᵀ P(k+1) A(k) − A(k)ᵀ P(k+1) B(k) M(k)⁻¹ B(k)ᵀ P(k+1) A(k) + Qc(k)` for `k < N`, with
  `M(k) = Rc(k) + B(k)ᵀ P(k+1) B(k)`; the gain is `K(k) = lqrGain (A k) (B k) (Rc k) P(k+1)`, which
  is `−M(k)⁻¹ B(k)ᵀ P(k+1) A(k)`, so feedback `u = K x` gives the closed loop `A + B K`.
- **Duality.** The control recursion is the filter recursion run backwards in time for the
  transposed data: by the two definitions, for `j ≤ N`, `P(N − j)` is the predicted covariance at
  time `j` of the model with transition `A(N−1−j)ᵀ`, observation matrix `B(N−1−j)ᵀ`, noise
  covariances `Qc(N−1−j)` and `Rc(N−1−j)` and initial covariance `S`. With constant coefficients the
  control Riccati map of `(A, B, Qc, Rc)` is `riccatiMap Aᵀ Bᵀ Qc Rc`, as in LinearQuadraticControl.
- **Policies.** A policy `π` gives, for each `k`, a map `π k` from windows
  `Fin (k + 1) → EuclideanSpace ℝ κ` (the observations `y(0), …, y(k)`) to inputs; it is admissible
  (`IsAdmissiblePolicy`) when every `π k` is measurable. Policies are deterministic and causal;
  randomized policies are not considered.
- **One probability space.** The controlled system is built from the primitive variables `x 0`,
  `w` and `v` of a linear Gaussian model `IsLinearGaussianModel M P x y w v` (KalmanFiltering
  2.3), whose `x` and `y` are then the uncontrolled state and observations driven by the same
  noises.
- **Inverses.** `M⁻¹` is Mathlib's inverse, which is `0` on a singular matrix. Every statement in
  which an inverse matters assumes what makes the matrix invertible: the observation-noise
  covariances are positive definite, and so are the input weights; 2.1 assumes `M(k)` invertible.
- **Time.** Inputs `u(k)` are applied for `k < N`; the observations `y(0), …, y(N − 1)` are used and
  the terminal state `x(N)` is charged `x(N)ᵀ S x(N)`. A window `t` is read as a sequence by
  `Function.extend Fin.val t 0`, as in KalmanFiltering.
- **Costs** are lower Lebesgue integrals in `ℝ≥0∞` of the pathwise cost sent to `ℝ≥0∞` by
  `ENNReal.ofReal`; for positive semidefinite weights nothing is truncated, and a policy may have
  infinite cost.
- **Observers.** `observerClosedLoop A B C F L` is the matrix acting on the pair (state, estimate)
  for the plant `x⁺ = A x + B u`, `y = C x`, the feedback `u = F z` and the observer
  `z⁺ = A z + B u + L (C z − y)`; output injection is written `A + L C`, as in the definition of
  detectability.

## Layer 1: the controlled model and the Kalman filter with inputs

### 1.1 Policies, the controlled system and the filter with inputs

Define, for a model `M : StateSpaceModel ι κ`, input matrices `B : ℕ → Matrix ι ν ℝ` and a
policy `π`:

- `ctrlPrefix M B π x₀ ws vs k`, the states up to time `k` of the system started at `x₀` and
  driven by `ws`, `vs` and `π`: at `k = 0` the constant `x₀`; at `k + 1` the same sequence with the
  entry `k + 1` replaced by `A k x(k) + B k (π k (C j x(j) + vs j)_{j ≤ k}) + ws k`, where `x(j)`
  is entry `j` of the sequence at stage `k`. Entries beyond `k` carry no meaning.
- `ctrlState`, `ctrlObs` and `ctrlInput`: on `Ω`, the state `x(k)` (entry `k` of the prefix
  built from `x 0 ω`, `w · ω`, `v · ω`), the observation `C k x(k) + v k` and the input
  `π k (obsWindow ctrlObs k)`.
- `inputPredMean M B ys us` and `inputFiltMean M B ys us`, the filter with known inputs along
  observations `ys` and inputs `us`: the predicted mean is `m₀` at time `0` and
  `A k (x̂ + G(k) (ys k − C k x̂)) + B k (us k)` at `k + 1`, with `x̂` the predicted mean at `k` and
  `G(k) = kalmanGain (C k) (R k) (predCov M k)`; the filtered mean at `k` is
  `x̂ + G(k) (ys k − C k x̂)`. The gains and covariances are those of the uncontrolled filter.
- `policyInputs π ys j = π j (ys 0, …, ys j)`, the inputs a policy produces along `ys`.

Prove, for all `k` and `ω`: `ctrlPrefix` at stage `k` and at a later stage agree at every time
`j ≤ k`; consequently `ctrlState (k + 1) = A k (ctrlState k) + B k (ctrlInput k) + w k` and
`ctrlInput k = policyInputs π (ctrlObs · ω) k`. (Proved here, by induction on the stage.)

*Needs:* Tau Ceti `TauCeti.StateSpaceModel.predCov`, `Matrix.kalmanGain`, `TauCeti.obsWindow`.

**Checks.**
- With `B = 0` the controlled state is the uncontrolled one and the filter with inputs is the
  filter of KalmanFiltering: `inputPredMean M 0 ys us = predMean M ys`.
- The scalar model `A = B = C = 1`, `m₀ = 0`, `P₀ = Q = R = 1` with the policy `u(0) = y(0)²` and
  `x 0 = 1`, `w 0 = 1`, `v 0 = 0`, `v 1 = −1`: `y(0) = 1`, `u(0) = 1`, the controlled state at time
  `1` is `3` and its observation `2`.

### 1.2 The estimation error does not depend on the policy

Prove `ctrlFiltError_eq`: if `x (k + 1) = A k (x k) + w k` and `y k = C k (x k) + v k` for all
`k` and `ω`, then for every policy `π` (measurable or not), every `k` and every `ω`,

    ctrlState k − inputFiltMean (ctrlObs) (ctrlInput) k = x k − filtMean y k,
    ctrlObs k − C k (inputPredMean (ctrlObs) (ctrlInput) k) = innovation M y k,

the filtering error and the innovation of the controlled system, with the filter with inputs, are
those of the uncontrolled system. No hypothesis on the covariances is needed. (Le Ny, §5.2,
Lemma 5.2.1, p. 57, after Bertsekas, for the error with the conditional mean in place of the
filter.)

Route: let `d(k) = ctrlState k − x k`, the effect of the inputs; by 1.1, `d(0) = 0` and
`d(k+1) = A k d(k) + B k u(k)`, so `ctrlObs k = y k + C k d(k)`. Let
`a(k) = inputPredMean k − predMean k`. Then `a(0) = 0`, and if `a(k) = d(k)`, the innovation terms
`ys k − C k x̂` of the two filters differ by `C k d(k) − C k a(k) = 0`, so
`a(k+1) = A k a(k) + B k u(k) = d(k+1)`, and the filtered means differ by `d(k)` as well. Both
identities follow. (Proved here.)

Consequence, used in the routes below and not restated as a target: under every policy the
innovations of the controlled system are those of KalmanFiltering 4.1, so they are independent
and the one at time `k` has law `N(0, C k P(k|k−1) C kᵀ + R k)` (KalmanFiltering 4.2), and the
filtering error has the law of KalmanFiltering's filtering error.

*Needs:* §1.1; KalmanFiltering §4.1.

**Checks.**
- The scalar example of 1.1: the uncontrolled filtered means are `1/2` and `4/5`, with errors
  `1/2` and `6/5`; the filter with inputs gives the predicted mean `3/2` and the filtered mean
  `9/5` at time `1`, so the controlled error is `3 − 9/5 = 6/5`, and both innovations at time `1`
  equal `1/2`.
- The input term is needed: the filter of KalmanFiltering run on the controlled observations,
  without the term `B k (us k)`, gives `7/5` at time `1`, an error of `8/5`.

### 1.3 The controlled observations carry the same information

Prove `comap_ctrlObsWindow_eq`: under the two recursions of 1.2 and for an admissible policy, for
every `k` the σ-algebras generated on `Ω` by `obsWindow ctrlObs k` and by `obsWindow y k` are
equal (Le Ny, §5.2, proof of Lemma 5.2.1, p. 57, where the information in the controlled
observations is said to be summarized by the uncontrolled ones).

Route: by 1.2, `ctrlObs j = y j + C j d(j)` with `d(j) = Σ_{i<j} A(j−1)⋯A(i+1) B i u(i)` and
`u(i) = π i (ctrlObs 0, …, ctrlObs i)`. By induction on `k` construct maps `Ψ_k` and `Φ_k` between
windows, built from the `π i`, the matrices and restrictions of windows, hence measurable, with
`obsWindow y k = Ψ_k ∘ obsWindow ctrlObs k` (subtract `C j d(j)`, computed from the controlled
window) and `obsWindow ctrlObs k = Φ_k ∘ obsWindow y k` (add it, computing the inputs one time at
a time); both equalities hold at every `ω`. Then each σ-algebra is contained in the other by
`MeasurableSpace.comap_comp` and `Measurable.comap_le`. (Proved here.)

*Needs:* §§1.1–1.2; Mathlib `MeasurableSpace.comap_comp`, `Measurable.comap_le`.

**Checks.**
- With `B = 0` both windows coincide.
- Measurability of the policy is needed. Let `V ⊂ ℝ` be a set that, like its complement, contains
  no uncountable closed set (a Bernstein set), and take one-dimensional spaces, `A = 0`,
  `B = C = 1`, `x 0 = 0`, `w 0 = 0`, and `π 0` the indicator of `V`, on `Ω = ℝ²` with its Borel
  σ-algebra and `(v 0, v 1)` the coordinates. Then `(y 0, y 1) = (v 0, v 1)` generates the Borel
  σ-algebra, `ctrlObs 1 = 1_V(v 0) + v 1`, and the event `{ctrlObs 1 ≥ 1}`, which is
  `{v 0 ∈ V, v 1 ≥ 0} ∪ {v 0 ∉ V, v 1 ≥ 1}`, is not Borel: its section at `v 1 = 1/2` is `V`.

### 1.4 The Kalman filter with inputs

Prove `condDistrib_ctrlState`: in the linear Gaussian model on a probability space with every
`R k` positive definite, for every admissible policy and every `k`, the conditional law of
`ctrlState k` given `obsWindow ctrlObs k` is, almost everywhere for the law of that window,
`N(inputFiltMean t (policyInputs π t) k, filtCov M k)` at the window `t` read as a sequence. The
covariance is the filtered covariance of the uncontrolled filter, whatever the policy (Le Ny, §5.2,
equations (5.21), p. 62, and remark 2, p. 63; KalmanFiltering 3.1 for the uncontrolled
filter).

Route: write `Y` and `Y^π` for the two windows, with `Y = Ψ_k ∘ Y^π` and `Y^π = Φ_k ∘ Y` (1.3).
The input effect `d(k)` is `D(Y^π)` for a measurable `D`, and the route of 1.2, applied to
arbitrary sequences, gives for every window `s` the identity
`inputFiltMean s (policyInputs π s) k = filtMean (Ψ_k s) k + D(s)`. By KalmanFiltering 3.1 and
`ProbabilityTheory.compProd_map_condDistrib`, the joint law of `(Y, x k)` is the law of `Y`
composed with the kernel `t ↦ N(filtMean t k, filtCov M k)`. The pair `(Y^π, ctrlState k)` is the
image of `(Y, x k)` under `(t, z) ↦ (Φ_k t, z + D(Φ_k t))`; the image of `N(m, Σ)` under a
translation by `c` is `N(m + c, Σ)` for `Σ` positive semidefinite
(`TauCeti.Probability.map_affine_multivariateGaussian` with the identity matrix), and `filtCov M k`
is positive semidefinite (`TauCeti.StateSpaceModel.posSemidef_filtCov`, the noise covariances being
positive semidefinite); with `MeasureTheory.Measure.map_map`, the joint law of
`(Y^π, ctrlState k)` is the law of `Y^π` composed with
`s ↦ N(inputFiltMean s (policyInputs π s) k, filtCov M k)`, a measurable kernel by
`ProbabilityTheory.measurable_multivariateGaussian`. Conclude with
`ProbabilityTheory.condDistrib_ae_eq_of_measure_eq_compProd`. (Proved here.)

*Needs:* §§1.1–1.3; KalmanFiltering §3.1; Mathlib `ProbabilityTheory.compProd_map_condDistrib`,
`ProbabilityTheory.condDistrib_ae_eq_of_measure_eq_compProd`,
`ProbabilityTheory.measurable_multivariateGaussian`, `MeasureTheory.Measure.map_map`; Tau Ceti
`TauCeti.Probability.map_affine_multivariateGaussian`,
`TauCeti.StateSpaceModel.posSemidef_filtCov`.

**Checks.**
- The scalar model of 1.1 at `k = 1` with `u(0) = y(0)²`: the conditional law of the controlled
  state given `(t₀, t₁)` is `N(t₀/5 + 2 t₀²/5 + 3 t₁/5, 3/5)`; this is KalmanFiltering's
  `(y(0) + 3 y(1))/5` for the uncontrolled observations `y(0) = t₀`, `y(1) = t₁ − t₀²`, plus the
  input `t₀²`. The mean is not affine in the window; the law is Gaussian all the same.
- Positive definiteness of `R` cannot be dropped: with `B = 0` the statement is KalmanFiltering
  3.1, and the model on `ℝ²` with an exactly observed coordinate in the Checks there is a
  counterexample.
- Measurability of the policy is needed: with one-dimensional spaces, `A = C = 0`, `B = 1`,
  `Q 0 = 1` and `π 0` the indicator of a Bernstein set `V`, the window at time `1` is
  `(v 0, v 1)`, and the claimed kernel at `t` is `N(1_V(t₀), 1)`; it is not almost everywhere
  equal to any measurable kernel,
  since the set where a measurable kernel equals `N(0, Q 0)` is measurable and `V` is not
  equal almost everywhere to a measurable set.

### Examples

The scalar model `A = B = C = 1`, `P₀ = Q = R = 1` with the nonlinear policy `u(0) = y(0)²`
throughout; `B = 0`, where everything reduces to KalmanFiltering.

### Dependencies

§1.2 uses KalmanFiltering §4.1 and §1.4 uses KalmanFiltering §3.1; Mathlib
`MeasurableSpace.comap_comp`, `Measurable.comap_le`, `ProbabilityTheory.compProd_map_condDistrib`,
`ProbabilityTheory.condDistrib_ae_eq_of_measure_eq_compProd`,
`ProbabilityTheory.measurable_multivariateGaussian`, `MeasureTheory.Measure.map_map`; Tau Ceti
`TauCeti.Probability.map_affine_multivariateGaussian`,
`TauCeti.StateSpaceModel.posSemidef_filtCov` and the definitions of the Conventions. No other
layer.

## Layer 2: the cost and the separation theorem

### 2.1 The pathwise cost identity

Prove `lqrCost_noise_eq`: let `S` and every `Q k`, `R k` with `k < N` be symmetric, and every
`M(k) = R k + B kᵀ P(k+1) B k` with `k < N` invertible, where `P(k) = valueMatrix A B Q R S N k`.
For sequences `x`, `u`, `w` with `x(k+1) = A k x(k) + B k u(k) + w(k)` for `k < N`,

    Σ_{k<N} (x(k)ᵀ Q k x(k) + u(k)ᵀ R k u(k)) + x(N)ᵀ S x(N)
      = x(0)ᵀ P(0) x(0) + Σ_{k<N} ((u(k) − K(k) x(k))ᵀ M(k) (u(k) − K(k) x(k))
          + w(k)ᵀ P(k+1) w(k) + 2 w(k)ᵀ P(k+1) (A k x(k) + B k u(k))),

with `K(k) = lqrGain (A k) (B k) (R k) P(k+1)`. With `w = 0` this is the telescoped identity in the
route of LinearQuadraticControl 1.2, which assumes `M(k)` positive definite; invertibility is
enough here (Le Ny, §5.2, pp. 58–59, the stage-by-stage completion of the square).

Route: by downward induction each `P(k)` is symmetric, since `S`, `Q k`, `R k` and hence `M(k)`
and `M(k)⁻¹` are. Fix `k < N` and write `P = P(k+1)`, `M = M(k)`, `K = K(k)`; then `M K = −Bᵀ P A`
and `P(k) = Aᵀ P A + Q − Kᵀ M K` (unfold `riccatiMap` and use that `Bᵀ P B + R = M`). Expanding,
for all `x`, `u` and `w`,
`xᵀ Q x + uᵀ R u + (A x + B u + w)ᵀ P (A x + B u + w) − xᵀ P(k) x` equals
`(u − K x)ᵀ M (u − K x) + wᵀ P w + 2 wᵀ P (A x + B u)`. Summing over `k < N` telescopes, with
`P(N) = S`. (Proved here.)

*Needs:* LinearQuadraticControl §1.1; Tau Ceti `Matrix.riccatiMap`.

**Checks.**
- Scalar `A = B = Q = R = S = 1`, `N = 1`: `P(0) = 3/2`, `M(0) = 2`, `K(0) = −1/2`; at
  `x(0) = 1`, `u(0) = 0`, `w(0) = 1` both sides are `5`.
- Invertibility is needed: for `A = B = S = 1`, `Q = 0`, `R = −1`, `N = 1`, `M(0) = 0`, the junk
  inverse gives `P(0) = 1` and `K(0) = 0`, and at `x(0) = u(0) = 1`, `w(0) = 0` the left side is `3`
  and the right side `1`. Positivity is not needed: with `R = −2`, `M(0) = −1`, and at
  `x(0) = u(0) = w(0) = 1` both sides are `7`.
- Symmetry of `R` is needed: one state, two inputs, `A = −1`, `B = (1, −1)`, `Q = 0`,
  `R = [[1, 1], [0, 1]]`, `S = −2`, `x(0) = −1`, `u(0) = (−1, 0)`, `w(0) = 0`: `M(0)` is invertible,
  the left side is `1` and the right side `3/5`.
- Symmetry of `S` is needed: `A = [[0, −1], [−1, 0]]`, `B = e₁`, `Q = [[0, 1], [1, 2]]`, `R = 3`,
  `S = [[0, 2], [1, 0]]`, `x(0) = (−1, 0)`, `u(0) = 0`, `w(0) = 0`: the sides are `0` and `2/3`.
- Symmetry of `Q` is needed: `N = 2`, `A(0) = diag(0, 1)`, `A(1) = 1`, `B(0) = (−1, −1)ᵀ`,
  `B(1) = 0`, `Q(0) = 0`, `Q(1) = [[0, 1], [0, 0]]`, `R = 1`, `S = 0`, `x(0) = (−1, −1)`, zero
  inputs and noises: the sides are `0` and `1/2`.

### 2.2 The cost decomposition

Define `lqgCost M B Qc Rc S N π x w v P`, the lower integral of `ENNReal.ofReal` of the pathwise
cost of 2.1 along `ctrlState` and `ctrlInput`, and the optimal value

    lqgOptimalValue M B Qc Rc S N = m₀ᵀ P(0) m₀ + tr(P(0) P₀) + Σ_{k<N} tr(P(k+1) Q k) +
                                    Σ_{k<N} tr(K(k)ᵀ M(k) K(k) P(k|k)),

with `P(k) = valueMatrix M.A B Qc Rc S N k`, `M(k) = Rc k + B kᵀ P(k+1) B k`,
`K(k) = lqrGain (A k) (B k) (Rc k) P(k+1)` and `P(k|k) = filtCov M k`. The first two terms are the
mean of `x(0)ᵀ P(0) x(0)`, the third the cost of the process noise and the fourth the cost of the
estimation error (Le Ny, §5.2, equation (5.16), p. 59, and p. 64, where it is split as
`J_lqr + J_est`; there `P̃(k) = A kᵀ P(k+1) B k M(k)⁻¹ B kᵀ P(k+1) A k = K(k)ᵀ M(k) K(k)`).

Prove `lqgCost_eq`: in the linear Gaussian model on a probability space with every `R k` positive
definite, with `Qc k` positive semidefinite and `Rc k` positive definite for `k < N` and `S`
positive semidefinite, for every admissible policy,

    lqgCost = ofReal (lqgOptimalValue) +
              Σ_{k<N} ∫⁻ ofReal ((u(k) − K(k) x̂(k))ᵀ M(k) (u(k) − K(k) x̂(k))),

where `u(k) = ctrlInput k` and `x̂(k)` is the filtered mean with inputs along the controlled
observations and inputs (Le Ny, §5.2, pp. 55–59, by dynamic programming over conditional
expectations; the route below is a direct one).

Route. Each `P(k)` is positive semidefinite and each `M(k)` positive definite
(LinearQuadraticControl 1.1); `P(k|k)` is positive semidefinite
(`TauCeti.StateSpaceModel.posSemidef_filtCov`). Apply 2.1 pathwise along the controlled
trajectory (1.1 gives its recursion). Write `ctrlState k = x̂(k) + e(k)`; by 1.2, `e(k)` is the
uncontrolled filtering error, which has law `N(0, P(k|k))` (KalmanFiltering 3.1, integrated over
the law of the window).

- If every `u(k)`, `k < N`, is in `L²`, every term is integrable, and: the mean of
  `x(0)ᵀ P(0) x(0)` is `m₀ᵀ P(0) m₀ + tr(P(0) P₀)`
  (`ProbabilityTheory.integral_id_multivariateGaussian`,
  `ProbabilityTheory.covarianceBilin_multivariateGaussian`); the mean of `w(k)ᵀ P(k+1) w(k)` is
  `tr(P(k+1) Q k)`; the cross term `2 w(k)ᵀ P(k+1) (A k x(k) + B k u(k))` has mean `0`, because
  `x(k)` and `u(k)` are functions of `x 0`, `(w j, v j)` for `j < k` and `v k`, which together are
  independent of `w k` by the three independence fields of the model
  (`ProbabilityTheory.iIndepFun.indepFun_finset`,
  `ProbabilityTheory.IndepFun.integral_mul_eq_mul_integral`), and `w k` is centred. In
  `(u − K x)ᵀ M (u − K x)` with `x = x̂ + e`, the cross term `(u − K x̂)ᵀ M K e` has mean `0`: by
  1.4 and `ProbabilityTheory.condExp_ae_eq_integral_condDistrib`, the conditional expectation of
  `e(k)` given the controlled window is `0`, and `u − K x̂` is a square-integrable function of that
  window (`MeasureTheory.condExp_mul_of_stronglyMeasurable_left`, `MeasureTheory.integral_condExp`);
  and `e(k)ᵀ K(k)ᵀ M(k) K(k) e(k)` has mean `tr(K(k)ᵀ M(k) K(k) P(k|k))`. Summing, the mean cost is
  `lqgOptimalValue` plus the means of the squares, all nonnegative, and both sides pass to
  `ℝ≥0∞` by `MeasureTheory.ofReal_integral_eq_lintegral_ofReal` and
  `MeasureTheory.lintegral_finsetSum`.
- Otherwise let `j < N` be the least time with `u(j)` not in `L²`. The pathwise cost is at least
  `λ ‖u(j)‖²`, with `λ > 0` the least eigenvalue of `Rc j`, so the left side is `∞`. The states up
  to time `j` are in `L²`, hence so is `x̂(j) = ctrlState j − e(j)`, so `u(j) − K(j) x̂(j)` is not
  in
  `L²`, and since `M(j)` is positive definite the `j`-th term on the right is `∞` as well.

(Proved here, after Le Ny.)

*Needs:* §§1.1–1.2, §1.4, §2.1; LinearQuadraticControl §1.1; KalmanFiltering §3.1; Mathlib
`ProbabilityTheory.integral_id_multivariateGaussian`,
`ProbabilityTheory.covarianceBilin_multivariateGaussian`,
`ProbabilityTheory.iIndepFun.indepFun_finset`,
`ProbabilityTheory.IndepFun.integral_mul_eq_mul_integral`,
`ProbabilityTheory.condExp_ae_eq_integral_condDistrib`,
`MeasureTheory.condExp_mul_of_stronglyMeasurable_left`, `MeasureTheory.integral_condExp`,
`MeasureTheory.ofReal_integral_eq_lintegral_ofReal`, `MeasureTheory.lintegral_finsetSum`; Tau Ceti
`TauCeti.StateSpaceModel.posSemidef_filtCov`.

**Checks.**
- The scalar model `A = B = C = Qc = Rc = Q = R = P₀ = 1`, `S = 0`, `m₀ = 0`: for `N = 1`,
  `P(0) = 1` and the optimal value is `1`; for `N = 2`, `P = (3/2, 1, 0)`, `K(0) = −1/2`,
  `M(0) = 2`, `P(0|0) = 1/2`, and the optimal value is `3/2 + 1 + 1/4 = 11/4`. The input `u = 0`
  costs `E[x(0)²] + E[(x(0) + w(0))²] = 3 = 11/4 + 2 E[(y(0)/4)²]`, and the certainty-equivalent
  input `u(0) = −y(0)/4` costs `1 + 1/8 + 13/8 = 11/4`. With the state observed exactly
  (`u(0) = −x(0)/2`) the cost would be `5/2`; the difference `1/4` is the estimation term.
- Positive definiteness of `Rc` cannot be dropped: one state, two inputs, `A = C = 1`,
  `B = (1, 0)`, `Qc = 0`, `Rc = diag(1, 0)`, `S = 1`, `N = 1`, `m₀ = 0`, `P₀ = R = 1`, `Q = 0`. Then
  `M(0) = diag(2, 0)` is singular, the junk inverse gives `K(0) = 0` and `P(0) = 1`, and the
  optimal value is `1`; but the input `(−y(0)/4, 0)` costs `1/8 + 5/8 = 3/4`.
- Positive definiteness of the observation-noise covariance cannot be dropped: on `ℝ²` with
  `A = B = C = 1`, `Q = R = 0`, `P₀ = diag(1, 0)`, `m₀ = 0`, `Qc = 0`, `Rc = 1`, `S = 1`, `N = 1`,
  the junk inverse gives `P(0|0) = diag(1, 0)` and the optimal value `1`, but the state is observed
  exactly and `u(0) = −y(0)/2` costs `1/2`.
- Positive semidefiniteness of `Qc` cannot be dropped: with `B = 0`, `A = C = 1`, `Qc = −1`,
  `Rc = 1`, `S = 2`, `N = 1`, `m₀ = 0`, `P₀ = Q = R = 1`, the optimal value is `3`, the mean of the
  pathwise cost `−x(0)² + 2 (x(0) + w(0))²` of the zero policy `u(0) = 0`; since that cost is
  negative with positive probability, its truncation by `ENNReal.ofReal` has a lower integral
  larger than `3`.
  The same holds for `S`, with `Qc = 1`, `S = −1/2`: the optimal value is `0` and the cost
  `x(0)² − (x(0) + w(0))²/2` is positive with positive probability.
- Measurability of the policy is needed: take one-dimensional spaces, `N = 1`, `A = 0`,
  `B = C = 1`, `Qc = 0`, `Rc = 1`, `S = 1`, `Q = R = 1`, `m₀ = 0`, `P₀ = 0`, the primitive variables
  as coordinates of a product space with `x 0 = 0`, and `u(0)` the indicator of a Bernstein set
  `V` applied to `y(0) = v 0`. The optimal value is `1` and the lower integral of
  `2 u(0)²` is `0`, so the right side is `1`; the left side, the lower integral of
  `u(0)² + (u(0) + w(0))²`, is `E[min(w(0)², (w(0) + 1)² + 1)] < 1`, because every measurable set
  contained in `{v 0 ∈ V}` or in its complement is null.

### 2.3 The separation theorem

Define `cePredMean M B K ys`, the predicted means of the certainty-equivalent controller with
gains `K`: `m₀` at time `0` and `(A k + B k K k) (x̂ + G(k) (ys k − C k x̂))` at `k + 1`; and
`cePolicy M B Qc Rc S N`, the policy whose input at time `k` is `K(k)` applied to the filtered
mean `x̂ + G(k) (t k − C k x̂)` computed from the window `t`, with `x̂ = cePredMean` along `t`.

Prove `isLeast_lqgCost`: under the hypotheses of 2.2,

- `ofReal (lqgOptimalValue)` is the least value of `lqgCost` over admissible policies;
- the certainty-equivalent policy is admissible and attains it;
- an admissible policy attains it exactly when, for every `k < N`, its input is almost surely
  `K(k) x̂(k)`, with `x̂(k)` the filtered mean with inputs along its own observations and inputs.

So the optimal output feedback is the regulator of the deterministic problem applied to the
Kalman estimate, and the two designs do not interact (Le Ny, §5.2, p. 59, the optimal input
`μ*_k(I_k) = K_k E[x_k | I_k]`, and "The Separation Principle", p. 60).

Route: the lower bound is 2.2, its sum being nonnegative. `cePolicy k` is the composite of the
linear map `t ↦ Function.extend Fin.val t 0` with an affine map, hence continuous and measurable.
Along the certainty-equivalent policy, by induction on `k`, `cePredMean` along the controlled
observations equals `inputPredMean` along those observations and the inputs actually applied, so
`u(k) = K(k) x̂(k)` everywhere and the sum in 2.2 vanishes. If an admissible policy attains the
value, which is finite, each lower integral in 2.2 is `0`, so each integrand vanishes almost
everywhere (`MeasureTheory.lintegral_eq_zero_iff`, the integrands being measurable), and positive
definiteness of `M(k)` gives `u(k) = K(k) x̂(k)` almost surely; the converse is the same
computation. (Proved here, after Le Ny.)

*Needs:* §2.2; Mathlib `MeasureTheory.lintegral_eq_zero_iff`, `Matrix.PosDef.isUnit`.

**Checks.**
- The scalar model of 2.2 with `N = 2`: the certainty-equivalent input is
  `u(0) = −(1/2)(y(0)/2) = −y(0)/4` and `u(1) = 0`, with cost `11/4`.
- Optimality is among policies that see only the observations: the regulator fed with the state
  itself, `u(0) = −x(0)/2`, costs `5/2 < 11/4`, and it is not a policy.
- The Checks of 2.2 on `Rc`, `R` and `Qc` show the hypotheses at work here as well.

### Examples

The scalar model with horizons `1` and `2`; the certainty-equivalent input `−y(0)/4` against the
zero input and against full state information.

### Dependencies

§§2.1–2.3 use §§1.1–1.2 and §1.4, LinearQuadraticControl §1.1 and KalmanFiltering §3.1; the
Mathlib and Tau Ceti declarations listed in 2.1–2.3.

## Layer 3: the stationary problem

In this layer the coefficients are constant: `A`, `B`, `C`, the process-noise covariance `G Gᵀ`
with `G : Matrix ι q ℝ`, the observation-noise covariance `R`, the state weight `Cqᵀ Cq` with
`Cq : Matrix p ι ℝ` and the input weight `Rc`; `R` and `Rc` are positive definite. `P` is a positive
semidefinite solution of the control algebraic Riccati equation `riccatiMap Aᵀ Bᵀ (Cqᵀ Cq) Rc P = P`
and `Pf` a positive semidefinite fixed point of the filter Riccati map,
`riccatiMap A C (G Gᵀ) R Pf = Pf`.

### 3.1 Stability of the steady-state LQG controller

Prove `isSchurStable_lqgClosedLoop`: if `(A, Cq)` is detectable and `(A, G)` stabilizable, the
matrix `observerClosedLoop A B (C A) K (−K_f)`, with `K = lqrGain A B Rc P` and
`K_f = kalmanGain C R Pf`, is Schur stable. It is the closed loop, on the pair (state, estimate),
of the plant `x⁺ = A x + B u`, the input `u = K x̂` and the filtered estimate
`x̂⁺ = A x̂ + B u + K_f (y⁺ − C (A x̂ + B u))` with `y = C x`, and its eigenvalues are those of
`A + B K` together with those of the error matrix `(1 − K_f C) A` (Sontag, Theorem 32, p. 324,
and its proof, p. 325, for the block structure of an observer-based controller; Le Ny, p. 64, for
the steady-state LQG controller).

Route: with `T = fromBlocks 1 0 (−1) 1`, whose inverse is `fromBlocks 1 0 1 1`,
`T (observerClosedLoop A B C' F L) T⁻¹ = fromBlocks (A + B F) (B F) 0 (A + L C')` for any `C'`
(Sontag, p. 325), so the characteristic polynomial of `observerClosedLoop A B C' F L` is that of
`A + B F` times that of `A + L C'`, over any commutative ring (`Matrix.charpoly_units_conj`,
`Matrix.charpoly_fromBlocks_zero₂₁`). Map the entries to `ℂ` (`Matrix.charpoly_map`): every
complex eigenvalue of the closed loop is an eigenvalue of `A + B F` or of `A + L C'`
(`Matrix.mem_spectrum_iff_isRoot_charpoly`). Take `F = K`, `L = −K_f`, `C' = C A`, so that
`A + L C' = (1 − K_f C) A`, which has the characteristic polynomial of `A (1 − K_f C)`
(`Matrix.charpoly_mul_comm`). `A + B K` is Schur stable by LinearQuadraticControl 4.1. For
`A (1 − K_f C)`, apply LinearQuadraticControl 4.1 to the transposed data `(Aᵀ, Cᵀ, Gᵀ, R, Pf)`: its
detectability hypothesis for `(Aᵀ, Gᵀ)` is the stabilizability of `(A, G)` by the definition of
detectability, and its Riccati equation is `riccatiMap A C (G Gᵀ) R Pf = Pf`; it gives the Schur
stability of `Aᵀ + Cᵀ lqrGain Aᵀ Cᵀ R Pf`, which is `(A (1 − K_f C))ᵀ` since `Pf` and
`C Pf Cᵀ + R` are symmetric (`Matrix.transpose_nonsing_inv`), and a matrix and its transpose have
the same eigenvalues (`Matrix.spectrum_transpose`). This is the route of LinearQuadraticControl
5.1, which in addition assumes `(A, C)` detectable to obtain the fixed point. (Proved here.)

*Needs:* LinearQuadraticControl §2.1, §4.1; Mathlib `Matrix.charpoly_units_conj`,
`Matrix.charpoly_fromBlocks_zero₂₁`, `Matrix.charpoly_map`,
`Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.charpoly_mul_comm`,
`Matrix.transpose_nonsing_inv`, `Matrix.spectrum_transpose`.

**Checks.**
- Scalar `A = 2`, `B = C = Cq = G = Rc = R = 1`: both Riccati equations read `P² − 4P − 1 = 0`, with
  `P = Pf = 2 + √5`; `K = −(1 + √5)/2`, `K_f = (1 + √5)/4`, and the characteristic polynomial of the
  closed loop is `(λ − (3 − √5)/2)²`, the square of the common value `2/(1 + P)` of `A + B K` and
  `(1 − K_f C) A`.
- Detectability of `(A, Cq)` cannot be dropped: with `Cq = 0` in the scalar example, `P = 0`
  solves the control equation, `K = 0` and `2` is an eigenvalue of the closed loop.
- Stabilizability of `(A, G)` cannot be dropped: with `G = 0`, `Pf = 0` is a fixed point, `K_f = 0`
  and `2` is an eigenvalue.
- Positive definiteness of `Rc` cannot be dropped: `A = [[−2, 1], [−2, −1]]`,
  `B = [[0, 0], [−1, 1]]`, `Cq = (1, 1)`, `Rc = diag(1, 0)`: the pair `(A, Cq)` is observable,
  `P = [[1, 1], [1, 1]]` is a positive semidefinite solution, `M = [[2, −1], [−1, 1]]` is
  invertible,
  and `A + B K = [[−2, 1], [2, −1]]` has the eigenvalue `−3`. Transposing (`Aᵀ`, `C = Bᵀ`,
  `G = Cqᵀ`, `R = diag(1, 0)`, `Pf = P`) gives the same failure for `R`, with `A (1 − K_f C)` of
  eigenvalues `−3` and `0`.

### 3.2 The average optimal cost

Prove `tendsto_lqgOptimalValue_div`: if moreover `S` and `P₀` are positive semidefinite, `(A, Cq)`
is detectable and `(A, G)` stabilizable, then for the time-invariant model with initial mean `m₀`
and covariance `P₀`,

    lqgOptimalValue / N → tr(P G Gᵀ) + tr(Kᵀ M K P⁺)   as N → ∞,

with `K = lqrGain A B Rc P`, `M = Rc + Bᵀ P B` and `P⁺ = measurementUpdate C R Pf`. The first term
is the average cost of the process noise under full information and the second that of the
estimation error (Le Ny, p. 64, where the limit is stated without proof).

Route: for constant coefficients `valueMatrix S N k = (riccatiMap Aᵀ Bᵀ (Cqᵀ Cq) Rc)^[N − k] S` for
`k ≤ N` (LinearQuadraticControl 1.1), and `predCov k = (riccatiMap A C (G Gᵀ) R)^[k] P₀` by
induction on `k` (`TauCeti.StateSpaceModel.predCov_succ`).
By LinearQuadraticControl 4.3, `a_j = (riccatiMap Aᵀ Bᵀ (Cqᵀ Cq) Rc)^[j] S → P`; by the same
theorem applied to `(Aᵀ, Cᵀ, Gᵀ, R, Pf)` as in 3.1, `b_k = (riccatiMap A C (G Gᵀ) R)^[k] P₀ → Pf`.
All `a_j` and `b_k` are positive semidefinite (`Matrix.PosSemidef.riccatiMap`). The optimal
value over `N` steps is
`m₀ᵀ a_N m₀ + tr(a_N P₀) + Σ_{k<N} tr(a_{N−1−k} G Gᵀ) + Σ_{k<N} f(a_{N−1−k}, b_k)` with
`f(X, Y) = tr(K(X)ᵀ M(X) K(X) measurementUpdate C R Y)`; `f` is continuous at every pair of
positive semidefinite matrices, where `Rc + Bᵀ X B` and `C Y Cᵀ + R` are positive definite
(`continuousAt_matrix_inv`). The first two terms are bounded, so vanish after division by `N`; the
third, reindexed by `j = N − 1 − k`, is a Cesàro mean and tends to `tr(P G Gᵀ)`
(`Filter.Tendsto.cesaro`). For the fourth, given `ε > 0` choose `T` with
`|f(a_j, b_k) − f(P, Pf)| < ε` for `j, k ≥ T`; the values `f(a_j, b_k)` are bounded, since the two
sequences with their limits form compact sets of positive semidefinite matrices on which `f` is
continuous; at most `2T` indices `k < N` have `k < T` or `N − 1 − k < T`, so the mean is within
`ε + O(T/N)` of `f(P, Pf)`. (Proved here.)

*Needs:* §2.2, §3.1; LinearQuadraticControl §1.1, §4.1, §4.3; Mathlib `continuousAt_matrix_inv`,
`Filter.Tendsto.cesaro`; Tau Ceti `Matrix.PosSemidef.riccatiMap`,
`TauCeti.StateSpaceModel.predCov_succ`.

**Checks.**
- Scalar `A = B = C = Cq = G = Rc = R = 1`: `P = Pf = φ = (1 + √5)/2`, `K = −1/φ`, `M = φ²`,
  `Kᵀ M K = 1`, `P⁺ = 1/φ`, and the limit is `φ + 1/φ = √5`.
- Detectability of `(A, Cq)` cannot be dropped: `A = 2`, `B = Rc = C = G = R = 1`, `Cq = 0`,
  `S = 0`: the value matrices stay `0` and the limit is `0`, while `P = 3` also solves the control
  equation, with `K = −3/2`, `M = 4`, and gives the positive right side `3 + 9 (1 + √5)/4`.
- Stabilizability of `(A, G)` cannot be dropped: `A = 2`, `B = Cq = Rc = C = R = 1`, `G = 0`,
  `P₀ = 1`, `S = 0`: the predicted covariances `2, 8/3, 32/11, …` tend to `3`, so the limit is
  `(3/4) Kᵀ M K > 0`, while `Pf = 0` is also a fixed point and gives the right side `0`.
- Positive semidefiniteness of `P₀` cannot be dropped: in the scalar example with
  `P₀ = (1 − √5)/2 = −1/φ`, a fixed point of the filter map, the predicted covariances are constant,
  the filtered ones are `−φ`, and the limit is `φ − φ = 0`, not `√5`. Likewise for `S`: with
  `S = −1/φ` the value matrices are constant, `K = φ`, and the limit is `−1/φ + 1/φ = 0`.
- Positive definiteness of `Rc` cannot be dropped: in the example of 3.1,
  `P₂ = [[33, −15], [−15, 9]]` is a second positive semidefinite solution. With `S = P₂` and
  `C = G = R = 1`, the value matrices are constantly `P₂`, so the averages tend to at least
  `tr(P₂) = 42`, while the right side with `P = [[1, 1], [1, 1]]` is `tr(P) + 16 (P⁺)₁₁ < 18`,
  because `Kᵀ M K = diag(16, 0)` and `P⁺ = Pf (Pf + 1)⁻¹` has eigenvalues below `1`.
- Positive definiteness of `R` cannot be dropped: transpose that example, with `A` replaced by
  `[[−2, −2], [1, −1]]`, `C = [[0, −1], [0, 1]]`, `G = (1, 1)ᵀ`, `R = diag(1, 0)`, `Pf = P` and
  `P₀ = P₂`, both fixed points of the filter map, and take `B = Cq = Rc = 1` on the control side.
  The predicted covariances are constantly `P₂`, whose measurement update is `diag(8, 0)`, while
  that of `P` is `0`; since `Kᵀ M K` is positive definite there, the two limits differ by
  `8 (Kᵀ M K)₁₁ > 0`.

### Examples

The scalar unstable plant `A = 2` with unit data, its closed-loop eigenvalue `(3 − √5)/2` of
multiplicity two, and the scalar stable plant `A = 1` with its average cost `√5`; the
two-dimensional example with a singular input weight.

### Dependencies

§§3.1–3.2 use §2.2 of this roadmap (the definition of the optimal value) and
LinearQuadraticControl §1.1, §2.1, §4.1, §4.3; Tau Ceti `Matrix.PosSemidef.riccatiMap`,
`TauCeti.StateSpaceModel.predCov_succ`; Mathlib `Matrix.charpoly_units_conj`,
`Matrix.charpoly_fromBlocks_zero₂₁`, `Matrix.charpoly_map`,
`Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.charpoly_mul_comm`,
`Matrix.transpose_nonsing_inv`, `Matrix.spectrum_transpose`, `continuousAt_matrix_inv`,
`Filter.Tendsto.cesaro`.

## Scope and ownership

This roadmap owns the system driven by a policy and the filter with known inputs, the invariance
of the estimation error and of the innovations under the policy, the information equality of the
controlled and uncontrolled observations, the Kalman filter with inputs, the pathwise cost
identity with process noise, the cost decomposition and the separation theorem over a finite
horizon, the stability of the steady-state LQG closed loop and the average optimal cost. The
deterministic separation of the eigenvalues of an observer-based controller is part of the route
of 3.1.

Stated by other roadmaps and not restated here:

- KalmanFiltering owns the covariance recursion and its positivity and monotonicity (Layer 1), the
  state-space model, the filter and the Gaussian model (Layer 2), the conditional laws (Layer 3),
  the innovations and their independence (Layer 4), and the optimality of the filter as an
  estimator (Layer 5). The pinned Tau Ceti library implements the definitions of its Layers 1
  and 2 and proves the positivity of the covariances, which is used from there; KalmanFiltering's
  innovation (4.1) is copied verbatim and its 3.1 is used as stated. KalmanFiltering lists known
  inputs and the duality with control as not treated there; this roadmap treats the known inputs
  produced by a policy.
- LinearQuadraticControl owns the deterministic regulator (finite horizon, the cost-to-go matrices
  and gains, Layer 1), discrete-time stabilizability and detectability (Layer 2), value iteration
  and the algebraic Riccati equation (Layer 3), the stabilizing solution (Layer 4) and the
  steady-state Kalman filter (Layer 5); its definitions are copied verbatim, and its 1.1, 4.1
  and 4.3 are used as stated. It lists stochastic linear-quadratic control,
  linear-quadratic-Gaussian
  control, the separation principle, output feedback and observers as not treated there.
- LinearSystemsAndControl owns Schur stability, controllability, observability and the Stein
  equation; it lists observers and output feedback as not treated there.
- MarkovDecisionProcesses owns dynamic programming on countable state spaces with bounded rewards,
  and OptimalControlAndHamiltonJacobi continuous-time optimal control; neither is used.

Already in the libraries and therefore not targets: conditional distributions and their
characterization by disintegration, conditional expectation as the mean of the conditional law,
the measurability of multivariate Gaussian measures in their parameters, the characteristic
polynomial of a block triangular matrix, its invariance under conjugation, and
`charpoly (A B) = charpoly (B A)`, all in Mathlib; the state-space model, the Kalman filter, its
covariance recursion with the positivity of the covariances, and the image of a Gaussian law under
an affine map, in the pinned Tau Ceti library. That library also has the controlled system without
noise, `TauCeti.ltvState` (`TauCeti/LinearAlgebra/Matrix/Control/DiscreteTime.lean`), and the
regulator gain and cost-to-go matrices, `Matrix.lqrGain` and `TauCeti.valueMatrix`
(`TauCeti/LinearAlgebra/Matrix/Control/Regulator.lean`); it has no controlled system with noise and
no observer.

Not treated here: continuous-time LQG and the Kalman–Bucy filter; randomized or non-causal
policies; correlated process and observation noise, and cross terms between state and input in the
cost; singular input weights and singular observation-noise covariances; non-Gaussian noise; the
infinite-horizon average-cost problem as an optimization over policies (3.2
states the limit of the finite-horizon optimal values); robustness of LQG controllers and loop
transfer recovery; risk-sensitive and partially observed nonlinear problems.

Related formal work: no Lean formalization of the separation theorem for a linear Gaussian
system, of the Kalman filter with inputs or of the LQG cost decomposition was found. The closest
is ArviFoxy/Unisono (`lean/Unisono/Analysis/ModalControl.lean`, with no `sorry` in the file): for a
scalar tracking problem and a fixed filtration it proves a certainty-equivalence split of the
expected cost (`single_cost_split`) and that a feedback law applied to the conditional-mean
estimate is optimal among adapted policies, uniquely almost surely (`single_law_optimal`,
`single_law_unique_ae`); its estimates are conditional expectations, with no state-space model
or Kalman filter. The repository facebookresearch/atlas-lean formalizes one stage of the discrete
regulator recursion with its completion of the square
(`MathlibExt/ControlTheory/LQR/FiniteHorizon.lean`) and the conditional laws of the uncontrolled
Kalman filter given the observation history (`CSLibExt/MachineLearning/Sequence/KalmanFilter.lean`);
bjbraams/lean-CKSD (`CKSD/Processes/Kalman/`) the uncontrolled filter, its conditional laws and its
innovations; lonaparte/powerlib-personal (`theorem/Estimation/Kalman*.lean`) and
geometrikz/econlib (`EconLean/Econometrics/TimeSeries/Kalman*.lean`) the gain, Joseph-form and
Riccati-recursion algebra of the uncontrolled filter; FawadHa1der/theorem-atlas has an integer
identity labelled as the certainty-equivalence principle for a two-point error; TUMcps/CORALean
has set-valued Luenberger observers; AnandGokhale/LeanForControl treats controllability,
observability and the Kalman decomposition. Nothing is taken from any of these.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`: `Matrix.charpoly_units_conj`
  (`charpoly (M N M⁻¹) = charpoly N` for a unit `M`); `Matrix.charpoly_fromBlocks_zero₂₁` (the
  characteristic polynomial of `fromBlocks A B 0 D` is the product of those of `A` and `D`);
  `Matrix.charpoly_mul_comm` (`charpoly (A B) = charpoly (B A)` for square matrices);
  `Matrix.charpoly_map` (the characteristic polynomial commutes with a ring map of the entries).
- `Mathlib/LinearAlgebra/Matrix/Charpoly/Eigs.lean`: `Matrix.mem_spectrum_iff_isRoot_charpoly`
  (over a field, the spectrum is the set of roots of the characteristic polynomial);
  `Matrix.spectrum_transpose`.
- `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`: `Matrix.transpose_nonsing_inv`
  (`(A⁻¹)ᵀ = (Aᵀ)⁻¹`). `Mathlib/LinearAlgebra/Matrix/PosDef.lean`: `Matrix.PosDef.isUnit`.
- `Mathlib/Topology/Instances/Matrix.lean`: `continuousAt_matrix_inv` (the inverse is continuous at
  a matrix with invertible determinant). `Mathlib/Analysis/Asymptotics/SpecificAsymptotics.lean`:
  `Filter.Tendsto.cesaro` (Cesàro means of a convergent real sequence converge to its limit).
- `Mathlib/Probability/Kernel/CondDistrib.lean`: `ProbabilityTheory.compProd_map_condDistrib`
  (for almost everywhere measurable `X` and `Y`, the law of `X` composed with `condDistrib Y X` is
  the law of `(X, Y)`); `ProbabilityTheory.condDistrib_ae_eq_of_measure_eq_compProd` (a finite
  kernel with that property agrees with `condDistrib` almost everywhere for the law of `X`);
  `ProbabilityTheory.condExp_ae_eq_integral_condDistrib` (for measurable `X`, the conditional
  expectation of `f ∘ Y` given `X` is the integral of `f` against the conditional law).
- `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`:
  `ProbabilityTheory.multivariateGaussian` (the image of the standard Gaussian under
  `z ↦ μ + √S z`); `ProbabilityTheory.measurable_multivariateGaussian`;
  `ProbabilityTheory.integral_id_multivariateGaussian` (mean `μ`);
  `ProbabilityTheory.covarianceBilin_multivariateGaussian` (for `S` positive semidefinite, the
  covariance form is `(x, y) ↦ x ⬝ᵥ S y`).
- `Mathlib/Probability/Independence/Basic.lean`: `ProbabilityTheory.iIndepFun.indepFun_finset`.
  `Mathlib/Probability/Independence/Integration.lean`:
  `ProbabilityTheory.IndepFun.integral_mul_eq_mul_integral` (the mean of a product of independent
  integrable variables is the product of the means).
- `Mathlib/MeasureTheory/Function/ConditionalExpectation/`: `MeasureTheory.integral_condExp`;
  `MeasureTheory.condExp_mul_of_stronglyMeasurable_left` (pulling out a measurable factor).
- `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`:
  `MeasureTheory.ofReal_integral_eq_lintegral_ofReal`. `Mathlib/MeasureTheory/Integral/Lebesgue/`:
  `MeasureTheory.lintegral_eq_zero_iff` (for measurable `f`), `MeasureTheory.lintegral_finsetSum`.
  `MeasureTheory.Measure.map_map`. `Mathlib/MeasureTheory/MeasurableSpace/Basic.lean`:
  `MeasurableSpace.comap_comp`, `Measurable.comap_le`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/Matrix/Control/Riccati.lean`: `Matrix.innovationCov`,
  `Matrix.kalmanGain`, `Matrix.measurementUpdate`, `Matrix.timeUpdate`, `Matrix.riccatiMap`
  (definitions, as in the Conventions); `Matrix.PosSemidef.riccatiMap` (for `P`, `Q`, `R`
  positive semidefinite, so is `riccatiMap A C Q R P`, for every `A` and `C`). Used in 3.2.
- `TauCeti/Probability/KalmanFilter/Recursion.lean`: `TauCeti.StateSpaceModel` and its
  `predCov`, `filtCov`, `predMean`, `filtMean` (definitions); `TauCeti.StateSpaceModel.predCov_succ`
  (the predicted covariance at `k + 1` is the Riccati map of time `k` at `predCov M k`), used in
  3.2; `TauCeti.StateSpaceModel.posSemidef_filtCov` (if `P₀`, every `Q j` with `j < k` and every
  `R j` with `j ≤ k` are positive semidefinite, so is `filtCov M k`), used in 1.4 and 2.2.
- `TauCeti/Probability/KalmanFilter/GaussianModel.lean`:
  `TauCeti.StateSpaceModel.IsLinearGaussianModel`, `TauCeti.obsWindow` (definitions).
- `TauCeti/Probability/Distributions/Gaussian/Affine.lean`:
  `TauCeti.Probability.map_affine_multivariateGaussian` (for `S` positive semidefinite, the image of
  `N(m, S)` under `x ↦ L x + c` is `N(L m + c, L S Lᵀ)`). Used in 1.4.

### From TauCetiRoadmap.KalmanFiltering

- 4.1: `innovation`, copied verbatim. Its 1.1 and 2.1–2.3 define the objects that the pinned
  Tau Ceti library implements, and 3.1 and 4.2 are read on those.
- 3.1 `TauCetiRoadmap.KalmanFiltering.condDistrib_state_obsWindow`: in the Gaussian model with
  every `R k` positive definite, the conditional law of `x k` given `obsWindow y k` is almost
  everywhere `N(filtMean M t k, filtCov M k)`. Used in 1.4 and 2.2.
- 4.2 `TauCetiRoadmap.KalmanFiltering.iIndepFun_innovation` and
  `TauCetiRoadmap.KalmanFiltering.hasLaw_innovation` (the innovations are independent, the one at
  time `k` with law `N(0, innovationCov (C k) (R k) (predCov M k))`): named in the consequence
  of 1.2.

### From TauCetiRoadmap.LinearQuadraticControl

- 1.1 and 2.1: `IsSchurStable`, `valueMatrix`, `lqrGain`, `IsSchurStabilizable`,
  `IsSchurDetectable`, copied verbatim.
- 1.1 (the two bullets proved there): if `S` and every `Q k` and `R k` with `k < N` are positive
  semidefinite, every `P(k)` is positive semidefinite, and if moreover every `R k` with `k < N` is
  positive definite, so is every `R k + (B k)ᵀ P(k+1) (B k)` with `k < N`; for constant
  coefficients, `P(k) = (riccatiMap Aᵀ Bᵀ Q R)^[N − k] S` for `k ≤ N`. Used in 2.2 and 3.2.
- 4.1 `TauCetiRoadmap.LinearQuadraticControl.isSchurStable_add_mul_lqrGain`: if `R` is positive
  definite, `(A, C)` detectable and `P` a positive semidefinite solution of
  `riccatiMap Aᵀ Bᵀ (Cᵀ C) R P = P`, then `A + B lqrGain A B R P` is Schur stable. Used in 3.1,
  also for the transposed data.
- 4.3 `TauCetiRoadmap.LinearQuadraticControl.tendsto_riccatiMap_iterate`: under the same
  hypotheses, the iterates of `riccatiMap Aᵀ Bᵀ (Cᵀ C) R` from every positive semidefinite matrix
  converge to `P`. Used in 3.2, also for the transposed data.

## References

- Jerome Le Ny, lecture notes for the course *Dynamic programming and stochastic control*,
  University of Pennsylvania, fall 2009, chapter 5, section 5.2, "Linear Quadratic Problems",
  pp. 55–64; posted on the author's teaching page at Polytechnique Montréal. It follows
  Bertsekas, *Dynamic Programming and Optimal Control*, Vol. I, which is cited through these
  notes. Its input weights are positive definite and its state weights positive semidefinite.
- Eduardo D. Sontag, *Mathematical Control Theory: Deterministic Finite Dimensional Systems*,
  second edition, Texts in Applied Mathematics 6, Springer, 1998; the PDF posted on the author's
  web site, with the printed page numbers. Section 7.2, Theorem 32 and its proof, pp. 324–325.
