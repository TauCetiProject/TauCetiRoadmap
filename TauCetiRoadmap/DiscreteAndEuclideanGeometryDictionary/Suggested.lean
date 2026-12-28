module

import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Data.Set.Card
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.Logic.Relation
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.AlgebraicIndependent.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Topology.Compactification.OnePoint.Basic
import TauCeti.Analysis.CompletelyMonotone.Laplace.Representation
import TauCeti.Topology.FilledHull
import TauCeti.Topology.JordanCurve.Basic

/-!
# Discrete and Euclidean geometry, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti APIs, the headline theorems of the README's
summary, each with `sorry`, together with the few definitions they need, each with a real body.
The roadmap is a dictionary: its other definitions, their API and their Checks are README targets
and are not restated here.

Headline theorems stated here:

* *Hypocycloids* (README 1.9): for `n ≥ 3` the map `Φ_n(z) = z + z^(1-n)/(n-1)` is injective on
  `|z| ≥ 1` (`hypocycloidMap_injOn`), the hypocycloid `Φ_n(|z| = 1)` is a Jordan curve
  (`hypocycloid_isJordanCurve`), and the complement of `Φ_n(|z| > 1)` is its filled hull
  (`hypocycloidRegion_eq_filledHull`).
* *Descartes configurations and the Apollonian group* (README 5.3, 5.5): the bend quadruple of a
  Descartes configuration is a Descartes quadruple (`isDescartesQuadruple_bendQuadruple`), and
  every Descartes quadruple is the bend quadruple of a Descartes configuration
  (`exists_isDescartesConfiguration_bendQuadruple`); every element of the Apollonian group
  preserves the Descartes form and Descartes quadruples
  (`descartesForm_mulVec_of_mem_apollonianGroup`,
  `isDescartesQuadruple_mulVec_of_mem_apollonianGroup`); and the bend quadruples of the
  configurations reached by swaps form exactly the orbit of the Apollonian group
  (`bendQuadruple_reachable_eq_orbit`).
* *Generic rigidity* (README 6.4): rows of the rigidity matrix are independent at a generic
  placement exactly when they are independent at some placement
  (`linearIndepOn_rigidityMatrix_iff`); in dimension one, at a placement with distinct points, they
  are independent exactly when their edges form a forest (`linearIndepOn_rigidityMatrix_one_iff`).
* *Ionic crystals* (README 7.2): the energy per site does not depend on the period
  (`ionicEnergy_mul_period`), and for an interaction represented as a Laplace transform on
  `(0, ∞)` it is the mixture of the Gaussian energies (`ionicEnergy_eq_integral`).

Every headline theorem of the summary is statable at the pins; none is left out.

Conventions. `ℝᵈ` is `EuclideanSpace ℝ (Fin d)`. The Riemann sphere is `OnePoint ℂ` with its
topology. A lattice is a `Submodule ℤ (EuclideanSpace ℝ (Fin d))` with `DiscreteTopology` and
`IsZLattice ℝ`. Quadruples are functions on `Fin 4`, the Apollonian group acting on column vectors.
-/

namespace TauCetiRoadmap.DiscreteAndEuclideanGeometryDictionary

open Matrix MeasureTheory
open scoped NNReal

/-! ## Layer 1: Triangles, polygons and plane curves -/

/-- The map `Φ_n(z) = z + z^(1-n)/(n-1)` of README 1.9, whose image of the unit circle is the
standard hypocycloid with `n` cusps. Its value at `z = 0` is a junk value and is never used. -/
noncomputable def hypocycloidMap (n : ℕ) (z : ℂ) : ℂ :=
  z + z ^ ((1 : ℤ) - n) / ((n : ℂ) - 1)

/-- The standard hypocycloid `H_n = Φ_n({|z| = 1})` with `n` cusps (README 1.9). -/
noncomputable def hypocycloid (n : ℕ) : Set ℂ :=
  hypocycloidMap n '' Metric.sphere 0 1

/-- The closed region `P_n = ℂ ∖ Φ_n({|z| > 1})` bounded by the standard hypocycloid
(README 1.9). -/
noncomputable def hypocycloidRegion (n : ℕ) : Set ℂ :=
  (hypocycloidMap n '' {z | 1 < ‖z‖})ᶜ

