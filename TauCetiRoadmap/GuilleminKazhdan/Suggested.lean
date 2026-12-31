-- The per-topic README.md is definitive. This file suggests declaration
-- forms for particular milestones. It is not exhaustive, and discharging
-- these declarations does not finish the roadmap.
module

public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
public import Mathlib.Geometry.Manifold.IntegralCurve.Basic
public import Mathlib.Geometry.Manifold.MFDeriv.Tangent
public import Mathlib.Geometry.Manifold.SmoothEmbedding
public import Mathlib.Geometry.Manifold.VectorField.LieBracket
public import TauCeti.Analysis.Fourier.AddCircle
public import TauCeti.Analysis.Fourier.Decay
public import TauCeti.Analysis.Fourier.FourierCoeffOn
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Spray
public import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Volume
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Sectional.Basic

/-!
# Vertical Fourier analysis and the Guillemin–Kazhdan calculus

The opening proofs fix positive rotation and probability Haar measure. Inversion
on one orbit just checks the library conventions. The declarations with `sorry`
are roadmap targets. The pinned libraries provide carriers for all of them.

Sections 0.2–0.3 ask for absolute uniform inversion and reconstruction after
arbitrary smooth real vector fields. Section 1.3 adds the shifted tail estimate
for raising, lowering and vertical words. Sections 1–2 connect formal adjoints
and the curvature identity to the unit tangent bundle, presented by its smooth
embedding into the tangent bundle. Section 4 uses symmetric multilinear forms,
the Levi-Civita connection and the geodesic spray for the tensor comparison.
The fibre Hilbert transform and its commutator are stated on the circle space
so that the surface case follows from the same frame relations.
-/

@[expose] public section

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

/-- The k-th coefficient transforms by the k-th character along its orbit. -/
theorem isMode_project (u : Y → ℂ) (k : ℤ) : IsMode k (project u k) := by
  intro p t
  unfold project
  simp_rw [← add_vadd]
  exact TauCeti.fourierCoeff_comp_add_right (fun s : AddCircle (2 * π) => u (s +ᵥ p)) t k

/-- Projecting a pure mode preserves it at its own index and gives zero elsewhere. -/
theorem project_of_isMode {u : Y → ℂ} {n : ℤ} (hu : IsMode n u) (k : ℤ) :
    project u k = if k = n then u else 0 := by
  funext p
  have h : project u k p = u p * (Pi.single n 1 : ℤ → ℂ) k := by
    unfold project
    simp_rw [hu p, mul_comm _ (u p)]
    rw [AddCircle.fourierCoeff_const_mul, AddCircle.fourierCoeff_fourier]
  rw [h]
  by_cases hkn : k = n <;> simp [hkn]

/-- The projections are idempotent and mutually annihilating at distinct indices. -/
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

/-- Sanity check for §0.2. Single-orbit inversion specializes the library Fourier theorem. -/
theorem orbit_hasSum (u : Y → ℂ) (p : Y)
    (hc : Continuous (fun t : AddCircle (2 * π) => u (t +ᵥ p)))
    (hd : ContDiff ℝ 2 (fun s : ℝ => u ((s : AddCircle (2 * π)) +ᵥ p))) :
    HasSum (fun k : ℤ => project u k p • AddCircle.fourier (T := 2 * π) k)
      (⟨_, hc⟩ : C(AddCircle (2 * π), ℂ)) := by
  let g : C(AddCircle (2 * π), ℂ) := ⟨_, hc⟩
  exact AddCircle.hasSum_fourier_series_of_summable (f := g)
    (TauCeti.summable_fourierCoeff_of_contDiff (f := g) hd)

/-- Evaluation at the origin recovers the value without a choice of fibre coordinate. -/
theorem hasSum_project_apply (u : Y → ℂ) (p : Y)
    (hc : Continuous (fun t : AddCircle (2 * π) => u (t +ᵥ p)))
    (hd : ContDiff ℝ 2 (fun s : ℝ => u ((s : AddCircle (2 * π)) +ᵥ p))) :
    HasSum (fun k : ℤ => project u k p) (u p) := by
  have h := (ContinuousMap.evalCLM ℂ (0 : AddCircle (2 * π))).hasSum (orbit_hasSum u p hc hd)
  simpa using h

