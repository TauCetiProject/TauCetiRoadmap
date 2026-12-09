module

public import Mathlib
public import TauCeti.Geometry.Diffeomorphism.Smale
public import TauCeti.Geometry.Diffeomorphism.Disc
public import TauCeti.Geometry.Diffeomorphism.Cerf
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Topology
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Metric
public import TauCeti.Geometry.Manifold.Haken
public import TauCeti.Geometry.Manifold.Orientation.Basic
public import TauCeti.Topology.CWComplex.Classical.CWType
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Riemannian.GeometricStructure.Basic
public import TauCeti.Geometry.Manifold.Instances.LensSpace
public import TauCeti.Geometry.Manifold.ConnectedSum.Prime

/-!
# Diffeomorphism groups of three-manifolds: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here against Mathlib and Tau Ceti, the targets admitted with `sorry`:

* the CW type of the diffeomorphism group of a closed manifold and of `Diff(Dⁿ, ∂)`
  (README §1.1), which turns the weak homotopy equivalences of the later layers into homotopy
  equivalences through Tau Ceti's Whitehead theorem;
* in every dimension, the equivalence between the sphere form and the disc form of the Smale
  conjecture (README §1.3), with its three-dimensional case and the failure of the sphere form in
  dimension four under Watanabe's theorem proved from it as checks;
* Hatcher's theorem in its disc form, `Diff(D³, ∂)` is contractible (README Layer 3), with the
  sphere form, the pinned `TauCeti.SmaleConjecture`, proved from it as a check;
* the generalized Smale conjecture for closed three-manifolds of constant sectional curvature
  `κ ≠ 0` (README Layer 7): the inclusion `Isom(M, g) → Diff(M)` is a homotopy equivalence;
* the Hatcher–Ivanov theorem for Haken manifolds (README §4.3): `Diff(M, ∂M)` has weakly
  contractible components when `∂M` is nonempty, and `Diff(M)` does when `M` is closed and every
  continuous homomorphism from the circle to `Diff(M)` has a fixed point; otherwise the identity
  component of `Diff(M)` is homotopy equivalent to a circle, or to `T³` when `M` is the
  three-torus;
* McCullough and Soma's theorem (README §5.3): for a closed orientable three-manifold with geometry
  `ℍ² × ℝ` or `SL₂~`, the identity component `Diff₀(M)` is contractible when the centre of `π₁M`
  is trivial and homotopy equivalent to a circle when it is infinite cyclic;
* Bamler and Kleiner's theorems on spaces of metrics with Tau Ceti's `C^∞` topology
  `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology` (README §§7.2–7.3): the space of metrics
  of positive scalar curvature on a closed orientable three-manifold, and the space of hyperbolic
  metrics on a closed three-manifold, are each empty or contractible;
* Hatcher's theorem `Diff(S² × S¹) ≃ O(2) × O(3) × ΩSO(3)` (README §8.1);
* Bamler and Kleiner's theorem `Diff(RP³ # RP³) ≃ O(1) × O(3)` (README §8.1), for a manifold that
  `TauCeti.IsConnectedSumOf` exhibits as a connected sum of two copies of the lens space
  `TauCeti.LensSpace 2 ℓ`, which is `RP³`.

Not statable at the pins: the singular Ricci flows consumed in README Layer 6 from the
SingularRicciFlows roadmap, which need Ricci flow spacetimes (a four-manifold with a time function and a metric on
the spatial subbundle evolving by Ricci flow), a carrier neither Mathlib nor Tau Ceti has; the
space `Met_CC(M)` of README §7.2 of metrics locally isometric to the round `S³` or to the round
cylinder `S² × ℝ`; the Nil metrics of README §8.2, and with them the assembly of README §8.3,
whose Nil case is stated for a Nil metric; the homotopy equivalence `Isom(M) → Diff(M)` of README
§5.3 for the standard geometric metric of an `ℍ² × ℝ` or `SL₂~` manifold, a metric that
`TauCeti.HasGeometricStructure` (a homeomorphism to a quotient of the model space) does not
provide; the space of embedded spheres of README §3.1 and the embedding spaces of README
§1.2, which need GeometricTopology §3.3's topology on `Emb(N, M)`; and the splitting
`O(n + 1) × Diff(Dⁿ, ∂) → Diff(Sⁿ)`, `(A, f) ↦ A ∘ ι(f)`, of README §1.3, which needs the map
`ι` extending a diffeomorphism of `Dⁿ` fixing the boundary by the identity to `Sⁿ`, absent at the
pins.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds

open Metric Bundle
open scoped Manifold ContDiff Topology TauCeti.DiffeomorphWeakWhitney
  TauCeti.RiemannianIsometryWeakWhitney TauCeti.MetricCInfty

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
equivalence exactly when `Diff(Dⁿ⁺¹, ∂)` is contractible (README §1.3). The route is the homotopy
equivalence `O(n + 2) × Diff(Dⁿ⁺¹, ∂) → Diff(Sⁿ⁺¹)`, `(A, f) ↦ A ∘ ι(f)`, of README §1.3, which
this statement does not record. -/
theorem isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff (n : ℕ) :
    (∃ e : ContinuousMap.HomotopyEquiv (Matrix.orthogonalGroup (Fin (n + 2)) ℝ)
        (TauCeti.Diff (𝓡 (n + 1)) (sphere (0 : EuclideanSpace ℝ (Fin (n + 2))) 1) ∞),
        e.toFun = TauCeti.continuousOrthogonalToDiffSphere (n + 1) ∞) ↔
      ContractibleSpace (TauCeti.DiscDiff (n + 1)) := by
  sorry

/-- The three-dimensional case (README §1.3): the Smale conjecture is equivalent to the
contractibility of `Diff(D³, ∂)`. A corollary of the general equivalence, kept as a check. -/
theorem smaleConjecture_iff_contractibleSpace_discDiff_three :
    TauCeti.SmaleConjecture ↔ ContractibleSpace (TauCeti.DiscDiff 3) := by
  rw [TauCeti.smaleConjecture_iff_exists_homotopyInverse,
    ← isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff 2]
  constructor
  · rintro ⟨g, hl, hr⟩
    exact ⟨⟨TauCeti.continuousOrthogonalToDiffSphere 3 ∞, g, hl, hr⟩, rfl⟩
  · rintro ⟨e, he⟩
    exact ⟨e.invFun, he ▸ e.left_inv, he ▸ e.right_inv⟩

/-- Watanabe's theorem refutes the sphere form of the four-dimensional Smale conjecture
(README §1.3, dimension four): if `π₁(Diff(D⁴, ∂))` has an element of infinite order, the inclusion
`O(5) → Diff(S⁴)` is not a homotopy equivalence. -/
theorem not_isHomotopyEquiv_orthogonalToDiffSphere_four (h : TauCeti.WatanabeTheorem) :
    ¬ ∃ e : ContinuousMap.HomotopyEquiv (Matrix.orthogonalGroup (Fin 5) ℝ)
        (TauCeti.Diff (𝓡 4) (sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) ∞),
        e.toFun = TauCeti.continuousOrthogonalToDiffSphere 4 ∞ :=
  fun he ↦ h.not_contractibleSpace_discDiff_four
    ((isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff 3).1 he)

/-! ## Layer 3: Hatcher's theorem -/

/-- **Hatcher's theorem**, disc form (README §3.4; Hatcher 1983): the group of diffeomorphisms of
the closed three-ball fixing its boundary pointwise is contractible. -/
theorem contractibleSpace_discDiff_three : ContractibleSpace (TauCeti.DiscDiff 3) := by
  sorry

/-- **The Smale conjecture** (README §3.4; Hatcher 1983): the inclusion `O(4) → Diff(S³)` is a
homotopy equivalence. This is GeometricTopology's `smale_conjecture`, deduced here from the disc
form and kept as a check; its proof is this roadmap's. -/
theorem smaleConjecture : TauCeti.SmaleConjecture :=
  smaleConjecture_iff_contractibleSpace_discDiff_three.2 contractibleSpace_discDiff_three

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
orientable Haken three-manifold with no Seifert fibration with coherently orientable fibres,
that is, on which every continuous homomorphism from the circle to `Diff(M)` has a fixed point
(for instance a manifold that is not Seifert fibred), every higher homotopy group of `Diff(M)` at
the identity is trivial. -/
theorem subsingleton_homotopyGroup_diff_haken
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    [TauCeti.Orientable (𝓡 3) M]
    (hM : TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold M)
    (hS : ∀ ρ : Multiplicative (AddCircle (1 : ℝ)) →* TauCeti.Diff (𝓡 3) M ∞, Continuous ρ →
      ∃ x : M, ∀ s, ρ s x = x)
    (k : ℕ) :
    Subsingleton (π_ (k + 1) (TauCeti.Diff (𝓡 3) M ∞) 1) := by
  sorry