/-- For `n ≥ 3`, `Φ_n` is injective on the closed exterior `|z| ≥ 1` of the unit disc
(README 1.9, *Injectivity*). -/
theorem hypocycloidMap_injOn {n : ℕ} (hn : 3 ≤ n) :
    Set.InjOn (hypocycloidMap n) {z | 1 ≤ ‖z‖} := by
  sorry

/-- For `n ≥ 3`, the hypocycloid with `n` cusps is a Jordan curve (README 1.9,
*Jordan curve*). -/
theorem hypocycloid_isJordanCurve {n : ℕ} (hn : 3 ≤ n) :
    TauCeti.IsJordanCurve (hypocycloid n) := by
  sorry

/-- For `n ≥ 3`, the region `ℂ ∖ Φ_n({|z| > 1})` is the filled hull of the hypocycloid: the
image of `|z| > 1` is the unbounded component of the complement of the curve (README 1.9,
*Region*). -/
theorem hypocycloidRegion_eq_filledHull {n : ℕ} (hn : 3 ≤ n) :
    hypocycloidRegion n = TauCeti.filledHull (hypocycloid n) := by
  sorry

/-! ## Layer 5: Descartes configurations and Apollonian circle packings -/

/-- An oriented generalised circle of the Riemann sphere, given by its interior (README 5.1): the
open disc `|z - a| < r`, the open disc exterior `|z - a| > r` together with `∞`, or the open
half-plane `Re (conj u * z) > c` with `|u| = 1`. -/
inductive OrientedCircle where
  /-- The circle `|z - a| = r` with the disc `|z - a| < r` as interior. -/
  | disc (a : ℂ) (r : ℝ) (hr : 0 < r)
  /-- The circle `|z - a| = r` with the exterior `|z - a| > r`, and `∞`, as interior. -/
  | exterior (a : ℂ) (r : ℝ) (hr : 0 < r)
  /-- The line `Re (conj u * z) = c`, with `∞`, with the half-plane `Re (conj u * z) > c` as
  interior. -/
  | halfPlane (u : ℂ) (hu : ‖u‖ = 1) (c : ℝ)

namespace OrientedCircle

/-- The interior of an oriented generalised circle, a subset of the Riemann sphere
(README 5.1). -/
noncomputable def interior : OrientedCircle → Set (OnePoint ℂ)
  | disc a r _ => (↑) '' Metric.ball a r
  | exterior a r _ => insert OnePoint.infty ((↑) '' {z | r < dist z a})
  | halfPlane u _ c => (↑) '' {z | c < (starRingEnd ℂ u * z).re}

/-- The oriented curvature, or bend: `1/r` for a disc, `-1/r` for a disc exterior and `0` for a
half-plane (README 5.1). -/
noncomputable def bend : OrientedCircle → ℝ
  | disc _ r _ => r⁻¹
  | exterior _ r _ => -r⁻¹
  | halfPlane _ _ _ => 0

/-- The generalised circle itself, the frontier of the interior in the Riemann sphere: a circle,
or a line together with `∞` (README 5.1). -/
noncomputable def circle (C : OrientedCircle) : Set (OnePoint ℂ) :=
  frontier C.interior

/-- Two oriented generalised circles are tangent with disjoint interiors when their circles meet in
exactly one point of the Riemann sphere and their interiors are disjoint (README 5.1). -/
def IsTangentDisjoint (C D : OrientedCircle) : Prop :=
  (∃! z, z ∈ C.circle ∩ D.circle) ∧ Disjoint C.interior D.interior

end OrientedCircle

/-- The Descartes form `Q_D(w) = (Σ wᵢ)² - 2 Σ wᵢ²` on quadruples (README 5.2). -/
def descartesForm {R : Type*} [CommRing R] (a : Fin 4 → R) : R :=
  (∑ i, a i) ^ 2 - 2 * ∑ i, a i ^ 2

/-- A Descartes quadruple: `Q_D(a) = 0` and `Σ aᵢ > 0` (README 5.2). -/
def IsDescartesQuadruple (a : Fin 4 → ℝ) : Prop :=
  descartesForm a = 0 ∧ 0 < ∑ i, a i

