import Mathlib

/-!
# Linear-quadratic-Gaussian control and the separation principle: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
targets against the pinned Mathlib, each with `sorry`, together with the definitions they need;
every definition has a real body. The README's Checks and proof routes are not restated.

States live in `EuclideanSpace ℝ ι`, observations in `EuclideanSpace ℝ κ` and inputs in
`EuclideanSpace ℝ ν`, for finite index types; matrices act through `Matrix.toEuclideanLin`.
Inverses are Mathlib's `⁻¹` on square matrices, which is `0` on a singular matrix; every statement
that uses an inverse assumes what makes the matrix invertible. The covariance recursion, the
state-space model, the filter and the Gaussian model are copied verbatim from KalmanFiltering;
Schur stability, stabilizability, detectability, the regulator gain and the cost-to-go matrices
are copied verbatim from LinearQuadraticControl.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Matrix Filter Topology
open scoped RealInnerProductSpace ENNReal

namespace TauCetiRoadmap.KalmanLQGAndSeparation

section KalmanFiltering

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]

/-- 1.1 (copied verbatim from KalmanFiltering 1.1) The innovation covariance `C P Cᵀ + R` of a
prior covariance `P`, an observation matrix `C` and an observation-noise covariance `R`. -/
def innovationCov (C : Matrix κ ι ℝ) (R : Matrix κ κ ℝ) (P : Matrix ι ι ℝ) : Matrix κ κ ℝ :=
  C * P * Cᵀ + R

/-- 1.1 (copied verbatim from KalmanFiltering 1.1) The Kalman gain `P Cᵀ (C P Cᵀ + R)⁻¹`. -/
def kalmanGain (C : Matrix κ ι ℝ) (R : Matrix κ κ ℝ) (P : Matrix ι ι ℝ) : Matrix ι κ ℝ :=
  P * Cᵀ * (innovationCov C R P)⁻¹

/-- 1.1 (copied verbatim from KalmanFiltering 1.1) The measurement update
`P - P Cᵀ (C P Cᵀ + R)⁻¹ C P` of a covariance. -/
def measurementUpdate (C : Matrix κ ι ℝ) (R : Matrix κ κ ℝ) (P : Matrix ι ι ℝ) :
    Matrix ι ι ℝ :=
  P - kalmanGain C R P * C * P

/-- 1.1 (copied verbatim from KalmanFiltering 1.1) The time update `A P Aᵀ + Q` of a
covariance. -/
def timeUpdate (A : Matrix ι ι ℝ) (Q : Matrix ι ι ℝ) (P : Matrix ι ι ℝ) : Matrix ι ι ℝ :=
  A * P * Aᵀ + Q

/-- 1.1 (copied verbatim from KalmanFiltering 1.1) The Riccati map
`P ↦ A (P - P Cᵀ (C P Cᵀ + R)⁻¹ C P) Aᵀ + Q`: a measurement update followed by a time update. -/
def riccatiMap (A : Matrix ι ι ℝ) (C : Matrix κ ι ℝ) (Q : Matrix ι ι ℝ) (R : Matrix κ κ ℝ)
    (P : Matrix ι ι ℝ) : Matrix ι ι ℝ :=
  timeUpdate A Q (measurementUpdate C R P)

/-- 1.1 (copied verbatim from KalmanFiltering 2.1) The data of a linear state-space model with
states in `EuclideanSpace ℝ ι` and observations in `EuclideanSpace ℝ κ`: transition matrices
`A k`, observation matrices `C k`, process-noise covariances `Q k`, observation-noise covariances
`R k`, and the mean `m₀` and covariance `P₀` of the initial state. -/
structure StateSpaceModel (ι κ : Type*) where
  /-- The transition matrix at time `k`. -/
  A : ℕ → Matrix ι ι ℝ
  /-- The observation matrix at time `k`. -/
  C : ℕ → Matrix κ ι ℝ
  /-- The process-noise covariance at time `k`. -/
  Q : ℕ → Matrix ι ι ℝ
  /-- The observation-noise covariance at time `k`. -/
  R : ℕ → Matrix κ κ ℝ
  /-- The mean of the initial state. -/
  m₀ : EuclideanSpace ℝ ι
  /-- The covariance of the initial state. -/
  P₀ : Matrix ι ι ℝ

/-- 1.1 (copied verbatim from KalmanFiltering 2.2) The predicted covariances `P (k | k - 1)`:
`P₀` at time `0`, then the Riccati map. -/
def predCov (M : StateSpaceModel ι κ) : ℕ → Matrix ι ι ℝ
  | 0 => M.P₀
  | k + 1 => riccatiMap (M.A k) (M.C k) (M.Q k) (M.R k) (predCov M k)

