import Mathlib
import TauCeti.Combinatorics.Optimization.QuadraticBinary.Basic
import TauCeti.MeasureTheory.OptimalTransport.Wasserstein.Basic
import TauCeti.Probability.Distributions.Gibbs.Basic
import TauCeti.Probability.Kernel.Glauber
import TauCeti.Probability.Kernel.Matrix.Transition
import TauCeti.Probability.MarkovChain.AbsoluteSpectralGap
import TauCeti.Probability.MarkovChain.DirichletForm
import TauCeti.Probability.MarkovChain.Mixing
import TauCeti.Probability.MarkovChain.PathCoupling

/-!
# Glauber dynamics of the Ising model: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with
the definitions they need; every definition has a real body. Every headline theorem of the README is
statable at the pins and is stated here, as are the tree lemmas of 4.2. The README's remaining
targets, API lists and Checks are not restated.

The spins `TauCeti.spin`, the Ising energy `TauCeti.ising`, the Gibbs law `TauCeti.gibbs`, the
Glauber dynamics `MeasureTheory.Measure.glauber`, and the distance to stationarity, mixing time,
transition matrix, absolute spectral gap, Dirichlet form and spectral gap of a kernel
(`ProbabilityTheory.Kernel.tvToStationary`, `mixingTime`, `transitionMatrix`, `absSpectralGap`,
`dirichletForm`, `spectralGap`) are Tau Ceti's. The backward composition `backwardMap` and the
backward coalescence time `backwardCoalescenceTime` are verbatim copies of definitions of
CouplingFromThePast 1.1 and 2.1, which owns them and whose Lean file cannot be imported.

Configurations are `x : V → Bool`; the spin `spin x v` is `−1` when `x v` is true and `1`
otherwise. The Ising law of a graph `G` at inverse temperature `β` is the Gibbs law of the energy
`ising (−½ A) 0`, where `A` is the adjacency matrix: `ising` sums over ordered pairs, so this is
`−Σ_{{v,w} ∈ E} σ(v) σ(w)` summed over the edges. Total variation is normalized as in Tau Ceti's
`Kernel.tvToStationary`: the distance of two probability measures is `tvDist μ ν / 2`.
-/

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Finset
open scoped NNReal ENNReal Matrix

namespace TauCetiRoadmap.GlauberDynamicsOfTheIsingModel

/-! ## Definitions copied verbatim from CouplingFromThePast 1.1 and 2.1 -/

section CopiedFromCouplingFromThePast

variable {S ξ Ω : Type*}

/-- 1.3 (copied verbatim from CouplingFromThePast 1.1): the backward composition
`F_t = f(·, u 0) ∘ f(·, u 1) ∘ ⋯ ∘ f(·, u (t − 1))`, in which `u k` is the noise of the step from
time `−(k + 1)` to time `−k`. The oldest noise acts first. -/
def backwardMap (f : S → ξ → S) (u : ℕ → ξ) : ℕ → S → S
  | 0 => id
  | t + 1 => fun x => backwardMap f u t (f x (u t))

/-- 1.3 (copied verbatim from CouplingFromThePast 2.1): the backward coalescence time, the least
`t` at which the backward composition is constant, and `⊤` if there is none. -/
def backwardCoalescenceTime (f : S → ξ → S) (u : ℕ → ξ) : ℕ∞ :=
  ⨅ (t : ℕ) (_ : ∀ x y, backwardMap f u t x = backwardMap f u t y), (t : ℕ∞)

end CopiedFromCouplingFromThePast

/-! ## Layer 1: the Ising law and its heat-bath dynamics -/

section Ising

variable {V : Type*} [Fintype V] [DecidableEq V] [MeasurableSpace (V → Bool)]
  [MeasurableSingletonClass (V → Bool)]

/-- 1.1: the Ising law `π_β(σ) ∝ exp(β Σ_{{v,w} ∈ E} σ(v) σ(w))` of a finite simple graph `G`
at inverse temperature `β`, with no external field: the Gibbs law of the energy
`ising (−½ A) 0`, where `A` is the adjacency matrix of `G`. -/
def isingGibbs (G : SimpleGraph V) [DecidableRel G.Adj] (β : ℝ) : Measure (V → Bool) :=
  TauCeti.gibbs (TauCeti.ising (-(1 / 2 : ℝ) • G.adjMatrix ℝ) 0) β