open MeasureTheory
open scoped Manifold ContDiff ComplexConjugate

section Uniform

variable [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
  [ContinuousVAdd (AddCircle (2 * π)) Y]

/-- Section 0.2. Two continuous angular derivatives suffice for absolute inversion in
the uniform norm. The zero mode is excluded from the quantitative bound. -/
theorem uniform_reconstruction (u : C(Y, ℂ))
    (h₂ : ∀ y : Y, ContDiff ℝ 2 (fun t : ℝ => u ((t : AddCircle (2 * π)) +ᵥ y)))
    (hj : ∀ j : ℕ, 1 ≤ j → j ≤ 2 → Continuous (fun p : ℝ × Y =>
      iteratedDeriv j (fun t : ℝ => u ((t : AddCircle (2 * π)) +ᵥ p.2)) p.1)) :
    ∃ F : ℤ → C(Y, ℂ), (∀ k y, F k y = project u k y) ∧
      Summable (fun k => ‖F k‖) ∧ HasSum F u ∧
      ∀ N : ℕ, 0 < N →
        (∑' k : ℤ, if (N : ℤ) < |k| then ‖F k‖ else 0) ≤
          2 * (⨆ y : Y, ‖iteratedDeriv 2
            (fun t : ℝ => u ((t : AddCircle (2 * π)) +ᵥ y)) 0‖) / (N : ℝ) := by
  sorry

end Uniform

section Differentiation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace Y] [ChartedSpace E Y]

/-- Take successive real directional derivatives. The rightmost field acts first. -/
def wordDeriv (W : List (∀ y : Y, TangentSpace 𝓘(ℝ, E) y)) (u : Y → ℂ) : Y → ℂ :=
  W.foldr (fun A f y => mfderiv 𝓘(ℝ, E) 𝓘(ℝ, ℂ) f y (A y)) u

variable [FiniteDimensional ℝ E] [IsManifold 𝓘(ℝ, E) ∞ Y]
  [T2Space Y] [SecondCountableTopology Y]
  (hρ : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, E)) 𝓘(ℝ, E) ∞
    (fun p : ℝ × Y => (p.1 : AddCircle (2 * π)) +ᵥ p.2))
  (u : Y → ℂ) (hu : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ u)

include hρ hu

/-- A smooth action preserves smoothness under each Fourier projection. -/
theorem smooth_project (k : ℤ) : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ (project u k) := by
  sorry

/-- Section 0.3. Absolute summability of the sup norms and uniform reconstruction
after an arbitrary word of smooth vector fields, with no commutation hypothesis. -/
theorem differentiated_reconstruction [CompactSpace Y]
    (W : List (∀ y : Y, TangentSpace 𝓘(ℝ, E) y))
    (hW : ∀ A ∈ W, ContMDiff 𝓘(ℝ, E) (𝓘(ℝ, E)).tangent ∞
      (fun y => (⟨y, A y⟩ : TangentBundle 𝓘(ℝ, E) Y))) :
    Summable (fun k : ℤ => ⨆ y : Y, ‖wordDeriv W (project u k) y‖) ∧
    TendstoUniformly
      (fun N : ℕ => fun y => ∑ k ∈ Finset.Icc (-(N : ℤ)) (N : ℤ),
        wordDeriv W (project u k) y)
      (wordDeriv W u) Filter.atTop := by
  sorry

end Differentiation

section Operators

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace Y] [ChartedSpace E Y]

/-- A real vector field differentiates a complex-valued function over the reals. -/
def fieldDeriv (A : ∀ y : Y, TangentSpace 𝓘(ℝ, E) y) (u : Y → ℂ) (y : Y) : ℂ :=
  mfderiv 𝓘(ℝ, E) 𝓘(ℝ, ℂ) u y (A y)

