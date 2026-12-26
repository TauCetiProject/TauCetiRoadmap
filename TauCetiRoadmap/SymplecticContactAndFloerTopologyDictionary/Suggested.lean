module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.MeasureTheory.Function.AbsolutelyContinuous
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
# Symplectic, contact and Floer topology, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need. The roadmap is a dictionary: it states definitions with the facts that test them, and its
headline theorems are the three facts its summary names.

Stated here:

* Layer 2, the Ekeland–Hofer–Zehnder capacity of an ellipsoid (README §§2.1–2.2). For finite
  areas `a_j > 0`, every generalized closed characteristic (`IsGeneralizedClosedCharacteristic`)
  on the boundary of the closed ellipsoid `Ē(a)` (`closedEllipsoid`, README §1.1) has action
  (`closedCharacteristicAction`) equal to `m a_j` for some `j` and some integer `m ≥ 1`
  (`exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid`), and the Ekeland–Hofer–Zehnder
  capacity (`ehzCapacity`) of `Ē(a)` is `min_j a_j` (`ehzCapacity_closedEllipsoid`).

Not statable at the pins:

* The gauge change of the Chern–Simons–Dirac functional (README §8.4): for a gauge transformation
  `u : Y → S¹` of a closed oriented Riemannian three-manifold `Y` with a `Spinᶜ` structure `s`,
  `L(u·(B, Ψ)) − L(B, Ψ) = 2π² ([u] ∪ c₁(s))[Y]`. The functional is built from the spinor bundle
  `S` of `s`, a `Spinᶜ` connection `B` on it and the connection `B^t` that `B` induces on the
  determinant line. Tau Ceti has `Spinᶜ` structures as principal bundles in every rank, with their
  determinant lines (`TauCeti.SpinCStructure`, `TauCeti.SpinCStructure.determinantLine`); in the
  principal-bundle form, in every rank, the connection that a connection form induces on the
  determinant line (`TauCeti.AssociatedBundle.covariantDerivative` on
  `CliffordAlgebra.spinCGroup.detLineBundle`); and Dirac operators of Clifford-compatible
  connections (`CovariantDerivative.diracOperator`). But its spinor bundles are the rank-two
  half-spinor bundles of a rank-four structure (`TauCeti.SpinCStructure.halfSpinorBundle`), so the
  missing carrier is the spinor bundle of a three-dimensional `Spinᶜ` structure with its Clifford
  multiplication, on which the Dirac term of the functional lives. Writing it by hand for this one
  statement would be a long ad hoc encoding.
* The exclusion of irreducible trajectories at reducible ends (README §9.2): no irreducible
  trajectory of the blown-up Seiberg–Witten flow leaves a boundary-stable reducible critical point
  or arrives at a boundary-unstable one. It needs the blown-up configuration space of README §8.5,
  a Hilbert manifold with boundary built on the Sobolev completions of the configurations of a
  three-dimensional `Spinᶜ` structure, and the perturbed blown-up gradient on it; none of these is
  at the pins, for the reason of the previous item.
-/

public section

open MeasureTheory
open scoped InnerProductSpace

namespace TauCetiRoadmap.SymplecticContactAndFloerTopologyDictionary

/-! ## Layer 1: Symplectic embeddings and capacities -/

/-- The **closed ellipsoid** `Ē(a) = {z : Σ_j π|z_j|²/a_j ≤ 1}` in `ℂⁿ = EuclideanSpace ℂ ι`, for
finite areas `a_j > 0` (README §1.1; GH18 §1). The entry `a_j` is the area of the disc in which
`Ē(a)` meets the `j`-th coordinate line. -/
def closedEllipsoid {ι : Type*} [Fintype ι] (a : ι → ℝ) : Set (EuclideanSpace ℂ ι) :=
  {z | ∑ j, Real.pi * ‖z j‖ ^ 2 / a j ≤ 1}

/-! ## Layer 2: Capacities from closed characteristics and equivariant minimax -/

section ClosedCharacteristics

variable {ι : Type*} [Fintype ι]

