module

import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Geometry.Euclidean.Volume.Measure
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import TauCeti.Geometry.Manifold.Riemannian.Boundary.Weingarten.Basic
import TauCeti.Geometry.Manifold.Riemannian.Immersion.MeanCurvature
import TauCeti.Geometry.Manifold.Riemannian.Immersion.Normal.Bundle
import TauCeti.Geometry.Manifold.Riemannian.InwardUnitNormal
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Local

/-!
# Mean curvature flow, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti APIs, the headline theorems of the README's
summary, each with `sorry`, together with the few definitions they need, each with a real body.
The README's other targets, API lists and Checks are not restated here.

Headline theorems stated here:

* *Entropy and area ratios* (README 4.1, on 1.4 and 1.5): a bound `Λ` on the area ratios of a
  measure on `ℝ^N` read in dimension `n` bounds its entropy by `Λ / ω_n`; conversely the area
  ratios are at most `(4π)^(n/2) e^(1/4)` times the entropy; so the entropy is finite exactly when
  the area ratios are bounded; and a nonempty `n`-plane of multiplicity one has entropy `1`.
* *Generalized cylinders* (README 2.3, on 2.1 and 1.4): an immersion of a nonempty `n`-manifold,
  with the induced metric, whose image lies in `S^j(r) × ℝ^(n-j) ⊂ ℝ^(n+1)` is a self-shrinker
  exactly when `r² = 2j`; and the entropy of the cylinder equals that of the round `j`-sphere.
* *Noncollapsing constants* (README 6.1–6.2): a Riemannian manifold with boundary embedded
  isometrically onto the closed unit ball of `ℝ^(n+1)` is `α`-Andrews exactly when `α ≤ n` and
  `β`-uniformly two-convex exactly when `β ≤ 2/n`; onto the solid cylinder `B̄ⁿ × ℝ`, exactly when
  `α ≤ n - 1` and `β ≤ 1/(n - 1)` (`n ≥ 2`).

Headline theorem not statable at the pins:

* *Singular points of the shrinking sphere* (README 3.1, 3.3, 3.6, 4.3, 4.4): the round sphere
  shrinking to a point, continued by the zero measure, is an integral Brakke flow whose only
  singular point is spherical, and the flow is unit-regular and cyclic. An integral Brakke flow is
  a family of weights of integral varifolds (Varifolds §2.2) whose first variation has no singular
  part. The pinned Tau Ceti can express the varifolds: an integral varifold on an open set of a
  Euclidean space is the varifold `Distribution.IsIntegerRectifiable.toVarifold` of an
  integer-rectifiable current, with its weight, first variation, generalized boundary measure and
  generalized mean curvature (`Euclidean.weight`, `Euclidean.HasLocallyBoundedFirstVariation`,
  `Euclidean.generalizedBoundaryMeasure`, `Euclidean.generalizedMeanCurvature`). What neither
  library has is the theory of flows the statement is phrased in: integral Brakke flows (Brakke's
  inequality with its measurability and integrability clauses), their regular and singular points
  (through local smooth flows of multiplicity one), convergence of flows and tangent flows, and
  the Gaussian density behind unit-regularity. These are the constructions of README 3.1–3.6 and
  4.2–4.4, not a few simple definitions, and the statement would have to encode all of them here.

Conventions. `ℝ^N` is `EuclideanSpace ℝ (Fin N)`. The mean curvature vector of an immersion is
`n` times Tau Ceti's averaged `TauCeti.immersionMeanCurvatureVector`, for the Levi-Civita
connection of the flat target and a metric on the source that the statements take to be the
induced one. A domain of `ℝ^(n+1)` is presented by a Riemannian manifold with boundary `M`
modelled on `𝓡∂ (n + 1)`, with Tau Ceti's boundary geometry, together with a local Riemannian
isometry `j : M → ℝ^(n+1)` that is a topological embedding; its scalar mean curvature is `n`
times Tau Ceti's averaged `TauCeti.boundaryMeanCurvature`, for the inward normal, and Tau Ceti's
principal curvatures are listed in decreasing order, so `λ₁ + λ₂` is the sum of the last two.
-/

noncomputable section