/-- 1.1 (copied verbatim from KalmanFiltering 2.2) The filtered covariances `P (k | k)`: the
measurement update of the predicted one. -/
def filtCov (M : StateSpaceModel ι κ) (k : ℕ) : Matrix ι ι ℝ :=
  measurementUpdate (M.C k) (M.R k) (predCov M k)

/-- 1.1 (copied verbatim from KalmanFiltering 2.2) The predicted means `x̂ (k | k - 1)` along an
observation sequence `ys`: `m₀` at time `0`, then a measurement update with the gain of time `k`
followed by the transition `A k`. It reads `ys j` for `j < k` only. -/
def predMean (M : StateSpaceModel ι κ) (ys : ℕ → EuclideanSpace ℝ κ) :
    ℕ → EuclideanSpace ℝ ι
  | 0 => M.m₀
  | k + 1 => (M.A k).toEuclideanLin
      (predMean M ys k + (kalmanGain (M.C k) (M.R k) (predCov M k)).toEuclideanLin
        (ys k - (M.C k).toEuclideanLin (predMean M ys k)))

/-- 1.1 (copied verbatim from KalmanFiltering 2.2) The filtered means `x̂ (k | k)`: the predicted
mean corrected by the gain times the innovation. It reads `ys j` for `j ≤ k` only. -/
def filtMean (M : StateSpaceModel ι κ) (ys : ℕ → EuclideanSpace ℝ κ) (k : ℕ) :
    EuclideanSpace ℝ ι :=
  predMean M ys k + (kalmanGain (M.C k) (M.R k) (predCov M k)).toEuclideanLin
    (ys k - (M.C k).toEuclideanLin (predMean M ys k))

variable {Ω : Type*} [MeasurableSpace Ω]

/-- 1.1 (copied verbatim from KalmanFiltering 2.3) The linear Gaussian state-space model:
`x (k + 1) = A k (x k) + w k` and `y k = C k (x k) + v k` everywhere, `x 0 ~ N(m₀, P₀)`,
`w k ~ N(0, Q k)`, `v k ~ N(0, R k)`, with `P₀` and every `Q k` positive semidefinite, and the
initial state, the process noises and the observation noises mutually independent. Mutual
independence is stated as independence of the pairs `(w k, v k)` over `k`, independence of `w k`
and `v k` for each `k`, and independence of `x 0` from the whole noise sequence. The primitive
variables are measurable. -/
structure IsLinearGaussianModel (M : StateSpaceModel ι κ) (P : Measure Ω)
    (x : ℕ → Ω → EuclideanSpace ℝ ι) (y : ℕ → Ω → EuclideanSpace ℝ κ)
    (w : ℕ → Ω → EuclideanSpace ℝ ι) (v : ℕ → Ω → EuclideanSpace ℝ κ) : Prop where
  state_succ : ∀ k ω, x (k + 1) ω = (M.A k).toEuclideanLin (x k ω) + w k ω
  obs : ∀ k ω, y k ω = (M.C k).toEuclideanLin (x k ω) + v k ω
  measurable_init : Measurable (x 0)
  measurable_w : ∀ k, Measurable (w k)
  measurable_v : ∀ k, Measurable (v k)
  posSemidef_P₀ : M.P₀.PosSemidef
  posSemidef_Q : ∀ k, (M.Q k).PosSemidef
  hasLaw_init : HasLaw (x 0) (multivariateGaussian M.m₀ M.P₀) P
  hasLaw_w : ∀ k, HasLaw (w k) (multivariateGaussian 0 (M.Q k)) P
  hasLaw_v : ∀ k, HasLaw (v k) (multivariateGaussian 0 (M.R k)) P
  iIndepFun_noise : iIndepFun (fun k ω => (w k ω, v k ω)) P
  indepFun_noise : ∀ k, IndepFun (w k) (v k) P
  indepFun_init : IndepFun (x 0) (fun ω k => (w k ω, v k ω)) P

/-- 1.1 (copied verbatim from KalmanFiltering 2.3) The observations up to time `k`, as a vector
indexed by `Fin (k + 1)`. -/
def obsWindow (y : ℕ → Ω → EuclideanSpace ℝ κ) (k : ℕ) (ω : Ω) :
    Fin (k + 1) → EuclideanSpace ℝ κ :=
  fun j => y j ω

/-- 1.1 (copied verbatim from KalmanFiltering 4.1) The innovation at time `k`: the observation
minus `C k` applied to the predicted mean computed from the earlier observations. -/
def innovation (M : StateSpaceModel ι κ) (y : ℕ → Ω → EuclideanSpace ℝ κ) (k : ℕ) (ω : Ω) :
    EuclideanSpace ℝ κ :=
  y k ω - (M.C k).toEuclideanLin (predMean M (fun j => y j ω) k)

end KalmanFiltering

