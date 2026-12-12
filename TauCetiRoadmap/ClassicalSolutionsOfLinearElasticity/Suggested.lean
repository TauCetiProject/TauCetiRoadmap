import Mathlib

/-!
# Classical solutions of linear elasticity: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib, every theorem with `sorry` and every definition with a real body; it
is a set of suggested forms, not an exhaustive checklist.

Points of `ℝⁿ` are in `EuclideanSpace ℝ (Fin n)`, plane displacements are maps `ℂ → ℂ`
(`z = x₁ + i x₂`, `u = u₁ + i u₂`). The Lamé constants are `lam` and `mu`. The Lamé operator
`lameOperator`, the plane divergence `planeDiv` and the plane Lamé operator `planeLameOperator` are
copied verbatim from EllipticSystemsAndElasticity §4.4 and §5.3; the partial derivative, the
divergence and the stress on `ℝⁿ` (`partialDeriv`, `divergence`, `stress`) are copied verbatim
from HalfSpaceElasticityAndHertzContact §1.1. Each copy is to be replaced by that declaration.

The headlines are Lamé's radial fields and the shell under pressure (`lameRadial_solution`,
`lameRadial_shell_iff`), the pressurised cavity (`lameRadial_cavity_iff`), the classification of
radial solutions (`radialField_lameOperator_eq_zero_iff`), the rotating disc
(`rotatingDisc_solution`, `rotatingDisc_free_iff`), Kirsch's hole (`kirsch_solution`), Volterra's
edge and screw dislocations (`edgeDislocation_solution`, `screwDislocation_solution`,
`integral_screwDislocation_energy`), and Saint-Venant's torsion with the equilateral triangle
(`saintVenantField_solution`, `equilateralTriangle_torsion`).
-/

open MeasureTheory Set Filter Topology Laplacian
open scoped ComplexConjugate ContDiff Matrix

noncomputable section

namespace TauCetiRoadmap.ClassicalSolutionsOfLinearElasticity

/-! ## Copied definitions -/

section Copied

