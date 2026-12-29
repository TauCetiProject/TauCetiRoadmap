-- The per-topic README.md is definitive. This file suggests declaration
-- forms for particular milestones. It is not exhaustive, and discharging
-- these declarations does not finish the roadmap.
import TauCeti.Analysis.Fourier.AddCircle
import TauCeti.Analysis.Fourier.Decay
import TauCeti.Analysis.Fourier.FourierCoeffOn

/-!
# Vertical Fourier projections for a circle action

Prototypes for Layer 0. The orbit conventions agree with a positive rotation
of the velocity. The algebraic identities use the total Bochner integral.
For inversion we assume continuity and two derivatives on the orbit.
-/

noncomputable section
open Real
namespace TauCetiRoadmap.GuilleminKazhdan

local instance : Fact (0 < 2 * π) := ⟨Real.two_pi_pos⟩

variable {Y : Type*} [AddAction (AddCircle (2 * π)) Y]

/-- A mode transforms by the positive character. -/
def IsMode (k : ℤ) (u : Y → ℂ) : Prop :=
  ∀ (p : Y) (t : AddCircle (2 * π)), u (t +ᵥ p) = AddCircle.fourier k t * u p

/-- Coefficient at the chosen point on the orbit, using probability Haar measure. -/
def project (u : Y → ℂ) (k : ℤ) (p : Y) : ℂ :=
  AddCircle.fourierCoeff (T := 2 * π) (fun t => u (t +ᵥ p)) k

theorem isMode_project (u : Y → ℂ) (k : ℤ) : IsMode k (project u k) := by
  intro p t
  unfold project
  simp_rw [← add_vadd]
  exact TauCeti.fourierCoeff_comp_add_right (fun s : AddCircle (2 * π) => u (s +ᵥ p)) t k

theorem project_of_isMode {u : Y → ℂ} {n : ℤ} (hu : IsMode n u) (k : ℤ) :
    project u k = if k = n then u else 0 := by
  funext p
  have h : project u k p = u p * (Pi.single n 1 : ℤ → ℂ) k := by
    unfold project
    simp_rw [hu p, mul_comm _ (u p)]
    rw [AddCircle.fourierCoeff_const_mul, AddCircle.fourierCoeff_fourier]
  rw [h]
  by_cases hkn : k = n <;> simp [hkn]

theorem project_project (u : Y → ℂ) (j k : ℤ) :
    project (project u k) j = if j = k then project u k else 0 :=
  project_of_isMode (isMode_project u k) j

/-- Equivariant pullback intertwines vertical projections. -/
theorem project_comp_equivariant {Z : Type*} [AddAction (AddCircle (2 * π)) Z]
    (F : Z → Y) (hF : ∀ (t : AddCircle (2 * π)) (p : Z), F (t +ᵥ p) = t +ᵥ F p)
    (u : Y → ℂ) (k : ℤ) :
    project (u ∘ F) k = project u k ∘ F := by
  funext p
  simp only [project, Function.comp_apply, hF]

/-- Uniform convergence on a single orbit. The global sup norm is a separate target. -/
theorem orbit_hasSum (u : Y → ℂ) (p : Y)
    (hc : Continuous (fun t : AddCircle (2 * π) => u (t +ᵥ p)))
    (hd : ContDiff ℝ 2 (fun s : ℝ => u ((s : AddCircle (2 * π)) +ᵥ p))) :
    HasSum (fun k : ℤ => project u k p • AddCircle.fourier (T := 2 * π) k)
      (⟨_, hc⟩ : C(AddCircle (2 * π), ℂ)) := by
  let g : C(AddCircle (2 * π), ℂ) := ⟨_, hc⟩
  have hs : Summable (AddCircle.fourierCoeff g) :=
    TauCeti.summable_fourierCoeff_of_contDiff (f := g) hd
  change HasSum (fun k => AddCircle.fourierCoeff g k • AddCircle.fourier k) g
  exact AddCircle.hasSum_fourier_series_of_summable (f := g) hs

/-- Evaluation at the origin recovers the value without a choice of fibre coordinate. -/
theorem hasSum_project_apply (u : Y → ℂ) (p : Y)
    (hc : Continuous (fun t : AddCircle (2 * π) => u (t +ᵥ p)))
    (hd : ContDiff ℝ 2 (fun s : ℝ => u ((s : AddCircle (2 * π)) +ᵥ p))) :
    HasSum (fun k : ℤ => project u k p) (u p) := by
  have h := (ContinuousMap.evalCLM ℂ (0 : AddCircle (2 * π))).hasSum (orbit_hasSum u p hc hd)
  simpa using h

end TauCetiRoadmap.GuilleminKazhdan
