import Mathlib
import TauCeti.Probability.Kernel.PMF
import TauCeti.Probability.Process.MarkovChain

/-!
# Metastability and capacities of Markov chains: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
targets against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions
they need; every definition has a real body.

The chain is the random walk of a finite electrical network: a reversible Markov chain whose
reversible measure is the weight `c(x) = ∑ y, c(x, y)`, which need not be a probability measure.
The headlines are the mean hitting time formula `meanHittingTime_equilibriumMeasure`, the
renewal bound `eqPotential_le_capacity_div`, the hitting bound `meanHittingTime_le_card_div`,
the two-sided bounds on the mean exit time `le_capacity_mul_meanHittingTime` and
`capacity_mul_meanHittingTime_le`, and the bounds on the principal Dirichlet eigenvalue
`dirichletEigenvalue_bounds`.

Some definitions are verbatim copies of definitions of other roadmaps, made in this namespace
because a roadmap's file cannot import another roadmap's module; each is to be replaced by the
declaration it copies: the network, its weights, its walk, its Laplacian and its two energies
(ElectricalNetworksAndRandomWalks 1.1, 2.1, 2.2 and 2.3) and the mean hitting time
(HittingAndCoverTimes 1.1).
-/

noncomputable section

open MeasureTheory ProbabilityTheory TauCeti.Probability Finset
open scoped ENNReal

namespace TauCetiRoadmap.MetastabilityAndCapacitiesOfMarkovChains

section Copied

variable {S : Type*} [MeasurableSpace S] [MeasurableSingletonClass S]

/-- 3.2 (copied verbatim from HittingAndCoverTimes 1.1, to be replaced by that declaration) The
mean hitting time `E_ν τ_A` of a set `A` by the chain with initial law `ν`, where `τ_A` is the
first time `n ≥ 0` with `X_n ∈ A` and `⊤` if there is none. -/
def meanHittingTime (κ : Kernel S S) [IsMarkovKernel κ] (ν : Measure S) (A : Set S) : ℝ≥0∞ :=
  ∫⁻ ω, ENat.toENNReal (hittingAfter (fun n (ω : ℕ → S) => ω n) A 0 ω) ∂markovChainLaw ν κ

end Copied

/-- 1.1 (copied verbatim from ElectricalNetworksAndRandomWalks 1.1, to be replaced by that
declaration) A network on `V`: a symmetric nonnegative conductance function. Loops `cond x x` are
allowed; a pair `x ≠ y` with `cond x y = 0` is not an edge. -/
structure Network (V : Type*) where
  /-- The conductance `c(x, y)` between `x` and `y`. -/
  cond : V → V → ℝ
  /-- Conductances are symmetric. -/
  symm : ∀ x y, cond x y = cond y x
  /-- Conductances are nonnegative. -/
  nonneg : ∀ x y, 0 ≤ cond x y

namespace Network

section CopiedNetwork

variable {V : Type*} [Fintype V] (N : Network V)

/-- 1.1 (copied verbatim from ElectricalNetworksAndRandomWalks 1.1) The weight
`c(x) = ∑ y, c(x, y)` of a vertex, a loop counted once. -/
def weight (x : V) : ℝ := ∑ y, N.cond x y

/-- 1.1 (copied verbatim from ElectricalNetworksAndRandomWalks 1.1) The total weight
`c_G = ∑ x, c(x)`; on a network without loops it is twice the sum of the edge conductances. -/
def totalWeight : ℝ := ∑ x, N.weight x

/-- 1.1 (copied verbatim from ElectricalNetworksAndRandomWalks 1.1) The graph of the network: `x`
and `y` are adjacent when `x ≠ y` and `0 < c(x, y)`. -/
def graph : SimpleGraph V := SimpleGraph.fromRel fun x y => 0 < N.cond x y

