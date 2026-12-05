module

public import Mathlib
public import TauCeti.Analysis.Analytic.Inverse
public import TauCeti.Analysis.InnerProductSpace.Spectrum
public import TauCeti.Analysis.InnerProductSpace.HilbertSchmidt.Columns

/-!
# Spheroidal wave functions: target signatures

This file states, against the pinned Mathlib and Tau Ceti, the targets of `README.md` that
carry a Lean name, each with every conclusion the README attaches to it. It is not an exhaustive
acceptance test: the other targets of the README have the same standing, stated in prose.
Discharging this file finishes neither a layer nor the roadmap.

Of the prose targets without a Lean name, the classification of the singular points (README 2.1)
needs the notions of regular and irregular singular points, which AsymptoticExpansions does not
define as predicates; the factor equation, the Liouville and `ζ = γz` forms and the special cases
of README 2.2–2.3 are identities between differential expressions that the README states in
prose; the analytic continuation of the eigenvalues off the real axis (README 3.3), the
completeness of the band-limited extensions (README 7.3) and the regular solution of the
Helmholtz equation through the focal set (README 1.2) need families and domains written out
that this file does not define; the other prose targets are statable with the definitions below
and are left to the README.

The definitions below are roadmap-local. `nthLeast` copies SpecialFunctionsMathieu, the Ferrers
function `ferrersP` and the hypergeometric function under it copy SpecialFunctionsLegendre, and
the spherical Bessel functions copy SpecialFunctionsBessel, verbatim, so that this file compiles
against the pins alone. The owned definitions are stated with their intended bodies so that the
conventions are checked by the compiler: the eigenvalues as ordered elements of the set of `λ`
admitting an entire solution of the factor equation, the angular functions through the explicit
power series of that equation with the normalization DLMF 30.4.1 and the sign rule of DLMF §30.4(i),
the Ferrers coefficients by the integral DLMF 30.8.2, and the radial functions by their series of
spherical Bessel functions. Theorems are stated with `sorry`. Section numbers in docstrings are
those of the README; equation numbers are DLMF's.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.SpecialFunctionsSpheroidal

open Complex Filter Topology Set MeasureTheory Asymptotics
open scoped Real Nat Laplacian

/-! ## Local copies of supplier definitions -/

/-- Local copy, verbatim, of `nthLeast` from SpecialFunctionsMathieu Conventions (owner): the
`m`-th smallest element of a set of reals, counted from `0`. Used only for sets that are closed,
discrete, bounded below and infinite. -/
def nthLeast (S : Set ℝ) : ℕ → ℝ
  | 0 => sInf S
  | m + 1 => sInf (S ∩ Ioi (nthLeast S m))

/-- Local copy, verbatim, of `eulerIntegral` from SpecialFunctionsLegendre §1.1 (owner; it copies
SpecialFunctionsHypergeometric): Euler's integral
`(Γ(b) Γ(c − b))⁻¹ ∫₀¹ t^{b−1} (1 − t)^{c−b−1} (1 − zt)^{−a} dt` (DLMF 15.6.1). -/
def eulerIntegral (a b c z : ℂ) : ℂ :=
  (Gamma b * Gamma (c - b))⁻¹ *
    ∫ t in (0 : ℝ)..1, (t : ℂ) ^ (b - 1) * (1 - (t : ℂ)) ^ (c - b - 1) * (1 - z * t) ^ (-a)

/-- Local copy, verbatim, of `IsEulerContinuation` from SpecialFunctionsLegendre §1.1 (owner):
`G` continues Euler's integral. -/
def IsEulerContinuation (G : ℂ → ℂ → ℂ → ℂ → ℂ) : Prop :=
  (∀ a c z, 1 - z ∈ slitPlane → Differentiable ℂ fun b => G a b c z) ∧
  (∀ a b z, 1 - z ∈ slitPlane → Differentiable ℂ fun c => G a b c z) ∧
  (∀ a b c z, 1 - z ∈ slitPlane → 0 < b.re → b.re < c.re → G a b c z = eulerIntegral a b c z)

open scoped Classical in
/-- Local copy, verbatim, of `regularizedGaussHypergeometric` from SpecialFunctionsLegendre §1.1
(owner): Olver's `𝐅(a, b; c; z)` (DLMF 15.2.2), principal branch on `1 − z ∈ slitPlane`. -/
def regularizedGaussHypergeometric (a b c z : ℂ) : ℂ :=
  if h : ∃ G, IsEulerContinuation G then
    if 1 - z ∈ slitPlane then h.choose a b c z else 0
  else 0

/-- `𝐅(a, b; c; z)`. -/
local notation "𝐅" => regularizedGaussHypergeometric

/-- Local copy, verbatim, of `ferrersP` from SpecialFunctionsLegendre §1.1 (owner): the Ferrers
function of the first kind `𝖯^μ_ν(z)` (DLMF 14.3.1). -/
def ferrersP (ν μ z : ℂ) : ℂ :=
  ((1 + z) / (1 - z)) ^ (μ / 2) * 𝐅 (ν + 1) (-ν) (1 - μ) ((1 - z) / 2)

/-- Mathlib's regularized `₀F₁`: `𝐅₀(b) x = ∑ₙ xⁿ / (n! Γ(b + n))` (SpecialFunctionsBessel's
`𝐅(b)`). -/
local notation "𝐅₀(" b ")" => Complex.regularizedHGFun (0 : Multiset ℂ) ({b} : Multiset ℂ)

namespace Complex

/-- Local copy, verbatim, of `Complex.sphericalBesselJ` from SpecialFunctionsBessel §3.1
(owner; notation renamed to avoid the clash with `𝐅`):
`𝗃_n(z) = (√π/2) (z/2)ⁿ 𝐅(n + 3/2, −(z/2)²)` (DLMF 10.47.3). -/
def sphericalBesselJ (n : ℕ) (z : ℂ) : ℂ :=
  (Real.sqrt π : ℂ) / 2 * (z / 2) ^ n * 𝐅₀((n : ℂ) + 3 / 2) (-(z / 2) ^ 2)