/-- 1.1 The partial derivative `∂ⱼ f(x)`, the derivative of `f` at `x` along the `j`-th
coordinate vector. (Copied verbatim from HalfSpaceElasticityAndHertzContact §1.1, to be
replaced by that declaration.) -/
def partialDeriv {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ) (j : Fin n)
    (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  fderiv ℝ f x (EuclideanSpace.single j 1)

/-- 1.1 The divergence `div u = ∑ᵢ ∂ᵢuᵢ` of a displacement field. (Copied verbatim from
HalfSpaceElasticityAndHertzContact §1.1, to be replaced by that declaration.) -/
def divergence {n : ℕ} (u : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  ∑ i, partialDeriv (fun y ↦ u y i) i x

/-- 1.1 The stress `σᵢⱼ = λ (div u) δᵢⱼ + μ (∂ⱼuᵢ + ∂ᵢuⱼ)` of the displacement `u`. (Copied
verbatim from HalfSpaceElasticityAndHertzContact §1.1, to be replaced by that declaration.) -/
def stress {n : ℕ} (lam μ : ℝ) (u : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (x : EuclideanSpace ℝ (Fin n)) (i j : Fin n) : ℝ :=
  lam * divergence u x * (if i = j then 1 else 0) +
    μ * (partialDeriv (fun y ↦ u y i) j x + partialDeriv (fun y ↦ u y j) i x)

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 1.1 The isotropic Lamé operator `Lφ = μΔφ + (λ + μ)∇ div φ` on a `C²` field,
componentwise. (Copied verbatim from EllipticSystemsAndElasticity §4.4, to be replaced by that
declaration.) -/
def lameOperator (lam mu : ℝ) (φ : EuclideanSpace ℝ ι → EuclideanSpace ℝ ι)
    (x : EuclideanSpace ℝ ι) (i : ι) : ℝ :=
  mu * ∑ α, iteratedFDeriv ℝ 2 φ x ![EuclideanSpace.single α 1, EuclideanSpace.single α 1] i +
    (lam + mu) *
      ∑ β, iteratedFDeriv ℝ 2 φ x ![EuclideanSpace.single i 1, EuclideanSpace.single β 1] β

section PlaneCopied

open Complex

/-- 3.1 The divergence `∂₁u₁ + ∂₂u₂` of a plane displacement `u = u₁ + iu₂ : ℂ → ℂ`. (Copied
verbatim from EllipticSystemsAndElasticity §5.3, to be replaced by that declaration.) -/
def planeDiv (u : ℂ → ℂ) (z : ℂ) : ℝ :=
  (fderiv ℝ u z 1).re + (fderiv ℝ u z I).im

/-- 3.1 The plane Lamé operator `μΔu + (λ + μ)∇ div u` of `u = u₁ + iu₂ : ℂ → ℂ`, with values in
`ℂ = ℝ²`. (Copied verbatim from EllipticSystemsAndElasticity §5.3, to be replaced by that
declaration.) -/
def planeLameOperator (lam mu : ℝ) (u : ℂ → ℂ) (z : ℂ) : ℂ :=
  mu * (iteratedFDeriv ℝ 2 u z ![1, 1] + iteratedFDeriv ℝ 2 u z ![I, I]) +
    (lam + mu) * ((fderiv ℝ (planeDiv u) z 1 : ℂ) + I * (fderiv ℝ (planeDiv u) z I : ℂ))

end PlaneCopied

end Copied

/-! ## Layer 1: radial fields in `ℝⁿ` -/

section Layer1

variable {n : ℕ}

/-- 1.1 Lamé's radial field `u(x) = (A + B/‖x‖ⁿ) x` (junk value `A • 0 = 0` at the origin). -/
def lameRadial (A B : ℝ) (x : EuclideanSpace ℝ (Fin n)) : EuclideanSpace ℝ (Fin n) :=
  (A + B / ‖x‖ ^ n) • x

/-- 1.1 **Lamé's radial fields.** For all `λ, μ, A, B`, the field `(A + B/‖x‖ⁿ) x` is smooth off
the origin, solves the Lamé system there, and has the stress
`((nλ + 2μ)A + 2μB/‖x‖ⁿ) δᵢⱼ − 2nμB xᵢxⱼ/‖x‖ⁿ⁺²`. -/
theorem lameRadial_solution (lam mu A B : ℝ) :
    ContDiffOn ℝ ∞ (lameRadial A B : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
        {0}ᶜ ∧
      ∀ x : EuclideanSpace ℝ (Fin n), x ≠ 0 →
        (∀ i, lameOperator lam mu (lameRadial A B) x i = 0) ∧
          ∀ i j, stress lam mu (lameRadial A B) x i j =
            ((n * lam + 2 * mu) * A + 2 * mu * B / ‖x‖ ^ n) * (if i = j then 1 else 0) -
              2 * n * mu * B * x i * x j / ‖x‖ ^ (n + 2) := by
  sorry

/-- 1.2 **Lamé's shell under pressure.** For `n ≥ 2`, `0 < a < b`, `μ ≠ 0` and `nλ + 2μ ≠ 0`,
the field `(A + B/‖x‖ⁿ) x` carries the normal traction `−p_a` on the sphere `‖x‖ = a` and `−p_b`
on `‖x‖ = b` (`σ x = −p x` there) exactly when
`A = (p_a aⁿ − p_b bⁿ)/((nλ + 2μ)(bⁿ − aⁿ))` and `B = (p_a − p_b) aⁿ bⁿ/(2(n − 1)μ(bⁿ − aⁿ))`. -/
theorem lameRadial_shell_iff (hn : 2 ≤ n) {lam mu a b : ℝ} (ha : 0 < a) (hab : a < b)
    (hmu : mu ≠ 0) (hl : n * lam + 2 * mu ≠ 0) (pa pb A B : ℝ) :
    ((∀ x : EuclideanSpace ℝ (Fin n), ‖x‖ = a →
        ∀ i, ∑ j, stress lam mu (lameRadial A B) x i j * x j = -pa * x i) ∧
      ∀ x : EuclideanSpace ℝ (Fin n), ‖x‖ = b →
        ∀ i, ∑ j, stress lam mu (lameRadial A B) x i j * x j = -pb * x i) ↔
      A = (pa * a ^ n - pb * b ^ n) / ((n * lam + 2 * mu) * (b ^ n - a ^ n)) ∧
        B = (pa - pb) * a ^ n * b ^ n / (2 * (n - 1) * mu * (b ^ n - a ^ n)) := by
  sorry

/-- 1.3 **The pressurised cavity.** For `n ≥ 2`, `a > 0`, `μ ≠ 0` and `nλ + 2μ ≠ 0`, the field
`(A + B/‖x‖ⁿ) x` on the exterior of the ball of radius `a` carries the normal traction `−p` on
`‖x‖ = a` and has stress tending to `0` at infinity exactly when `A = 0` and
`B = p aⁿ/(2(n − 1)μ)`. -/
theorem lameRadial_cavity_iff (hn : 2 ≤ n) {lam mu a : ℝ} (ha : 0 < a) (hmu : mu ≠ 0)
    (hl : n * lam + 2 * mu ≠ 0) (p A B : ℝ) :
    ((∀ x : EuclideanSpace ℝ (Fin n), ‖x‖ = a →
        ∀ i, ∑ j, stress lam mu (lameRadial A B) x i j * x j = -p * x i) ∧
      ∀ i j : Fin n,
        Tendsto (fun x : EuclideanSpace ℝ (Fin n) => stress lam mu (lameRadial A B) x i j)
          (cocompact (EuclideanSpace ℝ (Fin n))) (𝓝 0)) ↔
      A = 0 ∧ B = p * a ^ n / (2 * (n - 1) * mu) := by
  sorry

/-- 1.4 The radial field `u(x) = f(‖x‖) x/‖x‖` of a profile `f : ℝ → ℝ`. -/
def radialField (f : ℝ → ℝ) (x : EuclideanSpace ℝ (Fin n)) : EuclideanSpace ℝ (Fin n) :=
  (f ‖x‖ / ‖x‖) • x

/-- 1.4 **Radial solutions are Lamé's.** For `n ≥ 1`, `0 ≤ a < b`, `λ + 2μ ≠ 0` and a profile `f`
of class `C²` on `(a, b)`, the radial field `f(‖x‖) x/‖x‖` solves the Lamé system on the shell
`a < ‖x‖ < b` exactly when `f(r) = A r + B/rⁿ⁻¹` there for some `A, B`. -/
theorem radialField_lameOperator_eq_zero_iff (hn : 1 ≤ n) {lam mu a b : ℝ} (ha : 0 ≤ a)
    (hab : a < b) (hl : lam + 2 * mu ≠ 0) {f : ℝ → ℝ} (hf : ContDiffOn ℝ 2 f (Ioo a b)) :
    (∀ x : EuclideanSpace ℝ (Fin n), a < ‖x‖ → ‖x‖ < b →
        ∀ i, lameOperator lam mu (radialField f) x i = 0) ↔
      ∃ A B : ℝ, ∀ r ∈ Ioo a b, f r = A * r + B / r ^ (n - 1) := by
  sorry

end Layer1

/-! ## Layer 2: the rotating disc -/

section Layer2

/-- 2.1 The rotating-disc field
`u(x) = (A + B/‖x‖² − ρω²‖x‖²/(8(λ + 2μ))) x` in the plane `ℝ²`. -/
def rotatingDisc (lam mu rho omega A B : ℝ) (x : EuclideanSpace ℝ (Fin 2)) :
    EuclideanSpace ℝ (Fin 2) :=
  (A + B / ‖x‖ ^ 2 - rho * omega ^ 2 * ‖x‖ ^ 2 / (8 * (lam + 2 * mu))) • x

/-- 2.1 **The rotating disc.** For `λ + 2μ ≠ 0`, with `ν = λ/(λ + 2μ)`, the rotating-disc field
solves `Lu + ρω² x = 0` at every `x ≠ 0` (at every `x` when `B = 0`), with stress
`σ_θθ δᵢⱼ + (σ_rr − σ_θθ) xᵢxⱼ/‖x‖²`, where
`σ_rr = 2(λ + μ)A − 2μB/r² − (3 + ν)ρω²r²/8` and `σ_θθ = 2(λ + μ)A + 2μB/r² − (1 + 3ν)ρω²r²/8`,
`r = ‖x‖`. -/
theorem rotatingDisc_solution {lam mu : ℝ} (hl : lam + 2 * mu ≠ 0) (rho omega A B : ℝ)
    {x : EuclideanSpace ℝ (Fin 2)} (hx : x ≠ 0 ∨ B = 0) :
    (∀ i, lameOperator lam mu (rotatingDisc lam mu rho omega A B) x i +
        rho * omega ^ 2 * x i = 0) ∧
      ∀ i j, stress lam mu (rotatingDisc lam mu rho omega A B) x i j =
        (2 * (lam + mu) * A + 2 * mu * B / ‖x‖ ^ 2 -
            (1 + 3 * (lam / (lam + 2 * mu))) * rho * omega ^ 2 * ‖x‖ ^ 2 / 8) *
              (if i = j then 1 else 0) +
          (-4 * mu * B / ‖x‖ ^ 2 - (2 - 2 * (lam / (lam + 2 * mu))) * rho * omega ^ 2 *
              ‖x‖ ^ 2 / 8) * x i * x j / ‖x‖ ^ 2 := by
  sorry

/-- 2.2 **Free rotating discs.** Let `μ ≠ 0`, `λ + μ ≠ 0`, `λ + 2μ ≠ 0` and
`ν = λ/(λ + 2μ)`. The solid disc of radius `b > 0` (`B = 0`) has a traction-free rim exactly when
`A = (3 + ν)ρω²b²/(16(λ + μ))`; the annular disc `a < ‖x‖ < b`, `0 < a < b`, has both rims free
exactly when `A = (3 + ν)ρω²(a² + b²)/(16(λ + μ))` and `B = (3 + ν)ρω²a²b²/(16μ)`. -/
theorem rotatingDisc_free_iff {lam mu : ℝ} (hmu : mu ≠ 0) (hlm : lam + mu ≠ 0)
    (hl : lam + 2 * mu ≠ 0) (rho omega : ℝ) {a b : ℝ} (ha : 0 < a) (hab : a < b) (A B : ℝ) :
    ((∀ x : EuclideanSpace ℝ (Fin 2), ‖x‖ = b →
        ∀ i, ∑ j, stress lam mu (rotatingDisc lam mu rho omega A 0) x i j * x j = 0) ↔
      A = (3 + lam / (lam + 2 * mu)) * rho * omega ^ 2 * b ^ 2 / (16 * (lam + mu))) ∧
    (((∀ x : EuclideanSpace ℝ (Fin 2), ‖x‖ = a →
        ∀ i, ∑ j, stress lam mu (rotatingDisc lam mu rho omega A B) x i j * x j = 0) ∧
      ∀ x : EuclideanSpace ℝ (Fin 2), ‖x‖ = b →
        ∀ i, ∑ j, stress lam mu (rotatingDisc lam mu rho omega A B) x i j * x j = 0) ↔
      A = (3 + lam / (lam + 2 * mu)) * rho * omega ^ 2 * (a ^ 2 + b ^ 2) / (16 * (lam + mu)) ∧
        B = (3 + lam / (lam + 2 * mu)) * rho * omega ^ 2 * a ^ 2 * b ^ 2 / (16 * mu)) := by
  sorry

end Layer2

/-! ## Layer 3: plane problems by complex potentials -/

section Layer3

/-- 3.1 The plane stress `σ = λ (div u) I + μ(∇u + ∇uᵀ)` of a plane displacement
`u = u₁ + iu₂ : ℂ → ℂ`, as a `2 × 2` matrix indexed by the coordinates `x₁, x₂`. -/
def planeStress (lam mu : ℝ) (u : ℂ → ℂ) (z : ℂ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![lam * planeDiv u z + 2 * mu * (fderiv ℝ u z 1).re,
      mu * ((fderiv ℝ u z Complex.I).re + (fderiv ℝ u z 1).im);
    mu * ((fderiv ℝ u z Complex.I).re + (fderiv ℝ u z 1).im),
      lam * planeDiv u z + 2 * mu * (fderiv ℝ u z Complex.I).im]

/-- 3.1 Kolosov's displacement `u = (κφ − z conj(φ′) − conj(ψ))/(2μ)` of a pair of complex
potentials, `κ = (λ + 3μ)/(λ + μ)`. -/
def kolosovDisplacement (lam mu : ℝ) (φ ψ : ℂ → ℂ) (z : ℂ) : ℂ :=
  (((lam + 3 * mu) / (lam + mu) : ℝ) * φ z - z * conj (deriv φ z) - conj (ψ z)) /
    (2 * (mu : ℂ))

/-- 3.1 Kirsch's potentials for a hole of radius `a` in a plate under the far-field stress
`(s₁₁, s₂₂, s₁₂)`: with `Γ = (s₁₁ + s₂₂)/4` and `Γ′ = (s₂₂ − s₁₁)/2 + i s₁₂`,
`φ(z) = Γz − conj(Γ′) a²/z`. -/
def kirschPhi (a s11 s22 s12 : ℝ) (z : ℂ) : ℂ :=
  ((s11 + s22) / 4 : ℝ) * z -
    conj (((s22 - s11) / 2 : ℝ) + (s12 : ℂ) * Complex.I) * (a : ℂ) ^ 2 / z

/-- 3.1 Kirsch's second potential `ψ(z) = Γ′z − 2Γa²/z − conj(Γ′) a⁴/z³`. -/
def kirschPsi (a s11 s22 s12 : ℝ) (z : ℂ) : ℂ :=
  ((((s22 - s11) / 2 : ℝ) : ℂ) + (s12 : ℂ) * Complex.I) * z -
    (2 * ((s11 + s22) / 4) : ℝ) * (a : ℂ) ^ 2 / z -
    conj (((s22 - s11) / 2 : ℝ) + (s12 : ℂ) * Complex.I) * (a : ℂ) ^ 4 / z ^ 3

/-- 3.1 Kirsch's displacement: the Kolosov displacement of Kirsch's potentials. -/
def kirschDisplacement (lam mu a s11 s22 s12 : ℝ) : ℂ → ℂ :=
  kolosovDisplacement lam mu (kirschPhi a s11 s22 s12) (kirschPsi a s11 s22 s12)

/-- 3.1 **Kirsch's hole.** Let `μ > 0`, `λ + μ > 0` and `a > 0`. Kirsch's displacement solves the
plane Lamé system off the origin, leaves the circle `|z| = a` free of traction, has the hoop stress
`s₁₁ + s₂₂ − 2(s₁₁ − s₂₂) cos 2θ − 4 s₁₂ sin 2θ` at `a e^{iθ}`, and its stress tends to the
far-field stress at infinity. -/
theorem kirsch_solution {lam mu a : ℝ} (hmu : 0 < mu) (hlm : 0 < lam + mu) (ha : 0 < a)
    (s11 s22 s12 : ℝ) :
    (∀ z : ℂ, z ≠ 0 →
        planeLameOperator lam mu (kirschDisplacement lam mu a s11 s22 s12) z = 0) ∧
      (∀ θ : ℝ, planeStress lam mu (kirschDisplacement lam mu a s11 s22 s12)
          (a * Complex.exp (θ * Complex.I)) *ᵥ ![Real.cos θ, Real.sin θ] = 0) ∧
      (∀ θ : ℝ, ![-Real.sin θ, Real.cos θ] ⬝ᵥ
          (planeStress lam mu (kirschDisplacement lam mu a s11 s22 s12)
            (a * Complex.exp (θ * Complex.I)) *ᵥ ![-Real.sin θ, Real.cos θ]) =
          s11 + s22 - 2 * (s11 - s22) * Real.cos (2 * θ) - 4 * s12 * Real.sin (2 * θ)) ∧
      Tendsto (planeStress lam mu (kirschDisplacement lam mu a s11 s22 s12)) (cocompact ℂ)
        (𝓝 !![s11, s12; s12, s22]) := by
  sorry

/-- 3.2 Volterra's edge dislocation with Burgers vector `b ∈ ℂ`: Kolosov's displacement of
`φ = γ log z`, `ψ = conj(γ) log z`, `γ = −i μ b/(π(κ + 1))`, `κ = (λ + 3μ)/(λ + μ)`. -/
def edgeDislocation (lam mu : ℝ) (b : ℂ) : ℂ → ℂ :=
  let γ : ℂ := -Complex.I * mu * b / (Real.pi * (((lam + 3 * mu) / (lam + mu) : ℝ) + 1))
  kolosovDisplacement lam mu (fun z => γ * Complex.log z) (fun z => conj γ * Complex.log z)

/-- 3.2 **Volterra's edge dislocation.** Let `μ > 0` and `λ + μ > 0`, and
`D = μ(λ + μ)/(π(λ + 2μ))`. The edge dislocation solves the plane Lamé system on the slit plane,
its displacement jumps by `b` across the negative real axis (the limit from above minus the limit
from below), and its stress is the single-valued field
`σ₁₁ = D(−b₁y(3x² + y²) + b₂x(x² − y²))/r⁴`, `σ₂₂ = D(b₁y(x² − y²) + b₂x(x² + 3y²))/r⁴`,
`σ₁₂ = D(b₁x(x² − y²) + b₂y(x² − y²))/r⁴`, `b = b₁ + ib₂`, `z = x + iy`, `r = |z|`. -/
theorem edgeDislocation_solution {lam mu : ℝ} (hmu : 0 < mu) (hlm : 0 < lam + mu) (b : ℂ) :
    (∀ z ∈ Complex.slitPlane, planeLameOperator lam mu (edgeDislocation lam mu b) z = 0) ∧
      (∀ x : ℝ, x < 0 → ∃ Labove Lbelow : ℂ,
        Tendsto (fun t : ℝ => edgeDislocation lam mu b (x + t * Complex.I)) (𝓝[>] 0) (𝓝 Labove) ∧
          Tendsto (fun t : ℝ => edgeDislocation lam mu b (x + t * Complex.I)) (𝓝[<] 0)
            (𝓝 Lbelow) ∧ Labove - Lbelow = b) ∧
      ∀ z ∈ Complex.slitPlane,
        planeStress lam mu (edgeDislocation lam mu b) z =
          (mu * (lam + mu) / (Real.pi * (lam + 2 * mu)) / ‖z‖ ^ 4) •
            !![-b.re * z.im * (3 * z.re ^ 2 + z.im ^ 2) + b.im * z.re * (z.re ^ 2 - z.im ^ 2),
                b.re * z.re * (z.re ^ 2 - z.im ^ 2) + b.im * z.im * (z.re ^ 2 - z.im ^ 2);
              b.re * z.re * (z.re ^ 2 - z.im ^ 2) + b.im * z.im * (z.re ^ 2 - z.im ^ 2),
                b.re * z.im * (z.re ^ 2 - z.im ^ 2) + b.im * z.re * (z.re ^ 2 + 3 * z.im ^ 2)] := by
  sorry

end Layer3

/-! ## Layer 4: the screw dislocation -/

section Layer4

/-- 4.1 Volterra's screw dislocation along the `x₃`-axis with Burgers vector `b e₃`:
`u(x) = (b/2π) arg(x₁ + ix₂) e₃`, with Mathlib's principal argument. -/
def screwDislocation (b : ℝ) (x : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  EuclideanSpace.single 2 (b / (2 * Real.pi) * Complex.arg ⟨x 0, x 1⟩)

/-- 4.1 **The screw dislocation.** For all `λ, μ, b`, at points with `x₁ + ix₂` in the slit
plane the screw dislocation solves the Lamé system, with the only nonzero stresses
`σ₁₃ = σ₃₁ = −μb x₂/(2π(x₁² + x₂²))` and `σ₂₃ = σ₃₂ = μb x₁/(2π(x₁² + x₂²))`; across the half-plane
`x₂ = 0`, `x₁ < 0` its third component jumps by `b` (from above minus from below). -/
theorem screwDislocation_solution (lam mu b : ℝ) :
    (∀ x : EuclideanSpace ℝ (Fin 3), (⟨x 0, x 1⟩ : ℂ) ∈ Complex.slitPlane →
      (∀ i, lameOperator lam mu (screwDislocation b) x i = 0) ∧
        ∀ i j, stress lam mu (screwDislocation b) x i j =
          if (i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0) then
            -mu * b * x 1 / (2 * Real.pi * (x 0 ^ 2 + x 1 ^ 2))
          else if (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1) then
            mu * b * x 0 / (2 * Real.pi * (x 0 ^ 2 + x 1 ^ 2))
          else 0) ∧
      ∀ x₀ x₂ : ℝ, x₀ < 0 → ∃ Labove Lbelow : ℝ,
        Tendsto (fun t : ℝ => screwDislocation b !₂[x₀, t, x₂] 2) (𝓝[>] 0) (𝓝 Labove) ∧
          Tendsto (fun t : ℝ => screwDislocation b !₂[x₀, t, x₂] 2) (𝓝[<] 0) (𝓝 Lbelow) ∧
            Labove - Lbelow = b := by
  sorry

/-- 4.2 The strain-energy density `W = σ : e(u)/2`, `e(u) = (∇u + ∇uᵀ)/2`. -/
def strainEnergyDensity {n : ℕ} (lam mu : ℝ)
    (u : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) (x : EuclideanSpace ℝ (Fin n)) :
    ℝ :=
  (1 / 4 : ℝ) * ∑ i, ∑ j, stress lam mu u x i j *
    (partialDeriv (fun y ↦ u y i) j x + partialDeriv (fun y ↦ u y j) i x)

/-- 4.2 **Energy of the screw dislocation.** For `0 < r₀ < R`, the strain energy per unit length
of the screw dislocation in the annulus `r₀ < |z| < R` of the cross-section is
`(μb²/4π) log(R/r₀)`. -/
theorem integral_screwDislocation_energy (lam mu b : ℝ) {r₀ R : ℝ} (hr₀ : 0 < r₀)
    (hR : r₀ < R) :
    ∫ z in {z : ℂ | r₀ < ‖z‖ ∧ ‖z‖ < R},
        strainEnergyDensity lam mu (screwDislocation b) !₂[z.re, z.im, 0] =
      mu * b ^ 2 / (4 * Real.pi) * Real.log (R / r₀) := by
  sorry

end Layer4

/-! ## Layer 5: Saint-Venant's torsion -/

section Layer5

/-- 5.1 Saint-Venant's torsion field with twist `τ` and warping function `φ` of the cross-section:
`u(x) = τ(−x₂x₃, x₁x₃, φ(x₁, x₂))`. -/
def saintVenantField (τ : ℝ) (φ : EuclideanSpace ℝ (Fin 2) → ℝ) (x : EuclideanSpace ℝ (Fin 3)) :
    EuclideanSpace ℝ (Fin 3) :=
  !₂[-τ * x 1 * x 2, τ * x 0 * x 2, τ * φ !₂[x 0, x 1]]

/-- 5.1 **Saint-Venant's torsion.** Let `μτ ≠ 0`, `U` open in the plane and `φ` of class `C²` on
`U`. At a point `x` with `(x₁, x₂) ∈ U`, the torsion field solves the Lamé system exactly when
`Δφ(x₁, x₂) = 0`, and its only nonzero stresses are `σ₁₃ = σ₃₁ = μτ(∂₁φ − x₂)` and
`σ₂₃ = σ₃₂ = μτ(∂₂φ + x₁)`. -/
theorem saintVenantField_solution {lam mu τ : ℝ} (hmuτ : mu * τ ≠ 0)
    {U : Set (EuclideanSpace ℝ (Fin 2))} (hU : IsOpen U) {φ : EuclideanSpace ℝ (Fin 2) → ℝ}
    (hφ : ContDiffOn ℝ 2 φ U) {x : EuclideanSpace ℝ (Fin 3)} (hx : !₂[x 0, x 1] ∈ U) :
    ((∀ i, lameOperator lam mu (saintVenantField τ φ) x i = 0) ↔ Δ φ !₂[x 0, x 1] = 0) ∧
      ∀ i j, stress lam mu (saintVenantField τ φ) x i j =
        if (i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0) then
          mu * τ * (partialDeriv φ 0 !₂[x 0, x 1] - x 1)
        else if (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1) then
          mu * τ * (partialDeriv φ 1 !₂[x 0, x 1] + x 0)
        else 0 := by
  sorry

/-- 5.2 The equilateral triangle of altitude `3a` with centroid at the origin and one side on
`x₁ = a`. -/
def equilateralTriangle (a : ℝ) : Set (EuclideanSpace ℝ (Fin 2)) :=
  {p | p 0 < a ∧ 0 < p 0 - √3 * p 1 + 2 * a ∧ 0 < p 0 + √3 * p 1 + 2 * a}

/-- 5.2 Saint-Venant's warping function of the equilateral triangle,
`φ(x₁, x₂) = (3x₁²x₂ − x₂³)/(6a)`. -/
def triangleWarping (a : ℝ) (p : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  (3 * p 0 ^ 2 * p 1 - p 1 ^ 3) / (6 * a)

/-- 5.2 **The equilateral triangle.** For `a > 0` the warping function is harmonic, satisfies the
traction-free condition `∂_νφ = x₂ν₁ − x₁ν₂` on each side for the outward unit normal `ν`, and
`∫_T (x₁² + x₂² + x₁∂₂φ − x₂∂₁φ) = 9√3a⁴/5`, that is `√3 s⁴/80` for the side `s = 2√3 a`. -/
theorem equilateralTriangle_torsion {a : ℝ} (ha : 0 < a) :
    (∀ p, Δ (triangleWarping a) p = 0) ∧
      (∀ p : EuclideanSpace ℝ (Fin 2), p 0 = a →
        partialDeriv (triangleWarping a) 0 p = p 1) ∧
      (∀ p : EuclideanSpace ℝ (Fin 2), p 0 - √3 * p 1 + 2 * a = 0 →
        -(1 / 2) * partialDeriv (triangleWarping a) 0 p +
            √3 / 2 * partialDeriv (triangleWarping a) 1 p =
          -(1 / 2) * p 1 - √3 / 2 * p 0) ∧
      (∀ p : EuclideanSpace ℝ (Fin 2), p 0 + √3 * p 1 + 2 * a = 0 →
        -(1 / 2) * partialDeriv (triangleWarping a) 0 p -
            √3 / 2 * partialDeriv (triangleWarping a) 1 p =
          -(1 / 2) * p 1 + √3 / 2 * p 0) ∧
      ∫ p in equilateralTriangle a,
          (p 0 ^ 2 + p 1 ^ 2 + p 0 * partialDeriv (triangleWarping a) 1 p -
            p 1 * partialDeriv (triangleWarping a) 0 p) =
        9 * √3 * a ^ 4 / 5 := by
  sorry

end Layer5

end TauCetiRoadmap.ClassicalSolutionsOfLinearElasticity
