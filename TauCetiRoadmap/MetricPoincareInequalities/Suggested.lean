module

import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.LinearAlgebra.Matrix.Stochastic
import TauCeti.Combinatorics.Expanders.RotationMap.ZigZag.Basic
import TauCeti.Probability.MarkovChain.DirichletForm
import TauCeti.Topology.MetricSpace.CATZero

/-!
# Metric Poincaré inequalities: target signatures

**This file is not the roadmap.** The definitive document is `README.md`; this file states the
roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the few definitions they need.

Stated here:

* Layer 1: for a stochastic matrix with at least two states, the Poincaré constant for real
  targets is the reciprocal spectral gap (§1.2(a)); every nonzero real inner product space has the
  constant of `ℝ` (§1.2(b)); the two-map constant of a symmetric stochastic matrix, for real and
  Hilbert targets, is `1/(1 − λ(A))` (§1.2(d′)).
* Layer 2: random rounds of midpoint averaging in a CN space under a Poincaré inequality with
  constant `K` contract the pairwise energy and the Fréchet variance by `1 − 1/(2K)` per round in
  expectation (§2.6(b)).
* Layer 3: under the same hypothesis the `n`-step lazy walk, `n ≥ 3K`, and the lazy walk stopped
  at a uniform time below `k ≥ 8K` have Poincaré constant at most `16` (§3.9(c)(i)–(ii)); for
  complete CAT(0) targets the two-map constant of the Cesàro averages of a symmetric stochastic
  matrix obeys the nonlinear spectral calculus of Mendel and Naor (§3.10(b)).
* Layer 4: the two-map constant is sub-multiplicative under the zig-zag product of rotation maps
  (§4.11(b)), and the iteration of Cesàro averaging, edge completion and the zig-zag product keeps
  it bounded (§4.12(a)).

Every headline theorem of the roadmap is statable at the pins.
-/

noncomputable section

open Finset
open scoped ENNReal NNReal Matrix

namespace TauCetiRoadmap.MetricPoincareInequalities

universe u v

/-! ## Layer 1: Poincaré constants -/

/-- The uniform probability `u` on a finite type (Conventions). -/
def uniform (V : Type*) [Fintype V] : V → ℝ := fun _ ↦ (Fintype.card V : ℝ)⁻¹

/-- The kernel `d^p` on a pseudometric space, `p` a real exponent (Conventions). -/
def distPow (X : Type*) [PseudoMetricSpace X] (p : ℝ) : X → X → ℝ := fun a b ↦ dist a b ^ p

/-- The two-map pairwise energy `Var_K(π; f, g) = Σ_(x,y) π(x)π(y) K(f x, g y)` (Conventions);
the pairwise energy of one map is the case `g = f`. -/
def pairEnergy {V X : Type*} [Fintype V] (π : V → ℝ) (K : X → X → ℝ) (f g : V → X) : ℝ :=
  ∑ x, ∑ y, π x * π y * K (f x) (g y)

/-- The two-map energy `E_K(Q, π; f, g) = Σ_(x,y) π(x)Q(x, y) K(f x, g y)` of a matrix `Q`
(Conventions); the energy of one map is the case `g = f`. -/
def kernelEnergy {V X : Type*} [Fintype V] (Q : Matrix V V ℝ) (π : V → ℝ) (K : X → X → ℝ)
    (f g : V → X) : ℝ :=
  ∑ x, ∑ y, π x * Q x y * K (f x) (g y)

/-- The Poincaré constant `γ(Q, π; K) ∈ [0, ∞]` of §1.1(d): the infimum of the reals `γ ≥ 0`
with `Var_K(π; f) ≤ γ·E_K(Q, π; f)` for every `f : V → X`, and `∞` if there is none. -/
def poincareConstKernel {V X : Type*} [Fintype V] (Q : Matrix V V ℝ) (π : V → ℝ)
    (K : X → X → ℝ) : ℝ≥0∞ :=
  ⨅ (γ : ℝ≥0) (_ : ∀ f : V → X, pairEnergy π K f f ≤ γ * kernelEnergy Q π K f f), (γ : ℝ≥0∞)

