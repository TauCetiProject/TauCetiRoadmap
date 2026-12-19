import Mathlib

/-!
# Holomorphic self-maps of the disc and the Denjoy–Wolff theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, with the four definitions they need, every theorem with
`sorry` and every definition with a real body. Every headline theorem of the README is statable
at the pins and is stated here.

A holomorphic self-map of the unit disc is a function `f : ℂ → ℂ` with
`DifferentiableOn ℂ f (ball 0 1)` and `MapsTo f (ball 0 1) (ball 0 1)`; its values off the disc
play no role. A holomorphic automorphism of the disc is such a map with
`BijOn f (ball 0 1) (ball 0 1)`. Boundary points are complex numbers of norm one.
-/

open Complex Metric Set Filter Topology ComplexConjugate
open scoped ENNReal

noncomputable section

namespace TauCetiRoadmap.DiscSelfMapsAndDenjoyWolff

/-! ## Layer 1: Horocycles, Stolz regions and the boundary dilation coefficient -/

/-- 1.1 The horocycle (horodisc) `E(σ, R) = {z ∈ 𝔻 : |σ − z|² / (1 − |z|²) < R}` of centre
`σ` and radius `R`; for `‖σ‖ = 1` and `R > 0` it is the open disc of radius `R / (1 + R)`
internally tangent to the unit circle at `σ`. -/
def horodisc (σ : ℂ) (R : ℝ) : Set ℂ :=
  {z | ‖z‖ < 1 ∧ ‖σ - z‖ ^ 2 / (1 - ‖z‖ ^ 2) < R}

/-- 1.2 The Stolz region `K(σ, M) = {z ∈ 𝔻 : |σ − z| < M (1 − |z|)}` of vertex `σ` and
amplitude `M`; for `‖σ‖ = 1` it is empty when `M ≤ 1`, and `stolzRegion 1 M` is Mathlib's
`Complex.stolzSet M`. -/
def stolzRegion (σ : ℂ) (M : ℝ) : Set ℂ :=
  {z | ‖z‖ < 1 ∧ ‖σ - z‖ < M * (1 - ‖z‖)}

/-- 1.3 `g` has non-tangential (angular) limit `L` at `σ`: `g z → L` as `z → σ` inside every
Stolz region at `σ`. -/
def HasNontangentialLimit (g : ℂ → ℂ) (σ L : ℂ) : Prop :=
  ∀ M : ℝ, Tendsto g (𝓝[stolzRegion σ M] σ) (𝓝 L)

/-- 1.4 The boundary dilation coefficient `β_f(σ) = liminf_{z → σ, z ∈ 𝔻} (1 − |f z|)/(1 − |z|)`,
with values in `[0, ∞]`. -/
def boundaryDilation (f : ℂ → ℂ) (σ : ℂ) : ℝ≥0∞ :=
  liminf (fun z : ℂ => ENNReal.ofReal ((1 - ‖f z‖) / (1 - ‖z‖))) (𝓝[ball (0 : ℂ) 1] σ)

variable {f : ℂ → ℂ}

/-- 1.5 The boundary Schwarz inequality: for a holomorphic self-map `f` of the disc and
`z ∈ 𝔻`, `(1 − |f 0|)/(1 + |f 0|) ≤ (1 − |f z|)/(1 − |z|)`; for `z ≠ 0` equality holds if and
only if `f` is a rotation `w ↦ c w` with `|c| = 1` on the disc. (Abate, Lemma 1.2.4; at `z = 0`
equality holds exactly when `f 0 = 0`.) -/
theorem boundarySchwarz (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) {z : ℂ} (hz : z ∈ ball (0 : ℂ) 1) :
    (1 - ‖f 0‖) / (1 + ‖f 0‖) ≤ (1 - ‖f z‖) / (1 - ‖z‖) ∧
      (z ≠ 0 → ((1 - ‖f z‖) / (1 - ‖z‖) = (1 - ‖f 0‖) / (1 + ‖f 0‖) ↔
        ∃ c : ℂ, ‖c‖ = 1 ∧ EqOn f (fun w => c * w) (ball 0 1))) := by
  sorry