/-- `γ` is a **generalized closed characteristic** of period `T` on the boundary of a set
`K ⊂ ℂⁿ` (README §2.1; AAO14 §2.3 and Definition 2.6; HK19 Definition 2.1): a nonconstant
`T`-periodic loop `γ : ℝ → ∂K`, `T > 0`, absolutely continuous on `[0, T]`, whose derivative at
almost every `t` exists and lies in `J N_K(γ(t))`. Here `J` is multiplication by `i` and
`N_K(x) = {v : ⟨v, y − x⟩ ≤ 0 for all y ∈ K}` is the normal cone for the real inner product
`⟨u, v⟩ = Re ⟪u, v⟫_ℂ`. The roadmap uses it for convex bodies `K`. -/
structure IsGeneralizedClosedCharacteristic (K : Set (EuclideanSpace ℂ ι))
    (γ : ℝ → EuclideanSpace ℂ ι) (T : ℝ) : Prop where
  /-- The period is positive. -/
  period_pos : 0 < T
  /-- The loop is `T`-periodic. -/
  periodic : Function.Periodic γ T
  /-- The loop lies on the boundary of `K`. -/
  mem_frontier : ∀ t, γ t ∈ frontier K
  /-- The loop is absolutely continuous on `[0, T]`. -/
  absolutelyContinuousOnInterval : AbsolutelyContinuousOnInterval γ 0 T
  /-- The loop is not constant. -/
  exists_ne : ∃ s t, γ s ≠ γ t
  /-- For almost every `t`, the derivative of `γ` at `t` exists and is `i v` for a vector `v` of
  the normal cone of `K` at `γ t`. -/
  ae_hasDerivAt : ∀ᵐ t, ∃ v : EuclideanSpace ℂ ι,
    (∀ y ∈ K, (⟪v, y - γ t⟫_ℂ).re ≤ 0) ∧ HasDerivAt γ (Complex.I • v) t

/-- The **action** `A(γ) = ½ ∫₀ᵀ ⟨−J γ̇(t), γ(t)⟩ dt` of a loop of period `T` in `ℂⁿ`, for the real
inner product `⟨u, v⟩ = Re ⟪u, v⟫_ℂ` (README §2.1; AAO14 §2.3; HK19 Definition 2.1). -/
noncomputable def closedCharacteristicAction (γ : ℝ → EuclideanSpace ℂ ι) (T : ℝ) : ℝ :=
  (1 / 2) * ∫ t in (0 : ℝ)..T, (⟪-(Complex.I • deriv γ t), γ t⟫_ℂ).re

/-- The **Ekeland–Hofer–Zehnder capacity** `c_EHZ(K)`: the infimum of the actions of the
generalized closed characteristics on the boundary of `K`. For a convex body `K` the infimum is
attained (README §2.2; AAO14 Proposition 2.7). -/
noncomputable def ehzCapacity (K : Set (EuclideanSpace ℂ ι)) : ℝ :=
  sInf {A | ∃ γ T, IsGeneralizedClosedCharacteristic K γ T ∧ closedCharacteristicAction γ T = A}

/-- **The actions of the closed characteristics of an ellipsoid** (README §2.1): for finite areas
`a_j > 0`, every generalized closed characteristic on the boundary of `Ē(a)` has action `m a_j` for
some index `j` and some integer `m ≥ 1`. -/
theorem exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid {a : ι → ℝ}
    (ha : ∀ j, 0 < a j) {γ : ℝ → EuclideanSpace ℂ ι} {T : ℝ}
    (hγ : IsGeneralizedClosedCharacteristic (closedEllipsoid a) γ T) :
    ∃ j, ∃ m : ℕ, 1 ≤ m ∧ closedCharacteristicAction γ T = m * a j := by
  sorry

/-- **The Ekeland–Hofer–Zehnder capacity of an ellipsoid** (README §2.2): for `n ≥ 1` and finite
areas `a_j > 0`, `c_EHZ(Ē(a)) = min_j a_j`. -/
theorem ehzCapacity_closedEllipsoid [Nonempty ι] {a : ι → ℝ} (ha : ∀ j, 0 < a j) :
    ehzCapacity (closedEllipsoid a) = ⨅ j, a j := by
  sorry

end ClosedCharacteristics

end TauCetiRoadmap.SymplecticContactAndFloerTopologyDictionary
