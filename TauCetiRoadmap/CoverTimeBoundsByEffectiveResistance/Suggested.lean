import Mathlib
import TauCeti.Combinatorics.ElectricalNetwork.EffectiveResistance
import TauCeti.Combinatorics.ElectricalNetwork.RandomWalk
import TauCeti.Probability.MarkovChain.CoverTime

/-!
# Cover time bounds by effective resistance: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`. Every headline
theorem of the README is statable at the pins and is stated here. The README's remaining API
lists and Checks are not restated.

Networks, their random walk, voltages and effective resistance are Tau Ceti's
`TauCeti.ElectricalNetwork`: a symmetric nonnegative conductance function on a finite type `V`;
loops are allowed, the weight of a vertex counts its loop once, and connectivity is that of the
simple graph of the pairs `x ≠ y` of positive conductance. The effective resistance is read off
the inverse of the grounded Laplacian; it is `0` when its two arguments agree, and on a
disconnected network it takes the junk value `0`. Mean hitting and cover times are Tau Ceti's
`ProbabilityTheory.Kernel.meanHittingTime` and `ProbabilityTheory.Kernel.meanCoverTime`, lower
integrals in `ℝ≥0∞` of Mathlib's `hittingAfter` of the coordinate process under Tau Ceti's
`markovChainLaw`. A simple graph is a network whose conductances off the diagonal are `0` or `1`;
the statements say which of them allow loops. This file declares no definitions.

The resistance forms of Matthews' bounds, consequences of HittingAndCoverTimes 4.2
(`meanCoverTime_le`) and the commute time identity, are derived in the README and not restated.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

namespace TauCetiRoadmap.CoverTimeBoundsByEffectiveResistance

variable {V : Type*} [Fintype V] [DecidableEq V] (N : TauCeti.ElectricalNetwork V)

/-! ## Layer 1: hitting times through effective resistance -/

/-- 1.1 **The voltage at a third vertex.** On every network, for all vertices `a`, `z` and `x`,
the voltage at `x` of the unit current from `a` to `z`, grounded at `z`, is
`(R(a ↔ z) + R(x ↔ z) − R(a ↔ x)) / 2`. No connectivity is assumed: on a disconnected network both
sides are `0`. -/
theorem voltage_eq_effResistance (a z x : V) :
    N.voltage a z x = (N.effResistance a z + N.effResistance x z - N.effResistance a x) / 2 := by
  sorry

/-- 1.2 **The resistance of an edge from below.** On a connected network whose conductances
between distinct vertices are `0` or `1` (loops of any conductance allowed), every edge `xy`
of conductance `1` has `(c(x) + 1)⁻¹ + (c(y) + 1)⁻¹ ≤ R(x ↔ y)`, where `c(x)` is the weight, the
degree of `x` when there is no loop at `x`. -/
theorem inv_add_inv_le_effResistance (hN : N.graph.Connected)
    (hunit : ∀ x y, x ≠ y → N.cond x y = 0 ∨ N.cond x y = 1) {x y : V} (hxy : x ≠ y)
    (hc : N.cond x y = 1) :
    (N.weight x + 1)⁻¹ + (N.weight y + 1)⁻¹ ≤ N.effResistance x y := by
  sorry

section Walk

variable [MeasurableSpace V] [MeasurableSingletonClass V]

/-- 1.3 **Tetali's formula.** On a connected network, for all vertices `a` and `z`, the mean time
for the walk started at `a` to hit `z` is `½ ∑ x, c(x) (R(a ↔ z) + R(z ↔ x) − R(x ↔ a))`. -/
theorem meanHittingTime_walk_eq_sum_effResistance (hN : N.graph.Connected) (a z : V) :
    N.walk.meanHittingTime (Measure.dirac a) {z} =
      ENNReal.ofReal ((1 / 2) * ∑ x, N.weight x *
        (N.effResistance a z + N.effResistance z x - N.effResistance x a)) := by
  sorry

/-! ## Layer 2: cover times -/

/-- 2.1 **The spanning tree bound.** For every spanning tree `T` of the graph of a network and
every starting vertex `x`, `E_x τ_cov ≤ c_G ∑_{e ∈ T} R(e)`, the sum over the edges of `T`
written as half the sum over ordered pairs of adjacent vertices of `T`. -/
theorem meanCoverTime_le_sum_effResistance {T : SimpleGraph V} [DecidableRel T.Adj]
    (hT : T.IsTree) (hTN : T ≤ N.graph) (x : V) :
    N.walk.meanCoverTime (Measure.dirac x) univ ≤
      ENNReal.ofReal (N.totalWeight *
        ((1 / 2) * ∑ a, ∑ b, if T.Adj a b then N.effResistance a b else 0)) := by
  sorry

omit [DecidableEq V] in
/-- 2.1 **The bound `c_G (n − 1)`.** On a connected network on `n` vertices whose conductances
between distinct vertices are `0` or `1` (loops of any conductance allowed), from every starting
vertex `E_x τ_cov ≤ c_G (n − 1)`; without loops `c_G = 2m` for the number `m` of edges. -/
theorem meanCoverTime_le_totalWeight_mul (hN : N.graph.Connected)
    (hunit : ∀ x y, x ≠ y → N.cond x y = 0 ∨ N.cond x y = 1) (x : V) :
    N.walk.meanCoverTime (Measure.dirac x) univ ≤
      ENNReal.ofReal (N.totalWeight * ((Fintype.card V : ℝ) - 1)) := by
  sorry

omit [DecidableEq V] in
/-- 2.2 **Cover times of regular graphs.** For the simple random walk on a connected regular
graph on `n` vertices (conductances `0` or `1`, no loops, every weight equal to the same `d`),
from every starting vertex `E_x τ_cov ≤ 3n²`. -/
theorem meanCoverTime_le_three_mul_sq (hN : N.graph.Connected)
    (hunit : ∀ x y, x ≠ y → N.cond x y = 0 ∨ N.cond x y = 1) (hloop : ∀ x, N.cond x x = 0)
    {d : ℝ} (hreg : ∀ x, N.weight x = d) (x : V) :
    N.walk.meanCoverTime (Measure.dirac x) univ ≤ 3 * (Fintype.card V : ℝ≥0∞) ^ 2 := by
  sorry

end Walk

end TauCetiRoadmap.CoverTimeBoundsByEffectiveResistance
