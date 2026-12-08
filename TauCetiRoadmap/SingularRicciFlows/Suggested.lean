import Mathlib
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Rescale
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Topology
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Metric
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Regularity
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Ricci
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Sectional

/-!
# Singular Ricci flows in dimension three: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

The carriers restate the RicciFlow roadmap's definitions in this namespace, over Tau Ceti's
curvature API: smooth metrics `SmoothMetric` on a closed manifold, their Ricci tensor
`metricRicci`, scalar curvature `metricScalar` and sectional curvature `metricSectional`, the
smooth metric-family predicate `IsSmoothMetricFamilyOn` and the Ricci flow predicate
`IsRicciFlowOn`, with Tau Ceti's chart `C^∞` topology on
metrics (`Bundle.ContMDiffRiemannianMetric.chartCInftyTopology`), constant rescaling
(`Bundle.ContMDiffRiemannianMetric.rescaleHomeomorph`) and pullback along diffeomorphisms
(`Diffeomorph.pullbackMetricHomeomorph`).

Stated here, with `sorry`:

* the stability of hyperbolic metrics under the Ricci flow on closed manifolds of dimension at
  least three (README §7.1, `ricciFlow_tendsto_hyperbolic`, Bamler 2010, Theorem 1.1, closed case):
  the flow from a metric close to a hyperbolic metric `ḡ` exists for all time and, rescaled by
  `(2 (n - 1) t)⁻¹`, converges in `C^∞` modulo diffeomorphisms to `ḡ`;
* Guzhvina's stability of almost flat metrics (README §7.1, `ricciFlow_almostFlat_stable`,
  Bamler–Kleiner 2023, Theorem 2.8), with the Riemannian diameter `metricDiam` and the almost
  flatness predicate `IsAlmostFlat`, which measures curvature through sectional curvatures (the
  README's `|Rm|` form differs by a factor depending only on the dimension, and the theorem in
  either form implies it in the other).

Not statable at the pins: everything about Ricci flow spacetimes (README Layers 1 and 3–6), which
need a four-manifold with boundary carrying a time function, a vector field and a metric on the
distribution `ker dt` whose Lie derivative along the vector field is `-2` times the Ricci tensor
of the slices; neither the Lie derivative of a metric on a distribution nor the Riemannian
structure of the level sets of a submersion exists in Mathlib or Tau Ceti. This covers the
definition of singular Ricci flows, Kleiner and Lott's existence theorem, Bamler and Kleiner's
uniqueness and stability theorems, continuous families and the long-time structure theorems of
README §7.3. The classification of `κ`-solutions and the Bryant soliton (README Layer 2): the
Riemannian Hessian (`TauCeti.Manifold.hessian`), the Riemannian volume (`TauCeti.riemannianVolume`)
and distance (`Manifold.riemannianEDist`) are at the pins, and `IsRicciFlowOn` accepts any time
set, but the Bryant soliton itself and pointed smooth convergence of flows (needed for case 4 of
the classification and for the compactness theorem) are not. Ricci flow with surgery (README §7.2) is Poincare3D's carrier.
-/

open Bundle Set Filter Topology
open scoped Manifold ContDiff ENNReal

namespace TauCetiRoadmap.SingularRicciFlows

open scoped TauCeti.MetricCInfty

section Metrics

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] {H : Type*} [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M]
  [IsManifold I ∞ M]

/-- A smooth Riemannian metric on `M`: Mathlib's `ContMDiffRiemannianMetric` of order `∞` on the
tangent bundle (the RicciFlow roadmap's `SmoothMetric`). -/
abbrev SmoothMetric (I : ModelWithCorners ℝ E H) (M : Type*)
    [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] :=
  ContMDiffRiemannianMetric I ∞ E (TangentSpace I : M → Type _)

/-- The Ricci tensor of the Levi-Civita connection of `g` at `x`, with the metric instance
installed locally: `Ric(u,v) = trace (w ↦ R(w,u)v)`, positive on the round sphere. -/
noncomputable def metricRicci (g : SmoothMetric I M) (x : M) :
    TangentSpace I x →ₗ[ℝ] TangentSpace I x →ₗ[ℝ] ℝ :=
  letI : RiemannianBundle (TangentSpace I : M → Type _) := ⟨g.toRiemannianMetric⟩
  (CovariantDerivative.leviCivitaConnection I M).ricciTensor x

/-- The scalar curvature of `g` at `x`: the `g`-trace of `metricRicci g x`. -/
noncomputable def metricScalar (g : SmoothMetric I M) (x : M) : ℝ :=
  letI : RiemannianBundle (TangentSpace I : M → Type _) := ⟨g.toRiemannianMetric⟩
  (CovariantDerivative.leviCivitaConnection I M).scalarCurvature x

/-- The sectional curvature of `g` at `x` on the plane spanned by `u` and `v`:
`⟪R(u,v)v, u⟫ / det Gram(u,v)`, a junk value on linearly dependent pairs. -/
noncomputable def metricSectional (g : SmoothMetric I M) (x : M)
    (u v : TangentSpace I x) : ℝ :=
  letI : RiemannianBundle (TangentSpace I : M → Type _) := ⟨g.toRiemannianMetric⟩
  (CovariantDerivative.leviCivitaConnection I M).sectionalCurvature
    (CovariantDerivative.isMetricCompatible_leviCivitaConnection I) x u v

/-- A family of smooth metrics is smooth on the time set `s` when the coefficient map
`(t, x) ↦ g_t(x)` is a smooth section over `s × M` of the bilinear-form bundle. -/
def IsSmoothMetricFamilyOn (g : ℝ → SmoothMetric I M) (s : Set ℝ) : Prop :=
  ContMDiffOn (𝓘(ℝ, ℝ).prod I)
    (I.prod 𝓘(ℝ, E →L[ℝ] E →L[ℝ] ℝ)) ∞
    (fun tx : ℝ × M => TotalSpace.mk' (E →L[ℝ] E →L[ℝ] ℝ)
      (E := fun x : M => TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ)
      tx.2 ((g tx.1).inner tx.2)) (s ×ˢ univ)

/-- The unnormalized Ricci flow `∂_t g = −2 Ric(g)` on the time set `s`: a smooth metric family
whose coefficients `g_t(x)(v,w)` have, within `s`, time derivative `−2 Ric(g_t)_x(v,w)`. -/
def IsRicciFlowOn (g : ℝ → SmoothMetric I M) (s : Set ℝ) : Prop :=
  IsSmoothMetricFamilyOn g s ∧ ∀ t ∈ s, ∀ x (v w : TangentSpace I x),
    HasDerivWithinAt (fun τ => (g τ).inner x v w)
      (-2 * metricRicci (g t) x v w) s t

end Metrics

section ClosedFlows

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The diameter of `(M, g)`: the supremum of Mathlib's Riemannian extended distance (the infimum
of lengths of `C¹` paths) over pairs of points, with `g` installed as the fibre metric. It is `⊤`
on a disconnected manifold. -/
noncomputable def metricDiam (g : SmoothMetric I M) : ℝ≥0∞ :=
  letI : RiemannianBundle (TangentSpace I : M → Type _) := ⟨g.toRiemannianMetric⟩
  ⨆ (x : M) (y : M), Manifold.riemannianEDist I x y

/-- `(M, g)` is `ε`-almost flat: every sectional curvature, multiplied by the square of the
diameter, has absolute value at most `ε`. This is Bamler–Kleiner 2023's
`sup |Rm| · diam² ≤ ε` with `|Rm|` replaced by the supremum of `|sec|`, which is comparable to
it with constants depending only on the dimension. -/
def IsAlmostFlat (g : SmoothMetric I M) (ε : ℝ) : Prop :=
  metricDiam g ≠ ⊤ ∧
    ∀ (x : M) (u v : TangentSpace I x), LinearIndependent ℝ ![u, v] →
      |metricSectional g x u v| * (metricDiam g).toReal ^ 2 ≤ ε

/-- Stability of hyperbolic metrics (README §7.1; Bamler 2010, Theorem 1.1, closed case, after
Ye): on a closed manifold of dimension `n ≥ 3` with a hyperbolic metric `ḡ` there is `ε > 0` such
that the Ricci flow `g` from every metric `g₀` with `(1 - ε) ḡ ≤ g₀ ≤ (1 + ε) ḡ` exists for all
`t ≥ 0`, and `(2 (n - 1) t)⁻¹ g t` converges in the `C^∞` topology, after pulling back by suitable
diffeomorphisms `Φ t`, to `ḡ`. The factor uses `max t 1` so that it is defined for every `t`; it
agrees with `(2 (n - 1) t)⁻¹` for `t ≥ 1`. -/
theorem ricciFlow_tendsto_hyperbolic [CompactSpace M] (hn : 3 ≤ Module.finrank ℝ E)
    (gbar : SmoothMetric I M) (hgbar : gbar.IsConstantCurvatureTensor (-1)) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ g₀ : SmoothMetric I M,
      (∀ x (v : TangentSpace I x), (1 - ε) * gbar.inner x v v ≤ g₀.inner x v v ∧
        g₀.inner x v v ≤ (1 + ε) * gbar.inner x v v) →
      ∃ g : ℝ → SmoothMetric I M, g 0 = g₀ ∧ IsRicciFlowOn g (Ici 0) ∧
        ∃ Φ : ℝ → (M ≃ₘ^∞⟮I, I⟯ M),
          Tendsto (fun t : ℝ ↦ Diffeomorph.pullbackMetricHomeomorph ⊤ (Φ t)
              (ContMDiffRiemannianMetric.rescaleHomeomorph ⊤
                (c := (2 * ((Module.finrank ℝ E : ℝ) - 1) * max t 1)⁻¹)
                (inv_pos.mpr (mul_pos (mul_pos two_pos (by
                  have : (3 : ℝ) ≤ Module.finrank ℝ E := by exact_mod_cast hn
                  linarith)) (lt_max_of_lt_right one_pos))) (g t)))
            atTop (𝓝 gbar) := by
  sorry

end ClosedFlows

/-- Guzhvina's theorem (README §7.1; Bamler–Kleiner 2023, Theorem 2.8): for every dimension `n`
and every `ε > 0` there is `δ > 0`, depending only on `n` and `ε`, such that the Ricci flow from a
`δ`-almost flat metric on a closed connected `n`-manifold exists for all `t ≥ 0` and is
`ε`-almost flat at every time. -/
theorem ricciFlow_almostFlat_stable (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧
      ∀ (M : Type) [TopologicalSpace M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
        [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [IsManifold (𝓡 n) ∞ M]
        (g₀ : SmoothMetric (𝓡 n) M), IsAlmostFlat g₀ δ →
        ∃ g : ℝ → SmoothMetric (𝓡 n) M, g 0 = g₀ ∧ IsRicciFlowOn g (Ici 0) ∧
          ∀ t, 0 ≤ t → IsAlmostFlat (g t) ε := by
  sorry

end TauCetiRoadmap.SingularRicciFlows
