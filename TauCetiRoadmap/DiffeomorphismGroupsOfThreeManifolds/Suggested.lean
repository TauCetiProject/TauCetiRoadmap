module

public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import TauCeti.Geometry.Diffeomorphism.Smale
public import TauCeti.Geometry.Diffeomorphism.Disc
public import TauCeti.Geometry.Diffeomorphism.Cerf
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Topology
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Metric
public import TauCeti.Geometry.Manifold.Haken
public import TauCeti.LowDimTopology.SeifertFibration
public import TauCeti.Geometry.Manifold.Orientation.Basic
public import TauCeti.Topology.CWComplex.Classical.CWType

/-!
# Diffeomorphism groups of three-manifolds: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the current Mathlib and Tau Ceti, each admitted with `sorry`:

* the CW type of the diffeomorphism group of a closed manifold and of `Diff(Dⁿ, ∂)`
  (README §1.1), which turns the weak homotopy equivalences of the later layers into homotopy
  equivalences through Tau Ceti's Whitehead theorem;
* in every dimension, the equivalence between the sphere form and the disc form of the Smale
  conjecture (README §1.3), its three-dimensional case, and the failure of the sphere form in
  dimension four under Watanabe's theorem (README §1.3, Checks);
* Hatcher's theorem in its disc form, `Diff(D³, ∂)` is contractible, and in its sphere form,
  the pinned `TauCeti.SmaleConjecture` (README Layer 3);
* the generalized Smale conjecture for closed three-manifolds of constant sectional curvature
  `κ ≠ 0` (README Layer 7): the inclusion `Isom(M, g) → Diff(M)` is a homotopy equivalence;
* the Hatcher–Ivanov theorem for Haken manifolds (README Layer 4): `Diff(M, ∂M)` has weakly
  contractible components when `∂M` is nonempty, and `Diff(M)` does when `M` is closed and not
  Seifert fibred.

Not stated: the spaces of Riemannian metrics `Met(M)`, `Met_{PSC}(M)` and `Met_{K≡κ}(M)` of
README Layers 2 and 7 carry PositiveScalarCurvature §1.1's topology, not yet in Tau Ceti; the
space of embedded spheres of README §3.1 and the embedding spaces of README §1.2 need GeometricTopology
§3.3's topology on `Emb(N, M)`; the products and loop spaces of README §8.1 and the Nil
manifolds of README §8.2 need the product and quotient manifolds `S² × S¹`, `RP³ # RP³` and
`Γ \ Nil` with their geometric metrics, which the pins do not supply.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds

open Metric Bundle
open scoped Manifold ContDiff Topology TauCeti.DiffeomorphWeakWhitney
  TauCeti.RiemannianIsometryWeakWhitney

/-! ## Layer 1: homotopy type of diffeomorphism groups -/

section CWType

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [T2Space M] [CompactSpace M] [ChartedSpace H M]
  [IsManifold I ∞ M]

/-- The diffeomorphism group of a closed manifold, with the weak Whitney topology, has the
homotopy type of a CW complex (README §1.1): it is a metric absolute neighbourhood retract. -/
theorem cwType_diff : TauCeti.CWType (TauCeti.Diff I M ∞) := by
  sorry

end CWType

/-- `Diff(Dⁿ, ∂)` has the homotopy type of a CW complex (README §1.1): `f ↦ f − id` identifies it
with an open subset of a closed affine subspace of the Fréchet space `C^∞(Dⁿ, ℝⁿ)`. -/
theorem cwType_discDiff (n : ℕ) [NeZero n] : TauCeti.CWType (TauCeti.DiscDiff n) := by
  sorry

/-! ## Layer 1: the sphere and the disc in every dimension -/

/-- In every dimension `n + 1 ≥ 1`, the reference inclusion `O(n + 2) → Diff(Sⁿ⁺¹)` is a homotopy
equivalence exactly when `Diff(Dⁿ⁺¹, ∂)` is contractible (README §1.3): `Diff(Sⁿ⁺¹)` is
homotopy equivalent to `O(n + 2) × Diff(Dⁿ⁺¹, ∂)` compatibly with the inclusion of `O(n + 2)`. -/
theorem isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff (n : ℕ) :
    (∃ e : ContinuousMap.HomotopyEquiv (Matrix.orthogonalGroup (Fin (n + 2)) ℝ)
        (TauCeti.Diff (𝓡 (n + 1)) (sphere (0 : EuclideanSpace ℝ (Fin (n + 2))) 1) ∞),
        e.toFun = TauCeti.continuousOrthogonalToDiffSphere (n + 1) ∞) ↔
      ContractibleSpace (TauCeti.DiscDiff (n + 1)) := by
  sorry