/-- The raising operator R = (X + iH)/2. -/
def raising (X H : ∀ y : Y, TangentSpace 𝓘(ℝ, E) y) (u : Y → ℂ) (y : Y) : ℂ :=
  (fieldDeriv X u y + Complex.I * fieldDeriv H u y) / 2

/-- The lowering operator D = (X − iH)/2. -/
def lowering (X H : ∀ y : Y, TangentSpace 𝓘(ℝ, E) y) (u : Y → ℂ) (y : Y) : ℂ :=
  (fieldDeriv X u y - Complex.I * fieldDeriv H u y) / 2

variable [IsManifold 𝓘(ℝ, E) ∞ Y]

/-- Smooth action, infinitesimal generator and real bracket relations of §1.1.
The fields need not span the tangent spaces. -/
def IsGKSystem (X H V : ∀ y : Y, TangentSpace 𝓘(ℝ, E) y) (q : Y → ℝ) : Prop :=
  ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, E)) 𝓘(ℝ, E) ∞
    (fun p : ℝ × Y => (p.1 : AddCircle (2 * π)) +ᵥ p.2) ∧
  (∀ A ∈ [X, H, V], ContMDiff 𝓘(ℝ, E) (𝓘(ℝ, E)).tangent ∞
    (fun y => (⟨y, A y⟩ : TangentBundle 𝓘(ℝ, E) Y))) ∧
  (∀ y : Y, IsMIntegralCurve (fun t : ℝ => (t : AddCircle (2 * π)) +ᵥ y) V) ∧
  ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℝ) ∞ q ∧
  (∀ (y : Y) (t : AddCircle (2 * π)), q (t +ᵥ y) = q y) ∧
  VectorField.mlieBracket 𝓘(ℝ, E) X V = H ∧
  VectorField.mlieBracket 𝓘(ℝ, E) V H = X ∧
  (∀ y, VectorField.mlieBracket 𝓘(ℝ, E) X H y = (-q y) • V y)

variable [FiniteDimensional ℝ E] [T2Space Y] [SecondCountableTopology Y]
  {X H V : ∀ y : Y, TangentSpace 𝓘(ℝ, E) y} {q : Y → ℝ} {u : Y → ℂ} {k : ℤ}

/-- The two shifts and the sign of the curvature term on a pure mode. -/
theorem mode_calculus (h : IsGKSystem X H V q)
    (hu : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ u) (hk : IsMode k u) :
    IsMode (k + 1) (raising X H u) ∧ IsMode (k - 1) (lowering X H u) ∧
    ∀ y, lowering X H (raising X H u) y - raising X H (lowering X H u) y =
      (k : ℂ) / 2 * q y * u y := by
  sorry

variable [CompactSpace Y]

section Pairing

variable [MeasurableSpace Y] [BorelSpace Y] (μ : Measure Y)

/-- Smooth pairing, linear in the first variable. -/
def pairing (f g : Y → ℂ) : ℂ := ∫ y, f y * conj (g y) ∂μ

/-- Invariance of μ and integration by parts for the real horizontal fields. -/
def IsGKMeasure (X H : ∀ y : Y, TangentSpace 𝓘(ℝ, E) y) : Prop :=
  (∀ t : AddCircle (2 * π), MeasurePreserving (fun y => t +ᵥ y) μ μ) ∧
  ∀ A ∈ [X, H], ∀ f g : Y → ℂ, ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ f →
    ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ g →
      pairing μ (fieldDeriv A f) g = -pairing μ f (fieldDeriv A g)

variable [IsFiniteMeasure μ] [μ.IsOpenPosMeasure]

/-- R and D are negative formal adjoints on smooth functions. -/
theorem formal_adjoints (h : IsGKSystem X H V q) (hμ : IsGKMeasure μ X H)
    {w : Y → ℂ} (hu : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ u)
    (hw : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ w) :
    pairing μ (raising X H u) w = -pairing μ u (lowering X H w) ∧
    pairing μ (lowering X H u) w = -pairing μ u (raising X H w) := by
  sorry