/-! ## Layer 2: Julia's lemma -/

/-- 2.1 Julia's lemma: if `‖σ‖ = 1` and `β = β_f(σ) < ∞`, there is a unique `τ` with
`‖τ‖ = 1` such that `f` maps every horodisc `E(σ, R)` into `E(τ, β R)`.
(Abate, Theorem 1.2.5.) -/
theorem julia_lemma (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) {σ : ℂ} (hσ : ‖σ‖ = 1)
    (hβ : boundaryDilation f σ ≠ ⊤) :
    ∃! τ : ℂ, ‖τ‖ = 1 ∧ ∀ R : ℝ, 0 < R →
      MapsTo f (horodisc σ R) (horodisc τ ((boundaryDilation f σ).toReal * R)) := by
  sorry

/-- 2.2 The equality case of Julia's lemma: with `β = β_f(σ) < ∞` and `τ` a point of the
circle with `|τ − f z|²/(1 − |f z|²) ≤ β |σ − z|²/(1 − |z|²)` on the disc, equality at one
point of the disc holds if and only if `f` is an automorphism of the disc.
(Abate, Theorem 1.2.5, last assertion.) -/
theorem julia_eq_iff_bijOn (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) {σ τ : ℂ} (hσ : ‖σ‖ = 1) (hτ : ‖τ‖ = 1)
    (hβ : boundaryDilation f σ ≠ ⊤)
    (hJ : ∀ z ∈ ball (0 : ℂ) 1, ‖τ - f z‖ ^ 2 / (1 - ‖f z‖ ^ 2) ≤
      (boundaryDilation f σ).toReal * (‖σ - z‖ ^ 2 / (1 - ‖z‖ ^ 2))) :
    (∃ z ∈ ball (0 : ℂ) 1, ‖τ - f z‖ ^ 2 / (1 - ‖f z‖ ^ 2) =
      (boundaryDilation f σ).toReal * (‖σ - z‖ ^ 2 / (1 - ‖z‖ ^ 2))) ↔
      BijOn f (ball 0 1) (ball 0 1) := by
  sorry

/-- 2.3 The boundary dilation coefficient as the best horocycle constant:
`β_f(σ) = inf_{|τ| = 1} sup_{z ∈ 𝔻} [|τ − f z|²/(1 − |f z|²)] / [|σ − z|²/(1 − |z|²)]`.
(Abate, (1.2.13), (1.2.14) and Proposition 1.2.6.) -/
theorem boundaryDilation_eq_iInf_iSup (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) {σ : ℂ} (hσ : ‖σ‖ = 1) :
    boundaryDilation f σ = ⨅ τ ∈ sphere (0 : ℂ) 1, ⨆ z ∈ ball (0 : ℂ) 1,
      ENNReal.ofReal ((‖τ - f z‖ ^ 2 / (1 - ‖f z‖ ^ 2)) / (‖σ - z‖ ^ 2 / (1 - ‖z‖ ^ 2))) := by
  sorry

/-! ## Layer 3: Angular derivatives -/

/-- 3.1 The Julia–Wolff–Carathéodory theorem: if `‖σ‖ = 1`, `β = β_f(σ) < ∞` and `τ` is the
point of Julia's lemma, then `f` has non-tangential limit `τ` at `σ`, and both the difference
quotient `(τ − f z)/(σ − z)` and the derivative `f′` have non-tangential limit `β τ σ̄` at `σ`.
(Abate, Theorem 1.2.7.) -/
theorem julia_wolff_caratheodory (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) {σ τ : ℂ} (hσ : ‖σ‖ = 1) (hτ : ‖τ‖ = 1)
    (hβ : boundaryDilation f σ ≠ ⊤)
    (hJ : ∀ R : ℝ, 0 < R →
      MapsTo f (horodisc σ R) (horodisc τ ((boundaryDilation f σ).toReal * R))) :
    HasNontangentialLimit f σ τ ∧
      HasNontangentialLimit (fun z => (τ - f z) / (σ - z)) σ
        ((boundaryDilation f σ).toReal * (τ * conj σ)) ∧
      HasNontangentialLimit (deriv f) σ ((boundaryDilation f σ).toReal * (τ * conj σ)) := by
  sorry

