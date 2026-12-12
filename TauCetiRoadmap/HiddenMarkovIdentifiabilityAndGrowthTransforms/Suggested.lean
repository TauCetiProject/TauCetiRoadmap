import Mathlib

/-!
# Hidden Markov identifiability and growth transforms: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the definitions they need;
every definition has a real body. The model, its joint density, forward and backward variables,
likelihood, smoothing laws, expected counts and Baum–Welch update are copied verbatim from the
roadmap HiddenMarkovModels (its 1.1, 2.1, 3.1, 3.2 and 5.2).

Suppliers used by the README and not restated here: HiddenMarkovModels `HMM.forward_eq_tsum`
(its 2.1); Mathlib `MvPolynomial.pderiv_monomial`, `ConcaveOn.le_map_sum`,
`StrictConcaveOn.map_sum_eq_iff`, `strictConcaveOn_log_Ioi`, `Matrix.rank_mul_le_left` and
`Matrix.rank_le_card_width`.
-/

noncomputable section

open MeasureTheory Finset Matrix
open scoped NNReal ENNReal

namespace TauCetiRoadmap.HiddenMarkovIdentifiabilityAndGrowthTransforms

/-! ## Layer 1: growth transforms of polynomials on products of simplices -/

section GrowthTransform

variable {σ ι : Type*} [Fintype σ] [DecidableEq ι]

/-- 1.1: the product of simplices cut out by the block map `b`: nonnegative vectors whose
coordinates sum to `1` on every block. -/
def ProdSimplex (b : σ → ι) : Set (σ → ℝ) :=
  {x | (∀ j, 0 ≤ x j) ∧ ∀ j, ∑ k with b k = b j, x k = 1}

/-- 1.1: the block total `∑ x k * ∂P/∂x k` over the block of the coordinate `j`. -/
def blockTotal (P : MvPolynomial σ ℝ) (b : σ → ι) (x : σ → ℝ) (j : σ) : ℝ :=
  ∑ k with b k = b j, x k * MvPolynomial.eval x (MvPolynomial.pderiv k P)

/-- 1.1: the Baum–Eagon growth transform of `P` at `x`: on each block of positive total,
`x j * ∂P/∂x j` divided by the block total; on a block of total `0`, `x` itself. -/
def growthTransform (P : MvPolynomial σ ℝ) (b : σ → ι) (x : σ → ℝ) (j : σ) : ℝ :=
  if blockTotal P b x j = 0 then x j
  else x j * MvPolynomial.eval x (MvPolynomial.pderiv j P) / blockTotal P b x j

/-- 1.1: the growth transform maps the product of simplices into itself, does not decrease a
polynomial with nonnegative coefficients, and leaves its value unchanged only at a fixed point. -/
theorem eval_le_eval_growthTransform (P : MvPolynomial σ ℝ) (hP : ∀ m, 0 ≤ P.coeff m)
    (b : σ → ι) {x : σ → ℝ} (hx : x ∈ ProdSimplex b) :
    growthTransform P b x ∈ ProdSimplex b ∧
      MvPolynomial.eval x P ≤ MvPolynomial.eval (growthTransform P b x) P ∧
      (MvPolynomial.eval (growthTransform P b x) P = MvPolynomial.eval x P →
        growthTransform P b x = x) :=
  sorry

/-- 1.2: at a point of the product of simplices with all coordinates positive, the growth
transform fixes `x` exactly when the derivative of `P` at `x` vanishes along every direction
whose block sums are `0`. -/
theorem growthTransform_eq_self_iff (P : MvPolynomial σ ℝ) (hP : ∀ m, 0 ≤ P.coeff m)
    (b : σ → ι) {x : σ → ℝ} (hx : x ∈ ProdSimplex b) (hpos : ∀ j, 0 < x j) :
    growthTransform P b x = x ↔
      ∀ d : σ → ℝ, (∀ j, ∑ k with b k = b j, d k = 0) →
        ∑ j, d j * MvPolynomial.eval x (MvPolynomial.pderiv j P) = 0 :=
  sorry

end GrowthTransform

/-! ## The model (copied verbatim from HiddenMarkovModels) -/

/-- 1.1 of HiddenMarkovModels (copied verbatim): a hidden Markov model with hidden states `S`
and observations in `Y`: the initial law, the transition law of each state, a reference measure
on `Y`, and for each state the density of its emission law with respect to the reference
measure. -/
structure HMM (S Y : Type*) [MeasurableSpace Y] where
  init : PMF S
  trans : S → PMF S
  ref : Measure Y
  dens : S → Y → ℝ≥0
  measurable_dens : ∀ s, Measurable (dens s)
  lintegral_dens : ∀ s, ∫⁻ y, (dens s y : ℝ≥0∞) ∂ref = 1