/-- 1.1: the sum `S(x, v) = Σ_{w ∼ v} σ(w)` of the spins of the neighbours of `v`. -/
def neighbourSum (G : SimpleGraph V) [DecidableRel G.Adj] (x : V → Bool) (v : V) : ℝ :=
  ∑ w ∈ G.neighborFinset v, TauCeti.spin x w

/-- 1.2: the heat-bath formula. The Glauber dynamics of the Ising law picks a uniform vertex `v`
and gives it the spin `+1` (the value `false`) with probability `(1 + tanh(β S(x, v)))/2` and the
spin `−1` (the value `true`) with the complementary probability; every real `β` is allowed. -/
theorem glauber_isingGibbs_apply (G : SimpleGraph V) [DecidableRel G.Adj] (β : ℝ)
    (x : V → Bool) :
    (isingGibbs G β).glauber x = (Fintype.card V : ℝ≥0∞)⁻¹ • ∑ v : V,
      (ENNReal.ofReal ((1 + Real.tanh (β * neighbourSum G x v)) / 2) •
          Measure.dirac (Function.update x v false) +
        ENNReal.ofReal ((1 - Real.tanh (β * neighbourSum G x v)) / 2) •
          Measure.dirac (Function.update x v true)) :=
  sorry

/-- 1.3: the heat-bath update driven by a site `v` and a number `u ∈ [0, 1]`: the spin at `v`
becomes `+1` (the value `false`) when `u ≤ (1 + tanh(β S(x, v)))/2` and `−1` (the value `true`)
otherwise; the other spins are kept. -/
def isingUpdate (G : SimpleGraph V) [DecidableRel G.Adj] (β : ℝ) (x : V → Bool)
    (vu : V × unitInterval) : V → Bool :=
  Function.update x vu.1 (decide ((1 + Real.tanh (β * neighbourSum G x vu.1)) / 2 < (vu.2 : ℝ)))