/-- A Descartes configuration: four oriented generalised circles, pairwise tangent with disjoint
interiors, no point of the Riemann sphere lying on three of them (README 5.3). -/
def IsDescartesConfiguration (D : Fin 4 → OrientedCircle) : Prop :=
  Pairwise (fun i j => (D i).IsTangentDisjoint (D j)) ∧
    ∀ z : OnePoint ℂ, {i | z ∈ (D i).circle}.ncard ≤ 2

/-- The ordered bend quadruple of a quadruple of oriented generalised circles (README 5.3). -/
noncomputable def bendQuadruple (D : Fin 4 → OrientedCircle) : Fin 4 → ℝ :=
  fun i => (D i).bend

/-- **Descartes' circle theorem.** The bend quadruple of a Descartes configuration is a Descartes
quadruple (README 5.3). The relation `Q_D = 0` is Lagarias–Mallows–Wilks, *Beyond the Descartes
circle theorem*, Theorem 1.1, with signed bends; it also holds after reversing every orientation.
The positivity of the sum comes from the disjoint interiors: at most one circle is an exterior,
the other circles then lie inside it, and no three open half-planes are pairwise disjoint. -/
theorem isDescartesQuadruple_bendQuadruple {D : Fin 4 → OrientedCircle}
    (hD : IsDescartesConfiguration D) : IsDescartesQuadruple (bendQuadruple D) := by
  sorry

/-- **Converse of Descartes' circle theorem.** Every Descartes quadruple is the bend quadruple of a
Descartes configuration (README 5.3, *Existence*; Lagarias–Mallows–Wilks, *Beyond the Descartes
circle theorem*, Theorem 3.1, which gives four circles whose interiors are disjoint with the given
orientations or with all four reversed, the positive sum excluding the second case). -/
theorem exists_isDescartesConfiguration_bendQuadruple {q : Fin 4 → ℝ}
    (hq : IsDescartesQuadruple q) :
    ∃ D : Fin 4 → OrientedCircle, IsDescartesConfiguration D ∧ bendQuadruple D = q := by
  sorry