section LinearQuadraticControl

variable {n m p q : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
  [Fintype p] [DecidableEq p] [Fintype q]

/-- 1.1 (copied verbatim from LinearQuadraticControl 2.1, itself copied from
LinearSystemsAndControl 5.1) `A` is Schur stable when every complex eigenvalue of `A` has
modulus less than one. -/
def IsSchurStable (A : Matrix n n ℝ) : Prop :=
  ∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), ‖μ‖ < 1

/-- 1.1 (copied verbatim from LinearQuadraticControl 1.1) The cost-to-go matrices of the
Riccati recursion: `valueMatrix A B Q R S N k` is `S` for `k ≥ N`, and for `k < N` it is the
control Riccati map of `(A k, B k, Q k, R k)` applied to the matrix at time `k + 1`. -/
def valueMatrix (A : ℕ → Matrix n n ℝ) (B : ℕ → Matrix n m ℝ) (Q : ℕ → Matrix n n ℝ)
    (R : ℕ → Matrix m m ℝ) (S : Matrix n n ℝ) (N k : ℕ) : Matrix n n ℝ :=
  if k < N then riccatiMap (A k)ᵀ (B k)ᵀ (Q k) (R k) (valueMatrix A B Q R S N (k + 1)) else S
termination_by N - k

/-- 1.1 (copied verbatim from LinearQuadraticControl 1.1) The regulator gain
`-(R + Bᵀ P B)⁻¹ Bᵀ P A` of a cost-to-go matrix `P`. -/
def lqrGain (A : Matrix n n ℝ) (B : Matrix n m ℝ) (R : Matrix m m ℝ) (P : Matrix n n ℝ) :
    Matrix m n ℝ :=
  -((R + Bᵀ * P * B)⁻¹ * Bᵀ * P * A)

/-- 1.1 (copied verbatim from LinearQuadraticControl 2.1) `(A, B)` is stabilizable in discrete
time when some state feedback `F` makes `A + B F` Schur stable. -/
def IsSchurStabilizable (A : Matrix n n ℝ) (B : Matrix n m ℝ) : Prop :=
  ∃ F : Matrix m n ℝ, IsSchurStable (A + B * F)

/-- 1.1 (copied verbatim from LinearQuadraticControl 2.1) `(A, C)` is detectable in discrete
time when `(Aᵀ, Cᵀ)` is stabilizable in discrete time, that is, when some output injection `L`
makes `A + L C` Schur stable. -/
def IsSchurDetectable (A : Matrix n n ℝ) (C : Matrix p n ℝ) : Prop :=
  IsSchurStabilizable Aᵀ Cᵀ

end LinearQuadraticControl

variable {ι κ ν : Type*} [Fintype ι] [Fintype κ] [Fintype ν] [DecidableEq ι] [DecidableEq κ]
  [DecidableEq ν]

/-! ## Layer 1: the controlled model and the Kalman filter with inputs -/

/-- 1.1 A policy is admissible when its map at each time `k`, from the observations up to time
`k` to an input, is measurable. -/
def IsAdmissiblePolicy
    (π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν) : Prop :=
  ∀ k, Measurable (π k)

/-- 1.1 The states of the controlled system up to time `k`, from an initial state `x₀`, process
noises `ws`, observation noises `vs` and a policy `π`: `ctrlPrefix M B π x₀ ws vs k j` is the
state at time `j` for `j ≤ k`; its entries at later times carry no meaning. The input at time
`j` is `π j` applied to the observations `C i x(i) + vs i`, `i ≤ j`. -/
def ctrlPrefix (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ)
    (π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν)
    (x₀ : EuclideanSpace ℝ ι) (ws : ℕ → EuclideanSpace ℝ ι) (vs : ℕ → EuclideanSpace ℝ κ) :
    ℕ → ℕ → EuclideanSpace ℝ ι
  | 0 => fun _ => x₀
  | k + 1 => Function.update (ctrlPrefix M B π x₀ ws vs k) (k + 1)
      ((M.A k).toEuclideanLin (ctrlPrefix M B π x₀ ws vs k k) +
        (B k).toEuclideanLin
          (π k fun j => (M.C j).toEuclideanLin (ctrlPrefix M B π x₀ ws vs k j) + vs j) +
        ws k)

variable {Ω : Type*} [MeasurableSpace Ω]

/-- 1.1 The state at time `k` of the system driven by the policy `π`, built from the initial
state `x 0` and the noises `w` and `v`. -/
def ctrlState (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ)
    (π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν)
    (x : ℕ → Ω → EuclideanSpace ℝ ι) (w : ℕ → Ω → EuclideanSpace ℝ ι)
    (v : ℕ → Ω → EuclideanSpace ℝ κ) (k : ℕ) (ω : Ω) : EuclideanSpace ℝ ι :=
  ctrlPrefix M B π (x 0 ω) (fun j => w j ω) (fun j => v j ω) k k