/-- The integrated curvature identity on a smooth function of weight k. -/
theorem curvature_identity (h : IsGKSystem X H V q) (hμ : IsGKMeasure μ X H)
    (hu : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ u) (hk : IsMode k u) :
    (∫ y, ‖lowering X H u y‖ ^ 2 ∂μ) - (∫ y, ‖raising X H u y‖ ^ 2 ∂μ) =
      (k : ℝ) / 2 * ∫ y, q y * ‖u y‖ ^ 2 ∂μ := by
  sorry

/-- Letters in a word of Guillemin–Kazhdan and vertical operators. -/
inductive Letter where
  | raise
  | lower
  | vertical

/-- The change of Fourier index under a word, with the empty word of shift zero. -/
def shift (W : List Letter) : ℤ :=
  W.foldr (fun a s => match a with
    | .raise => s + 1
    | .lower => s - 1
    | .vertical => s) 0

/-- Apply the indicated first-order operators from right to left. -/
def applyWord (X H V : ∀ y : Y, TangentSpace 𝓘(ℝ, E) y) (W : List Letter)
    (u : Y → ℂ) : Y → ℂ :=
  W.foldr (fun a f => match a with
    | .raise => raising X H f
    | .lower => lowering X H f
    | .vertical => fieldDeriv V f) u

/-- Section 1.3. The word shifts each projection by its net weight. The series
converges absolutely in C(Y, ℂ) with a tail controlled by two vertical derivatives
of the differentiated function. The cut-off is in the original index. -/
theorem shifted_reconstruction (h : IsGKSystem X H V q) (hμ : IsGKMeasure μ X H)
    (hu : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ u) (W : List Letter) :
    let d := applyWord X H V W
    (∀ k : ℤ, d (project u k) = project (d u) (k + shift W)) ∧
    ∃ (F : ℤ → C(Y, ℂ)) (g : C(Y, ℂ)), (∀ k y, F k y = d (project u k) y) ∧
      (∀ y, g y = d u y) ∧ Summable (fun k => ‖F k‖) ∧ HasSum F g ∧
      ∀ N : ℕ, |shift W| < (N : ℤ) →
        (∑' k : ℤ, if (N : ℤ) < |k| then ‖F k‖ else 0) ≤
          2 * (⨆ y : Y, ‖fieldDeriv V (fieldDeriv V (d u)) y‖) /
            ((N : ℝ) - (|shift W| : ℤ)) := by
  sorry

end Pairing

/-- Fibre Hilbert transform with multiplier −i sgn(k), vanishing at zero. -/
def fibreHilbert (u : Y → ℂ) (y : Y) : ℂ :=
  ∑' k : ℤ, (-Complex.I * (k.sign : ℂ)) * project u k y

/-- The Hilbert transform preserves smoothness and has the specified coefficients. -/
theorem fibreHilbert_modes (hρ : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, E)) 𝓘(ℝ, E) ∞
      (fun p : ℝ × Y => (p.1 : AddCircle (2 * π)) +ᵥ p.2))
    (hu : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ u) :
    ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ (fibreHilbert u) ∧
    ∀ k : ℤ, project (fibreHilbert u) k = (-Complex.I * (k.sign : ℂ)) • project u k := by
  sorry

/-- Only the shifts to or from mode zero contribute to [ℋ,X]. -/
theorem hilbert_commutator (h : IsGKSystem X H V q)
    (hu : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ u) :
    fibreHilbert (fieldDeriv X u) - fieldDeriv X (fibreHilbert u) =
      fieldDeriv H (project u 0) + project (fieldDeriv H u) 0 := by
  sorry

end Operators

section Surface