open MeasureTheory Metric Set Bundle Manifold CovariantDerivative TauCeti
open scoped ENNReal Real ContDiff Manifold InnerProductSpace

namespace TauCetiRoadmap.MeanCurvatureFlowDictionary

/-! ## Layer 1: smooth flows, rescaling and entropy -/

/-- The **Gaussian area** `F_(x₀,t₀)(μ) = (4πt₀)^(-k/2) ∫ exp(-|x - x₀|²/(4t₀)) dμ(x)` of a measure
`μ` on `ℝ^N` read in dimension `k` (README 1.5; Colding–Minicozzi, *Generic mean curvature flow
I*, (0.5)). The normalising factor uses `k`, not the ambient dimension `N`. Only `t₀ > 0` is
meaningful. -/
def gaussianArea {N : ℕ} (k : ℕ) (μ : Measure (EuclideanSpace ℝ (Fin N)))
    (x₀ : EuclideanSpace ℝ (Fin N)) (t₀ : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal ((4 * π * t₀) ^ (-(k : ℝ) / 2)) *
    ∫⁻ x, ENNReal.ofReal (Real.exp (-(‖x - x₀‖ ^ 2) / (4 * t₀))) ∂μ

/-- The **Colding–Minicozzi entropy** `λ(μ)` of a measure `μ` on `ℝ^N` read in dimension `k`: the
supremum of its Gaussian areas over all centres `x₀` and all scales `t₀ > 0`, a value in `[0, ∞]`
(README 1.4; Colding–Minicozzi (0.5)–(0.6)). -/
def entropy {N : ℕ} (k : ℕ) (μ : Measure (EuclideanSpace ℝ (Fin N))) : ℝ≥0∞ :=
  ⨆ (x₀ : EuclideanSpace ℝ (Fin N)) (t₀ : ℝ) (_ : 0 < t₀), gaussianArea k μ x₀ t₀

/-! ## Layer 2: self-similar solutions -/

section SelfShrinker

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
  [IsManifold I 2 M] [RiemannianBundle (fun p : M ↦ TangentSpace I p)]

/-- An immersion `f : M → ℝ^N` of a manifold of dimension `n = dim E` is a **self-shrinker** if
`H⃗ + x^⊥/2 = 0` at every point, where `H⃗` is the unaveraged mean curvature vector (`n` times
`TauCeti.immersionMeanCurvatureVector`, for the flat Levi-Civita connection of `ℝ^N`) and `x^⊥` is
the orthogonal projection of the position `f p` onto the normal space of `f` at `p` (README 2.1;
Colding–Minicozzi (2.1), with Lemma 2.2 for the form (0.3)). The mean curvature is computed with
the given metric on `M`; the classical notion is the case of the metric induced by `f`. -/
def IsSelfShrinker {N : ℕ} (f : M → EuclideanSpace ℝ (Fin N)) : Prop :=
  ∀ p : M,
    (Module.finrank ℝ E : ℝ) • (immersionMeanCurvatureVector (I := I)
        (leviCivitaConnection 𝓘(ℝ, EuclideanSpace ℝ (Fin N)) (EuclideanSpace ℝ (Fin N))) f p :
        EuclideanSpace ℝ (Fin N)) +
      (1 / 2 : ℝ) • ((orthogonalNormalSpace I 𝓘(ℝ, EuclideanSpace ℝ (Fin N)) f p).starProjection
        (f p) : EuclideanSpace ℝ (Fin N)) = 0

end SelfShrinker

/-- The **generalized cylinder** `S^j(r) × ℝ^(n-j) ⊂ ℝ^(n+1)`: the points whose first `j + 1`
coordinates (indices `0, …, j`) lie on the sphere of radius `r` about `0` (README 2.3). For
`1 ≤ j ≤ n` and `r = √(2j)` it is the cylinder `C_j` of CMS2023 Definition 1.8(3). -/
def generalizedCylinder (n j : ℕ) (r : ℝ) : Set (EuclideanSpace ℝ (Fin (n + 1))) :=
  {x | ∑ i ∈ Finset.univ.filter (fun i : Fin (n + 1) ↦ (i : ℕ) ≤ j), x i ^ 2 = r ^ 2}

/-- **Generalized cylinders as self-shrinkers** (README 2.3, first API bullet, with 2.1). Let `M` be
a nonempty `n`-manifold carrying the metric induced by a smooth map `f : M → ℝ^(n+1)` (so `f` is an
immersion) whose image lies in `S^j(r) × ℝ^(n-j)`, `1 ≤ j ≤ n`, `r > 0`. Then `f` is a
self-shrinker exactly when `r² = 2j`: on the cylinder `H⃗ = -(j/r²) y` and `x^⊥ = y`, for `y` the
component on the sphere factor. -/
theorem isSelfShrinker_iff_of_range_subset_generalizedCylinder {n j : ℕ} (hj : 1 ≤ j)
    (hjn : j ≤ n) {r : ℝ} (hr : 0 < r)
    {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I (∞ : ℕ∞ω) M] [RiemannianBundle (fun p : M ↦ TangentSpace I p)] [Nonempty M]
    (hE : Module.finrank ℝ E = n) (f : M → EuclideanSpace ℝ (Fin (n + 1)))
    (hf : ContMDiff I 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1))) (∞ : ℕ∞ω) f)
    (hg : ∀ (p : M) (v w : TangentSpace I p),
      ⟪mfderiv I 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1))) f p v,
        mfderiv I 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1))) f p w⟫_ℝ = ⟪v, w⟫_ℝ)
    (hrange : range f ⊆ generalizedCylinder n j r) :
    IsSelfShrinker (I := I) f ↔ r ^ 2 = 2 * j := by
  sorry