namespace HMM

variable {S Y : Type*} [MeasurableSpace Y]

/-- 1.1 of HiddenMarkovModels (copied verbatim): the model with a discrete observation space,
counting reference measure and emission laws given as probability mass functions. -/
def ofPMF [DiscreteMeasurableSpace Y] (init : PMF S) (trans : S → PMF S) (emit : S → PMF Y) :
    HMM S Y where
  init := init
  trans := trans
  ref := Measure.count
  dens s y := (emit s y).toNNReal
  measurable_dens _ := Measurable.of_discrete
  lintegral_dens s := by
    rw [lintegral_count]
    simp only [ENNReal.coe_toNNReal ((emit s).apply_ne_top _)]
    exact (emit s).tsum_coe

variable (M : HMM S Y)

/-- 1.1 of HiddenMarkovModels (copied verbatim): the joint density at a state path `x` and an
observation sequence `y` up to time `n`. -/
def jointDensity (x : ℕ → S) (y : ℕ → Y) (n : ℕ) : ℝ≥0∞ :=
  M.init (x 0) * M.dens (x 0) (y 0) *
    ∏ t ∈ range n, (M.trans (x t) (x (t + 1)) * M.dens (x (t + 1)) (y (t + 1)))

/-- 2.1 of HiddenMarkovModels (copied verbatim): the forward variable. -/
def forward (y : ℕ → Y) : ℕ → S → ℝ≥0∞
  | 0 => fun s ↦ M.init s * M.dens s (y 0)
  | t + 1 => fun s' ↦ (∑' s, forward y t s * M.trans s s') * M.dens s' (y (t + 1))

/-- 2.1 of HiddenMarkovModels (copied verbatim): the likelihood of the observations up to time
`n`. -/
def likelihood (y : ℕ → Y) (n : ℕ) : ℝ≥0∞ := ∑' s, M.forward y n s

/-- 3.1 of HiddenMarkovModels (copied verbatim): the backward variable. -/
def backward (y : ℕ → Y) (t : ℕ) : ℕ → S → ℝ≥0∞
  | 0 => fun _ ↦ 1
  | k + 1 => fun s ↦ ∑' s', M.trans s s' * M.dens s' (y (t + 1)) * backward y (t + 1) k s'

/-- 3.2 of HiddenMarkovModels (copied verbatim): the marginal smoothing law at time `t ≤ n`. -/
def smooth (y : ℕ → Y) (n t : ℕ) (s : S) : ℝ≥0∞ :=
  M.forward y t s * M.backward y t (n - t) s / M.likelihood y n