/-- 1.1 (copied verbatim from ElectricalNetworksAndRandomWalks 1.1) The transition law of the
walk at `x`: `y ↦ c(x, y) / c(x)` when `c(x) > 0`, and the point mass at `x` when `c(x) = 0`. -/
def walkPMF (x : V) : PMF V :=
  if hx : 0 < N.weight x then
    PMF.ofFintype (fun y => ENNReal.ofReal (N.cond x y / N.weight x)) (by
      rw [← ENNReal.ofReal_sum_of_nonneg fun y _ => div_nonneg (N.nonneg x y) hx.le,
        ← Finset.sum_div]
      exact (congrArg ENNReal.ofReal (div_self hx.ne')).trans ENNReal.ofReal_one)
  else PMF.pure x

section Walk

variable [MeasurableSpace V] [MeasurableSingletonClass V]

/-- 1.1 (copied verbatim from ElectricalNetworksAndRandomWalks 1.1) The random walk of the
network, as a Markov kernel on `V`. -/
def walk : Kernel V V := Kernel.ofPMF N.walkPMF

/-- 1.1 (copied verbatim from ElectricalNetworksAndRandomWalks 1.1) The walk is a Markov
kernel. -/
instance : IsMarkovKernel N.walk := by
  unfold walk
  infer_instance

end Walk

/-- 2.1 (copied verbatim from ElectricalNetworksAndRandomWalks 2.2) The Dirichlet energy
`½ ∑ x, ∑ y, c(x, y) (f x − f y)²`, each edge counted once. -/
def dirichletEnergy (f : V → ℝ) : ℝ := (1 / 2) * ∑ x, ∑ y, N.cond x y * (f x - f y) ^ 2

/-- 2.3 (copied verbatim from ElectricalNetworksAndRandomWalks 2.3) The energy
`½ ∑ x, ∑ y, θ(x, y)² / c(x, y)` of a flow, each edge counted once. -/
def flowEnergy (θ : V → V → ℝ) : ℝ := (1 / 2) * ∑ x, ∑ y, θ x y ^ 2 / N.cond x y

variable [DecidableEq V]

/-- 3.1 (copied verbatim from ElectricalNetworksAndRandomWalks 2.1) The Laplacian
`diag(c(x)) − (c(x, y))`. Loops cancel on the diagonal. -/
def laplacian : Matrix V V ℝ := Matrix.diagonal N.weight - Matrix.of N.cond

end CopiedNetwork

variable {V : Type*} [Fintype V] [DecidableEq V] (N : Network V)

/-! ## Layer 1: equilibrium potentials, escape probabilities and capacities -/

section Walk

variable [MeasurableSpace V] [MeasurableSingletonClass V]

/-- 1.1 The equilibrium potential `h_{A,B}(x) = P_x(τ_A < τ_B)`: the probability that the walk
started at `x` enters `A` strictly before it enters `B`, both entrance times counted from time
`0`. -/
def eqPotential (A B : Finset V) (x : V) : ℝ :=
  (markovChainLaw (Measure.dirac x) N.walk).real
    {ω | hittingAfter (fun n ω => ω n) (A : Set V) 0 ω <
      hittingAfter (fun n ω => ω n) (B : Set V) 0 ω}

/-- 1.1 The escape probability `P_x(τ_B < τ_A⁺)`: the probability that the walk started at `x`
enters `B` strictly before it returns to `A`, the return time `τ_A⁺` being counted from time
`1`. -/
def escapeProb (A B : Finset V) (x : V) : ℝ :=
  (markovChainLaw (Measure.dirac x) N.walk).real
    {ω | hittingAfter (fun n ω => ω n) (B : Set V) 0 ω <
      hittingAfter (fun n ω => ω n) (A : Set V) 1 ω}

/-- 1.1 The capacity `cap(A, B) = ∑_{x ∈ A} c(x) P_x(τ_B < τ_A⁺)`. For two distinct vertices `a`,
`z`, `escapeProb_eq` of ElectricalNetworksAndRandomWalks 3.1 makes `cap({a}, {z})` the inverse of
the effective resistance. -/
def capacity (A B : Finset V) : ℝ := ∑ x ∈ A, N.weight x * N.escapeProb A B x

/-- 1.1 The normalized equilibrium measure `ν_{A,B}`, the measure on `A` with mass
`c(x) P_x(τ_B < τ_A⁺) / cap(A, B)` at `x`. -/
def equilibriumMeasure (A B : Finset V) : Measure V :=
  ∑ x ∈ A, ENNReal.ofReal (N.weight x * N.escapeProb A B x / N.capacity A B) • Measure.dirac x

/-- 1.1 **First-step analysis of escape probabilities.** For `x ∉ B`,
`P_x(τ_B < τ_A⁺) = ∑ y, P(x, y) P_y(τ_B < τ_A)`. -/
theorem escapeProb_eq_sum (A B : Finset V) {x : V} (hx : x ∉ B) :
    N.escapeProb A B x = ∑ y, (N.walk x).real {y} * N.eqPotential B A y := by
  sorry

/-- 1.2 On a connected network, for disjoint `A`, `B` with `A ∪ B` nonempty, the walk enters `A`
first or `B` first, almost surely: `h_{A,B} + h_{B,A} = 1`. -/
theorem eqPotential_add_eqPotential (hN : N.graph.Connected) {A B : Finset V}
    (hAB : Disjoint A B) (hne : (A ∪ B).Nonempty) (x : V) :
    N.eqPotential A B x + N.eqPotential B A x = 1 := by
  sorry

/-- 1.2 **The flux of the equilibrium potential.** On a connected network, for disjoint `A`, `B`
and `x ∈ A`, `∑ y, c(x, y) (h_{A,B}(x) − h_{A,B}(y)) = c(x) P_x(τ_B < τ_A⁺)`. -/
theorem sum_cond_mul_sub_eqPotential (hN : N.graph.Connected) {A B : Finset V}
    (hAB : Disjoint A B) {x : V} (hx : x ∈ A) :
    ∑ y, N.cond x y * (N.eqPotential A B x - N.eqPotential A B y) =
      N.weight x * N.escapeProb A B x := by
  sorry

/-! ## Layer 2: variational principles for capacities -/

/-- 2.1 **Capacity as energy.** On a connected network, for disjoint nonempty `A`, `B`, the
capacity is the Dirichlet energy of the equilibrium potential, it is symmetric, and it is
positive. -/
theorem capacity_eq_dirichletEnergy (hN : N.graph.Connected) {A B : Finset V}
    (hAB : Disjoint A B) (hA : A.Nonempty) (hB : B.Nonempty) :
    N.capacity A B = N.dirichletEnergy (N.eqPotential A B) ∧
      N.capacity A B = N.capacity B A ∧ 0 < N.capacity A B := by
  sorry

/-- 2.2 **Dirichlet's principle for sets.** On a connected network, for disjoint nonempty `A`,
`B`, the capacity is the least Dirichlet energy of a function equal to `1` on `A` and `0` on
`B`. -/
theorem isLeast_dirichletEnergy_capacity (hN : N.graph.Connected) {A B : Finset V}
    (hAB : Disjoint A B) (hA : A.Nonempty) (hB : B.Nonempty) :
    IsLeast (N.dirichletEnergy '' {f | (∀ x ∈ A, f x = 1) ∧ ∀ x ∈ B, f x = 0})
      (N.capacity A B) := by
  sorry

/-- 2.2 The equilibrium potential is the only minimizer in Dirichlet's principle for sets. -/
theorem eq_eqPotential_of_dirichletEnergy_eq (hN : N.graph.Connected) {A B : Finset V}
    (hAB : Disjoint A B) (hA : A.Nonempty) (hB : B.Nonempty) {f : V → ℝ}
    (hfA : ∀ x ∈ A, f x = 1) (hfB : ∀ x ∈ B, f x = 0)
    (hf : N.dirichletEnergy f = N.capacity A B) :
    f = N.eqPotential A B := by
  sorry

end Walk

/-- 2.3 A unit flow from `A` to `B`: an antisymmetric function on ordered pairs, vanishing where
the conductance vanishes, with divergence `0` outside `A ∪ B` and total divergence `1` over `A`.
-/
structure IsUnitFlowBetween (A B : Finset V) (θ : V → V → ℝ) : Prop where
  /-- The flow is antisymmetric. -/
  antisymm : ∀ x y, θ y x = -θ x y
  /-- The flow vanishes on pairs of conductance `0`. -/
  support : ∀ x y, N.cond x y = 0 → θ x y = 0
  /-- Kirchhoff's node law outside `A ∪ B`. -/
  node : ∀ x, x ∉ A → x ∉ B → ∑ y, θ x y = 0
  /-- The flow has strength `1`: its divergence summed over `A` is `1`. -/
  strength : ∑ x ∈ A, ∑ y, θ x y = 1

section Walk

variable [MeasurableSpace V] [MeasurableSingletonClass V]

/-- 2.3 **Thomson's principle for sets.** On a connected network, for disjoint nonempty `A`, `B`,
`1 / cap(A, B)` is the least energy of a unit flow from `A` to `B`. -/
theorem isLeast_flowEnergy_capacity (hN : N.graph.Connected) {A B : Finset V}
    (hAB : Disjoint A B) (hA : A.Nonempty) (hB : B.Nonempty) :
    IsLeast (N.flowEnergy '' {θ | N.IsUnitFlowBetween A B θ}) (1 / N.capacity A B) := by
  sorry

/-- 2.3 The minimizer in Thomson's principle for sets is the current of the equilibrium
potential divided by the capacity. -/
theorem eq_current_of_flowEnergy_eq (hN : N.graph.Connected) {A B : Finset V}
    (hAB : Disjoint A B) (hA : A.Nonempty) (hB : B.Nonempty) {θ : V → V → ℝ}
    (hθ : N.IsUnitFlowBetween A B θ) (hE : N.flowEnergy θ = 1 / N.capacity A B) :
    θ = fun x y => N.cond x y * (N.eqPotential A B x - N.eqPotential A B y) / N.capacity A B := by
  sorry

/-! ## Layer 3: the Green function and mean hitting times -/

/-- 3.1 The Green function of the Dirichlet problem outside `B`: the inverse of the Laplacian
with the rows and columns of `B` deleted. -/
def dirichletGreen (B : Finset V) : Matrix {x // x ∉ B} {x // x ∉ B} ℝ :=
  (N.laplacian.submatrix Subtype.val Subtype.val)⁻¹

/-- 3.1 **The Green function through capacities.** On a connected network, for nonempty `B` and
`x`, `y` outside `B`, `g_B(x, y) = h_{{x},B}(y) / cap({x}, B)`. -/
theorem dirichletGreen_apply (hN : N.graph.Connected) {B : Finset V} (hB : B.Nonempty)
    {x y : V} (hx : x ∉ B) (hy : y ∉ B) :
    N.dirichletGreen B ⟨x, hx⟩ ⟨y, hy⟩ = N.eqPotential {x} B y / N.capacity {x} B := by
  sorry

/-- 3.2 **The mean hitting time formula.** On a connected network, for disjoint nonempty `A`,
`B`, the walk started from the normalized equilibrium measure `ν_{A,B}` hits `B` in mean time
`(∑ y, c(y) h_{A,B}(y)) / cap(A, B)`. The route goes through `meanHittingTime_ne_top_and_eq_iff`
of HittingAndCoverTimes 1.3; for `A = {a}` and `B = {z}` the formula is
`meanHittingTime_walk_eq_sum` of HittingAndCoverTimes 1.4. -/
theorem meanHittingTime_equilibriumMeasure (hN : N.graph.Connected) {A B : Finset V}
    (hAB : Disjoint A B) (hA : A.Nonempty) (hB : B.Nonempty) :
    meanHittingTime N.walk (N.equilibriumMeasure A B) (B : Set V) =
      ENNReal.ofReal ((∑ y, N.weight y * N.eqPotential A B y) / N.capacity A B) := by
  sorry

/-- 3.3 **The renewal bound.** On a connected network, for sets `A`, `B` with `B` nonempty and
`y` outside `A ∪ B`, `h_{A,B}(y) ≤ cap({y}, A) / cap({y}, B)`. -/
theorem eqPotential_le_capacity_div (hN : N.graph.Connected) {A B : Finset V}
    (hB : B.Nonempty) {y : V} (hyA : y ∉ A) (hyB : y ∉ B) :
    N.eqPotential A B y ≤ N.capacity {y} A / N.capacity {y} B := by
  sorry

/-! ## Layer 4: metastable points, exit times and the principal Dirichlet eigenvalue -/

/-- 4.1 A set `M` of metastable points with constants `a`, `b` and ratio `ε`: from every state
outside `M` the walk reaches `M` before returning with probability at least `b`, between two
distinct points of `M` the escape probability is at most `1/a`, and `1/a ≤ ε b`. -/
structure IsMetastableSet (M : Finset V) (ε a b : ℝ) : Prop where
  /-- The constant `a` is positive. -/
  a_pos : 0 < a
  /-- The constant `b` is positive. -/
  b_pos : 0 < b
  /-- The ratio of the two scales is at most `ε`. -/
  ratio : a⁻¹ ≤ ε * b
  /-- From every state outside `M`, `M` is reached before returning with probability `≥ b`. -/
  recurrence : ∀ z ∉ M, b ≤ N.escapeProb {z} M z
  /-- Between distinct points of `M`, the escape probability is at most `1/a`. -/
  rare : ∀ x ∈ M, ∀ y ∈ M, x ≠ y → N.escapeProb {x} {y} x ≤ a⁻¹

/-- 4.1 **Metastable points are reached fast.** On a connected network, if `b > 0` and from
every state `z` outside `M` the walk reaches `M` before returning to `z` with probability at least
`b`, as for a set of metastable points with constant `b`, then from every state the mean hitting
time of `M` is at most the number of states outside `M` divided by `b`. -/
theorem meanHittingTime_le_card_div (hN : N.graph.Connected) {M : Finset V} {b : ℝ}
    (hb : 0 < b) (hrec : ∀ z ∉ M, b ≤ N.escapeProb {z} M z) (z : V) :
    meanHittingTime N.walk (Measure.dirac z) (M : Set V) ≤
      ENNReal.ofReal ((univ \ M).card / b) := by
  sorry

/-- 4.2 **Lower bound on the mean exit time.** On a connected network, let `B` be nonempty,
`x ∉ B`, `0 ≤ δ`, and `U` a set disjoint from `B` containing `x` such that
`cap({y}, B) ≤ δ cap({y}, {x})` for every `y ∈ U` other than `x`. Then
`(1 − δ) ∑_{y ∈ U} c(y) ≤ cap({x}, B) E_x τ_B`. -/
theorem le_capacity_mul_meanHittingTime (hN : N.graph.Connected) {B U : Finset V}
    (hB : B.Nonempty) {x : V} (hxU : x ∈ U) (hUB : Disjoint U B) {δ : ℝ} (hδ : 0 ≤ δ)
    (hU : ∀ y ∈ U, y ≠ x → N.capacity {y} B ≤ δ * N.capacity {y} {x}) :
    ENNReal.ofReal ((1 - δ) * ∑ y ∈ U, N.weight y) ≤
      ENNReal.ofReal (N.capacity {x} B) * meanHittingTime N.walk (Measure.dirac x) (B : Set V) := by
  sorry

/-- 4.2 **Upper bound on the mean exit time.** On a connected network, let `B` be nonempty,
`x ∉ B`, and `W` a set disjoint from `B` not containing `x` such that
`cap({y}, {x}) ≤ δ cap({y}, B)` for every `y ∈ W`. Then
`cap({x}, B) E_x τ_B ≤ ∑_{y ∉ B ∪ W} c(y) + δ ∑_{y ∈ W} c(y)`. -/
theorem capacity_mul_meanHittingTime_le (hN : N.graph.Connected) {B W : Finset V}
    (hB : B.Nonempty) {x : V} (hxB : x ∉ B) (hxW : x ∉ W) (hWB : Disjoint W B) {δ : ℝ}
    (hW : ∀ y ∈ W, N.capacity {y} {x} ≤ δ * N.capacity {y} B) :
    ENNReal.ofReal (N.capacity {x} B) * meanHittingTime N.walk (Measure.dirac x) (B : Set V) ≤
      ENNReal.ofReal ((∑ y ∈ univ \ (B ∪ W), N.weight y) + δ * ∑ y ∈ W, N.weight y) := by
  sorry

end Walk

/-- 4.3 The principal Dirichlet eigenvalue `λ_B` outside `B`: the infimum of the Dirichlet energy
over the functions vanishing on `B` with `∑ x, c(x) f(x)² = 1`. -/
def dirichletEigenvalue (B : Finset V) : ℝ :=
  sInf (N.dirichletEnergy '' {f | (∀ y ∈ B, f y = 0) ∧ ∑ x, N.weight x * f x ^ 2 = 1})

/-- 4.3 **The principal Dirichlet eigenvalue.** If some state lies outside `B` and every state
outside `B` has positive weight, `λ_B` is the least `λ` for which a nonzero function vanishing on
`B` satisfies `∑ y, c(x, y) (f x − f y) = λ c(x) f x` at every `x ∉ B`. -/
theorem isLeast_dirichletEigenvalue {B : Finset V} (hBc : ∃ x, x ∉ B)
    (hpos : ∀ x ∉ B, 0 < N.weight x) :
    IsLeast {l : ℝ | ∃ f : V → ℝ, f ≠ 0 ∧ (∀ y ∈ B, f y = 0) ∧
        ∀ x ∉ B, ∑ y, N.cond x y * (f x - f y) = l * N.weight x * f x}
      (N.dirichletEigenvalue B) := by
  sorry

section Walk

variable [MeasurableSpace V] [MeasurableSingletonClass V]

/-- 4.4 **Eigenvalue and mean exit times.** On a connected network, for nonempty `B` and
`x ∉ B`: `λ_B max_y E_y τ_B ≥ 1`, and `λ_B ∑_y c(y) h_{{x},B}(y)² ≤ cap({x}, B)`. -/
theorem dirichletEigenvalue_bounds (hN : N.graph.Connected) {B : Finset V} (hB : B.Nonempty)
    {x : V} (hx : x ∉ B) :
    1 ≤ ENNReal.ofReal (N.dirichletEigenvalue B) *
        ⨆ y, meanHittingTime N.walk (Measure.dirac y) (B : Set V) ∧
      N.dirichletEigenvalue B * ∑ y, N.weight y * N.eqPotential {x} B y ^ 2 ≤
        N.capacity {x} B := by
  sorry

/-- 4.5 **A Poincaré inequality from hitting times.** On a connected network, for every state
`z` and every `f`, with `m = (∑ x, c(x) f(x)) / c_G`,
`∑ x, c(x) (f(x) − m)² ≤ (max_y E_y τ_z) · D(f)`. -/
theorem sum_weight_mul_sq_le_meanHittingTime_mul (hN : N.graph.Connected) (z : V)
    (f : V → ℝ) :
    ENNReal.ofReal (∑ x, N.weight x *
        (f x - (∑ y, N.weight y * f y) / N.totalWeight) ^ 2) ≤
      (⨆ y, meanHittingTime N.walk (Measure.dirac y) ({z} : Set V)) *
        ENNReal.ofReal (N.dirichletEnergy f) := by
  sorry

end Walk

end Network

end TauCetiRoadmap.MetastabilityAndCapacitiesOfMarkovChains