/-- Local copy, verbatim, of `Complex.sphericalBesselY` from SpecialFunctionsBessel §3.1
(owner; notation renamed to avoid the clash with `𝐅`):
`𝗒_n(z) = (−1)^{n+1} (√π/2) (z/2)^{−n−1} 𝐅(½ − n, −(z/2)²)` (DLMF 10.47.4). -/
def sphericalBesselY (n : ℕ) (z : ℂ) : ℂ :=
  (-1 : ℂ) ^ (n + 1) * (Real.sqrt π : ℂ) / 2 * (z / 2) ^ (-((n : ℤ) + 1)) *
    𝐅₀(1 / 2 - (n : ℂ)) (-(z / 2) ^ 2)

/-- Local copy, verbatim, of `Complex.sphericalHankelH1` from SpecialFunctionsBessel §3.1
(owner): `𝗁⁽¹⁾_n = 𝗃_n + i 𝗒_n` (DLMF 10.47.10). -/
def sphericalHankelH1 (n : ℕ) (z : ℂ) : ℂ := sphericalBesselJ n z + I * sphericalBesselY n z

/-- Local copy, verbatim, of `Complex.sphericalHankelH2` from SpecialFunctionsBessel §3.1
(owner): `𝗁⁽²⁾_n = 𝗃_n − i 𝗒_n` (DLMF 10.47.10). -/
def sphericalHankelH2 (n : ℕ) (z : ℂ) : ℂ := sphericalBesselJ n z - I * sphericalBesselY n z

end Complex

/-! ## Layer 1: spheroidal coordinates and the separation of the Helmholtz equation -/

/-- Prolate spheroidal coordinates (DLMF 30.13.1): `(ξ, η, φ) ↦ (x, y, z)` with
`x + iy = c ((ξ² − 1)(1 − η²))^{1/2} e^{iφ}` and `z = cξη`. -/
def prolateMap (c : ℝ) (p : ℝ × ℝ × ℝ) : EuclideanSpace ℝ (Fin 3) :=
  !₂[c * √((p.1 ^ 2 - 1) * (1 - p.2.1 ^ 2)) * Real.cos p.2.2,
    c * √((p.1 ^ 2 - 1) * (1 - p.2.1 ^ 2)) * Real.sin p.2.2, c * p.1 * p.2.1]

/-- Oblate spheroidal coordinates (DLMF 30.14.1): `(ξ, η, φ) ↦ (x, y, z)` with
`x + iy = c ((ξ² + 1)(1 − η²))^{1/2} e^{iφ}` and `z = cξη`. -/
def oblateMap (c : ℝ) (p : ℝ × ℝ × ℝ) : EuclideanSpace ℝ (Fin 3) :=
  !₂[c * √((p.1 ^ 2 + 1) * (1 - p.2.1 ^ 2)) * Real.cos p.2.2,
    c * √((p.1 ^ 2 + 1) * (1 - p.2.1 ^ 2)) * Real.sin p.2.2, c * p.1 * p.2.1]

/-- **1.1** DLMF 30.13.2: the prolate coordinates map `(1, ∞) × (−1, 1) × [0, 2π)` bijectively
onto space without the `z`-axis. -/
theorem prolateMap_bijOn {c : ℝ} (hc : 0 < c) :
    BijOn (prolateMap c) (Ioi 1 ×ˢ Ioo (-1) 1 ×ˢ Ico 0 (2 * π))
      {x | x 0 ≠ 0 ∨ x 1 ≠ 0} := by
  sorry

/-- **1.1** DLMF 30.14.2: the oblate coordinates map `(0, ∞) × (−1, 1) × [0, 2π)` bijectively
onto space without the `z`-axis and the focal disk `z = 0`, `x² + y² ≤ c²`. -/
theorem oblateMap_bijOn {c : ℝ} (hc : 0 < c) :
    BijOn (oblateMap c) (Ioi 0 ×ˢ Ioo (-1) 1 ×ˢ Ico 0 (2 * π))
      {x | (x 0 ≠ 0 ∨ x 1 ≠ 0) ∧ (x 2 ≠ 0 ∨ c ^ 2 < x 0 ^ 2 + x 1 ^ 2)} := by
  sorry

/-- **1.2** Separation in prolate coordinates (DLMF 30.13.7–30.13.11 with `γ = κc`): products of
solutions of the two separated equations are solutions of `Δu + κ²u = 0` off the `z`-axis. -/
theorem helmholtz_prolate_separated {c κ lam : ℝ} (hc : 0 < c) (m : ℕ) {w₁ w₂ : ℝ → ℝ}
    (h₁ : ContDiffOn ℝ 2 w₁ (Ioi 1)) (h₂ : ContDiffOn ℝ 2 w₂ (Ioo (-1) 1))
    (e₁ : ∀ ξ ∈ Ioi (1 : ℝ), deriv (fun t => (1 - t ^ 2) * deriv w₁ t) ξ +
      (lam + (κ * c) ^ 2 * (1 - ξ ^ 2) - (m : ℝ) ^ 2 / (1 - ξ ^ 2)) * w₁ ξ = 0)
    (e₂ : ∀ η ∈ Ioo (-1 : ℝ) 1, deriv (fun t => (1 - t ^ 2) * deriv w₂ t) η +
      (lam + (κ * c) ^ 2 * (1 - η ^ 2) - (m : ℝ) ^ 2 / (1 - η ^ 2)) * w₂ η = 0)
    {u : EuclideanSpace ℝ (Fin 3) → ℝ}
    (hu : ∀ p ∈ Ioi 1 ×ˢ Ioo (-1) 1 ×ˢ (univ : Set ℝ),
      u (prolateMap c p) = w₁ p.1 * w₂ p.2.1 * Real.cos (m * p.2.2))
    {x : EuclideanSpace ℝ (Fin 3)} (hx : x 0 ≠ 0 ∨ x 1 ≠ 0) :
    Δ u x + κ ^ 2 * u x = 0 := by
  sorry