/-- 1.1 The observation at time `k` of the system driven by `π`. -/
def ctrlObs (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ)
    (π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν)
    (x : ℕ → Ω → EuclideanSpace ℝ ι) (w : ℕ → Ω → EuclideanSpace ℝ ι)
    (v : ℕ → Ω → EuclideanSpace ℝ κ) (k : ℕ) (ω : Ω) : EuclideanSpace ℝ κ :=
  (M.C k).toEuclideanLin (ctrlState M B π x w v k ω) + v k ω

/-- 1.1 The input at time `k` of the system driven by `π`: `π k` applied to the observations up
to time `k`. -/
def ctrlInput (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ)
    (π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν)
    (x : ℕ → Ω → EuclideanSpace ℝ ι) (w : ℕ → Ω → EuclideanSpace ℝ ι)
    (v : ℕ → Ω → EuclideanSpace ℝ κ) (k : ℕ) (ω : Ω) : EuclideanSpace ℝ ν :=
  π k (obsWindow (ctrlObs M B π x w v) k ω)

/-- 1.1 The predicted means of the filter with known inputs `us`, along observations `ys`: `m₀`
at time `0`, then a measurement update with the gain of time `k`, the transition `A k` and the
input term `B k (us k)`. It reads `ys j` and `us j` for `j < k` only. -/
def inputPredMean (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ)
    (ys : ℕ → EuclideanSpace ℝ κ) (us : ℕ → EuclideanSpace ℝ ν) : ℕ → EuclideanSpace ℝ ι
  | 0 => M.m₀
  | k + 1 => (M.A k).toEuclideanLin
      (inputPredMean M B ys us k + (kalmanGain (M.C k) (M.R k) (predCov M k)).toEuclideanLin
        (ys k - (M.C k).toEuclideanLin (inputPredMean M B ys us k))) +
      (B k).toEuclideanLin (us k)

/-- 1.1 The filtered means of the filter with known inputs: the predicted mean corrected by the
gain times the innovation. -/
def inputFiltMean (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ)
    (ys : ℕ → EuclideanSpace ℝ κ) (us : ℕ → EuclideanSpace ℝ ν) (k : ℕ) :
    EuclideanSpace ℝ ι :=
  inputPredMean M B ys us k + (kalmanGain (M.C k) (M.R k) (predCov M k)).toEuclideanLin
    (ys k - (M.C k).toEuclideanLin (inputPredMean M B ys us k))

/-- 1.1 The inputs that the policy `π` produces along an observation sequence `ys`. -/
def policyInputs (π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν)
    (ys : ℕ → EuclideanSpace ℝ κ) (j : ℕ) : EuclideanSpace ℝ ν :=
  π j fun i => ys i

/-- 1.2 Under every policy the filtering error of the controlled system equals the filtering
error of the uncontrolled system driven by the same initial state and noises, and the
innovations of the two systems coincide. -/
theorem ctrlFiltError_eq (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ)
    (π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν)
    {x : ℕ → Ω → EuclideanSpace ℝ ι} {y : ℕ → Ω → EuclideanSpace ℝ κ}
    {w : ℕ → Ω → EuclideanSpace ℝ ι} {v : ℕ → Ω → EuclideanSpace ℝ κ}
    (hx : ∀ k ω, x (k + 1) ω = (M.A k).toEuclideanLin (x k ω) + w k ω)
    (hy : ∀ k ω, y k ω = (M.C k).toEuclideanLin (x k ω) + v k ω) (k : ℕ) (ω : Ω) :
    ctrlState M B π x w v k ω -
        inputFiltMean M B (fun j => ctrlObs M B π x w v j ω)
          (fun j => ctrlInput M B π x w v j ω) k =
      x k ω - filtMean M (fun j => y j ω) k ∧
    ctrlObs M B π x w v k ω - (M.C k).toEuclideanLin
        (inputPredMean M B (fun j => ctrlObs M B π x w v j ω)
          (fun j => ctrlInput M B π x w v j ω) k) =
      innovation M y k ω := by
  sorry

/-- 1.3 Under an admissible policy, the observations of the controlled system up to time `k`
generate the same σ-algebra as those of the uncontrolled system. -/
theorem comap_ctrlObsWindow_eq (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ)
    {π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν}
    (hπ : IsAdmissiblePolicy π)
    {x : ℕ → Ω → EuclideanSpace ℝ ι} {y : ℕ → Ω → EuclideanSpace ℝ κ}
    {w : ℕ → Ω → EuclideanSpace ℝ ι} {v : ℕ → Ω → EuclideanSpace ℝ κ}
    (hx : ∀ k ω, x (k + 1) ω = (M.A k).toEuclideanLin (x k ω) + w k ω)
    (hy : ∀ k ω, y k ω = (M.C k).toEuclideanLin (x k ω) + v k ω) (k : ℕ) :
    MeasurableSpace.comap (obsWindow (ctrlObs M B π x w v) k) inferInstance =
      MeasurableSpace.comap (obsWindow y k) inferInstance := by
  sorry