/-- 1.3: with a uniform site and an independent uniform number in `[0, 1]`, the heat-bath update
from `x` has law `glauber (isingGibbs G β) x`: it is a random mapping representation of the
Glauber dynamics. -/
theorem map_isingUpdate [MeasurableSpace V] [MeasurableSingletonClass V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (β : ℝ) (x : V → Bool) :
    ((Measure.uniformOfFinset (univ : Finset V)).prod (volume : Measure unitInterval)).map
      (isingUpdate G β x) = (isingGibbs G β).glauber x :=
  sorry

/-- 1.3: for `β ≥ 0` every heat-bath update is monotone for the coordinatewise order on
`V → Bool` (`false < true`, so more `true` values means more spins `−1`). -/
theorem monotone_isingUpdate (G : SimpleGraph V) [DecidableRel G.Adj] {β : ℝ} (hβ : 0 ≤ β)
    (vu : V × unitInterval) : Monotone fun x ↦ isingUpdate G β x vu :=
  sorry

end Ising

/-! ## Layer 2: contraction -/

section Chen

variable {S : Type*} [MeasurableSpace S] [MeasurableSingletonClass S]

/-- 2.1: Chen's theorem. If the transportation distance between the rows of a Markov kernel on a
finite metric space contracts every distance by the factor `θ`, then every complex eigenvalue
`z ≠ 1` of its transition matrix has `‖z‖ ≤ θ`. -/
theorem norm_le_of_wassersteinEDist_le [Fintype S] [DecidableEq S] [MetricSpace S]
    (κ : Kernel S S) [IsMarkovKernel κ] (θ : ℝ≥0)
    (hθ : ∀ x y, TauCeti.wassersteinEDist 1 (κ x) (κ y) ≤ θ * edist x y) {z : ℂ}
    (hz : z ∈ spectrum ℂ (κ.transitionMatrix.map (algebraMap ℝ ℂ))) (hz1 : z ≠ 1) :
    ‖z‖ ≤ θ :=
  sorry

end Chen

section Ising

variable {V : Type*} [Fintype V] [DecidableEq V] [MeasurableSpace (V → Bool)]
  [MeasurableSingletonClass (V → Bool)]

/-- 2.2: the one-step coupling of the Ising heat bath. For `β ≥ 0`, two configurations that
differ only at `v` have one-step laws with a coupling whose expected Hamming distance is at most
`1 − (1 − Δ tanh β)/n`. -/
theorem exists_isCoupling_integral_hammingDist_le (G : SimpleGraph V) [DecidableRel G.Adj]
    {β : ℝ} (hβ : 0 ≤ β) (x : V → Bool) (v : V) :
    ∃ γ : Measure ((V → Bool) × (V → Bool)),
      TauCeti.IsCoupling γ ((isingGibbs G β).glauber x)
        ((isingGibbs G β).glauber (Function.update x v (!x v))) ∧
      ∫ p, (hammingDist p.1 p.2 : ℝ) ∂γ ≤
        1 - (1 - G.maxDegree * Real.tanh β) / Fintype.card V :=
  sorry

/-- 2.2: the one-step coupling on a graph all of whose degrees are even: the bound improves to
`1 − (1 − (Δ/2) tanh 2β)/n`. -/
theorem exists_isCoupling_integral_hammingDist_le_of_even (G : SimpleGraph V)
    [DecidableRel G.Adj] (heven : ∀ w, Even (G.degree w)) {β : ℝ} (hβ : 0 ≤ β) (x : V → Bool)
    (v : V) :
    ∃ γ : Measure ((V → Bool) × (V → Bool)),
      TauCeti.IsCoupling γ ((isingGibbs G β).glauber x)
        ((isingGibbs G β).glauber (Function.update x v (!x v))) ∧
      ∫ p, (hammingDist p.1 p.2 : ℝ) ∂γ ≤
        1 - (1 - G.maxDegree / 2 * Real.tanh (2 * β)) / Fintype.card V :=
  sorry

/-! ## Layer 3: fast mixing at high temperature -/

/-- 3.1: fast mixing when `Δ tanh β < 1`. With `c = 1 − Δ tanh β`, the absolute spectral gap is
at least `c / n` (the relaxation time is at most `n / c`), `d(t) ≤ n (1 − c/n)^t`, and
`t_mix(ε) ≤ ⌈n (log n + log(1/ε)) / c⌉₊`. -/
theorem glauber_isingGibbs_fastMixing [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj]
    {β : ℝ} (hβ : 0 ≤ β) (hc : G.maxDegree * Real.tanh β < 1) :
    (1 - G.maxDegree * Real.tanh β) / Fintype.card V ≤
        (isingGibbs G β).glauber.absSpectralGap ∧
      (∀ t : ℕ, (isingGibbs G β).glauber.tvToStationary (isingGibbs G β) t ≤
        Fintype.card V * (1 - (1 - G.maxDegree * Real.tanh β) / Fintype.card V) ^ t) ∧
      ∀ ε : ℝ, 0 < ε → (isingGibbs G β).glauber.mixingTime (isingGibbs G β) ε ≤
        (⌈Fintype.card V * (Real.log (Fintype.card V) + Real.log (1 / ε)) /
          (1 - G.maxDegree * Real.tanh β)⌉₊ : ℕ) :=
  sorry

/-- 3.1: fast mixing on a graph all of whose degrees are even, when `(Δ/2) tanh 2β < 1`: the
three bounds hold with `c_e = 1 − (Δ/2) tanh 2β` in place of `c`. -/
theorem glauber_isingGibbs_fastMixing_of_even [Nonempty V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (heven : ∀ w, Even (G.degree w)) {β : ℝ} (hβ : 0 ≤ β)
    (hc : G.maxDegree / 2 * Real.tanh (2 * β) < 1) :
    (1 - G.maxDegree / 2 * Real.tanh (2 * β)) / Fintype.card V ≤
        (isingGibbs G β).glauber.absSpectralGap ∧
      (∀ t : ℕ, (isingGibbs G β).glauber.tvToStationary (isingGibbs G β) t ≤
        Fintype.card V *
          (1 - (1 - G.maxDegree / 2 * Real.tanh (2 * β)) / Fintype.card V) ^ t) ∧
      ∀ ε : ℝ, 0 < ε → (isingGibbs G β).glauber.mixingTime (isingGibbs G β) ε ≤
        (⌈Fintype.card V * (Real.log (Fintype.card V) + Real.log (1 / ε)) /
          (1 - G.maxDegree / 2 * Real.tanh (2 * β))⌉₊ : ℕ) :=
  sorry

/-- 3.2: the complete graph at `β = α/n` with `0 ≤ α < 1`:
`t_mix(ε) ≤ ⌈n (log n + log(1/ε)) / (1 − α)⌉₊`. -/
theorem mixingTime_glauber_isingGibbs_top_le [Nonempty V] {α : ℝ} (hα0 : 0 ≤ α) (hα1 : α < 1)
    {ε : ℝ} (hε : 0 < ε) :
    (isingGibbs (⊤ : SimpleGraph V) (α / Fintype.card V)).glauber.mixingTime
        (isingGibbs (⊤ : SimpleGraph V) (α / Fintype.card V)) ε ≤
      (⌈Fintype.card V * (Real.log (Fintype.card V) + Real.log (1 / ε)) / (1 - α)⌉₊ : ℕ) :=
  sorry

/-- 3.3: exact sampling at high temperature. For `β ≥ 0`, driving the heat-bath updates by
independent uniform pairs (site, number), the backward coalescence time `T` of coupling from the
past satisfies `P(T > t) ≤ 2 n² (1 − c/n)^t` with `c = 1 − Δ tanh β`. -/
theorem measureReal_lt_backwardCoalescenceTime_isingUpdate_le [MeasurableSpace V]
    [MeasurableSingletonClass V] (G : SimpleGraph V) [DecidableRel G.Adj] {β : ℝ} (hβ : 0 ≤ β)
    {Ω : Type*} [MeasurableSpace Ω] {U : ℕ → Ω → V × unitInterval} {P : Measure Ω}
    (hU : ∀ i, Measurable (U i)) (hindep : iIndepFun U P)
    (hlaw : ∀ i, HasLaw (U i)
      ((Measure.uniformOfFinset (univ : Finset V)).prod (volume : Measure unitInterval)) P)
    (t : ℕ) :
    P.real {ω | (t : ℕ∞) < backwardCoalescenceTime (isingUpdate G β) (fun i ↦ U i ω)} ≤
      2 * (Fintype.card V : ℝ) ^ 2 *
        (1 - (1 - G.maxDegree * Real.tanh β) / Fintype.card V) ^ t :=
  sorry

/-! ## Layer 4: the cycle, the tree and the removal of edges -/

/-- 4.3: removing edges. If `G' ≤ G`, `r` edges of `G` are missing from `G'`, `Δ` is the maximum
degree of `G` and `β ≥ 0`, the spectral gaps satisfy `γ' ≤ exp(2β(Δ + 2r)) γ`. -/
theorem spectralGap_glauber_isingGibbs_le_of_le (G G' : SimpleGraph V) [DecidableRel G.Adj]
    [DecidableRel G'.Adj] (hle : G' ≤ G) {β : ℝ} (hβ : 0 ≤ β) :
    (isingGibbs G' β).glauber.spectralGap (isingGibbs G' β) ≤
      Real.exp (2 * β * (G.maxDegree + 2 * (G.edgeFinset \ G'.edgeFinset).card)) *
        (isingGibbs G β).glauber.spectralGap (isingGibbs G β) :=
  sorry

end Ising

/-- 4.1: the `n`-cycle with `n ≥ 3` and `β ≥ 0`: the absolute spectral gap of the Glauber
dynamics is exactly `(1 − tanh 2β)/n`, that is, `t_rel = n / (1 − tanh 2β)`. -/
theorem absSpectralGap_glauber_isingGibbs_cycleGraph (n : ℕ) (hn : 3 ≤ n)
    [MeasurableSpace (Fin n → Bool)] [MeasurableSingletonClass (Fin n → Bool)] {β : ℝ}
    (hβ : 0 ≤ β) :
    (isingGibbs (SimpleGraph.cycleGraph n) β).glauber.absSpectralGap =
      (1 - Real.tanh (2 * β)) / n :=
  sorry

/-- 4.2: the complete rooted `b`-ary tree of depth `k`, on the vertices
`0, 1, …, Σ_{d ≤ k} b^d − 1` numbered level by level: the parent of a vertex `j > 0` is
`(j − 1) / b`. -/
def baryTree (b k : ℕ) : SimpleGraph (Fin (∑ d ∈ range (k + 1), b ^ d)) :=
  SimpleGraph.fromRel fun i j ↦ 0 < j.val ∧ i.val = (j.val - 1) / b

/-- 4.2: the depth `|j|` of a vertex of `baryTree b k`: the least `d` with
`j < Σ_{e ≤ d} b^e`, so that the vertices of depth `d` are those numbered from `Σ_{e < d} b^e`
to `Σ_{e ≤ d} b^e − 1`. -/
def baryDepth (b k : ℕ) (j : Fin (∑ d ∈ range (k + 1), b ^ d)) : ℕ :=
  Nat.find (p := fun d ↦ j.val < ∑ e ∈ range (d + 1), b ^ e) ⟨k, j.isLt⟩

/-- 4.2: two vertices of `baryTree b k` are adjacent exactly when one is the parent of the
other. -/
theorem baryTree_adj_iff (b k : ℕ) (i j : Fin (∑ d ∈ range (k + 1), b ^ d)) :
    (baryTree b k).Adj i j ↔
      (0 < j.val ∧ i.val = (j.val - 1) / b) ∨ (0 < i.val ∧ j.val = (i.val - 1) / b) :=
  sorry

/-- 4.2: the children of `i` are the vertices `b i + 1, …, b i + b` (those present). -/
theorem baryTree_parent_eq_iff (b k : ℕ) (i j : Fin (∑ d ∈ range (k + 1), b ^ d)) :
    (0 < j.val ∧ (j.val - 1) / b = i.val) ↔ (b * i.val + 1 ≤ j.val ∧ j.val ≤ b * i.val + b) :=
  sorry

/-- 4.2: every vertex has depth at most `k`. -/
theorem baryDepth_le (b k : ℕ) (j : Fin (∑ d ∈ range (k + 1), b ^ d)) : baryDepth b k j ≤ k :=
  sorry

/-- 4.2: a vertex `j > 0` lies one level below its parent. -/
theorem baryDepth_eq_add_one (b k : ℕ) {i j : Fin (∑ d ∈ range (k + 1), b ^ d)}
    (hj : 0 < j.val) (hij : i.val = (j.val - 1) / b) :
    baryDepth b k j = baryDepth b k i + 1 :=
  sorry

/-- 4.2: the last level has at most `N` vertices: `b ^ k ≤ N`. -/
theorem pow_le_card_baryTree (b k : ℕ) : b ^ k ≤ ∑ d ∈ range (k + 1), b ^ d :=
  sorry

/-- 4.2: the tree at high temperature. With `θ = tanh β`, `β ≥ 0` and `2 θ √b < 1`, the Glauber
dynamics on the `b`-ary tree with `n` vertices has
`t_mix(ε) ≤ ⌈(n / (1 − 2θ√b)) ((3/2) log n + log(1/ε))⌉₊`. -/
theorem mixingTime_glauber_isingGibbs_baryTree_le (b k : ℕ)
    [MeasurableSpace (Fin (∑ d ∈ range (k + 1), b ^ d) → Bool)]
    [MeasurableSingletonClass (Fin (∑ d ∈ range (k + 1), b ^ d) → Bool)]
    [DecidableRel (baryTree b k).Adj] {β : ℝ} (hβ : 0 ≤ β)
    (hθ : 2 * Real.tanh β * Real.sqrt b < 1) {ε : ℝ} (hε : 0 < ε) :
    (isingGibbs (baryTree b k) β).glauber.mixingTime (isingGibbs (baryTree b k) β) ε ≤
      (⌈(∑ d ∈ range (k + 1), b ^ d : ℕ) / (1 - 2 * Real.tanh β * Real.sqrt b) *
        (3 / 2 * Real.log (∑ d ∈ range (k + 1), b ^ d : ℕ) + Real.log (1 / ε))⌉₊ : ℕ) :=
  sorry

end TauCetiRoadmap.GlauberDynamicsOfTheIsingModel