/-- **The entropy of a generalized cylinder** (README 2.3; CMS2023 Remark 1.7): for `1 ≤ j ≤ n`
and `r > 0`, the weight `Hⁿ⌞(S^j(r) × ℝ^(n-j))` read in dimension `n` has the entropy of the round
sphere `S^j(r) ⊂ ℝ^(j+1)` read in dimension `j`, since the Gaussian area of a product with a
Euclidean factor factors and the Euclidean factor contributes `1` at every centre. -/
theorem entropy_generalizedCylinder {n j : ℕ} (hj : 1 ≤ j) (hjn : j ≤ n) {r : ℝ} (hr : 0 < r) :
    entropy n ((μHE[n] : Measure (EuclideanSpace ℝ (Fin (n + 1)))).restrict
        (generalizedCylinder n j r)) =
      entropy j ((μHE[j] : Measure (EuclideanSpace ℝ (Fin (j + 1)))).restrict
        (sphere (0 : EuclideanSpace ℝ (Fin (j + 1))) r)) := by
  sorry

/-! ## Layer 4: Gaussian density and regularity classes -/

/-- **Bounded area ratios bound the entropy** (README 4.1, with the area-ratio bound of 1.5): if
`μ(B_R(y)) ≤ Λ Rⁿ` for every centre `y` and radius `R > 0`, then `λ(μ) ≤ Λ / ω_n`, where
`ω_n` is the volume of the unit ball of `ℝⁿ`. -/
theorem entropy_le_div_of_measure_ball_le {N n : ℕ} (μ : Measure (EuclideanSpace ℝ (Fin N)))
    (Λ : ℝ≥0∞) (h : ∀ (y : EuclideanSpace ℝ (Fin N)) (R : ℝ), 0 < R →
      μ (ball y R) ≤ Λ * ENNReal.ofReal R ^ n) :
    entropy n μ ≤ Λ / volume (ball (0 : EuclideanSpace ℝ (Fin n)) 1) := by
  sorry

/-- **The entropy bounds the area ratios** (README 4.1): for every centre `y` and radius `R > 0`,
`μ(B_R(y)) ≤ (4π)^(n/2) e^(1/4) Rⁿ λ(μ)`, from `F_(y,R²)(μ) ≥ (4πR²)^(-n/2) e^(-1/4) μ(B_R(y))`. -/
theorem measure_ball_le_mul_entropy {N n : ℕ} (μ : Measure (EuclideanSpace ℝ (Fin N)))
    (y : EuclideanSpace ℝ (Fin N)) {R : ℝ} (hR : 0 < R) :
    μ (ball y R) ≤
      ENNReal.ofReal ((4 * π) ^ ((n : ℝ) / 2) * Real.exp (1 / 4)) * ENNReal.ofReal R ^ n *
        entropy n μ := by
  sorry