/-- 1.4 The Kalman filter with known inputs. In the linear Gaussian model with positive definite
observation-noise covariances, under every admissible policy, the conditional law of the
controlled state at time `k` given the controlled observations up to time `k` is, almost surely,
Gaussian with the filtered mean of the filter with inputs and the filtered covariance of the
uncontrolled filter. -/
theorem condDistrib_ctrlState {M : StateSpaceModel ι κ} (B : ℕ → Matrix ι ν ℝ)
    {π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν}
    (hπ : IsAdmissiblePolicy π) {P : Measure Ω} [IsProbabilityMeasure P]
    {x : ℕ → Ω → EuclideanSpace ℝ ι} {y : ℕ → Ω → EuclideanSpace ℝ κ}
    {w : ℕ → Ω → EuclideanSpace ℝ ι} {v : ℕ → Ω → EuclideanSpace ℝ κ}
    (h : IsLinearGaussianModel M P x y w v) (hR : ∀ k, (M.R k).PosDef) (k : ℕ) :
    ⇑(condDistrib (ctrlState M B π x w v k) (obsWindow (ctrlObs M B π x w v) k) P)
      =ᵐ[P.map (obsWindow (ctrlObs M B π x w v) k)]
      fun t => multivariateGaussian
        (inputFiltMean M B (Function.extend Fin.val t 0)
          (policyInputs π (Function.extend Fin.val t 0)) k) (filtCov M k) := by
  sorry

/-! ## Layer 2: the cost and the separation theorem -/

/-- 2.1 The pathwise cost identity. Along any input sequence `u` and disturbance sequence `w`
with `x (k + 1) = A k x k + B k u k + w k` for `k < N`, if `S` and every `Q k` and `R k` with
`k < N` are symmetric and every `M(k) = R k + (B k)ᵀ P(k+1) B k` with `k < N` is invertible, the
cost equals `x 0ᵀ P(0) x 0` plus, for each `k < N`, the square `(u k - K(k) x k)ᵀ M(k) (…)`,
the quadratic term `w kᵀ P(k+1) w k` and the cross term `2 w kᵀ P(k+1) (A k x k + B k u k)`. -/
theorem lqCost_noise_eq (A : ℕ → Matrix ι ι ℝ) (B : ℕ → Matrix ι ν ℝ) (Q : ℕ → Matrix ι ι ℝ)
    (R : ℕ → Matrix ν ν ℝ) (S : Matrix ι ι ℝ) (N : ℕ) (hS : S.IsHermitian)
    (hQ : ∀ k < N, (Q k).IsHermitian) (hR : ∀ k < N, (R k).IsHermitian)
    (hM : ∀ k < N, IsUnit (R k + (B k)ᵀ * valueMatrix A B Q R S N (k + 1) * B k))
    (x : ℕ → EuclideanSpace ℝ ι) (u : ℕ → EuclideanSpace ℝ ν) (w : ℕ → EuclideanSpace ℝ ι)
    (hx : ∀ k < N, x (k + 1) = (A k).toEuclideanLin (x k) + (B k).toEuclideanLin (u k) + w k) :
    (∑ k ∈ Finset.range N,
        (⟪x k, (Q k).toEuclideanLin (x k)⟫ + ⟪u k, (R k).toEuclideanLin (u k)⟫)) +
      ⟪x N, S.toEuclideanLin (x N)⟫ =
    ⟪x 0, (valueMatrix A B Q R S N 0).toEuclideanLin (x 0)⟫ +
      ∑ k ∈ Finset.range N,
        (⟪u k - (lqrGain (A k) (B k) (R k) (valueMatrix A B Q R S N (k + 1))).toEuclideanLin (x k),
            (R k + (B k)ᵀ * valueMatrix A B Q R S N (k + 1) * B k).toEuclideanLin
              (u k - (lqrGain (A k) (B k) (R k)
                (valueMatrix A B Q R S N (k + 1))).toEuclideanLin (x k))⟫ +
          ⟪w k, (valueMatrix A B Q R S N (k + 1)).toEuclideanLin (w k)⟫ +
          2 * ⟪w k, (valueMatrix A B Q R S N (k + 1)).toEuclideanLin
            ((A k).toEuclideanLin (x k) + (B k).toEuclideanLin (u k))⟫) := by
  sorry