/-- `D'` is obtained from `D` by a swap: it is a Descartes configuration that differs from `D` at
exactly one index (README 5.4). -/
def IsDescartesSwap (D D' : Fin 4 → OrientedCircle) : Prop :=
  ∃ i, (∀ j, j ≠ i → D' j = D j) ∧ D' i ≠ D i ∧ IsDescartesConfiguration D'

/-- The matrix of the involution `S_i` replacing the `i`-th entry `a_i` of a quadruple by
`2 Σ_{j ≠ i} a_j - a_i` and fixing the others (README 5.5). -/
def apollonianReflection (i : Fin 4) : Matrix (Fin 4) (Fin 4) ℤ :=
  Matrix.of fun j k => if j = i then (if k = i then -1 else 2) else (if j = k then 1 else 0)

/-- The involution `S_i` as an element of `GL₄(ℤ)`, its own inverse (README 5.5). -/
def apollonianGenerator (i : Fin 4) : GL (Fin 4) ℤ where
  val := apollonianReflection i
  inv := apollonianReflection i
  val_inv := by ext j k; fin_cases i <;> fin_cases j <;> fin_cases k <;> decide
  inv_val := by ext j k; fin_cases i <;> fin_cases j <;> fin_cases k <;> decide

/-- The Apollonian group, the subgroup of `GL₄(ℤ)` generated by the four involutions `S_i`
(README 5.5; Graham–Lagarias–Mallows–Wilks–Yan, *Apollonian circle packings: number theory*,
Definition 3.1). -/
def apollonianGroup : Subgroup (GL (Fin 4) ℤ) :=
  Subgroup.closure (Set.range apollonianGenerator)

/-- Every element of the Apollonian group preserves the Descartes form on `ℝ⁴` (README 5.5,
*Descartes form*). -/
theorem descartesForm_mulVec_of_mem_apollonianGroup {A : GL (Fin 4) ℤ}
    (hA : A ∈ apollonianGroup) (a : Fin 4 → ℝ) :
    descartesForm ((A : Matrix (Fin 4) (Fin 4) ℤ).map (Int.cast : ℤ → ℝ) *ᵥ a) =
      descartesForm a := by
  sorry

/-- Every element of the Apollonian group maps Descartes quadruples to Descartes quadruples: it
preserves the Descartes form and the sign of the sum (README 5.5, *Descartes form*). -/
theorem isDescartesQuadruple_mulVec_of_mem_apollonianGroup {A : GL (Fin 4) ℤ}
    (hA : A ∈ apollonianGroup) {a : Fin 4 → ℝ} (ha : IsDescartesQuadruple a) :
    IsDescartesQuadruple ((A : Matrix (Fin 4) (Fin 4) ℤ).map (Int.cast : ℤ → ℝ) *ᵥ a) := by
  sorry

/-- For a Descartes configuration `D`, the ordered bend quadruples of the configurations reachable
from `D` by swaps form exactly the orbit of the bend quadruple of `D` under the Apollonian group
(README 5.5, *Orbits*). -/
theorem bendQuadruple_reachable_eq_orbit {D : Fin 4 → OrientedCircle}
    (hD : IsDescartesConfiguration D) :
    {b | ∃ D', Relation.ReflTransGen IsDescartesSwap D D' ∧ bendQuadruple D' = b} =
      {b | ∃ A ∈ apollonianGroup,
        (A : Matrix (Fin 4) (Fin 4) ℤ).map (Int.cast : ℤ → ℝ) *ᵥ bendQuadruple D = b} := by
  sorry

/-! ## Layer 6: Bar-joint frameworks and generic rigidity -/

/-- The rigidity matrix `R(G, p)` of a placement `p : V → ℝᵈ` of a simple graph (README 6.2): its
entry at an edge `e` and a column `(w, k)` is the `k`-th coordinate of `p w - p w'` when `w` is an
endpoint of `e` with other endpoint `w'`, and `0` otherwise. -/
noncomputable def rigidityMatrix {V : Type*} [DecidableEq V] (G : SimpleGraph V) {d : ℕ}
    (p : V → EuclideanSpace ℝ (Fin d)) : Matrix G.edgeSet (V × Fin d) ℝ :=
  Matrix.of fun e wk =>
    if h : wk.1 ∈ (e : Sym2 V) then p wk.1 wk.2 - p (Sym2.Mem.other h) wk.2 else 0

/-- A placement is generic when its coordinates are algebraically independent over `ℚ`
(README 6.4). -/
def IsGenericPlacement {V : Type*} {d : ℕ} (p : V → EuclideanSpace ℝ (Fin d)) : Prop :=
  AlgebraicIndependent ℚ fun vk : V × Fin d => p vk.1 vk.2

/-- A set of rows of the rigidity matrix is linearly independent at a generic placement exactly
when it is linearly independent at some placement. So independence is the same at every generic
placement, and the generic rigidity matroid is well defined (README 6.4, *Independence of p*;
Garamvölgyi–Jordán–Király–Villányi, §2.1). -/
theorem linearIndepOn_rigidityMatrix_iff {V : Type*} [Finite V] [DecidableEq V]
    (G : SimpleGraph V) {d : ℕ} {p : V → EuclideanSpace ℝ (Fin d)} (hp : IsGenericPlacement p)
    (F : Set G.edgeSet) :
    LinearIndepOn ℝ (fun e => rigidityMatrix G p e) F ↔
      ∃ q : V → EuclideanSpace ℝ (Fin d), LinearIndepOn ℝ (fun e => rigidityMatrix G q e) F := by
  sorry

/-- In dimension one, at a placement with pairwise distinct points, a set of rows of the rigidity
matrix is linearly independent exactly when its edges form a forest; so the one-dimensional
rigidity matroid is the cycle matroid (README 6.4, *Dimension one*). -/
theorem linearIndepOn_rigidityMatrix_one_iff {V : Type*} [Finite V] [DecidableEq V]
    (G : SimpleGraph V) {p : V → EuclideanSpace ℝ (Fin 1)} (hp : Function.Injective p)
    (F : Set G.edgeSet) :
    LinearIndepOn ℝ (fun e => rigidityMatrix G p e) F ↔
      (SimpleGraph.fromEdgeSet (Subtype.val '' F)).IsAcyclic := by
  sorry

/-! ## Layer 7: Periodic charge distributions and the energy of ionic crystals -/

/-- The period cell `K_N = {Σ mᵢ bᵢ : 0 ≤ mᵢ < N}` of a basis `b` of `L` (README 7.1). -/
noncomputable def periodCell {d : ℕ} (L : Submodule ℤ (EuclideanSpace ℝ (Fin d)))
    (b : Module.Basis (Fin d) ℤ L) (N : ℕ) : Finset L :=
  Finset.univ.image fun m : Fin d → Fin N => ∑ i, ((m i : ℕ) : ℤ) • b i

/-- An `N`-periodic charge distribution on `L`: `ε (x + N y) = ε x` for all `x, y ∈ L`
(README 7.1, the basis-free form). -/
def IsPeriodicCharge {d : ℕ} (L : Submodule ℤ (EuclideanSpace ℝ (Fin d))) (N : ℕ)
    (ε : L → ℝ) : Prop :=
  ∀ x y : L, ε (x + N • y) = ε x

/-- The energy per site
`C_{p,L}(ε) = N^(-d) Σ_{y ∈ K_N} Σ_{x ∈ L, x ≠ y} ε(x) ε(y) p(‖x - y‖²)` of a charge distribution
for the interaction `p` of the squared distance, computed with the period `N` (README 7.2). It is
the energy when the inner sums converge absolutely; `tsum` reads an inner sum that does not as
`0`. -/
noncomputable def ionicEnergy {d : ℕ} (L : Submodule ℤ (EuclideanSpace ℝ (Fin d)))
    (b : Module.Basis (Fin d) ℤ L) (N : ℕ) (p : ℝ → ℝ) (ε : L → ℝ) : ℝ :=
  ((N : ℝ) ^ d)⁻¹ * ∑ y ∈ periodCell L b N,
    ∑' x : {x : L // x ≠ y}, ε x * ε y * p (‖((x : L) : EuclideanSpace ℝ (Fin d)) - y‖ ^ 2)

/-- The energy per site does not depend on the period: an `N`-periodic distribution is
`kN`-periodic, and computing its energy with the period `kN` gives the same value (README 7.2,
*Period*). No convergence is needed: the translation `x ↦ x + N • z` maps the inner sum at `y`
term by term onto the one at `y + N • z`, and `tsum` is invariant under a bijection. -/
theorem ionicEnergy_mul_period {d : ℕ} (L : Submodule ℤ (EuclideanSpace ℝ (Fin d)))
    [DiscreteTopology L] [IsZLattice ℝ L] (b : Module.Basis (Fin d) ℤ L) {N k : ℕ} (hN : 0 < N)
    (hk : 0 < k) (p : ℝ → ℝ) {ε : L → ℝ} (hε : IsPeriodicCharge L N ε) :
    ionicEnergy L b (k * N) p ε = ionicEnergy L b N p ε := by
  sorry

/-- If a positive measure `ν` on `[0, ∞)` represents the interaction `p` as a Laplace transform on
`(0, ∞)`, as Bernstein's theorem gives for every `p` completely monotone there, the energy per site
is the `ν`-mixture of the energies of the Gaussian interactions `r ↦ e^(-s r)` (README 7.2,
*Laplace mixtures*; Bétermin–Faulhuber–Steinerberger, Appendix A.4). -/
theorem ionicEnergy_eq_integral {d : ℕ} (L : Submodule ℤ (EuclideanSpace ℝ (Fin d)))
    [DiscreteTopology L] [IsZLattice ℝ L] (b : Module.Basis (Fin d) ℤ L) {N : ℕ} (hN : 0 < N)
    {p : ℝ → ℝ} {ν : Measure ℝ≥0} (hν : TauCeti.RepresentsLaplaceOnIoi ν p) {ε : L → ℝ}
    (hε : IsPeriodicCharge L N ε)
    (hsum : ∀ y : L, Summable fun x : {x : L // x ≠ y} =>
      |ε x * ε y * p (‖((x : L) : EuclideanSpace ℝ (Fin d)) - y‖ ^ 2)|) :
    ionicEnergy L b N p ε =
      ∫ s, ionicEnergy L b N (fun r => Real.exp (-((s : ℝ) * r))) ε ∂ν := by
  sorry

end TauCetiRoadmap.DiscreteAndEuclideanGeometryDictionary