/-- The two-map constant `γ⁺(Q, π; K)` of §1.1(d): the infimum of the reals `γ ≥ 0` with
`Var_K(π; f, g) ≤ γ·E_K(Q, π; f, g)` for all `f, g : V → X`, and `∞` if there is none. -/
def twoMapPoincareConstKernel {V X : Type*} [Fintype V] (Q : Matrix V V ℝ) (π : V → ℝ)
    (K : X → X → ℝ) : ℝ≥0∞ :=
  ⨅ (γ : ℝ≥0) (_ : ∀ f g : V → X, pairEnergy π K f g ≤ γ * kernelEnergy Q π K f g),
    (γ : ℝ≥0∞)

/-- The Poincaré constant `γ_p(Q, π; X)` of §1.1(a), the constant of the kernel `d^p`. -/
def poincareConst {V : Type*} [Fintype V] (Q : Matrix V V ℝ) (π : V → ℝ) (X : Type*)
    [PseudoMetricSpace X] (p : ℝ) : ℝ≥0∞ :=
  poincareConstKernel Q π (distPow X p)

/-- The two-map constant `γ⁺_p(Q, π; X)` of §1.1(b), the two-map constant of the kernel `d^p`. -/
def twoMapPoincareConst {V : Type*} [Fintype V] (Q : Matrix V V ℝ) (π : V → ℝ) (X : Type*)
    [PseudoMetricSpace X] (p : ℝ) : ℝ≥0∞ :=
  twoMapPoincareConstKernel Q π (distPow X p)

/-- The spectral parameter `λ(A)` of a square matrix (§1.2(d′)): the supremum of `|xᵀ A x|` over
the real vectors `x` with coordinate sum `0` and `xᵀ x ≤ 1`. For a symmetric stochastic matrix it
is the largest absolute value of an eigenvalue other than the eigenvalue `1` of the constants. -/
def zeroSumSpectralRadius {V : Type*} [Fintype V] (A : Matrix V V ℝ) : ℝ :=
  sSup {a : ℝ | ∃ x : V → ℝ, (∑ v, x v) = 0 ∧ (∑ v, x v ^ 2) ≤ 1 ∧ a = |x ⬝ᵥ (A *ᵥ x)|}

/-- §1.2(a): on at least two states, the Poincaré constant of a Markov kernel `κ` for real targets,
with respect to a probability `π` charging every state, is the reciprocal of the spectral gap of
MarkovChainMixing §2.4 (`1/0 = ∞`). The matrix of `κ` is its transition matrix, and every
stochastic matrix is the transition matrix of a Markov kernel. -/
theorem poincareConst_real_eq_inv_spectralGap {V : Type*} [Fintype V] [Nontrivial V]
    [MeasurableSpace V] [MeasurableSingletonClass V] (κ : ProbabilityTheory.Kernel V V)
    [ProbabilityTheory.IsMarkovKernel κ] (π : MeasureTheory.Measure V)
    [MeasureTheory.IsProbabilityMeasure π] (hπ : ∀ x, 0 < π.real {x}) :
    poincareConst κ.transitionMatrix (fun x ↦ π.real {x}) ℝ 2 =
      (ENNReal.ofReal (κ.spectralGap π))⁻¹ := by
  sorry