/-- 2.2 The expected cost over the horizon `N` of the system driven by `π`, a lower Lebesgue
integral of the nonnegative pathwise cost. -/
def lqgCost (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ) (Qc : ℕ → Matrix ι ι ℝ)
    (Rc : ℕ → Matrix ν ν ℝ) (S : Matrix ι ι ℝ) (N : ℕ)
    (π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν)
    (x : ℕ → Ω → EuclideanSpace ℝ ι) (w : ℕ → Ω → EuclideanSpace ℝ ι)
    (v : ℕ → Ω → EuclideanSpace ℝ κ) (P : Measure Ω) : ℝ≥0∞ :=
  ∫⁻ ω, ENNReal.ofReal
    ((∑ k ∈ Finset.range N,
        (⟪ctrlState M B π x w v k ω, (Qc k).toEuclideanLin (ctrlState M B π x w v k ω)⟫ +
          ⟪ctrlInput M B π x w v k ω, (Rc k).toEuclideanLin (ctrlInput M B π x w v k ω)⟫)) +
      ⟪ctrlState M B π x w v N ω, S.toEuclideanLin (ctrlState M B π x w v N ω)⟫) ∂P

/-- 2.2 The optimal value: `m₀ᵀ P(0) m₀ + tr(P(0) P₀)`, plus `tr(P(k+1) Q k)` for the process
noise and `tr(K(k)ᵀ M(k) K(k) P(k|k))` for the estimation error, summed over `k < N`. -/
def lqgOptimalValue (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ) (Qc : ℕ → Matrix ι ι ℝ)
    (Rc : ℕ → Matrix ν ν ℝ) (S : Matrix ι ι ℝ) (N : ℕ) : ℝ :=
  ⟪M.m₀, (valueMatrix M.A B Qc Rc S N 0).toEuclideanLin M.m₀⟫ +
    (valueMatrix M.A B Qc Rc S N 0 * M.P₀).trace +
    (∑ k ∈ Finset.range N, (valueMatrix M.A B Qc Rc S N (k + 1) * M.Q k).trace) +
    ∑ k ∈ Finset.range N,
      ((lqrGain (M.A k) (B k) (Rc k) (valueMatrix M.A B Qc Rc S N (k + 1)))ᵀ *
        (Rc k + (B k)ᵀ * valueMatrix M.A B Qc Rc S N (k + 1) * B k) *
        lqrGain (M.A k) (B k) (Rc k) (valueMatrix M.A B Qc Rc S N (k + 1)) *
        filtCov M k).trace

/-- 2.2 The cost decomposition. In the linear Gaussian model with positive definite
observation-noise covariances, with `Qc k` positive semidefinite and `Rc k` positive definite for
`k < N` and `S` positive semidefinite, under every admissible policy the expected cost is the
optimal value plus, for each `k < N`, the mean of `(u k - K(k) x̂ k)ᵀ M(k) (…)`, where `x̂ k` is
the filtered mean with inputs. -/
theorem lqgCost_eq {M : StateSpaceModel ι κ} (B : ℕ → Matrix ι ν ℝ) {Qc : ℕ → Matrix ι ι ℝ}
    {Rc : ℕ → Matrix ν ν ℝ} {S : Matrix ι ι ℝ} {N : ℕ}
    (hQc : ∀ k < N, (Qc k).PosSemidef) (hRc : ∀ k < N, (Rc k).PosDef) (hS : S.PosSemidef)
    {π : (k : ℕ) → (Fin (k + 1) → EuclideanSpace ℝ κ) → EuclideanSpace ℝ ν}
    (hπ : IsAdmissiblePolicy π) {P : Measure Ω} [IsProbabilityMeasure P]
    {x : ℕ → Ω → EuclideanSpace ℝ ι} {y : ℕ → Ω → EuclideanSpace ℝ κ}
    {w : ℕ → Ω → EuclideanSpace ℝ ι} {v : ℕ → Ω → EuclideanSpace ℝ κ}
    (h : IsLinearGaussianModel M P x y w v) (hR : ∀ k, (M.R k).PosDef) :
    lqgCost M B Qc Rc S N π x w v P =
      ENNReal.ofReal (lqgOptimalValue M B Qc Rc S N) +
        ∑ k ∈ Finset.range N, ∫⁻ ω, ENNReal.ofReal
          ⟪ctrlInput M B π x w v k ω -
              (lqrGain (M.A k) (B k) (Rc k) (valueMatrix M.A B Qc Rc S N (k + 1))).toEuclideanLin
                (inputFiltMean M B (fun j => ctrlObs M B π x w v j ω)
                  (fun j => ctrlInput M B π x w v j ω) k),
            (Rc k + (B k)ᵀ * valueMatrix M.A B Qc Rc S N (k + 1) * B k).toEuclideanLin
              (ctrlInput M B π x w v k ω -
                (lqrGain (M.A k) (B k) (Rc k)
                  (valueMatrix M.A B Qc Rc S N (k + 1))).toEuclideanLin
                  (inputFiltMean M B (fun j => ctrlObs M B π x w v j ω)
                    (fun j => ctrlInput M B π x w v j ω) k))⟫ ∂P := by
  sorry