/-- 3.2 The radial derivative computes the dilation coefficient: if `‖σ‖ = 1` and
`limsup_{r → 1⁻} |f(rσ)| = 1`, then `β_f(σ) = limsup_{r → 1⁻} |f′(rσ)|` in `[0, ∞]`.
(Abate, Proposition 1.2.8.) -/
theorem boundaryDilation_eq_limsup_norm_deriv (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) {σ : ℂ} (hσ : ‖σ‖ = 1)
    (h1 : limsup (fun r : ℝ => (‖f (r * σ)‖₊ : ℝ≥0∞)) (𝓝[<] 1) = 1) :
    boundaryDilation f σ = limsup (fun r : ℝ => (‖deriv f (r * σ)‖₊ : ℝ≥0∞)) (𝓝[<] 1) := by
  sorry

/-- 3.3 The boundary Schwarz lemma at an interior fixed point `0`: if `f 0 = 0`, `‖σ‖ = 1`,
`‖τ‖ = 1` and `f (r σ) → τ` as `r → 1⁻`, then `β_f(σ) ≥ 1`, with equality if and only if
`f z = τ σ̄ z` on the disc. (Abate, Corollary 1.2.10.) -/
theorem one_le_boundaryDilation_of_map_zero (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) (hf0 : f 0 = 0) {σ τ : ℂ} (hσ : ‖σ‖ = 1)
    (hτ : ‖τ‖ = 1) (hrad : Tendsto (fun r : ℝ => f (r * σ)) (𝓝[<] 1) (𝓝 τ)) :
    1 ≤ boundaryDilation f σ ∧
      (boundaryDilation f σ = 1 ↔ EqOn f (fun z => τ * conj σ * z) (ball 0 1)) := by
  sorry

/-- 3.4 The two-point boundary Schwarz inequality: if `σ₁ ≠ σ₂` and `τ₁`, `τ₂` lie on the unit
circle and `f (r σⱼ) → τⱼ` as `r → 1⁻`, then
`|τ₁ − τ₂|² / |σ₁ − σ₂|² ≤ β_f(σ₁) β_f(σ₂)`, with equality if and only if `f` is an
automorphism of the disc. (Abate, Theorem 1.2.11, with `|e^{iφ} − 1| = 2 |sin(φ/2)|`.) -/
theorem two_point_boundarySchwarz (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) {σ₁ σ₂ τ₁ τ₂ : ℂ} (hσ₁ : ‖σ₁‖ = 1)
    (hσ₂ : ‖σ₂‖ = 1) (hne : σ₁ ≠ σ₂) (hτ₁ : ‖τ₁‖ = 1) (hτ₂ : ‖τ₂‖ = 1)
    (hrad₁ : Tendsto (fun r : ℝ => f (r * σ₁)) (𝓝[<] 1) (𝓝 τ₁))
    (hrad₂ : Tendsto (fun r : ℝ => f (r * σ₂)) (𝓝[<] 1) (𝓝 τ₂)) :
    ENNReal.ofReal (‖τ₁ - τ₂‖ ^ 2 / ‖σ₁ - σ₂‖ ^ 2) ≤
        boundaryDilation f σ₁ * boundaryDilation f σ₂ ∧
      (ENNReal.ofReal (‖τ₁ - τ₂‖ ^ 2 / ‖σ₁ - σ₂‖ ^ 2) =
          boundaryDilation f σ₁ * boundaryDilation f σ₂ ↔ BijOn f (ball 0 1) (ball 0 1)) := by
  sorry

