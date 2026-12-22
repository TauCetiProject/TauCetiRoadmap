module

import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Normed.Algebra.Spectrum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Probability.Independence.Basic
import TauCeti.Analysis.InnerProductSpace.ProjValMeasure.AcSpectrum

/-!
# Weak disorder for the lattice Anderson model

The roadmap is `README.md`. These are suggested signatures for selected
milestones, not an exhaustive checklist. Each `sorry` marks a target.

The signatures adapt Yao Xu’s moment identity and nearest-neighbour
convention and OpenAI’s finite certificate to the Tau Ceti spectral API.
The [reference proof](https://zenodo.org/records/25510154) uses the same conventions.
See the roadmap for the source revisions.
-/

noncomputable section
namespace TauCetiRoadmap.AndersonWeakDisorder

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

/-- A common class of laws, with no choice of density representative. -/
def Within (μ : Measure ℝ) (R B : ℝ) : Prop :=
  (∀ᵐ x ∂μ, x ∈ Icc (-R) R) ∧ μ ≤ ENNReal.ofReal B • (volume : Measure ℝ)

def mean (μ : Measure ℝ) : ℝ := ∫ x, x ∂μ

def centeredVariance (μ : Measure ℝ) : ℝ :=
  ∫ x, (x - mean μ) ^ 2 ∂μ

/-- §1.1. The lower bound keeps normalization uniform in the law. -/
theorem variance_bounds {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {R B : ℝ} (hR : 0 < R) (hB : 0 < B) (h : Within μ R B) :
    1 / (32 * B ^ 2) ≤ centeredVariance μ ∧ centeredVariance μ ≤ R ^ 2 := by
  sorry

abbrev Site (d : ℕ) := Fin d → ℤ
abbrev State (d : ℕ) := lp (fun _ : Site d => ℂ) 2

def Realizes {d : ℕ} (W : Site d → ℝ) (H : State d →L[ℂ] State d) : Prop :=
  ∀ (u : State d) (x : Site d),
    H u x = (∑ j : Fin d, (u (x + Pi.single j 1) + u (x - Pi.single j 1))) +
      (W x : ℂ) * u x

def window (d : ℕ) (e s : ℝ) : Set ℝ :=
  if d = 3 then Ioo (-6 + e / 2 + s) (-6 + e + s)
  else Ioo (-2 * (d : ℝ) + 1 / 200 + s) (-2 * (d : ℝ) + 1 / 100 + s)

/-- §3.1. No measurable choice of active sites or inverse is required. -/
structure Bounds where
  R : ℝ
  lo : ℝ
  hi : ℝ
  q : ℝ
  hR : 0 ≤ R
  hlo : 0 < lo
  hhi : lo ≤ hi
  hq : 0 < q

def HasCertificate {ι : Type} [Fintype ι] [DecidableEq ι]
    (H : Matrix ι ι ℂ) (E η : ℝ) (b : Bounds) : Prop :=
  ∃ (S : Finset ι) (r : ι → ℂ) (G : Matrix ι ι ℂ),
    Fintype.card ι ≤ 2 * S.card ∧
    (∀ i ∉ S, r i = 0) ∧
    (∀ i ∈ S, ‖r i‖ ≤ b.R ∧ (r i).im ∈ Icc b.lo b.hi) ∧
    (H - (E : ℂ) • 1 - (η : ℂ) • Matrix.diagonal r) * G = 1 ∧
    G * (H - (E : ℂ) • 1 - (η : ℂ) • Matrix.diagonal r) = 1 ∧
    ∀ i ∈ S, b.q ≤ (G i i).im

abbrev Cell (d m : ℕ) := Fin d → ZMod (4 ^ (20 * m))

def periodic {d m : ℕ} (g : ℝ) (v : Cell d m → ℝ) :
    Matrix (Cell d m) (Cell d m) ℂ :=
  fun x y =>
    (∑ j : Fin d, ((if y = x + Pi.single j 1 then (1 : ℂ) else 0) +
      (if y = x - Pi.single j 1 then (1 : ℂ) else 0))) +
    if x = y then ((g * v x : ℝ) : ℂ) else 0

def height (g : ℝ) (m : ℕ) : ℝ :=
  g ^ 2 * (4 : ℝ) ^ ⌊Real.log ((g ^ 2)⁻¹) / Real.log 4⌋₊ / 4 ^ m

def event (d m : ℕ) (g E : ℝ) (b : Bounds) : Set (Cell d m → ℝ) :=
  {v | HasCertificate (periodic g v) E (height g m) b}

theorem measurable_event (d m : ℕ) (g E : ℝ) (b : Bounds) :
    MeasurableSet (event d m g E b) := by
  sorry

/-- §3.4. One tuple of bounds, then pointwise convergence in energy. -/
theorem finite_volume {d : ℕ} (hd : 3 ≤ d) {e : ℝ} (he : e ∈ Ioo (0 : ℝ) (1/100))
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {R B : ℝ} (hR : 0 < R) (hB : 0 < B)
    (h : Within μ R B) (hm : mean μ = 0) (hv : centeredVariance μ = 1) :
    ∃ c ∈ Ioc (0 : ℝ) (1/2), ∀ g ∈ Ioo (0 : ℝ) c,
      ∃ b : Bounds, ∀ E ∈ window d e 0,
        Tendsto (fun m => (Measure.pi (fun _ : Cell d m => μ)).real (event d m g E b))
          atTop (𝓝 1) := by
  sorry

/-- §1.3. On a bounded self-adjoint operator these moments identify the
diagonal measures uniquely. The PVM is also required to exist below. -/
def SpectralData {d : ℕ} (H : State d →L[ℂ] State d)
    (P : TauCeti.ProjValMeasure ℝ (State d)) : Prop :=
  ∀ (u : State d) (k : ℕ), Integrable (fun t : ℝ => t ^ k) (P.diag u) ∧
    ∫ t, t ^ k ∂(P.diag u) = (inner ℂ u ((H ^ k) u)).re

def PureBand {d : ℕ} (H : State d →L[ℂ] State d)
    (P : TauCeti.ProjValMeasure ℝ (State d)) (J : Set ℝ) : Prop :=
  (∀ E ∈ J, (E : ℂ) ∈ spectrum ℂ H) ∧ J ⊆ P.acSpectrum volume ∧
  (∀ u, (P.diag u).restrict J ≪ volume) ∧
  (∀ a b : ℝ, a < b → Ioo a b ⊆ J → 0 < P.diag (lp.single 2 0 1) (Ioo a b)) ∧
  ∃ u, u ≠ 0 ∧ P.diag u ≪ volume

/-- §5.2. The threshold precedes the law. The event is for fixed coupling. -/
theorem uniform_interval {d : ℕ} (hd : 3 ≤ d) {e : ℝ} (he : e ∈ Ioo (0 : ℝ) (1/100))
    {R B : ℝ} (hR : 0 < R) (hB : 0 < B) :
    ∃ c : ℝ, 0 < c ∧
      ∀ (μ : Measure ℝ) [IsProbabilityMeasure μ], Within μ R B →
      ∀ g ∈ Ioo (0 : ℝ) c,
      ∀ (Ω : Type*) [MeasurableSpace Ω] (ρ : Measure Ω) [IsProbabilityMeasure ρ]
        (V : Site d → Ω → ℝ), (∀ x, Measurable (V x)) → iIndepFun V ρ →
        (∀ x, ρ.map (V x) = μ) →
        ∀ᵐ ω ∂ρ, ∃ (H : State d →L[ℂ] State d) (P : TauCeti.ProjValMeasure ℝ (State d)),
          Realizes (fun x => g * V x ω) H ∧ IsSelfAdjoint H ∧ SpectralData H P ∧
          PureBand H P (window d e (g * mean μ)) := by
  sorry

end TauCetiRoadmap.AndersonWeakDisorder