/-- **Finite entropy is bounded area ratios** (README 4.1): a measure on `ℝ^N` read in dimension
`n` has finite entropy exactly when its area ratios `R⁻ⁿ μ(B_R(y))` are bounded over all centres
`y` and radii `R > 0`. -/
theorem entropy_lt_top_iff {N n : ℕ} (μ : Measure (EuclideanSpace ℝ (Fin N))) :
    entropy n μ < ⊤ ↔ ∃ Λ : ℝ≥0∞, Λ < ⊤ ∧ ∀ (y : EuclideanSpace ℝ (Fin N)) (R : ℝ), 0 < R →
      μ (ball y R) ≤ Λ * ENNReal.ofReal R ^ n := by
  sorry

/-- **The entropy of an `n`-plane** (README 4.1 and 1.4, the equality case of the bound by
`Λ / ω_n`): a nonempty affine subspace `P` of `ℝ^N` of dimension `n`, with multiplicity one, has
entropy `1`; its Gaussian area at `(x₀, t₀)` is `exp(-d²/(4t₀))`, `d` the distance from `x₀` to
`P`. -/
theorem entropy_affineSubspace {N n : ℕ} (P : AffineSubspace ℝ (EuclideanSpace ℝ (Fin N)))
    (hP : (P : Set (EuclideanSpace ℝ (Fin N))).Nonempty)
    (hn : Module.finrank ℝ P.direction = n) :
    entropy n ((μHE[n] : Measure (EuclideanSpace ℝ (Fin N))).restrict P) = 1 := by
  sorry

/-! ## Layer 6: noncollapsed flows and surgery -/

section Domains

variable {n : ℕ} (M : Type*) [TopologicalSpace M] [ChartedSpace (EuclideanHalfSpace (n + 1)) M]
  [IsManifold (𝓡∂ (n + 1)) 2 M] [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
  [IsContMDiffRiemannianBundle (𝓡∂ (n + 1)) 1 (EuclideanSpace ℝ (Fin (n + 1)))
    (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]

/-- A Riemannian manifold with boundary `M` of dimension `n + 1`, for instance a domain with smooth
boundary, is **mean convex** if the scalar mean curvature `H` of its boundary for the inward normal
is positive everywhere (README 6.1). `H` is `n` times Tau Ceti's averaged
`TauCeti.boundaryMeanCurvature`, so the sign condition is the same. -/
def IsMeanConvex : Prop :=
  ∀ q : (𝓡∂ (n + 1)).boundary M, 0 < boundaryMeanCurvature q

/-- `M` is **`β`-uniformly two-convex** if it is mean convex and `λ₁ + λ₂ ≥ β H` on the boundary,
where `λ₁ ≤ λ₂` are the two smallest principal curvatures (the last two entries of Tau Ceti's
decreasing list `TauCeti.boundaryPrincipalCurvatures`) and `H` is the unaveraged scalar mean
curvature (README 6.1; Haslhofer–Kleiner, *Mean curvature flow with surgery*, before Definition
1.17). The sources take `β > 0`. -/
def IsUniformlyTwoConvex (β : ℝ) : Prop :=
  IsMeanConvex (n := n) M ∧ ∀ q : (𝓡∂ (n + 1)).boundary M,
    β * (n * boundaryMeanCurvature q) ≤
      ∑ i ∈ Finset.univ.filter (fun i : Fin n ↦ n ≤ (i : ℕ) + 2), boundaryPrincipalCurvatures q i

variable {M} in
/-- A mean-convex domain `K = j(M)` of `ℝ^(n+1)` is **`α`-Andrews in `U`** if at every boundary
point `p = j q`, with `H` the unaveraged scalar mean curvature and `ν` the image under `dj` of the
inward unit normal, the closed balls of radius `α/H` centred at `p ± (α/H) ν`, tangent to `∂K` at
`p` from inside and from outside, satisfy `B̄_int ∩ U ⊆ K` and `B̄_ext ∩ U ⊆ U ∖ int K` (README 6.2;
Haslhofer–Kleiner, *Mean curvature flow with surgery*, Definition 1.1). The statements take `j` to
be a local Riemannian isometry and a topological embedding. -/
def IsAndrewsIn (α : ℝ) (U : Set (EuclideanSpace ℝ (Fin (n + 1))))
    (j : M → EuclideanSpace ℝ (Fin (n + 1))) : Prop :=
  IsMeanConvex (n := n) M ∧ ∀ q : (𝓡∂ (n + 1)).boundary M,
    let ρ : ℝ := α / (n * boundaryMeanCurvature q)
    let ν : EuclideanSpace ℝ (Fin (n + 1)) :=
      mfderiv (𝓡∂ (n + 1)) 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1))) j q (inwardUnitNormal q)
    closedBall (j q + ρ • ν) ρ ∩ U ⊆ range j ∧
      closedBall (j q - ρ • ν) ρ ∩ U ⊆ U \ interior (range j)

end Domains

/-- **Noncollapsing constants of the round ball** (README 6.2, second API bullet, with 6.1; the
summary's fourth statement). If a Riemannian manifold with boundary `M` of dimension `n + 1 ≥ 3` is
carried onto the closed unit ball of `ℝ^(n+1)` by a local Riemannian isometry `j` that is a
topological embedding, then `M` is `α`-Andrews in `ℝ^(n+1)` exactly when `α ≤ n`, and `β`-uniformly
two-convex exactly when `β ≤ 2/n`: every principal curvature is `1` and `H = n`. -/
theorem isAndrewsIn_univ_iff_and_isUniformlyTwoConvex_iff_of_range_eq_closedBall {n : ℕ}
    (hn : 2 ≤ n) {M : Type*} [TopologicalSpace M] [ChartedSpace (EuclideanHalfSpace (n + 1)) M]
    [IsManifold (𝓡∂ (n + 1)) (∞ : ℕ∞ω) M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    [IsContMDiffRiemannianBundle (𝓡∂ (n + 1)) 1 (EuclideanSpace ℝ (Fin (n + 1)))
      (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    (j : M → EuclideanSpace ℝ (Fin (n + 1)))
    (hj : IsLocalRiemannianIsometry (𝓡∂ (n + 1)) 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1))) j)
    (hemb : Topology.IsEmbedding j) (hK : range j = closedBall 0 1) (α β : ℝ) :
    (IsAndrewsIn α univ j ↔ α ≤ n) ∧ (IsUniformlyTwoConvex (n := n) M β ↔ β ≤ 2 / n) := by
  sorry

/-- **Noncollapsing constants of the solid round cylinder** (README 6.2, second API bullet, with
6.1; the summary's fourth statement). If `M` as above is carried onto the solid cylinder
`B̄ⁿ × ℝ ⊂ ℝ^(n+1)` (the first `n` coordinates in the closed unit ball), `n ≥ 2`, then `M` is
`α`-Andrews in `ℝ^(n+1)` exactly when `α ≤ n - 1`, and `β`-uniformly two-convex exactly when
`β ≤ 1/(n - 1)`: the principal curvatures are `1` (`n - 1` times) and `0`, and `H = n - 1`. -/
theorem isAndrewsIn_univ_iff_and_isUniformlyTwoConvex_iff_of_range_eq_solidCylinder {n : ℕ}
    (hn : 2 ≤ n) {M : Type*} [TopologicalSpace M] [ChartedSpace (EuclideanHalfSpace (n + 1)) M]
    [IsManifold (𝓡∂ (n + 1)) (∞ : ℕ∞ω) M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    [IsContMDiffRiemannianBundle (𝓡∂ (n + 1)) 1 (EuclideanSpace ℝ (Fin (n + 1)))
      (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    (j : M → EuclideanSpace ℝ (Fin (n + 1)))
    (hj : IsLocalRiemannianIsometry (𝓡∂ (n + 1)) 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1))) j)
    (hemb : Topology.IsEmbedding j)
    (hK : range j =
      {x | ∑ i ∈ Finset.univ.filter (fun i : Fin (n + 1) ↦ (i : ℕ) < n), x i ^ 2 ≤ 1})
    (α β : ℝ) :
    (IsAndrewsIn α univ j ↔ α ≤ n - 1) ∧
      (IsUniformlyTwoConvex (n := n) M β ↔ β ≤ 1 / (n - 1)) := by
  sorry

end TauCetiRoadmap.MeanCurvatureFlowDictionary