/-- 2.3 The predicted means of the certainty-equivalent controller along observations `ys`,
with state-feedback gains `K`: the filter with inputs in which the input at time `k` is `K k`
applied to the filtered mean. -/
def cePredMean (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ) (K : ℕ → Matrix ν ι ℝ)
    (ys : ℕ → EuclideanSpace ℝ κ) : ℕ → EuclideanSpace ℝ ι
  | 0 => M.m₀
  | k + 1 => (M.A k + B k * K k).toEuclideanLin
      (cePredMean M B K ys k + (kalmanGain (M.C k) (M.R k) (predCov M k)).toEuclideanLin
        (ys k - (M.C k).toEuclideanLin (cePredMean M B K ys k)))

/-- 2.3 The certainty-equivalent policy: at time `k`, the regulator gain of `P(k+1)` applied to
the filtered mean computed from the observations up to time `k`. -/
def cePolicy (M : StateSpaceModel ι κ) (B : ℕ → Matrix ι ν ℝ) (Qc : ℕ → Matrix ι ι ℝ)
    (Rc : ℕ → Matrix ν ν ℝ) (S : Matrix ι ι ℝ) (N : ℕ) (k : ℕ)
    (t : Fin (k + 1) → EuclideanSpace ℝ κ) : EuclideanSpace ℝ ν :=
  (lqrGain (M.A k) (B k) (Rc k) (valueMatrix M.A B Qc Rc S N (k + 1))).toEuclideanLin
    (cePredMean M B (fun j => lqrGain (M.A j) (B j) (Rc j) (valueMatrix M.A B Qc Rc S N (j + 1)))
        (Function.extend Fin.val t 0) k +
      (kalmanGain (M.C k) (M.R k) (predCov M k)).toEuclideanLin
        (Function.extend Fin.val t 0 k - (M.C k).toEuclideanLin
          (cePredMean M B
            (fun j => lqrGain (M.A j) (B j) (Rc j) (valueMatrix M.A B Qc Rc S N (j + 1)))
            (Function.extend Fin.val t 0) k)))

/-- 2.3 The separation theorem. Under the hypotheses of 2.2, the optimal value is the least
expected cost over all admissible policies; the certainty-equivalent policy is admissible and
attains it; and an admissible policy attains it exactly when, at every time `k < N`, its input is
almost surely the regulator gain applied to the filtered mean with inputs. -/
theorem isLeast_lqgCost {M : StateSpaceModel ι κ} (B : ℕ → Matrix ι ν ℝ) {Qc : ℕ → Matrix ι ι ℝ}
    {Rc : ℕ → Matrix ν ν ℝ} {S : Matrix ι ι ℝ} {N : ℕ}
    (hQc : ∀ k < N, (Qc k).PosSemidef) (hRc : ∀ k < N, (Rc k).PosDef) (hS : S.PosSemidef)
    {P : Measure Ω} [IsProbabilityMeasure P]
    {x : ℕ → Ω → EuclideanSpace ℝ ι} {y : ℕ → Ω → EuclideanSpace ℝ κ}
    {w : ℕ → Ω → EuclideanSpace ℝ ι} {v : ℕ → Ω → EuclideanSpace ℝ κ}
    (h : IsLinearGaussianModel M P x y w v) (hR : ∀ k, (M.R k).PosDef) :
    IsLeast {c | ∃ π, IsAdmissiblePolicy π ∧ c = lqgCost M B Qc Rc S N π x w v P}
        (ENNReal.ofReal (lqgOptimalValue M B Qc Rc S N)) ∧
      IsAdmissiblePolicy (cePolicy M B Qc Rc S N) ∧
      lqgCost M B Qc Rc S N (cePolicy M B Qc Rc S N) x w v P =
        ENNReal.ofReal (lqgOptimalValue M B Qc Rc S N) ∧
      ∀ π, IsAdmissiblePolicy π →
        (lqgCost M B Qc Rc S N π x w v P = ENNReal.ofReal (lqgOptimalValue M B Qc Rc S N) ↔
          ∀ k < N, ctrlInput M B π x w v k =ᵐ[P] fun ω =>
            (lqrGain (M.A k) (B k) (Rc k) (valueMatrix M.A B Qc Rc S N (k + 1))).toEuclideanLin
              (inputFiltMean M B (fun j => ctrlObs M B π x w v j ω)
                (fun j => ctrlInput M B π x w v j ω) k)) := by
  sorry