/-- The three-dimensional case (README §1.3): the Smale conjecture is equivalent to the
contractibility of `Diff(D³, ∂)`. -/
theorem smaleConjecture_iff_contractibleSpace_discDiff_three :
    TauCeti.SmaleConjecture ↔ ContractibleSpace (TauCeti.DiscDiff 3) := by
  sorry

/-- Watanabe's theorem refutes the sphere form of the four-dimensional Smale conjecture
(README §1.3, Checks): if `π₁(Diff(D⁴, ∂))` has an element of infinite order, the inclusion
`O(5) → Diff(S⁴)` is not a homotopy equivalence. -/
theorem not_isHomotopyEquiv_orthogonalToDiffSphere_four (h : TauCeti.WatanabeTheorem) :
    ¬ ∃ e : ContinuousMap.HomotopyEquiv (Matrix.orthogonalGroup (Fin 5) ℝ)
        (TauCeti.Diff (𝓡 4) (sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) ∞),
        e.toFun = TauCeti.continuousOrthogonalToDiffSphere 4 ∞ := by
  sorry

/-! ## Layer 3: Hatcher's theorem -/

/-- **Hatcher's theorem**, disc form (README §3.4; Hatcher 1983): the group of diffeomorphisms of
the closed three-ball fixing its boundary pointwise is contractible. -/
theorem contractibleSpace_discDiff_three : ContractibleSpace (TauCeti.DiscDiff 3) := by
  sorry

/-- **The Smale conjecture** (README §3.4; Hatcher 1983): the inclusion `O(4) → Diff(S³)` is a
homotopy equivalence. GeometricTopology §3.4 states it as `smale_conjecture`; its proof is this
roadmap's. -/
theorem smaleConjecture : TauCeti.SmaleConjecture := by
  sorry

/-! ## Layer 4: Haken manifolds -/

section Haken

variable {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]

/-- **Hatcher–Ivanov, bounded case** (README §4.3; Hatcher 1999, Theorem 2): for a compact
orientable Haken three-manifold with nonempty boundary, every higher homotopy group of
`Diff(M, ∂M)` at the identity is trivial. -/
theorem subsingleton_homotopyGroup_relativeDiff_haken
    [ChartedSpace (EuclideanHalfSpace 3) M] [IsManifold (𝓡∂ 3) ∞ M]
    [TauCeti.Orientable (𝓡∂ 3) M]
    (hM : TauCeti.IsPossiblyNonorientableHakenThreeManifold M)
    (hb : ((𝓡∂ 3).boundary M).Nonempty) (k : ℕ) :
    Subsingleton (π_ (k + 1)
      (TauCeti.RelativeDiff (𝓡∂ 3) M ∞ ((𝓡∂ 3).boundary M)) 1) := by
  sorry

/-- **Hatcher–Ivanov, closed case** (README §4.3; Hatcher 1999, Theorem 2): for a closed
orientable Haken three-manifold that is not Seifert fibred, every higher homotopy group of
`Diff(M)` at the identity is trivial. -/
theorem subsingleton_homotopyGroup_diff_haken
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    [TauCeti.Orientable (𝓡 3) M]
    (hM : TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold M)
    (hS : ¬ TauCeti.IsSeifertFibered M) (k : ℕ) :
    Subsingleton (π_ (k + 1) (TauCeti.Diff (𝓡 3) M ∞) 1) := by
  sorry

end Haken

/-! ## Layer 7: the generalized Smale conjecture -/

section GeneralizedSmale

variable {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]

/-- **The generalized Smale conjecture** (README §7.4; Hatcher 1983 for `S³`, Gabai 2001 for
`κ < 0`, Bamler–Kleiner 2017, Theorem 1.2, and Bamler–Kleiner 2019, Theorem 1.3): for a closed
connected three-manifold with a metric `g` of constant sectional curvature `κ ≠ 0`, the inclusion
`Isom(M, g) → Diff(M)` is a homotopy equivalence. -/
theorem generalizedSmaleConjecture
    (g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    {κ : ℝ} (hκ : κ ≠ 0) (hg : g.IsConstantCurvatureTensor κ) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x) := ⟨g.toRiemannianMetric⟩
    ∃ e : ContinuousMap.HomotopyEquiv (TauCeti.Isom (𝓡 3) M) (TauCeti.Diff (𝓡 3) M ∞),
      ⇑e.toFun = ⇑(TauCeti.RiemannianIsometry.toDiff (I := 𝓡 3) (M := M)) := by
  sorry

end GeneralizedSmale

end TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds
