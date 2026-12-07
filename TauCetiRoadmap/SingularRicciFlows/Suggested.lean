import Mathlib
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Rescale
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Topology
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Metric
import TauCetiRoadmap.RicciFlow.Suggested

/-!
# Singular Ricci flows in dimension three: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

The carriers are RicciFlow's: smooth metrics `TauCetiRoadmap.RicciFlow.SmoothMetric` on a closed
manifold, their sectional curvature `TauCetiRoadmap.RicciFlow.metricSectional` and the Ricci flow
predicate `TauCetiRoadmap.RicciFlow.IsRicciFlowOn`, with Tau Ceti's chart `C^∞` topology on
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
README §7.3. The classification of `κ`-solutions and the Bryant soliton (README Layer 2) need
complete noncompact ancient flows, noncollapsing at all scales and the Hessian of a function,
which are not at the pins either. Ricci flow with surgery (README §7.2) is Poincare3D's carrier.
-/

open Bundle Set Filter Topology
open scoped Manifold ContDiff ENNReal

namespace TauCetiRoadmap.SingularRicciFlows

open TauCetiRoadmap.RicciFlow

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
          letI := ContMDiffRiemannianMetric.chartCInftyTopology (I := I) (M := M)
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