/-! ## Layer 4: Wolff's lemma and the Denjoy–Wolff theorem -/

/-- 4.1 Wolff's lemma: a holomorphic self-map of the disc without fixed points in the disc has a
unique boundary point `τ` such that `f` maps every horodisc `E(τ, R)` into itself.
(Abate, Theorem 1.2.14.) -/
theorem wolff_lemma (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) (hfix : ∀ z ∈ ball (0 : ℂ) 1, f z ≠ z) :
    ∃! τ : ℂ, ‖τ‖ = 1 ∧ ∀ R : ℝ, 0 < R → MapsTo f (horodisc τ R) (horodisc τ R) := by
  sorry

/-- 4.2 The Wolff point as a boundary attracting fixed point: if `f` has no fixed point in the
disc and `τ` is its Wolff point, then `f` and `f′` have non-tangential limits `τ` and
`β = β_f(τ)` at `τ`, `(1 − |f 0|)/(1 + |f 0|) ≤ β ≤ 1`, and `τ` is the only point `σ` of the
circle at which `f` has non-tangential limit `σ` and `β_f(σ) ≤ 1`.
(Abate, Corollary 1.2.16.) -/
theorem wolffPoint_boundary_behaviour (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) (hfix : ∀ z ∈ ball (0 : ℂ) 1, f z ≠ z) {τ : ℂ}
    (hτ : ‖τ‖ = 1) (hinv : ∀ R : ℝ, 0 < R → MapsTo f (horodisc τ R) (horodisc τ R)) :
    HasNontangentialLimit f τ τ ∧
      HasNontangentialLimit (deriv f) τ (boundaryDilation f τ).toReal ∧
      ENNReal.ofReal ((1 - ‖f 0‖) / (1 + ‖f 0‖)) ≤ boundaryDilation f τ ∧
      boundaryDilation f τ ≤ 1 ∧
      ∀ σ : ℂ, ‖σ‖ = 1 → HasNontangentialLimit f σ σ → boundaryDilation f σ ≤ 1 → σ = τ := by
  sorry

/-- 4.3 The Denjoy–Wolff theorem: if `f` has no fixed point in the disc and `τ` is its Wolff
point, the iterates `f^[n]` converge to the constant `τ` locally uniformly on the disc.
(Abate, Theorem 1.3.9.) -/
theorem denjoy_wolff (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) (hfix : ∀ z ∈ ball (0 : ℂ) 1, f z ≠ z) {τ : ℂ}
    (hτ : ‖τ‖ = 1) (hinv : ∀ R : ℝ, 0 < R → MapsTo f (horodisc τ R) (horodisc τ R)) :
    TendstoLocallyUniformlyOn (fun n => f^[n]) (fun _ => τ) atTop (ball 0 1) := by
  sorry

/-- 4.4 The interior case: if `f` fixes a point `z₀` of the disc and is not an automorphism of
the disc, the iterates `f^[n]` converge to the constant `z₀` locally uniformly on the disc.
(Abate, Theorem 1.3.7 (i) and Theorem 1.3.9.) -/
theorem tendstoLocallyUniformlyOn_iterate_of_isFixedPt (hf : DifferentiableOn ℂ f (ball 0 1))
    (hmaps : MapsTo f (ball 0 1) (ball 0 1)) {z₀ : ℂ} (hz₀ : z₀ ∈ ball (0 : ℂ) 1)
    (hfz₀ : f z₀ = z₀) (hnaut : ¬ BijOn f (ball 0 1) (ball 0 1)) :
    TendstoLocallyUniformlyOn (fun n => f^[n]) (fun _ => z₀) atTop (ball 0 1) := by
  sorry

end TauCetiRoadmap.DiscSelfMapsAndDenjoyWolff