open Bundle CovariantDerivative

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]
  [T2Space M] [SecondCountableTopology M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  [RiemannianBundle (fun x : M => TangentSpace 𝓘(ℝ, E) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, E) ∞ E (fun x : M => TangentSpace 𝓘(ℝ, E) x)]
  [IsContinuousRiemannianBundle E (fun x : M => TangentSpace 𝓘(ℝ, E) x)]
  [TopologicalSpace Y] [ChartedSpace F Y] [IsManifold 𝓘(ℝ, F) ∞ Y]
  [T2Space Y] [SecondCountableTopology Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]

local notation "I₀" => 𝓘(ℝ, E)
local notation "I₁" => 𝓘(ℝ, F)

/-- Sections 2.1–2.4. For a smooth model of the unit tangent bundle, the
geodesic spray and fibre rotations realize the bracket and pairing hypotheses
with Gaussian curvature. The base pushforward fixes the volume normalization. -/
theorem surface_realization (hdim : Module.finrank ℝ E = 2)
    (ι : Y → TangentBundle I₀ M) (hι : Manifold.IsSmoothEmbedding I₁ (I₀).tangent ∞ ι)
    (hrange : Set.range ι = {z | ‖z.snd‖ = 1})
    (J : ∀ x : M, TangentSpace I₀ x ≃ₗᵢ[ℝ] TangentSpace I₀ x)
    (hJ : ∀ x v, J x (J x v) = -v)
    (hsm : ContMDiff (I₀).tangent (I₀).tangent ∞
      (fun z : TangentBundle I₀ M => (⟨z.proj, J z.proj z.snd⟩ : TangentBundle I₀ M)))
    (hrot : ∀ (t : ℝ) (y : Y), ι ((t : AddCircle (2 * π)) +ᵥ y) =
      ⟨(ι y).proj, cos t • (ι y).snd + sin t • J (ι y).proj (ι y).snd⟩)
    (K : M → ℝ) (hK : ∀ x, (leviCivitaConnection I₀ M).HasSectionalCurvatureAt
      (isMetricCompatible_leviCivitaConnection I₀) x (K x)) :
    ∃ (X H V : ∀ y : Y, TangentSpace I₁ y) (μ : Measure Y),
      (∀ y, mfderiv I₁ (I₀).tangent ι y (X y) = (leviCivitaConnection I₀ M).geodesicSpray (ι y)) ∧
      IsGKSystem X H V (fun y => K (ι y).proj) ∧
      IsFiniteMeasure μ ∧ μ.IsOpenPosMeasure ∧ IsGKMeasure μ X H ∧
      Measure.map (fun y => (ι y).proj) μ = TauCeti.riemannianVolume I₀ M := by
  sorry

end Surface

section Tensors
open Bundle CovariantDerivative

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]
  [RiemannianBundle (fun x : M => TangentSpace 𝓘(ℝ, E) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, E) ∞ E (fun x : M => TangentSpace 𝓘(ℝ, E) x)]

local notation "I₀" => 𝓘(ℝ, E)

/-- Real multilinear covariant fields with complex values, including rank zero. -/
abbrev TensorField (E M : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M] (m : ℕ) :=
  ∀ x : M, ContinuousMultilinearMap ℝ (fun _ : Fin m => TangentSpace 𝓘(ℝ, E) x) ℂ

variable {m : ℕ}

/-- The diagonal polynomial on the full tangent bundle restricts to ℓₘ on unit vectors. -/
def diagonal (p : TensorField E M m) (z : TangentBundle I₀ M) : ℂ :=
  p z.proj (fun _ => z.snd)

/-- For symmetric forms, smoothness of the diagonal is equivalent by polarization
to smoothness of the tensor in any local frame. -/
def SmoothSymmetric (p : TensorField E M m) : Prop :=
  (∀ x (σ : Equiv.Perm (Fin m)) v, p x (v ∘ σ) = p x v) ∧
  ContMDiff (I₀).tangent 𝓘(ℝ, ℂ) ∞ (diagonal p)

/-- The unit restriction determines a unique smooth symmetric tensor of rank m
exactly when all coefficients outside −m, −m+2, …, m vanish. Testing in every
orthonormal frame is independent of orientation since the band is symmetric. -/
theorem tensor_dictionary (m : ℕ) (hdim : Module.finrank ℝ E = 2)
    (u : TangentBundle I₀ M → ℂ)
    (hu : ContMDiffOn (I₀).tangent 𝓘(ℝ, ℂ) ∞ u {z | ‖z.snd‖ = 1}) :
    (∀ (x : M) (e : OrthonormalBasis (Fin 2) ℝ (TangentSpace I₀ x)) (k : ℤ),
      ((m : ℤ) < |k| ∨ ¬ Even (k + (m : ℤ))) →
        AddCircle.fourierCoeffOn Real.two_pi_pos
          (fun t => u ⟨x, cos t • e 0 + sin t • e 1⟩) k = 0) ↔
    ∃! p : TensorField E M m, SmoothSymmetric p ∧
      ∀ z : TangentBundle I₀ M, ‖z.snd‖ = 1 → diagonal p z = u z := by
  sorry