/-- **1.2** Separation in oblate coordinates (DLMF 30.14.7 and 30.13.10 with `γ² = −κ²c²`), off
the `z`-axis and the focal disk. -/
theorem helmholtz_oblate_separated {c κ lam : ℝ} (hc : 0 < c) (m : ℕ) {w₁ w₂ : ℝ → ℝ}
    (h₁ : ContDiffOn ℝ 2 w₁ (Ioi 0)) (h₂ : ContDiffOn ℝ 2 w₂ (Ioo (-1) 1))
    (e₁ : ∀ ξ ∈ Ioi (0 : ℝ), deriv (fun t => (1 + t ^ 2) * deriv w₁ t) ξ -
      (lam - (κ * c) ^ 2 * (1 + ξ ^ 2) - (m : ℝ) ^ 2 / (1 + ξ ^ 2)) * w₁ ξ = 0)
    (e₂ : ∀ η ∈ Ioo (-1 : ℝ) 1, deriv (fun t => (1 - t ^ 2) * deriv w₂ t) η +
      (lam - (κ * c) ^ 2 * (1 - η ^ 2) - (m : ℝ) ^ 2 / (1 - η ^ 2)) * w₂ η = 0)
    {u : EuclideanSpace ℝ (Fin 3) → ℝ}
    (hu : ∀ p ∈ Ioi 0 ×ˢ Ioo (-1) 1 ×ˢ (univ : Set ℝ),
      u (oblateMap c p) = w₁ p.1 * w₂ p.2.1 * Real.cos (m * p.2.2))
    {x : EuclideanSpace ℝ (Fin 3)} (hx : x 0 ≠ 0 ∨ x 1 ≠ 0)
    (hx' : x 2 ≠ 0 ∨ c ^ 2 < x 0 ^ 2 + x 1 ^ 2) :
    Δ u x + κ ^ 2 * u x = 0 := by
  sorry

/-! ## Layer 2: the factor equation and its power series -/

/-- The coefficients `g_k` of the power-series solution `∑ g_k z^k` of the factor equation
`(1 − z²) g″ − 2(m + 1) z g′ + (λ − m(m + 1) + γ²(1 − z²)) g = 0` (DLMF 30.4.5 with 30.3.6):
`(k + 1)(k + 2) g_{k+2} = ((m + k)(m + k + 1) − γ² − λ) g_k + γ² g_{k−2}`, with `g_{−2} = 0`,
`g₀ = 1`, `g₁ = 0` for `j = 0` (even) and `g₀ = 0`, `g₁ = 1` for `j = 1` (odd). -/
def factorCoeff (m : ℕ) (lam c2 : ℂ) (j : ℕ) : ℕ → ℂ
  | 0 => if j = 0 then 1 else 0
  | 1 => if j = 1 then 1 else 0
  | 2 => ((m : ℂ) * ((m : ℂ) + 1) - c2 - lam) * factorCoeff m lam c2 j 0 / 2
  | 3 => (((m : ℂ) + 1) * ((m : ℂ) + 2) - c2 - lam) * factorCoeff m lam c2 j 1 / 6
  | k + 4 => ((((m : ℂ) + k + 2) * ((m : ℂ) + k + 3) - c2 - lam) * factorCoeff m lam c2 j (k + 2) +
      c2 * factorCoeff m lam c2 j k) / (((k : ℂ) + 3) * ((k : ℂ) + 4))

/-- The power series `∑ g_k z^k` of `factorCoeff`. -/
def factorSeries (m : ℕ) (lam c2 : ℂ) (j : ℕ) (z : ℂ) : ℂ :=
  ∑' k, factorCoeff m lam c2 j k * z ^ k

/-- **2.2** The power series converges on the unit disc, is holomorphic there jointly in
`(λ, γ², z)`, solves the factor equation, and has the initial values of its parity. -/
theorem factorSeries_spec (m : ℕ) (j : ℕ) (hj : j < 2) :
    AnalyticOnNhd ℂ (fun p : ℂ × ℂ × ℂ => factorSeries m p.1 p.2.1 j p.2.2)
        (univ ×ˢ univ ×ˢ Metric.ball 0 1) ∧
      ∀ lam c2 : ℂ, ∀ z ∈ Metric.ball (0 : ℂ) 1,
        HasSum (fun k => factorCoeff m lam c2 j k * z ^ k) (factorSeries m lam c2 j z) ∧
        (1 - z ^ 2) * deriv (deriv (factorSeries m lam c2 j)) z -
            2 * (m + 1) * z * deriv (factorSeries m lam c2 j) z +
          (lam - m * (m + 1) + c2 * (1 - z ^ 2)) * factorSeries m lam c2 j z = 0 ∧
        factorSeries m lam c2 j 0 = (if j = 0 then 1 else 0) ∧
        deriv (factorSeries m lam c2 j) 0 = (if j = 1 then 1 else 0) := by
  sorry

/-! ## Layer 3: the eigenvalues -/

/-- The set of real `λ` for which the factor equation has a nonzero entire solution; these are
the `λ` for which DLMF 30.2.1 with `μ = m` has a solution `(1 − x²)^{m/2} g(x)` with `g` entire
(DLMF §30.3(i)). -/
def spheroidalSpectrum (m : ℕ) (c2 : ℝ) : Set ℝ :=
  {lam | ∃ g : ℂ → ℂ, Differentiable ℂ g ∧ g ≠ 0 ∧ ∀ z, (1 - z ^ 2) * deriv (deriv g) z -
    2 * (m + 1) * z * deriv g z + (lam - m * (m + 1) + c2 * (1 - z ^ 2)) * g z = 0}

/-- The eigenvalue `λ^m_n(γ²)`: the `(n − m)`-th smallest element of the spectrum. For `n < m`
the value is the junk `λ^m_m(γ²)`; every headline assumes `m ≤ n`. -/
def spheroidalEigenvalue (m n : ℕ) (c2 : ℝ) : ℝ :=
  nthLeast (spheroidalSpectrum m c2) (n - m)

/-- **3.1** DLMF 30.3.1 and §30.3(i): the eigenvalues are in the spectrum, strictly increase in
`n`, exhaust the spectrum, and at `λ^m_n` the power series of parity `n − m` is entire and spans
the entire solutions. -/
theorem spheroidalEigenvalue_spec (m : ℕ) (c2 : ℝ) :
    spheroidalSpectrum m c2 = range (fun k => spheroidalEigenvalue m (m + k) c2) ∧
      StrictMono (fun k => spheroidalEigenvalue m (m + k) c2) ∧
      ∀ n, m ≤ n →
        Differentiable ℂ (factorSeries m (spheroidalEigenvalue m n c2) c2 ((n - m) % 2)) ∧
        ∀ g : ℂ → ℂ, Differentiable ℂ g →
          (∀ z, (1 - z ^ 2) * deriv (deriv g) z - 2 * (m + 1) * z * deriv g z +
            (spheroidalEigenvalue m n c2 - m * (m + 1) + c2 * (1 - z ^ 2)) * g z = 0) →
          ∃ a : ℂ, g = fun z => a * factorSeries m (spheroidalEigenvalue m n c2) c2
            ((n - m) % 2) z := by
  sorry

/-- **3.1** The eigenvalues are `1`-Lipschitz in `γ²` (min–max in the Ferrers basis, with
`0 ≤ 1 − x² ≤ 1`). -/
theorem spheroidalEigenvalue_lipschitz (m n : ℕ) :
    LipschitzWith 1 (spheroidalEigenvalue m n) := by
  sorry

/-- **3.2** DLMF 30.3.3: at `γ² = 0` the eigenvalues are the Legendre values `n(n + 1)`. -/
theorem spheroidalEigenvalue_zero {m n : ℕ} (hmn : m ≤ n) :
    spheroidalEigenvalue m n 0 = n * (n + 1) := by
  sorry

/-- The normalized entire factor `g` of `𝖯s^m_n(·, γ²) = (1 − x²)^{m/2} g`: the power series of
parity `n − m` at `λ^m_n(γ²)`, scaled to the norm DLMF 30.4.1 and the sign rule of DLMF §30.4(i). -/
def angularFactor (m n : ℕ) (c2 : ℝ) (z : ℂ) : ℂ :=
  let s := factorSeries m (spheroidalEigenvalue m n c2) c2 ((n - m) % 2)
  (((-1 : ℝ) ^ ((n + m) / 2) *
      √(2 * (n + m)! / ((2 * n + 1) * (n - m)!) /
        ∫ x in (-1 : ℝ)..1, (1 - x ^ 2) ^ m * (s x).re ^ 2) : ℝ) : ℂ) * s z

/-- The angular spheroidal wave function `𝖯s^m_n(x, γ²) = (1 − x²)^{m/2} g(x)` on `[−1, 1]`
(DLMF 30.4.1–30.4.4); outside `[−1, 1]` the value is junk (`0` for `m ≥ 1`). -/
def spheroidalPs (m n : ℕ) (c2 x : ℝ) : ℝ :=
  √(1 - x ^ 2) ^ m * (angularFactor m n c2 x).re

/-- **3.3** DLMF 30.3.4 and §30.3(ii): `λ^m_n` is real analytic in `γ²`, with the derivative
`−∫(1 − x²) 𝖯s² / ∫ 𝖯s²`, which lies in `(−1, 0)`. -/
theorem hasDerivAt_spheroidalEigenvalue {m n : ℕ} (hmn : m ≤ n) (c2 : ℝ) :
    AnalyticAt ℝ (spheroidalEigenvalue m n) c2 ∧
      HasDerivAt (spheroidalEigenvalue m n)
        (-(∫ x in (-1 : ℝ)..1, (1 - x ^ 2) * spheroidalPs m n c2 x ^ 2) /
          ∫ x in (-1 : ℝ)..1, spheroidalPs m n c2 x ^ 2) c2 ∧
      -1 < deriv (spheroidalEigenvalue m n) c2 ∧ deriv (spheroidalEigenvalue m n) c2 < 0 := by
  sorry

/-- **3.4** DLMF 30.3.8–30.3.9 to second order: the Taylor coefficients `ℓ₂`, `ℓ₄` of
`λ^m_n(γ²)` at `γ² = 0`. -/
theorem spheroidalEigenvalue_taylor {m n : ℕ} (hmn : m ≤ n) :
    (fun c2 : ℝ => spheroidalEigenvalue m n c2 - n * (n + 1) -
        (-1 - (2 * m - 1) * (2 * m + 1) / ((2 * n - 1) * (2 * n + 3))) / 2 * c2 -
        ((n - m - 1) * (n - m) * (n + m - 1) * (n + m) /
            ((2 * n - 3) * (2 * n - 1) ^ 3 * (2 * n + 1)) -
          (n - m + 1) * (n - m + 2) * (n + m + 1) * (n + m + 2) /
            ((2 * n + 1) * (2 * n + 3) ^ 3 * (2 * n + 5))) / 2 * c2 ^ 2) =O[𝓝 0]
      fun c2 => c2 ^ 3 := by
  sorry

/-- **3.5** DLMF 30.3.2: `λ^m_n(γ²) = n(n + 1) − γ²/2 + O(n⁻²)` as `n → ∞`. -/
theorem spheroidalEigenvalue_isBigO_atTop (m : ℕ) (c2 : ℝ) :
    (fun n : ℕ => spheroidalEigenvalue m n c2 - n * (n + 1) + c2 / 2) =O[atTop]
      fun n => ((n : ℝ) ^ 2)⁻¹ := by
  sorry

/-! ## Layer 4: the angular functions -/

/-- **4.1** DLMF 30.2.1, 30.4.1–30.4.3: `𝖯s^m_n` solves the spheroidal equation on `(−1, 1)`, has
the norm 30.4.1, the sign rule of §30.4(i) and the parity 30.4.3. -/
theorem spheroidalPs_spec {m n : ℕ} (hmn : m ≤ n) (c2 : ℝ) :
    (∀ x ∈ Ioo (-1 : ℝ) 1,
      deriv (fun t => (1 - t ^ 2) * deriv (spheroidalPs m n c2) t) x +
        (spheroidalEigenvalue m n c2 + c2 * (1 - x ^ 2) - (m : ℝ) ^ 2 / (1 - x ^ 2)) *
          spheroidalPs m n c2 x = 0) ∧
      ∫ x in (-1 : ℝ)..1, spheroidalPs m n c2 x ^ 2 = 2 * (n + m)! / ((2 * n + 1) * (n - m)!) ∧
      (Even (n - m) → 0 < (-1) ^ ((n + m) / 2) * spheroidalPs m n c2 0) ∧
      (Odd (n - m) → 0 < (-1) ^ ((n + m) / 2) * deriv (spheroidalPs m n c2) 0) ∧
      ∀ x, spheroidalPs m n c2 (-x) = (-1) ^ (n - m) * spheroidalPs m n c2 x := by
  sorry

/-- **4.1** DLMF 30.4.2: at `γ² = 0`, `𝖯s^m_n(x, 0) = 𝖯^m_n(x)`. -/
theorem spheroidalPs_zero_param {m n : ℕ} (hmn : m ≤ n) {x : ℝ} (hx : x ∈ Ioo (-1 : ℝ) 1) :
    (spheroidalPs m n 0 x : ℂ) = ferrersP n m x := by
  sorry

/-- **4.2** §30.4(ii): `𝖯s^m_n(·, γ²)` has exactly `n − m` zeros in `(−1, 1)`, and its entire
factor does not vanish at `±1`. -/
theorem spheroidalPs_zeros {m n : ℕ} (hmn : m ≤ n) (c2 : ℝ) :
    {x | x ∈ Ioo (-1 : ℝ) 1 ∧ spheroidalPs m n c2 x = 0}.Finite ∧
      {x | x ∈ Ioo (-1 : ℝ) 1 ∧ spheroidalPs m n c2 x = 0}.ncard = n - m ∧
      angularFactor m n c2 1 ≠ 0 ∧ angularFactor m n c2 (-1) ≠ 0 := by
  sorry

/-- **4.3** DLMF 30.4.6: orthogonality for equal orders. -/
theorem integral_spheroidalPs_mul {m k n : ℕ} (hk : m ≤ k) (hn : m ≤ n) (hkn : k ≠ n)
    (c2 : ℝ) :
    ∫ x in (-1 : ℝ)..1, spheroidalPs m k c2 x * spheroidalPs m n c2 x = 0 := by
  sorry

/-- **4.3** DLMF 30.4.7–30.4.9: the normalized `𝖯s^m_{m+i}`, `i ≥ 0`, form a Hilbert basis of
`L²(−1, 1)`. -/
theorem spheroidalPs_hilbertBasis (m : ℕ) (c2 : ℝ) :
    ∃ b : HilbertBasis ℕ ℝ (Lp ℝ 2 (volume.restrict (Ioo (-1 : ℝ) 1))),
      ∀ i, (b i : ℝ → ℝ) =ᵐ[volume.restrict (Ioo (-1 : ℝ) 1)] fun x =>
        √((2 * (m + i) + 1) * i ! / (2 * (2 * m + i)!)) * spheroidalPs m (m + i) c2 x := by
  sorry

/-- The Ferrers coefficients `a^m_{n,k}(γ²)` by DLMF 30.8.2 for `k ≥ −⌊(n − m)/2⌋`, and `0` for
smaller `k`. -/
def ferrersCoeff (m n : ℕ) (c2 : ℝ) (k : ℤ) : ℝ :=
  if -(((n - m) / 2 : ℕ) : ℤ) ≤ k then
    (-1) ^ k.natAbs * ((n : ℝ) + 2 * k + 1 / 2) * (((n : ℤ) - m + 2 * k).toNat)! /
        (((n : ℤ) + m + 2 * k).toNat)! *
      ∫ x in (-1 : ℝ)..1, spheroidalPs m n c2 x * (ferrersP ((n : ℂ) + 2 * k) m x).re
  else 0

/-- The coefficients `a^{−m}_{n,k}(γ²)` of DLMF 30.8.6. -/
def ferrersCoeffNeg (m n : ℕ) (c2 : ℝ) (k : ℤ) : ℝ :=
  (n - m)! * (((n : ℤ) + m + 2 * k).toNat)! / ((n + m)! * (((n : ℤ) - m + 2 * k).toNat)!) *
    ferrersCoeff m n c2 k

/-- `A_k` of DLMF 30.8.3. -/
def ferrersRecA (m n : ℕ) (c2 : ℝ) (k : ℤ) : ℝ :=
  -c2 * ((n : ℝ) - m + 2 * k - 1) * ((n : ℝ) - m + 2 * k) /
    ((2 * n + 4 * k - 3) * (2 * n + 4 * k - 1))

/-- `B_k` of DLMF 30.8.3. -/
def ferrersRecB (m n : ℕ) (c2 : ℝ) (k : ℤ) : ℝ :=
  ((n : ℝ) + 2 * k) * ((n : ℝ) + 2 * k + 1) -
    2 * c2 * (((n : ℝ) + 2 * k) * ((n : ℝ) + 2 * k + 1) - 1 + (m : ℝ) ^ 2) /
      ((2 * n + 4 * k - 1) * (2 * n + 4 * k + 3))

/-- `C_k` of DLMF 30.8.3. -/
def ferrersRecC (m n : ℕ) (c2 : ℝ) (k : ℤ) : ℝ :=
  -c2 * ((n : ℝ) + m + 2 * k + 1) * ((n : ℝ) + m + 2 * k + 2) /
    ((2 * n + 4 * k + 3) * (2 * n + 4 * k + 5))

/-- **4.4** DLMF 30.8.1, 30.8.4, 30.8.5: the Ferrers expansion converges at every point of
`(−1, 1]` (the local `ferrersP` is defined on the cut plane and is junk at `−1` for `m = 0`; the
value there follows by parity), the coefficients solve the three-term recurrence and satisfy the
normalization, and at `γ² = 0` they are `δ_{k0}`. -/
theorem ferrersCoeff_spec {m n : ℕ} (hmn : m ≤ n) (c2 : ℝ) :
    (∀ x ∈ Ioc (-1 : ℝ) 1, HasSum (fun k : ℤ =>
      (-1) ^ k.natAbs * ferrersCoeff m n c2 k * (ferrersP ((n : ℂ) + 2 * k) m x).re)
        (spheroidalPs m n c2 x)) ∧
      (∀ k : ℤ, -(((n - m) / 2 : ℕ) : ℤ) ≤ k →
        ferrersRecA m n c2 k * ferrersCoeff m n c2 (k - 1) +
          (ferrersRecB m n c2 k - spheroidalEigenvalue m n c2) * ferrersCoeff m n c2 k +
          ferrersRecC m n c2 k * ferrersCoeff m n c2 (k + 1) = 0) ∧
      HasSum (fun k : ℤ => ferrersCoeff m n c2 k * ferrersCoeffNeg m n c2 k / (2 * n + 4 * k + 1))
        (1 / (2 * n + 1)) ∧
      ∀ k : ℤ, ferrersCoeff m n 0 k = if k = 0 then 1 else 0 := by
  sorry

/-- **4.4** DLMF 30.8.7 and, for `γ² ≠ 0`, DLMF 30.8.8: the coefficients are eventually nonzero
and their ratios have the stated asymptotics. -/
theorem ferrersCoeff_ratio {m n : ℕ} (hmn : m ≤ n) {c2 : ℝ} (hc : c2 ≠ 0) :
    (∀ᶠ k : ℤ in atTop, ferrersCoeff m n c2 k ≠ 0) ∧
      (fun k : ℤ => (k : ℝ) ^ 2 * ferrersCoeff m n c2 k / ferrersCoeff m n c2 (k - 1) - c2 / 16)
        =O[atTop] (fun k : ℤ => (k : ℝ)⁻¹) ∧
      (fun k : ℤ => (spheroidalEigenvalue m n c2 - ferrersRecB m n c2 k) / ferrersRecA m n c2 k *
          (ferrersCoeff m n c2 k / ferrersCoeff m n c2 (k - 1)) - 1)
        =O[atTop] (fun k : ℤ => ((k : ℝ) ^ 4)⁻¹) := by
  sorry

/-- `A^{−m}_n(γ²) = ∑ (−1)^k a^{−m}_{n,k}(γ²)` (DLMF 30.11.4, lower sign). -/
def spheroidalAminus (m n : ℕ) (c2 : ℝ) : ℝ :=
  ∑' k : ℤ, (-1) ^ k.natAbs * ferrersCoeffNeg m n c2 k

/-- **4.5** `A^{−m}_n(γ²) = (−1)^m 2^m m! (n − m)!/(n + m)! · g(1)`, and it is positive; this is
the nonvanishing that DLMF 30.11.4 asserts. -/
theorem spheroidalAminus_eq {m n : ℕ} (hmn : m ≤ n) (c2 : ℝ) :
    spheroidalAminus m n c2 =
        (-1) ^ m * 2 ^ m * m ! * (n - m)! / (n + m)! * (angularFactor m n c2 1).re ∧
      0 < spheroidalAminus m n c2 := by
  sorry

/-! ## Layer 5: integral equations -/

/-- **5.1** The finite Fourier transform of `(1 − t²)^{m/2} 𝖯^m_n` for `m ≥ 1`; the case
`m = 0` is DLMF 10.54.2, owned by SpecialFunctionsBessel 5.4. -/
theorem integral_exp_mul_ferrersP {m n : ℕ} (hm : 1 ≤ m) (hmn : m ≤ n) {z : ℂ} (hz : z ≠ 0) :
    ∫ t in (-1 : ℝ)..1, cexp (I * z * t) * √(1 - t ^ 2) ^ m * ferrersP n m t =
      2 * I ^ (n + m) * ((n + m)! / (n - m)! : ℂ) * z ^ (-(m : ℤ)) *
        Complex.sphericalBesselJ n z := by
  sorry

/-- The eigenvalue `κ^m_n(γ)` of the integral operator of README 5.2:
`∫(1 − t²)^m g / g(0)` for `n − m` even and `iγ ∫ t (1 − t²)^m g / g′(0)` for `n − m` odd. -/
def integralEigenvalue (m n : ℕ) (γ : ℝ) : ℂ :=
  if Even (n - m) then
    (∫ t in (-1 : ℝ)..1, (1 - (t : ℂ) ^ 2) ^ m * angularFactor m n (γ ^ 2) t) /
      angularFactor m n (γ ^ 2) 0
  else
    I * γ * (∫ t in (-1 : ℝ)..1, (t : ℂ) * (1 - (t : ℂ) ^ 2) ^ m * angularFactor m n (γ ^ 2) t) /
      deriv (angularFactor m n (γ ^ 2)) 0

/-- **5.2** The entire factor of `𝖯s^m_n` is an eigenfunction of the integral operator with
kernel `e^{iγzt}(1 − t²)^m`, at every complex `z`; for `γ > 0` the eigenvalue is
`i^{n−m}` times a positive number. -/
theorem integral_exp_mul_angularFactor {m n : ℕ} (hmn : m ≤ n) {γ : ℝ} (hγ : 0 < γ) :
    (∀ z : ℂ, ∫ t in (-1 : ℝ)..1, cexp (I * γ * z * t) * (1 - (t : ℂ) ^ 2) ^ m *
        angularFactor m n (γ ^ 2) t = integralEigenvalue m n γ * angularFactor m n (γ ^ 2) z) ∧
      0 < (integralEigenvalue m n γ / I ^ (n - m)).re ∧
      (integralEigenvalue m n γ / I ^ (n - m)).im = 0 := by
  sorry

/-! ## Layer 6: the radial functions -/

/-- `ψ^{(j)}_k(z)` of DLMF 30.11.1–30.11.2: `𝗃_k`, `𝗒_k`, `𝗁⁽¹⁾_k`, `𝗁⁽²⁾_k` for
`j = 1, 2, 3, 4`; other `j` give `𝗁⁽²⁾_k`. -/
def sphericalPsi (j k : ℕ) (z : ℂ) : ℂ :=
  if j = 1 then Complex.sphericalBesselJ k z
  else if j = 2 then Complex.sphericalBesselY k z
  else if j = 3 then Complex.sphericalHankelH1 k z
  else Complex.sphericalHankelH2 k z

/-- The radial spheroidal functions `S^{m(j)}_n(z, γ)` (DLMF 30.11.3), with the principal power
`(1 − z⁻²)^{m/2}`. -/
def radialS (j m n : ℕ) (γ : ℝ) (z : ℂ) : ℂ :=
  (1 - z ^ (-2 : ℤ)) ^ ((m : ℂ) / 2) / spheroidalAminus m n (γ ^ 2) *
    ∑' k : ℤ, ferrersCoeffNeg m n (γ ^ 2) k * sphericalPsi j ((n : ℤ) + 2 * k).toNat (γ * z)

/-- **6.1** The series of `S^{m(1)}_n` converges for `z ≠ 0` and those of `S^{m(j)}_n`,
`j = 2, 3, 4`, for `|z| > 1`; off `[−1, 1]` (for `j = 1`) and for `|z| > 1` (for every `j`)
they solve DLMF 30.2.1 with `μ = m` and `λ = λ^m_n(γ²)`. -/
theorem radialS_spec {m n : ℕ} (hmn : m ≤ n) {γ : ℝ} (hγ : 0 < γ) (j : ℕ) (hj : j ∈ Icc 1 4)
    {z : ℂ} (hz : 1 < ‖z‖ ∨ (j = 1 ∧ z ∉ (Complex.ofReal '' Icc (-1) 1))) :
    Summable (fun k : ℤ =>
        ferrersCoeffNeg m n (γ ^ 2) k * sphericalPsi j ((n : ℤ) + 2 * k).toNat (γ * z)) ∧
      deriv (fun w => (1 - w ^ 2) * deriv (radialS j m n γ) w) z +
        (spheroidalEigenvalue m n (γ ^ 2) + γ ^ 2 * (1 - z ^ 2) - (m : ℂ) ^ 2 / (1 - z ^ 2)) *
          radialS j m n γ z = 0 := by
  sorry

/-- `K^m_n(γ)` of DLMF 30.11.10 (`n − m` even) and 30.11.11 (`n − m` odd). -/
def connectionK (m n : ℕ) (γ : ℝ) : ℝ :=
  if Even (n - m) then
    √π / 2 * (γ / 2) ^ m * (-1) ^ m * ferrersCoeffNeg m n (γ ^ 2) (-(((n - m) / 2 : ℕ) : ℤ)) /
      (Real.Gamma (3 / 2 + m) * spheroidalAminus m n (γ ^ 2) * spheroidalPs m n (γ ^ 2) 0)
  else
    √π / 2 * (γ / 2) ^ (m + 1) * (-1) ^ m *
        ferrersCoeffNeg m n (γ ^ 2) (-(((n - m) / 2 : ℕ) : ℤ)) /
      (Real.Gamma (5 / 2 + m) * spheroidalAminus m n (γ ^ 2) *
        deriv (spheroidalPs m n (γ ^ 2)) 0)

/-- **6.2** DLMF 30.11.8, with DLMF's `Ps^m_n(z, γ²)` of complex argument written
`(−1)^m (1 − z⁻²)^{m/2} z^m g(z)`, and `K^m_n(γ) ≠ 0`. -/
theorem radialS_one_eq {m n : ℕ} (hmn : m ≤ n) {γ : ℝ} (hγ : 0 < γ) :
    connectionK m n γ ≠ 0 ∧
      ∀ z : ℂ, z ∉ Complex.ofReal '' Icc (-1) 1 →
        radialS 1 m n γ z = (-1) ^ m * connectionK m n γ * (1 - z ^ (-2 : ℤ)) ^ ((m : ℂ) / 2) *
          z ^ m * angularFactor m n (γ ^ 2) z := by
  sorry

/-- **6.3** DLMF 30.11.7: the Wronskian of `S^{m(1)}_n` and `S^{m(2)}_n` for `|z| > 1`. -/
theorem wronskian_radialS {m n : ℕ} (hmn : m ≤ n) {γ : ℝ} (hγ : 0 < γ) {z : ℂ}
    (hz : 1 < ‖z‖) :
    radialS 1 m n γ z * deriv (radialS 2 m n γ) z - deriv (radialS 1 m n γ) z *
      radialS 2 m n γ z = 1 / (γ * (z ^ 2 - 1)) := by
  sorry

/-- **6.4** DLMF 30.11.6, with the error term `O(z⁻² e^{|Im γz|})` for `j = 1, 2`: behaviour in the
sector `|ph z| ≤ π − δ`. -/
theorem radialS_isBigO {m n : ℕ} (hmn : m ≤ n) {γ : ℝ} (hγ : 0 < γ) {δ : ℝ} (hδ : 0 < δ)
    (hδπ : δ < π) :
    (∀ j ∈ ({1, 2} : Finset ℕ),
      (fun z => radialS j m n γ z - sphericalPsi j n (γ * z)) =O[Bornology.cobounded ℂ ⊓
          𝓟 {z | |Complex.arg z| ≤ π - δ}]
        fun z => z ^ (-2 : ℤ) * Real.exp |(γ * z).im|) ∧
      ∀ j ∈ ({3, 4} : Finset ℕ),
        (fun z => radialS j m n γ z - sphericalPsi j n (γ * z)) =O[Bornology.cobounded ℂ ⊓
            𝓟 {z | |Complex.arg z| ≤ π - δ}]
          fun z => sphericalPsi j n (γ * z) / z := by
  sorry

/-- **6.5** DLMF 30.11.12: the integral representation of `S^{m(1)}_n` off `(−∞, 1]`. -/
theorem radialS_one_integral {m n : ℕ} (hmn : m ≤ n) {γ : ℝ} (hγ : 0 < γ) {z : ℂ}
    (hz : z ∉ Complex.ofReal '' Iic 1) :
    spheroidalAminus m n (γ ^ 2) * radialS 1 m n γ z =
      1 / 2 * I ^ (m + n) * γ ^ m * ((n - m)! / (n + m)! : ℂ) * z ^ m *
        (1 - z ^ (-2 : ℤ)) ^ ((m : ℂ) / 2) *
        ∫ t in (-1 : ℝ)..1,
          cexp (-I * γ * z * t) * √(1 - t ^ 2) ^ m * spheroidalPs m n (γ ^ 2) t := by
  sorry

/-- **6.6** The eigenvalue of README 5.2 in terms of the radial connection data:
`κ^m_n(γ) = 2 i^{n−m} γ^{−m} ((n + m)!/(n − m)!) A^{−m}_n(γ²) K^m_n(γ)`. -/
theorem integralEigenvalue_eq {m n : ℕ} (hmn : m ≤ n) {γ : ℝ} (hγ : 0 < γ) :
    integralEigenvalue m n γ = 2 * I ^ (n - m) * (γ : ℂ) ^ (-(m : ℤ)) *
      ((n + m)! / (n - m)! : ℂ) * spheroidalAminus m n (γ ^ 2) * connectionK m n γ := by
  sorry

/-! ## Layer 7: prolate functions of order zero and time–band limiting -/

/-- The concentration `μ_n(c) = c |κ⁰_n(c)|²/(2π)` (Osipov–Rokhlin–Xiao (2.14)). -/
def concentration (n : ℕ) (c : ℝ) : ℝ :=
  c * ‖integralEigenvalue 0 n c‖ ^ 2 / (2 * π)

/-- **7.1** The time–band limiting operator (DLMF 30.15.3; Osipov–Rokhlin–Xiao (2.16)): the
angular functions of order zero are its eigenfunctions with eigenvalue `μ_n(c) ∈ (0, 1)`, and the
eigenvalues of the same parity strictly decrease. -/
theorem integral_sinc_mul_spheroidalPs (n : ℕ) {c : ℝ} (hc : 0 < c) :
    (∀ x ∈ Icc (-1 : ℝ) 1, ∫ t in (-1 : ℝ)..1,
        Real.sin (c * (x - t)) / (π * (x - t)) * spheroidalPs 0 n (c ^ 2) t =
      concentration n c * spheroidalPs 0 n (c ^ 2) x) ∧
      0 < concentration n c ∧ concentration n c < 1 ∧
      concentration (n + 2) c < concentration n c := by
  sorry

/-- **7.1** Osipov–Rokhlin–Xiao (2.9) and Theorem 7.9: the derivative of `κ⁰_n(c)` in `c`. -/
theorem hasDerivAt_integralEigenvalue (n : ℕ) {c : ℝ} (hc : 0 < c) :
    HasDerivAt (fun c : ℝ => integralEigenvalue 0 n c)
      (integralEigenvalue 0 n c * (2 * ((2 * n + 1) / 2 * spheroidalPs 0 n (c ^ 2) 1 ^ 2) - 1) /
        (2 * c)) c := by
  sorry

/-- **7.2** The trace and the Hilbert–Schmidt norm (Osipov–Rokhlin–Xiao (3.54)–(3.55), proved
at (7.39)–(7.40)):
`∑ μ_n(c) = 2c/π` and `∑ |κ⁰_n(c)|² = 4`. -/
theorem hasSum_concentration {c : ℝ} (hc : 0 < c) :
    HasSum (fun n => concentration n c) (2 * c / π) ∧
      HasSum (fun n => ‖integralEigenvalue 0 n c‖ ^ 2) 4 := by
  sorry

/-- **7.3** Double orthogonality (DLMF 30.15.7–30.15.8; Osipov–Rokhlin–Xiao Theorem 7.6): the
entire factors of order zero are orthogonal on `ℝ`, with `∫_ℝ g_n² = ∫_{−1}^1 g_n² / μ_n(c)`. -/
theorem integral_angularFactor_mul_real {k n : ℕ} {c : ℝ} (hc : 0 < c) :
    Integrable (fun x : ℝ => (angularFactor 0 k (c ^ 2) x).re * (angularFactor 0 n (c ^ 2) x).re) ∧
      ∫ x : ℝ, (angularFactor 0 k (c ^ 2) x).re * (angularFactor 0 n (c ^ 2) x).re =
        if k = n then 2 / ((2 * n + 1) * concentration n c) else 0 := by
  sorry

/-! ## Sanity checks of the definitions -/

/-- Sanity check of the definition: the first odd coefficient step of the factor recurrence,
`6 g₃ = ((m + 1)(m + 2) − γ² − λ) g₁`. -/
theorem factorCoeff_three (m : ℕ) (lam c2 : ℂ) :
    factorCoeff m lam c2 1 3 = ((m + 1) * (m + 2) - c2 - lam) / 6 := by
  simp [factorCoeff]

/-- Sanity check of the definition: `A_{−R} = 0` for `R = ⌊(n − m)/2⌋` (the remark after
DLMF 30.8.4), so that the recurrence starts at `k = −R`. -/
theorem ferrersRecA_neg (m n : ℕ) (hmn : m ≤ n) (c2 : ℝ) :
    ferrersRecA m n c2 (-(((n - m) / 2 : ℕ) : ℤ)) = 0 := by
  have hnm : (n : ℝ) - m = ((n - m : ℕ) : ℝ) := by rw [Nat.cast_sub hmn]
  rcases Nat.even_or_odd' (n - m) with ⟨r, hr | hr⟩
  · have h1 : (n - m) / 2 = r := by omega
    rw [h1]
    simp only [ferrersRecA, hnm, hr]
    push_cast
    ring
  · have h1 : (n - m) / 2 = r := by omega
    rw [h1]
    simp only [ferrersRecA, hnm, hr]
    push_cast
    ring

/-! ## Library declarations consumed -/

#check @AnalyticAt.exists_analyticAt_eventually_eq_zero_iff
#check @ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector
#check @ContinuousLinearMap.isCompactOperator_of_hilbertSchmidtEnergy_ne_top
#check @HilbertBasis.mkOfOrthogonalEqBot
#check @Complex.regularizedHGFun
#check @intervalIntegral.integral_mul_deriv_eq_deriv_mul
#check @polynomialFunctions_closure_eq_top
#check @Laplacian.laplacian
#check @MeasureTheory.Lp.norm_fourier_eq
#check @HilbertBasis.hasSum_inner_mul_inner

end TauCetiRoadmap.SpecialFunctionsSpheroidal