/-! ## Layer 3: the stationary problem -/

section Observer

variable {R : Type*} [CommRing R] {n m p : Type*} [Fintype n] [DecidableEq n] [Fintype m]
  [Fintype p]

/-- 3.1 The closed loop of the plant `x⁺ = A x + B u`, `y = C x`, the state feedback `u = F z`
and the observer `z⁺ = A z + B u + L (C z - y)`, as one matrix acting on the pair `(x, z)`. -/
def observerClosedLoop (A : Matrix n n R) (B : Matrix n m R) (C : Matrix p n R)
    (F : Matrix m n R) (L : Matrix n p R) : Matrix (n ⊕ n) (n ⊕ n) R :=
  fromBlocks A (B * F) (-(L * C)) (A + L * C + B * F)

end Observer

section Stationary

variable {p q : Type*} [Fintype p] [DecidableEq p] [Fintype q]

/-- 3.1 Stability of the steady-state LQG controller. Let `Rc` and `R` be positive definite, let
`P` be a positive semidefinite solution of the control algebraic Riccati equation with state
weight `Cqᵀ Cq`, where `(A, Cq)` is detectable, and let `Pf` be a positive semidefinite fixed
point of the filter Riccati map with process-noise covariance `G Gᵀ`, where `(A, G)` is
stabilizable. Then the closed loop of the plant, the state feedback of `P` and the
steady-state Kalman filter in its filtered form is Schur stable. -/
theorem isSchurStable_lqgClosedLoop (A : Matrix ι ι ℝ) (B : Matrix ι ν ℝ) (C : Matrix κ ι ℝ)
    (Cq : Matrix p ι ℝ) (G : Matrix ι q ℝ) (Rc : Matrix ν ν ℝ) (R : Matrix κ κ ℝ)
    (hRc : Rc.PosDef) (hR : R.PosDef) (hdq : IsSchurDetectable A Cq)
    (hs : IsSchurStabilizable A G)
    {P Pf : Matrix ι ι ℝ} (hP : P.PosSemidef) (hdare : riccatiMap Aᵀ Bᵀ (Cqᵀ * Cq) Rc P = P)
    (hPf : Pf.PosSemidef) (hfare : riccatiMap A C (G * Gᵀ) R Pf = Pf) :
    IsSchurStable
      (observerClosedLoop A B (C * A) (lqrGain A B Rc P) (-kalmanGain C R Pf)) := by
  sorry

/-- 3.2 The average optimal cost. For the time-invariant model with transition `A`, observation
matrix `C`, process-noise covariance `G Gᵀ`, positive definite observation-noise covariance `R`,
positive semidefinite initial covariance `P₀`, state weight `Cqᵀ Cq`, positive definite input
weight `Rc` and positive semidefinite terminal weight `S`, under the hypotheses of 3.1 the
optimal value over the horizon `N`, divided by `N`, tends to `tr(P G Gᵀ) + tr(Kᵀ M K P⁺)`, with
`K` the regulator gain of `P`, `M = Rc + Bᵀ P B` and `P⁺` the measurement update of `Pf`. -/
theorem tendsto_lqgOptimalValue_div (A : Matrix ι ι ℝ) (B : Matrix ι ν ℝ) (C : Matrix κ ι ℝ)
    (Cq : Matrix p ι ℝ) (G : Matrix ι q ℝ) (Rc : Matrix ν ν ℝ) (R : Matrix κ κ ℝ)
    (S P₀ : Matrix ι ι ℝ) (m₀ : EuclideanSpace ℝ ι)
    (hRc : Rc.PosDef) (hR : R.PosDef) (hS : S.PosSemidef) (hP₀ : P₀.PosSemidef)
    (hdq : IsSchurDetectable A Cq) (hs : IsSchurStabilizable A G)
    {P Pf : Matrix ι ι ℝ} (hP : P.PosSemidef) (hdare : riccatiMap Aᵀ Bᵀ (Cqᵀ * Cq) Rc P = P)
    (hPf : Pf.PosSemidef) (hfare : riccatiMap A C (G * Gᵀ) R Pf = Pf) :
    Tendsto
      (fun N : ℕ => lqgOptimalValue
          { A := fun _ => A, C := fun _ => C, Q := fun _ => G * Gᵀ, R := fun _ => R,
            m₀ := m₀, P₀ := P₀ }
          (fun _ => B) (fun _ => Cqᵀ * Cq) (fun _ => Rc) S N / N)
      atTop
      (𝓝 ((P * (G * Gᵀ)).trace +
        ((lqrGain A B Rc P)ᵀ * (Rc + Bᵀ * P * B) * lqrGain A B Rc P *
          measurementUpdate C R Pf).trace)) := by
  sorry

end Stationary

end TauCetiRoadmap.KalmanLQGAndSeparation