/-- 3.2 of HiddenMarkovModels (copied verbatim): the pairwise smoothing law at times `t` and
`t + 1`, for `t < n`. -/
def smoothPair (y : ℕ → Y) (n t : ℕ) (s s' : S) : ℝ≥0∞ :=
  M.forward y t s * M.trans s s' * M.dens s' (y (t + 1)) * M.backward y (t + 1) (n - (t + 1)) s' /
    M.likelihood y n

/-- 5.2 of HiddenMarkovModels (copied verbatim): the expected number of transitions from `s` to
`s'` before time `n`. -/
def transCount (y : ℕ → Y) (n : ℕ) (s s' : S) : ℝ≥0∞ :=
  ∑ t ∈ range n, M.smoothPair y n t s s'

/-- 5.2 of HiddenMarkovModels (copied verbatim): the expected number of times `t ≤ n` at which
the state is `s` and the observation is `v`. -/
def emitCount [DecidableEq Y] (y : ℕ → Y) (n : ℕ) (s : S) (v : Y) : ℝ≥0∞ :=
  ∑ t ∈ range (n + 1) with y t = v, M.smooth y n t s

/-- 5.2 of HiddenMarkovModels (copied verbatim): `M'` is a Baum–Welch update of `M`. -/
def IsBaumWelchStep [Fintype S] [Fintype Y] [DecidableEq Y] (M M' : HMM S Y) (y : ℕ → Y)
    (n : ℕ) : Prop :=
  (∀ s, M'.init s * ∑ s₀, M.smooth y n 0 s₀ = M.smooth y n 0 s) ∧
    (∀ s s', M'.trans s s' * ∑ s'', M.transCount y n s s'' = M.transCount y n s s') ∧
      ∀ s v, M'.dens s v * ∑ v', M.emitCount y n s v' = M.emitCount y n s v

/-! ## Layer 2: the likelihood as a polynomial and the Baum–Welch update -/

/-- 2.1: the parameters of a model: one variable for each initial probability, each transition
probability and each emission density value. -/
abbrev Param (S Y : Type*) := S ⊕ (S × S) ⊕ (S × Y)

/-- 2.1: the blocks of the parameters: the initial law, the transition row of each state and the
emission row of each state. -/
def paramBlock : Param S Y → Unit ⊕ S ⊕ S
  | .inl _ => .inl ()
  | .inr (.inl p) => .inr (.inl p.1)
  | .inr (.inr p) => .inr (.inr p.1)

/-- 2.1: the parameter vector of a model, as real numbers. -/
def params : Param S Y → ℝ
  | .inl s => (M.init s).toReal
  | .inr (.inl p) => (M.trans p.1 p.2).toReal
  | .inr (.inr p) => (M.dens p.1 p.2 : ℝ)

/-- 2.1: the likelihood polynomial: the sum over the state records of length `n + 1` of the
monomials `init (x 0) · dens (x 0) (y 0) · ∏ trans (x t) (x (t + 1)) · dens (x (t + 1)) (y (t + 1))`
in the parameter variables. -/
def likelihoodPoly [Fintype S] (y : ℕ → Y) (n : ℕ) : MvPolynomial (Param S Y) ℝ :=
  ∑ x : Fin (n + 1) → S,
    MvPolynomial.X (.inl (x 0)) * MvPolynomial.X (.inr (.inr (x 0, y 0))) *
      ∏ t : Fin n, (MvPolynomial.X (.inr (.inl (x t.castSucc, x t.succ))) *
        MvPolynomial.X (.inr (.inr (x t.succ, y (t + 1)))))

/-- 2.1: the expected count of each parameter given the observations: the smoothing law at time
`0` for an initial probability, the expected transition count for a transition probability and
the expected emission count for an emission value. -/
def expectedCount [DecidableEq Y] (y : ℕ → Y) (n : ℕ) : Param S Y → ℝ≥0∞
  | .inl s => M.smooth y n 0 s
  | .inr (.inl p) => M.transCount y n p.1 p.2
  | .inr (.inr p) => M.emitCount y n p.1 p.2

/-- 2.1: the Baum–Eagon identity: the likelihood polynomial at the parameters of `M` is the
likelihood, and each parameter times the partial derivative in it is the likelihood times the
expected count of that parameter. -/
theorem params_mul_pderiv_likelihoodPoly [Fintype S] [DecidableEq Y] (y : ℕ → Y) (n : ℕ) :
    MvPolynomial.eval M.params (likelihoodPoly y n) = (M.likelihood y n).toReal ∧
      ∀ j : Param S Y, M.params j *
          MvPolynomial.eval M.params (MvPolynomial.pderiv j (likelihoodPoly y n)) =
        (M.likelihood y n).toReal * (M.expectedCount y n j).toReal :=
  sorry

/-- 2.2: the Baum–Welch update is the growth transform of the likelihood polynomial: `M'` is an
update of `M` exactly when its parameters agree with the growth transform on every block of
positive total. -/
theorem isBaumWelchStep_iff_growthTransform [Fintype S] [DecidableEq S] [Fintype Y] [DecidableEq Y]
    (M M' : HMM S Y) (y : ℕ → Y) (n : ℕ) :
    IsBaumWelchStep M M' y n ↔
      ∀ j : Param S Y, blockTotal (likelihoodPoly y n) paramBlock M.params j ≠ 0 →
        M'.params j = growthTransform (likelihoodPoly y n) paramBlock M.params j :=
  sorry

/-- 2.3: a model with emission mass functions and no zero parameter is a Baum–Welch update of
itself exactly when it is a critical point of the likelihood on the product of simplices. -/
theorem isBaumWelchStep_self_iff_critical [Fintype S] [DecidableEq S] [Fintype Y]
    [DecidableEq Y]
    [DiscreteMeasurableSpace Y] (init : PMF S) (trans : S → PMF S) (emit : S → PMF Y)
    (hinit : ∀ s, init s ≠ 0) (htrans : ∀ s s', trans s s' ≠ 0) (hemit : ∀ s v, emit s v ≠ 0)
    (y : ℕ → Y) (n : ℕ) :
    IsBaumWelchStep (ofPMF init trans emit) (ofPMF init trans emit) y n ↔
      ∀ d : Param S Y → ℝ, (∀ j : Param S Y, ∑ k with paramBlock k = paramBlock j, d k = 0) →
        ∑ j, d j * MvPolynomial.eval (ofPMF init trans emit).params
          (MvPolynomial.pderiv j (likelihoodPoly y n)) = 0 :=
  sorry

/-! ## Layer 3: posterior decoding -/

/-- 3.1: the expected Hamming distance between a decoding `d` and the hidden state path up to
time `n`, under the conditional law of the path given the observations: the joint densities
weighted by the number of wrongly decoded times, divided by the likelihood. -/
def expectedHamming [Fintype S] [DecidableEq S] (y : ℕ → Y) (n : ℕ) (d : ℕ → S) : ℝ≥0∞ :=
  (∑ x : Fin (n + 1) → S, ((univ.filter fun t : Fin (n + 1) ↦ x t ≠ d t).card : ℝ≥0∞) *
    M.jointDensity (fun i ↦ x (Fin.clamp i n)) y n) / M.likelihood y n

/-- 3.1: when the likelihood is positive, the expected Hamming loss of a decoding is the sum
over the times of the smoothing probability that the decoding is wrong. -/
theorem expectedHamming_eq [Fintype S] [DecidableEq S] (y : ℕ → Y) (n : ℕ) (d : ℕ → S)
    (hL : M.likelihood y n ≠ 0) :
    M.expectedHamming y n d = ∑ t ∈ range (n + 1), (1 - M.smooth y n t (d t)) :=
  sorry

/-- 3.2: posterior decoding: a decoding minimizes the expected Hamming loss exactly when at
every time `t ≤ n` it picks a state of largest smoothing probability. -/
theorem isLeast_expectedHamming_iff [Fintype S] [DecidableEq S] (y : ℕ → Y) (n : ℕ)
    (d : ℕ → S) :
    IsLeast (Set.range (M.expectedHamming y n)) (M.expectedHamming y n d) ↔
      ∀ t ≤ n, ∀ s, M.smooth y n t s ≤ M.smooth y n t (d t) :=
  sorry

/-! ## Layer 4: the law of the observations -/

/-- 4.1: the likelihood of a finite word: `1` for the empty word, and for `v :: w` the
likelihood of the sequence `v, w₀, w₁, …` at horizon `w.length`. -/
def wordProb : List Y → ℝ≥0∞
  | [] => 1
  | v :: w => M.likelihood (fun i ↦ (v :: w).getD i v) w.length

/-- 4.1: on a finite state space every finite submatrix of the Hankel matrix
`(u, v) ↦ wordProb (u ++ v)` has rank at most the number of states. -/
theorem rank_hankel_le [Fintype S] {I J : Type*} [Fintype I] [Fintype J] (u : I → List Y)
    (v : J → List Y) :
    (Matrix.of fun i j ↦ (M.wordProb (u i ++ v j)).toReal).rank ≤ Fintype.card S :=
  sorry

/-- 4.2: two models on finite state spaces with `r` and `r'` states whose likelihoods agree at
all horizons `n ≤ r + r' − 2` agree at all horizons. -/
theorem likelihood_eq_of_forall_le {S' : Type*} [Fintype S] [Fintype S'] (M' : HMM S' Y)
    (h : ∀ n ≤ Fintype.card S + Fintype.card S' - 2, ∀ y, M.likelihood y n = M'.likelihood y n)
    (n : ℕ) (y : ℕ → Y) :
    M.likelihood y n = M'.likelihood y n :=
  sorry

/-- 4.3: identifiability from three consecutive observations: if the initial law of `M` has
full support, its transition matrix is invertible and its emission rows are linearly
independent, every model on the same states with the same law of the first three observations
is obtained from `M` by relabelling the states. -/
theorem exists_perm_of_likelihood_two_eq [Fintype S] [DecidableEq S] [Fintype Y]
    [DiscreteMeasurableSpace Y] (init : PMF S) (trans : S → PMF S) (emit : S → PMF Y)
    (init' : PMF S) (trans' : S → PMF S) (emit' : S → PMF Y)
    (hinit : ∀ s, init s ≠ 0) (htrans : (Matrix.of fun s s' ↦ (trans s s').toReal).det ≠ 0)
    (hemit : LinearIndependent ℝ fun s v ↦ (emit s v).toReal)
    (h : ∀ y, (ofPMF init trans emit).likelihood y 2 = (ofPMF init' trans' emit').likelihood y 2) :
    ∃ σ : Equiv.Perm S, (∀ s, init' s = init (σ s)) ∧ (∀ s s', trans' s s' = trans (σ s) (σ s')) ∧
      ∀ s v, emit' s v = emit (σ s) v :=
  sorry

end HMM

end TauCetiRoadmap.HiddenMarkovIdentifiabilityAndGrowthTransforms