/-- **Hatcher–Ivanov, Seifert fibred case** (README §4.3; Hatcher 1999, Theorem 2): if a closed
orientable Haken three-manifold `M` other than the three-torus carries a continuous homomorphism
from the circle to `Diff(M)` without fixed points, whose orbits form a Seifert fibration with
coherently orientable fibres, then the identity component of `Diff(M)` is homotopy equivalent to
a circle, the rotation circle of that fibration. -/
theorem nonempty_homotopyEquiv_pathComponent_one_diff_addCircle_haken
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    [TauCeti.Orientable (𝓡 3) M]
    (hM : TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold M)
    (ρ : Multiplicative (AddCircle (1 : ℝ)) →* TauCeti.Diff (𝓡 3) M ∞) (hρ : Continuous ρ)
    (hfix : ∀ x : M, ∃ s, ρ s x ≠ x)
    (hT : IsEmpty (M ≃ₜ AddCircle (1 : ℝ) × AddCircle (1 : ℝ) × AddCircle (1 : ℝ))) :
    Nonempty (ContinuousMap.HomotopyEquiv (pathComponent (1 : TauCeti.Diff (𝓡 3) M ∞))
      (AddCircle (1 : ℝ))) := by
  sorry

/-- **Hatcher–Ivanov, the three-torus** (README §4.3; Hatcher 1999, Theorem 2): for a smooth
three-manifold homeomorphic to `T³`, the identity component of `Diff(M)` is homotopy equivalent
to `T³`, the torus of translations. -/
theorem nonempty_homotopyEquiv_pathComponent_one_diff_threeTorus
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    (hM : Nonempty (M ≃ₜ AddCircle (1 : ℝ) × AddCircle (1 : ℝ) × AddCircle (1 : ℝ))) :
    Nonempty (ContinuousMap.HomotopyEquiv (pathComponent (1 : TauCeti.Diff (𝓡 3) M ∞))
      (AddCircle (1 : ℝ) × AddCircle (1 : ℝ) × AddCircle (1 : ℝ))) := by
  sorry

end Haken

/-! ## Layer 5: small Seifert fibred manifolds -/

section McCulloughSoma