/-- §1.2(b): for every nonzero real inner product space `H`, the Poincaré constant for maps into
`H` equals that for real maps. The identity holds for every real square matrix `Q` and every real
vector `π`: neither the stochasticity of `Q` nor the positivity of `π` enters its proof, which
splits a map into `H` into its coordinates in an orthonormal basis of the span of its values. -/
theorem poincareConst_innerProductSpace_eq_real {V : Type*} [Fintype V]
    (Q : Matrix V V ℝ) (π : V → ℝ) (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [Nontrivial H] :
    poincareConst Q π H 2 = poincareConst Q π ℝ 2 := by
  sorry

/-- §1.2(d′), the two-map formula of Mendel and Naor: for a symmetric stochastic matrix `A` on a
nonempty finite set, with the uniform probability, and every nonzero real inner product space `H`
(for instance `ℝ`), `γ⁺_2(A; H) = 1/(1 − λ(A))`, with `1/0 = ∞`. -/
theorem twoMapPoincareConst_eq_inv_one_sub {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    (A : Matrix V V ℝ) (hA : A.IsSymm) (hAs : A ∈ Matrix.rowStochastic ℝ V) (H : Type*)
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [Nontrivial H] :
    twoMapPoincareConst A (uniform V) H 2 =
      (ENNReal.ofReal (1 - zeroSumSpectralRadius A))⁻¹ := by
  sorry

/-! ## Layer 2: targets with the CN inequality -/

/-- §2.4: `m` is a CN midpoint map on the pseudometric space `X`: for all `a, b, z`,
`d(z, m(a, b))² ≤ (d(z, a)² + d(z, b)²)/2 − d(a, b)²/4`. A CN space is `X` with such a map. -/
def IsCNMidpoint {X : Type*} [PseudoMetricSpace X] (m : X → X → X) : Prop :=
  ∀ a b z : X, dist z (m a b) ^ 2 ≤ (dist z a ^ 2 + dist z b ^ 2) / 2 - dist a b ^ 2 / 4

/-- The Fréchet variance `V*(f) = inf_z Σ_x π(x) d(z, f x)²` of §2.4(d). -/
def frechetVariance {V X : Type*} [Fintype V] [PseudoMetricSpace X] (π : V → ℝ) (f : V → X) :
    ℝ :=
  ⨅ z : X, ∑ x, π x * dist z (f x) ^ 2

/-- The kernel `P_μ = Σ_σ μ(σ)·permMatrix σ` of a weight `μ` on the permutations of `V`, with
`P_μ(x, y) = μ{σ : σ x = y}` (Conventions). -/
def permKernel {V : Type*} [Fintype V] [DecidableEq V] (μ : Equiv.Perm V → ℝ) : Matrix V V ℝ :=
  ∑ σ, μ σ • σ.permMatrix ℝ

/-- One round of midpoint averaging along `σ`: `f^σ(x) = m(f x, f(σ x))` (Conventions, §2.5). -/
def midpointRound {V X : Type*} (m : X → X → X) (f : V → X) (σ : Equiv.Perm V) : V → X :=
  fun x ↦ m (f x) (f (σ x))

/-- The run from `f` along `σ_0, …, σ_(t−1)`: `f_0 = f` and `f_(s+1) = (f_s)^(σ_s)`
(Conventions). -/
def run {V X : Type*} (m : X → X → X) (f : V → X) {t : ℕ} (σ : Fin t → Equiv.Perm V) : V → X :=
  (List.ofFn σ).foldl (midpointRound m) f

/-- The expectation `𝔼` over `t` independent permutations of law `μ`: the finite sum over
`(σ_0, …, σ_(t−1))` with the weights `μ(σ_0)⋯μ(σ_(t−1))` (Conventions). -/
def runExpect {V : Type*} [Fintype V] [DecidableEq V] (μ : Equiv.Perm V → ℝ) (t : ℕ)
    (F : (Fin t → Equiv.Perm V) → ℝ) : ℝ :=
  ∑ σ : Fin t → Equiv.Perm V, (∏ i, μ (σ i)) * F σ

/-- §2.6(b), random rounds under a Poincaré inequality: let `m` be a CN midpoint map on `X`, `μ` a
probability on the permutations of a finite set `V`, and `K > 0` such that every `g : V → X`
satisfies `Var(g) ≤ K·E(P_μ; g)` (uniform probability, squared distance). Then for every
`f : V → X` and `t ≥ 0` the run with law `μ` satisfies `𝔼 Var(f_t) ≤ (1 − 1/(2K))^t·Var(f)` and
`𝔼 V*(f_t) ≤ (1 − 1/(2K))^t·V*(f)`. -/
theorem expect_pairEnergy_run_le {V X : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
    [PseudoMetricSpace X] {m : X → X → X} (hm : IsCNMidpoint m) {μ : Equiv.Perm V → ℝ}
    (hμ0 : ∀ σ, 0 ≤ μ σ) (hμ1 : ∑ σ, μ σ = 1) {K : ℝ} (hK : 0 < K)
    (hP : ∀ g : V → X, pairEnergy (uniform V) (distPow X 2) g g ≤
      K * kernelEnergy (permKernel μ) (uniform V) (distPow X 2) g g)
    (f : V → X) (t : ℕ) :
    runExpect μ t (fun σ ↦ pairEnergy (uniform V) (distPow X 2) (run m f σ) (run m f σ)) ≤
        (1 - 1 / (2 * K)) ^ t * pairEnergy (uniform V) (distPow X 2) f f ∧
      runExpect μ t (fun σ ↦ frechetVariance (uniform V) (run m f σ)) ≤
        (1 - 1 / (2 * K)) ^ t * frechetVariance (uniform V) f := by
  sorry

/-! ## Layer 3: comparison, powers and lazy walks -/

/-- The lazy kernel `L_μ = (I + P_μ)/2` (Conventions). -/
def lazyKernel {V : Type*} [Fintype V] [DecidableEq V] (μ : Equiv.Perm V → ℝ) : Matrix V V ℝ :=
  (1 / 2 : ℝ) • (1 + permKernel μ)

/-- The Cesàro average `𝒜_t(A) = (1/t) Σ_(0 ≤ s < t) A^s` of a square matrix (Conventions). -/
def cesaro {V : Type*} [Fintype V] [DecidableEq V] (A : Matrix V V ℝ) (t : ℕ) : Matrix V V ℝ :=
  (t : ℝ)⁻¹ • ∑ s ∈ range t, A ^ s

/-- §3.9(c)(i): under the hypothesis of §2.6, for every integer `n ≥ 3K` the `n`-step lazy walk
has `γ_2(L_μⁿ; X) ≤ 16`. -/
theorem poincareConst_lazyKernel_pow_le_sixteen {V X : Type*} [Fintype V] [DecidableEq V]
    [Nonempty V] [PseudoMetricSpace X] {m : X → X → X} (hm : IsCNMidpoint m)
    {μ : Equiv.Perm V → ℝ} (hμ0 : ∀ σ, 0 ≤ μ σ) (hμ1 : ∑ σ, μ σ = 1) {K : ℝ} (hK : 0 < K)
    (hP : ∀ g : V → X, pairEnergy (uniform V) (distPow X 2) g g ≤
      K * kernelEnergy (permKernel μ) (uniform V) (distPow X 2) g g)
    {n : ℕ} (hn : 3 * K ≤ n) :
    poincareConst (lazyKernel μ ^ n) (uniform V) X 2 ≤ 16 := by
  sorry

/-- §3.9(c)(ii): under the hypothesis of §2.6, for every integer `k ≥ 8K` the lazy walk stopped
at a uniform time below `k` has `γ_2(S_k; X) ≤ 16`, where `S_k = 𝒜_k(L_μ)`. -/
theorem poincareConst_cesaro_lazyKernel_le_sixteen {V X : Type*} [Fintype V] [DecidableEq V]
    [Nonempty V] [PseudoMetricSpace X] {m : X → X → X} (hm : IsCNMidpoint m)
    {μ : Equiv.Perm V → ℝ} (hμ0 : ∀ σ, 0 ≤ μ σ) (hμ1 : ∑ σ, μ σ = 1) {K : ℝ} (hK : 0 < K)
    (hP : ∀ g : V → X, pairEnergy (uniform V) (distPow X 2) g g ≤
      K * kernelEnergy (permKernel μ) (uniform V) (distPow X 2) g g)
    {k : ℕ} (hk : 8 * K ≤ k) :
    poincareConst (cesaro (lazyKernel μ) k) (uniform V) X 2 ≤ 16 := by
  sorry

/-- §3.10(b), the case of complete CAT(0) spaces (Mendel and Naor): there is a universal
`c₀ ≥ 1` such that for every complete CAT(0) space `X`, every symmetric stochastic matrix `A` on a
nonempty finite set and every `t ≥ 1`,
`γ⁺((1/t) Σ_(1 ≤ s ≤ t) A^s; X) ≤ c₀·max{1, γ⁺(A; X)/t}` (squared distance, uniform
probability). -/
theorem exists_twoMapPoincareConst_average_le_of_catZero :
    ∃ c₀ : ℝ, 1 ≤ c₀ ∧
      ∀ (X : Type u) [MetricSpace X] [CompleteSpace X] [TauCeti.IsCATZeroSpace X]
        (V : Type v) [Fintype V] [DecidableEq V] [Nonempty V] (A : Matrix V V ℝ),
        A.IsSymm → A ∈ Matrix.rowStochastic ℝ V → ∀ t : ℕ, 1 ≤ t →
          twoMapPoincareConst ((t : ℝ)⁻¹ • ∑ s ∈ Icc 1 t, A ^ s) (uniform V) X 2 ≤
            ENNReal.ofReal c₀ * max 1 (twoMapPoincareConst A (uniform V) X 2 / t) := by
  sorry

/-! ## Layer 4: graph products and their iteration -/

/-- §4.11(b), sub-multiplicativity under the zig-zag product (Mendel and Naor): for involutive
rotation maps `R` on `V × P` and `S` on `P × Q` with nonempty port sets, and every symmetric
kernel `K ≥ 0` on a set `X`, `γ⁺(R ⓩ S; K) ≤ γ⁺(R; K)·γ⁺(S; K)²`, each constant being that of the
normalised matrix with the uniform probability. -/
theorem twoMapPoincareConstKernel_zigZag_le {V P Q X : Type*} [Fintype V] [DecidableEq V]
    [Fintype P] [DecidableEq P] [Nonempty P] [Fintype Q] [Nonempty Q]
    {R : V × P → V × P} (hR : Function.Involutive R) {S : P × Q → P × Q}
    (hS : Function.Involutive S) (K : X → X → ℝ) (hK0 : ∀ a b, 0 ≤ K a b)
    (hKs : ∀ a b, K a b = K b a) :
    twoMapPoincareConstKernel (TauCeti.normAdj (TauCeti.zigZag R S)) (uniform (V × P)) K ≤
      twoMapPoincareConstKernel (TauCeti.normAdj R) (uniform V) K *
        twoMapPoincareConstKernel (TauCeti.normAdj S) (uniform P) K ^ 2 := by
  sorry

/-- The adjacency counts of the Cesàro multigraph `𝒜_t(G)` of a `d`-regular multigraph with
adjacency counts `M` (§4.12): `Σ_(0 ≤ s < t) d^(t−1−s)·M^s`. -/
def cesaroCount {V : Type*} [Fintype V] [DecidableEq V] (d : ℕ) (M : Matrix V V ℕ) (t : ℕ) :
    Matrix V V ℕ :=
  ∑ s ∈ range t, d ^ (t - 1 - s) • M ^ s

/-- The adjacency counts of the `D`-edge completion of a `d`-regular multigraph with adjacency
counts `M` (§1.3(c)(iii)): each edge taken `D / d` times and `D % d` loops added at each vertex. -/
def completionCount {V : Type*} [DecidableEq V] (D d : ℕ) (M : Matrix V V ℕ) : Matrix V V ℕ :=
  (D / d) • M + (D % d) • (1 : Matrix V V ℕ)

/-- §4.12(a), the iteration of Mendel and Naor: let `K ≥ 0` be a symmetric kernel on `X`; `d ≥ 2`
and `t` with `t·d^(2(t−1)) ≤ m`; `G₀` an involutive rotation map on `W × Q`, `|W| = m`, `|Q| = d`,
with `γ⁺(G₀; K) ≤ γ`, `γ ≥ 1`; `C ≥ 1` and `ε ∈ (0, 1]` with `t ≥ (2Cγ²)^(1/ε)`; and suppose that
every finite regular multigraph `G` satisfies `γ⁺(𝒜_t(G); K) ≤ C·max{1, γ⁺(G; K)/t^ε}`. Let `F_0`
be an involutive rotation map with the adjacency counts of `C_(d²)(G₀)` on a copy of `W`, and
`F_(j+1)` one with the counts of `R_j ⓩ G₀` on a copy of `V_j × W`, where `R_j` is any involutive
rotation map with the counts of `C_m(𝒜_t(F_j))` and ports `W`. Then `γ⁺(F_j; K) ≤ 2Cγ²` for
every `j`. -/
theorem twoMapPoincareConstKernel_iterate_le {X : Type*} (K : X → X → ℝ) (hK0 : ∀ a b, 0 ≤ K a b)
    (hKs : ∀ a b, K a b = K b a) {W Q : Type} [Fintype W] [DecidableEq W] [Fintype Q]
    [DecidableEq Q] {d t : ℕ} (hd : 2 ≤ d) (hQ : Fintype.card Q = d)
    (hm : t * d ^ (2 * (t - 1)) ≤ Fintype.card W) {G₀ : W × Q → W × Q}
    (hG₀ : Function.Involutive G₀) {γ C ε : ℝ} (hγ : 1 ≤ γ)
    (hG₀γ : twoMapPoincareConstKernel (TauCeti.normAdj G₀) (uniform W) K ≤ ENNReal.ofReal γ)
    (hC : 1 ≤ C) (hε : 0 < ε) (hε1 : ε ≤ 1) (ht : (2 * C * γ ^ 2) ^ (1 / ε) ≤ t)
    (hyp : ∀ (U P : Type) [Fintype U] [DecidableEq U] [Fintype P] [Nonempty P]
      (G : U × P → U × P), Function.Involutive G →
        twoMapPoincareConstKernel (cesaro (TauCeti.normAdj G) t) (uniform U) K ≤
          ENNReal.ofReal C *
            max 1 (twoMapPoincareConstKernel (TauCeti.normAdj G) (uniform U) K /
              ENNReal.ofReal ((t : ℝ) ^ ε)))
    (Vs : ℕ → Type) [∀ j, Fintype (Vs j)] [∀ j, DecidableEq (Vs j)]
    (F : ∀ j, Vs j × (Q × Q) → Vs j × (Q × Q)) (hF : ∀ j, Function.Involutive (F j))
    (e₀ : Vs 0 ≃ W) (hF₀ : TauCeti.adjCount (F 0) = d • (TauCeti.adjCount G₀).submatrix e₀ e₀)
    (R : ∀ j, Vs j × W → Vs j × W) (hR : ∀ j, Function.Involutive (R j))
    (hRc : ∀ j, TauCeti.adjCount (R j) =
      completionCount (Fintype.card W) (t * d ^ (2 * (t - 1)))
        (cesaroCount (d ^ 2) (TauCeti.adjCount (F j)) t))
    (e : ∀ j, Vs (j + 1) ≃ Vs j × W)
    (hFs : ∀ j, TauCeti.adjCount (F (j + 1)) =
      (TauCeti.adjCount (TauCeti.zigZag (R j) G₀)).submatrix (e j) (e j))
    (j : ℕ) :
    twoMapPoincareConstKernel (TauCeti.normAdj (F j)) (uniform (Vs j)) K ≤
      ENNReal.ofReal (2 * C * γ ^ 2) := by
  sorry

end TauCetiRoadmap.MetricPoincareInequalities