/-- Contraction in any two distinct slots is zero. For ranks zero and one
there are no such pairs. The extreme frequencies coincide at rank zero. -/
theorem traceFree_iff_extreme (hdim : Module.finrank ℝ E = 2)
    (p : TensorField E M m) (hp : SmoothSymmetric p) :
    (∀ (x : M) (e : OrthonormalBasis (Fin 2) ℝ (TangentSpace I₀ x))
        (v : Fin m → TangentSpace I₀ x) (i j : Fin m), i ≠ j →
      (∑ a : Fin 2, p x (Function.update (Function.update v i (e a)) j (e a))) = 0) ↔
    ∀ (x : M) (e : OrthonormalBasis (Fin 2) ℝ (TangentSpace I₀ x)) (k : ℤ),
      |k| ≠ (m : ℤ) → AddCircle.fourierCoeffOn Real.two_pi_pos
        (fun t => p x (fun _ => cos t • e 0 + sin t • e 1)) k = 0 := by
  sorry

/-- The normalized symmetrization of ∇p is determined by its diagonal.
Apply the Leibniz rule along a smooth local extension s of the velocity,
subtracting the derivative of each slot. -/
def IsSymmetricDerivative (p : TensorField E M m) (q : TensorField E M (m + 1)) : Prop :=
  SmoothSymmetric q ∧ ∀ (x : M) (s : ∀ y : M, TangentSpace I₀ y),
    ContMDiffAt I₀ (I₀).tangent ∞ (fun y => (⟨y, s y⟩ : TangentBundle I₀ M)) x →
    let dp : ℂ := mfderiv I₀ 𝓘(ℝ, ℂ) (fun y => p y (fun _ => s y)) x (s x)
    diagonal q ⟨x, s x⟩ = dp -
      ∑ i : Fin m, p x (Function.update (fun _ => s x) i
        (leviCivitaConnection I₀ M s x (s x)))

/-- The symmetric derivative exists uniquely. Its diagonal is the geodesic
spray derivative of the original diagonal, hence Xℓₘp = ℓₘ₊₁(dˢp) on unit vectors. -/
theorem symmetricDerivative_spray (p : TensorField E M m) (hp : SmoothSymmetric p) :
    (∃! q : TensorField E M (m + 1), IsSymmetricDerivative p q) ∧
    ∀ q : TensorField E M (m + 1), IsSymmetricDerivative p q →
      ∀ z : TangentBundle I₀ M, (mfderiv (I₀).tangent 𝓘(ℝ, ℂ) (diagonal p) z
        ((leviCivitaConnection I₀ M).geodesicSpray z) : ℂ) = diagonal q z := by
  sorry

/-- Integrating a potential along a geodesic gives just the endpoint difference.
No compactness, completeness or speed normalization is required. -/
theorem potential_integral {p : TensorField E M m} {q : TensorField E M (m + 1)}
    (hp : SmoothSymmetric p) (hq : IsSymmetricDerivative p q)
    {γ : ℝ → M} {s : Set ℝ} (hs : IsOpen s) (hγ : TauCeti.Manifold.IsGeodesicCurveOn I₀ γ s)
    {a b : ℝ} (hab : a < b) (hsub : Set.Icc a b ⊆ s) :
    (∫ t in a..b, diagonal q (TauCeti.Manifold.curveVelocityLift I₀ γ t)) =
      diagonal p (TauCeti.Manifold.curveVelocityLift I₀ γ b) -
      diagonal p (TauCeti.Manifold.curveVelocityLift I₀ γ a) := by
  sorry

end Tensors
end TauCetiRoadmap.GuilleminKazhdan