variable {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
  [TauCeti.Orientable (𝓡 3) M]

/-- **McCullough–Soma, trivial centre** (README §5.3; McCullough–Soma, Main Theorem): for a closed
orientable three-manifold with geometry `ℍ² × ℝ` or `SL₂~` whose fundamental group has trivial
centre, the identity component of `Diff(M)` is contractible. -/
theorem contractibleSpace_pathComponent_one_diff_of_center_eq_bot
    (hG : TauCeti.HasGeometricStructure M .hyperbolicProd ∨
      TauCeti.HasGeometricStructure M .sl2Tilde)
    (x : M) (hZ : Subgroup.center (FundamentalGroup M x) = ⊥) :
    ContractibleSpace (pathComponent (1 : TauCeti.Diff (𝓡 3) M ∞)) := by
  sorry

/-- **McCullough–Soma, infinite cyclic centre** (README §5.3; McCullough–Soma, Main Theorem): for
a closed orientable three-manifold with geometry `ℍ² × ℝ` or `SL₂~` whose fundamental group has
infinite cyclic centre, the identity component of `Diff(M)` is homotopy equivalent to a
circle. -/
theorem nonempty_homotopyEquiv_pathComponent_one_diff_addCircle
    (hG : TauCeti.HasGeometricStructure M .hyperbolicProd ∨
      TauCeti.HasGeometricStructure M .sl2Tilde)
    (x : M) (hZ : IsCyclic (Subgroup.center (FundamentalGroup M x)))
    (hZ' : Infinite (Subgroup.center (FundamentalGroup M x))) :
    Nonempty (ContinuousMap.HomotopyEquiv (pathComponent (1 : TauCeti.Diff (𝓡 3) M ∞))
      (AddCircle (1 : ℝ))) := by
  sorry

end McCulloughSoma

/-! ## Layer 7: spaces of metrics and the generalized Smale conjecture -/

section GeneralizedSmale

variable {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]

/-- **Bamler–Kleiner, positive scalar curvature** (README §7.2; Bamler–Kleiner 2019, Theorem 1.1):
on a closed connected orientable three-manifold, the space of metrics of positive scalar
curvature, with the `C^∞` topology, is empty or contractible. -/
theorem isEmpty_or_contractibleSpace_positiveScalarCurvatureMetrics
    [TauCeti.Orientable (𝓡 3) M] :
    IsEmpty {g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
        (fun x : M ↦ TangentSpace (𝓡 3) x) // ∀ x, 0 < g.scalarCurvature x} ∨
      ContractibleSpace {g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
        (fun x : M ↦ TangentSpace (𝓡 3) x) // ∀ x, 0 < g.scalarCurvature x} := by
  sorry

/-- **Bamler–Kleiner, hyperbolic metrics** (README §7.3; Bamler–Kleiner 2017, Theorem 1.2 with
`k = −1`): on a closed connected three-manifold, the space of metrics of constant sectional
curvature `−1`, with the `C^∞` topology, is empty or contractible. -/
theorem isEmpty_or_contractibleSpace_hyperbolicMetrics :
    IsEmpty {g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
        (fun x : M ↦ TangentSpace (𝓡 3) x) // g.IsConstantCurvatureTensor (-1)} ∨
      ContractibleSpace {g : ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
        (fun x : M ↦ TangentSpace (𝓡 3) x) // g.IsConstantCurvatureTensor (-1)} := by
  sorry

/-- **The generalized Smale conjecture** (README §7.4; Hatcher 1983 for `S³`, Gabai 2001 for
`κ < 0`, Bamler–Kleiner 2017, Theorem 1.2, and Bamler–Kleiner 2019, Theorem 1.3): for a closed
connected three-manifold with a smooth Riemannian metric `g` of constant sectional curvature
`κ ≠ 0`, the inclusion `Isom(M, g) → Diff(M)` is a homotopy equivalence. The metric is the
`RiemannianBundle` instance, read as a smooth metric by
`ContMDiffRiemannianMetric.ofIsContMDiffRiemannianBundle`. -/
theorem generalizedSmaleConjecture
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
    {κ : ℝ} (hκ : κ ≠ 0)
    (hg : ContMDiffRiemannianMetric.IsConstantCurvatureTensor
      (ContMDiffRiemannianMetric.ofIsContMDiffRiemannianBundle (IB := 𝓡 3) (n := ∞)
        (F := EuclideanSpace ℝ (Fin 3)) (V := fun x : M ↦ TangentSpace (𝓡 3) x)) κ) :
    ∃ e : ContinuousMap.HomotopyEquiv (TauCeti.Isom (𝓡 3) M) (TauCeti.Diff (𝓡 3) M ∞),
      ⇑e.toFun = ⇑(TauCeti.RiemannianIsometry.toDiff (I := 𝓡 3) (M := M)) := by
  sorry

end GeneralizedSmale

/-! ## Layer 8: `S² × S¹` and `RP³ # RP³` -/

/-- **Hatcher's theorem for `S² × S¹`** (README §8.1; Hatcher 2003): `Diff(S² × S¹)` is homotopy
equivalent to `O(2) × O(3) × ΩSO(3)`. -/
theorem nonempty_homotopyEquiv_diff_sphere_prod_circle :
    Nonempty (ContinuousMap.HomotopyEquiv
      (TauCeti.Diff ((𝓡 2).prod (𝓡 1))
        (sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 × sphere (0 : EuclideanSpace ℝ (Fin 2)) 1) ∞)
      (Matrix.orthogonalGroup (Fin 2) ℝ × Matrix.orthogonalGroup (Fin 3) ℝ ×
        Path (1 : Matrix.specialOrthogonalGroup (Fin 3) ℝ) 1)) := by
  sorry

/-- **Bamler–Kleiner, `RP³ # RP³`** (README §8.1; Bamler–Kleiner 2019, Theorem 1.5): if `M` is a
connected sum of two copies of `RP³`, the lens space `L(2, 1)` (for `m = 2` the only choice of
`ℓ`), then `Diff(M)` is homotopy equivalent to `O(1) × O(3)`. -/
theorem nonempty_homotopyEquiv_diff_of_isConnectedSumOf_lensSpace_two
    {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    (ℓ : Fin 2 → (ZMod 2)ˣ)
    (hM : TauCeti.IsConnectedSumOf (𝓡 3) ⊤ M (TauCeti.LensSpace 2 ℓ) (TauCeti.LensSpace 2 ℓ)) :
    Nonempty (ContinuousMap.HomotopyEquiv (TauCeti.Diff (𝓡 3) M ∞)
      (Matrix.orthogonalGroup (Fin 1) ℝ × Matrix.orthogonalGroup (Fin 3) ℝ)) := by
  sorry

end TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds
