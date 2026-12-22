module

public import Mathlib

/-!
# Asymptotics and potential theory of orthogonal polynomials: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The README's other targets are
supporting results and corollaries of these headlines, given there in prose with their locators
or proof routes and not stated here: the lower semicontinuity of potentials, their harmonicity
off the support, their behaviour at infinity and the maximum principle for potentials (1.1); the
minimal energies of the segment, the circle and the disc and the equilibrium measure of
`[a, b]` (1.4); the finiteness, nonnegativity and quasi-everywhere vanishing of the Green
function and the Green function of `[-1, 1]` (2.1); the Ullman criterion and the Erdős–Turán
criterion on `[-1, 1]` (3.2); and the Darboux asymptotics for `x < -1` (4.2).

The conventions of the README are used throughout. The logarithmic kernel `log (1 / |z - w|)`
takes values in `EReal` and is `⊤` on the diagonal; potentials and energies are differences of
two lower Lebesgue integrals of its positive and negative parts, which is meaningful for finite
measures of bounded support, where the negative part has finite integral. The capacity of a
compact set is the transfinite diameter of ClassicalArithmeticCompletion §6.18, of which this
file carries a verbatim local copy. Orthogonal polynomials are those of
SpecialFunctionsOrthogonalPolynomialsGeneral §§2.1–2.3, the root-counting measure is that of
ZerosOfOrthogonalPolynomials §1.2, the Jacobi and Laguerre polynomials are those of LaguerreJacobi
§§1.1, 3.2, and the Bessel zeros are those of SpecialFunctionsBessel (Conventions), all as
verbatim local copies. Weak convergence of measures on a compact set is tested against continuous
functions. The definitions carry no `sorry`. The implementation namespace of the README is
`TauCeti`; the prototypes live in this roadmap's namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Set Topology Polynomial
open scoped ENNReal NNReal

namespace TauCetiRoadmap.AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials

/-! ## Local copies from other roadmaps -/

/-- Finite pair-product diameter, with the unused small indices fixed to zero.

Verbatim local copy of `SmallHeight.finiteFeketeDiameter` of the roadmap
ClassicalArithmeticCompletion, §6.18, which owns it. -/
noncomputable def finiteFeketeDiameter (K : Set ℂ) (n : ℕ) : ℝ :=
  if n < 2 then 0 else
    sSup {r : ℝ | ∃ z : Fin n → ℂ, (∀ i, z i ∈ K) ∧
      r = Real.rpow (∏ i : Fin n, ∏ j ∈ Finset.univ.filter (fun j => i < j),
        ‖z i - z j‖) (2 / ((n : ℝ) * ((n : ℝ) - 1)))}

/-- Transfinite diameter is the infimum starting with two points.

Verbatim local copy of `SmallHeight.transfiniteDiameter` of the roadmap
ClassicalArithmeticCompletion, §6.18, which owns it. -/
noncomputable def transfiniteDiameter (K : Set ℂ) : ℝ :=
  sInf (Set.range (fun n : ℕ => finiteFeketeDiameter K (n + 2)))

/-- An orthogonality measure (DLMF 18.2.4_5): every moment is finite and the support is infinite.

Verbatim local copy from the roadmap SpecialFunctionsOrthogonalPolynomialsGeneral, §2.1, which
owns it. -/
structure IsOrthogonalityMeasure (μ : Measure ℝ) : Prop where
  integrable_pow : ∀ n : ℕ, Integrable (fun x : ℝ => x ^ n) μ
  support_infinite : μ.support.Infinite

/-- The moment pairing `⟨p, q⟩ = ∫ p(x) q(x) dμ(x)`.

Verbatim local copy from the roadmap SpecialFunctionsOrthogonalPolynomialsGeneral, §2.1, which
owns it. -/
def pairing (μ : Measure ℝ) (p q : ℝ[X]) : ℝ :=
  ∫ x, p.eval x * q.eval x ∂μ

/-- The monic orthogonal polynomials, by Gram–Schmidt applied to the monomials.

Verbatim local copy from the roadmap SpecialFunctionsOrthogonalPolynomialsGeneral, §2.2, which
owns it. -/
def monic (μ : Measure ℝ) : ℕ → ℝ[X]
  | n => X ^ n - ∑ k : Fin n,
      C (pairing μ (X ^ n) (monic μ k) / pairing μ (monic μ k) (monic μ k)) * monic μ k
decreasing_by exact k.isLt

/-- `h_n` (DLMF 18.2.5).

Verbatim local copy from the roadmap SpecialFunctionsOrthogonalPolynomialsGeneral, §2.3, which
owns it. -/
def normSq (μ : Measure ℝ) (p : ℕ → ℝ[X]) (n : ℕ) : ℝ :=
  pairing μ (p n) (p n)

namespace Polynomial

/-- The root-counting measure of a real polynomial: the average of the Dirac masses at its real
roots, counted with multiplicity. It is the zero measure when there is no real root.

Verbatim local copy of `Polynomial.rootMeasure` of the roadmap ZerosOfOrthogonalPolynomials,
§1.2, which owns it. -/
def rootMeasure (p : ℝ[X]) : Measure ℝ :=
  (p.roots.card : ℝ≥0∞)⁻¹ • (p.roots.map Measure.dirac).sum

/-- The generalized Laguerre polynomial `Lₙ^{(α)}` over a `ℚ`-algebra (DLMF 18.5.12).

Verbatim local copy of `Polynomial.laguerre` of the roadmap LaguerreJacobi, §1.1, which owns
it. -/
noncomputable def laguerre {R : Type*} [CommRing R] [Algebra ℚ R] (α : R) (n : ℕ) : R[X] :=
  ∑ k ∈ Finset.range (n + 1),
    ((-1 : R) ^ k * (((1 : ℚ) / ((n - k).factorial * k.factorial)) •
      (ascPochhammer R (n - k)).smeval (α + k + 1))) • X ^ k

/-- The Jacobi polynomial `Pₙ^{(α,β)}` over a `ℚ`-algebra (DLMF 18.5.8).

Verbatim local copy of `Polynomial.jacobi` of the roadmap LaguerreJacobi, §3.2, which owns
it. -/
noncomputable def jacobi {R : Type*} [CommRing R] [Algebra ℚ R] (α β : R) (n : ℕ) : R[X] :=
  ((1 : ℚ) / 2 ^ n) • ∑ k ∈ Finset.range (n + 1),
    (((1 : ℚ) / ((n - k).factorial * k.factorial)) •
      ((ascPochhammer R (n - k)).smeval (β + k + 1) *
        (ascPochhammer R k).smeval (α + (n - k : ℕ) + 1))) • ((X - 1) ^ (n - k) * (X + 1) ^ k)

end Polynomial

namespace Real

/-- `J_ν(x)` for real `ν`, `x`: the real part of the complex value.

Verbatim local copy of `Real.besselJ` of the roadmap SpecialFunctionsBessel, Conventions, which owns
it. -/
def besselJ (ν x : ℝ) : ℝ := (Complex.besselJ ν x).re

/-- The `m`th positive zero of `f`, counting from `m = 1`: the `x > 0` with `f x = 0` such that
exactly `m − 1` zeros of `f` lie in `(0, x)`.

Verbatim local copy of `Real.positiveZero` of the roadmap SpecialFunctionsBessel, Conventions, which
owns it. -/
def positiveZero (f : ℝ → ℝ) (m : ℕ) : ℝ :=
  Classical.epsilon fun x => 0 < x ∧ f x = 0 ∧ {y | 0 < y ∧ y < x ∧ f y = 0}.ncard = m - 1

/-- `j_{ν,m}`.

Verbatim local copy of `Real.besselJZero` of the roadmap SpecialFunctionsBessel, Conventions, which
owns it. -/
def besselJZero (ν : ℝ) (m : ℕ) : ℝ := positiveZero (besselJ ν) m

end Real

open Polynomial (rootMeasure jacobi laguerre)

/-! ## Layer 1: logarithmic potentials, energy and equilibrium measures -/

/-- 1.1 The logarithmic kernel `log (1 / |z - w|)` as an extended real, `⊤` on the diagonal. -/
def logKernel (z w : ℂ) : EReal :=
  -ENNReal.log ‖z - w‖ₑ

/-- 1.1 The logarithmic potential `U^μ(z) = ∫ log (1 / |z - w|) dμ(w)`, as the difference of the
lower integrals of the positive and negative parts of the kernel. -/
def logPotential (μ : Measure ℂ) (z : ℂ) : EReal :=
  ((∫⁻ w, (logKernel z w).toENNReal ∂μ : ℝ≥0∞) : EReal) -
    ((∫⁻ w, (-logKernel z w).toENNReal ∂μ : ℝ≥0∞) : EReal)

/-- 1.1 The logarithmic energy `I(μ) = ∬ log (1 / |z - w|) dμ(z) dμ(w)`, with the same
convention; it is `⊤` for a probability measure of bounded support with an atom. -/
def logEnergy (μ : Measure ℂ) : EReal :=
  ((∫⁻ p : ℂ × ℂ, (logKernel p.1 p.2).toENNReal ∂μ.prod μ : ℝ≥0∞) : EReal) -
    ((∫⁻ p : ℂ × ℂ, (-logKernel p.1 p.2).toENNReal ∂μ.prod μ : ℝ≥0∞) : EReal)

/-- 1.2 An equilibrium measure of `K`: a probability measure carried by `K` whose logarithmic
energy is minimal among the probability measures carried by `K`. -/
structure IsEquilibriumMeasure (K : Set ℂ) (μ : Measure ℂ) : Prop where
  isProbabilityMeasure : IsProbabilityMeasure μ
  measure_compl : μ Kᶜ = 0
  logEnergy_le : ∀ ν : Measure ℂ, IsProbabilityMeasure ν → ν Kᶜ = 0 → logEnergy μ ≤ logEnergy ν

/-- 1.4 The normalized arc-length measure on the circle of centre `c` and radius `r`. -/
def circleMeasure (c : ℂ) (r : ℝ) : Measure ℂ :=
  ENNReal.ofReal (2 * Real.pi)⁻¹ • (volume.restrict (Ioc 0 (2 * Real.pi))).map (circleMap c r)

/-- 2.1 The Green function of the complement of `K` with pole at infinity, built from an
equilibrium measure `μ` of `K`: `g(z) = I(μ) - U^μ(z)`. -/
def greenFunction (μ : Measure ℂ) (z : ℂ) : EReal :=
  logEnergy μ - logPotential μ z

section Layer1

/-- 1.1 Principle of descent for potentials: for probability measures carried by a compact set
`K` and converging weakly, and points `zₙ → z`, `U^μ(z) ≤ liminf U^{μₙ}(zₙ)`. -/
theorem logPotential_le_liminf {K : Set ℂ} (hK : IsCompact K) {μs : ℕ → ProbabilityMeasure ℂ}
    {μ : ProbabilityMeasure ℂ} (hμs : ∀ n, (μs n : Measure ℂ) Kᶜ = 0)
    (hlim : Tendsto μs atTop (𝓝 μ)) {zs : ℕ → ℂ} {z : ℂ} (hz : Tendsto zs atTop (𝓝 z)) :
    logPotential μ z ≤ liminf (fun n => logPotential (μs n) (zs n)) atTop := by
  sorry

/-- 1.1 Principle of descent for the energy: `I(μ) ≤ liminf I(μₙ)`. -/
theorem logEnergy_le_liminf {K : Set ℂ} (hK : IsCompact K) {μs : ℕ → ProbabilityMeasure ℂ}
    {μ : ProbabilityMeasure ℂ} (hμs : ∀ n, (μs n : Measure ℂ) Kᶜ = 0)
    (hlim : Tendsto μs atTop (𝓝 μ)) :
    logEnergy μ ≤ liminf (fun n => logEnergy (μs n)) atTop := by
  sorry

/-- 1.1 Affine covariance of the energy: for `a ≠ 0` and a probability measure `μ` of bounded
support, the image under `z ↦ a z + b` has energy `I(μ) - log |a|`. -/
theorem logEnergy_map_affine {μ : Measure ℂ} [IsProbabilityMeasure μ]
    (hμ : Bornology.IsBounded μ.support) {a : ℂ} (ha : a ≠ 0) (b : ℂ) :
    logEnergy (μ.map fun z => a * z + b) = logEnergy μ - (Real.log ‖a‖ : EReal) := by
  sorry

/-- 1.2 Existence of an equilibrium measure for every nonempty compact set. -/
theorem exists_isEquilibriumMeasure {K : Set ℂ} (hK : IsCompact K) (hne : K.Nonempty) :
    ∃ μ : Measure ℂ, IsEquilibriumMeasure K μ := by
  sorry

/-- 1.2 The minimal energy is `-log d(K)`, with `d(K)` the transfinite diameter; it is `⊤`
exactly when `d(K) = 0`. -/
theorem IsEquilibriumMeasure.logEnergy_eq {K : Set ℂ} (hK : IsCompact K) {μ : Measure ℂ}
    (hμ : IsEquilibriumMeasure K μ) :
    logEnergy μ = -ENNReal.log (ENNReal.ofReal (transfiniteDiameter K)) := by
  sorry

/-- 1.2 Uniqueness of the equilibrium measure of a compact set of positive capacity. -/
theorem IsEquilibriumMeasure.unique {K : Set ℂ} (hK : IsCompact K)
    (hd : 0 < transfiniteDiameter K) {μ ν : Measure ℂ} (hμ : IsEquilibriumMeasure K μ)
    (hν : IsEquilibriumMeasure K ν) : μ = ν := by
  sorry

/-- 1.2 Fekete points: if each `z n` is an `(n + 2)`-point Fekete tuple of `K`, their counting
measures converge weakly to the equilibrium measure. -/
theorem tendsto_sum_fekete {K : Set ℂ} (hK : IsCompact K) (hd : 0 < transfiniteDiameter K)
    {μ : Measure ℂ} (hμ : IsEquilibriumMeasure K μ) {z : (n : ℕ) → Fin (n + 2) → ℂ}
    (hzK : ∀ n i, z n i ∈ K)
    (hz : ∀ n, Real.rpow (∏ i : Fin (n + 2), ∏ j ∈ Finset.univ.filter (fun j => i < j),
        ‖z n i - z n j‖) (2 / (((n + 2 : ℕ) : ℝ) * (((n + 2 : ℕ) : ℝ) - 1))) =
      finiteFeketeDiameter K (n + 2))
    {f : ℂ → ℝ} (hf : Continuous f) :
    Tendsto (fun n : ℕ => ((n : ℝ) + 2)⁻¹ * ∑ i, f (z n i)) atTop (𝓝 (∫ w, f w ∂μ)) := by
  sorry

/-- 1.3 Frostman, upper bound: the equilibrium potential is at most the minimal energy
everywhere in the plane. -/
theorem IsEquilibriumMeasure.logPotential_le {K : Set ℂ} (hK : IsCompact K) {μ : Measure ℂ}
    (hμ : IsEquilibriumMeasure K μ) (z : ℂ) : logPotential μ z ≤ logEnergy μ := by
  sorry

/-- 1.3 Frostman, equality quasi-everywhere on `K`: the equilibrium potential equals the minimal
energy almost everywhere for every probability measure of finite energy carried by `K`. -/
theorem IsEquilibriumMeasure.ae_logPotential_eq {K : Set ℂ} (hK : IsCompact K) {μ : Measure ℂ}
    (hμ : IsEquilibriumMeasure K μ) {ν : Measure ℂ} [IsProbabilityMeasure ν] (hνK : ν Kᶜ = 0)
    (hν : logEnergy ν ≠ ⊤) : ∀ᵐ z ∂ν, logPotential μ z = logEnergy μ := by
  sorry

/-- 1.3 Characterization: a probability measure carried by `K` whose potential is at least `M`
quasi-everywhere on `K` and at most `M` almost everywhere for itself is the equilibrium measure,
and `M` is the minimal energy. -/
theorem isEquilibriumMeasure_of_logPotential {K : Set ℂ} (hK : IsCompact K) {μ : Measure ℂ}
    [IsProbabilityMeasure μ] (hμK : μ Kᶜ = 0) {M : ℝ}
    (hge : ∀ ν : Measure ℂ, IsProbabilityMeasure ν → ν Kᶜ = 0 → logEnergy ν ≠ ⊤ →
      ∀ᵐ z ∂ν, (M : EReal) ≤ logPotential μ z)
    (hle : ∀ᵐ z ∂μ, logPotential μ z ≤ M) :
    IsEquilibriumMeasure K μ ∧ logEnergy μ = M := by
  sorry

/-- 1.4 The arcsine law `dx / (π √(1 - x²))` on `[-1, 1]` is the equilibrium measure of the
segment. -/
theorem isEquilibriumMeasure_arcsine :
    IsEquilibriumMeasure (Complex.ofReal '' Icc (-1) 1)
      ((ENNReal.ofReal Real.pi)⁻¹ • Polynomial.Chebyshev.measureT.map Complex.ofReal) := by
  sorry

/-- 1.4 The potential of the arcsine law: `U(z) = log 2 - log |z + √(z - 1) √(z + 1)|`, which is
`log 2` on `[-1, 1]`. -/
theorem logPotential_arcsine (z : ℂ) :
    logPotential ((ENNReal.ofReal Real.pi)⁻¹ • Polynomial.Chebyshev.measureT.map Complex.ofReal) z =
      ((Real.log 2 - Real.log ‖z + (z - 1) ^ (1 / 2 : ℂ) * (z + 1) ^ (1 / 2 : ℂ)‖ : ℝ) :
        EReal) := by
  sorry

/-- 1.4 The normalized arc measure of a circle of positive radius is the equilibrium measure of
the circle and of the closed disc, and its potential is `-log max(|z - c|, r)`. -/
theorem isEquilibriumMeasure_circleMeasure (c : ℂ) {r : ℝ} (hr : 0 < r) :
    IsEquilibriumMeasure (Metric.sphere c r) (circleMeasure c r) ∧
      IsEquilibriumMeasure (Metric.closedBall c r) (circleMeasure c r) ∧
      ∀ z, logPotential (circleMeasure c r) z = ((-Real.log (max ‖z - c‖ r) : ℝ) : EReal) := by
  sorry

end Layer1

/-! ## Layer 2: the Green function and the Bernstein–Walsh inequality on `[-1, 1]` -/

section Layer2

/-- 2.1 The Green function is harmonic off `K`. -/
theorem harmonicOnNhd_greenFunction {K : Set ℂ} (hK : IsCompact K)
    (hd : 0 < transfiniteDiameter K) {μ : Measure ℂ} (hμ : IsEquilibriumMeasure K μ) :
    InnerProductSpace.HarmonicOnNhd (fun z => (greenFunction μ z).toReal) Kᶜ := by
  sorry

/-- 2.1 At infinity, `g(z) = log |z| - log d(K) + o(1)`. -/
theorem tendsto_greenFunction_sub_log {K : Set ℂ} (hK : IsCompact K)
    (hd : 0 < transfiniteDiameter K) {μ : Measure ℂ} (hμ : IsEquilibriumMeasure K μ) :
    Tendsto (fun z => (greenFunction μ z).toReal - Real.log ‖z‖) (Bornology.cobounded ℂ)
      (𝓝 (-Real.log (transfiniteDiameter K))) := by
  sorry

/-- 2.2 Bernstein–Walsh on `[-1, 1]`: `|p(z)| ≤ ‖p‖_{[-1,1]} |z + √(z - 1) √(z + 1)|^{deg p}`
for every complex polynomial `p` and every `z ∈ ℂ`. -/
theorem norm_eval_le_mul_norm_joukowski_pow (p : ℂ[X]) (z : ℂ) :
    ‖p.eval z‖ ≤ (⨆ x : Icc (-1 : ℝ) 1, ‖p.eval (x : ℂ)‖) *
      ‖z + (z - 1) ^ (1 / 2 : ℂ) * (z + 1) ^ (1 / 2 : ℂ)‖ ^ p.natDegree := by
  sorry

end Layer2

/-! ## Layer 3: nth-root asymptotics of orthogonal polynomials -/

/-- 3.1 The minimal-carrier capacity `c_μ`, in its inner-capacity form: the infimum over Borel
carriers `C ⊆ supp μ` of the inner capacity of `C`, the supremum of `d(L)` over compact
`L ⊆ C`. -/
def minimalCarrierCapacity (μ : Measure ℝ) : ℝ≥0∞ :=
  ⨅ (C : Set ℝ) (_ : MeasurableSet C) (_ : C ⊆ μ.support) (_ : μ Cᶜ = 0),
    ⨆ (L : Set ℝ) (_ : IsCompact L) (_ : L ⊆ C),
      ENNReal.ofReal (transfiniteDiameter (Complex.ofReal '' L))

/-- 3.2 Regular nth-root asymptotics: `‖Pₙ‖^{1/n} → d(supp μ)` for the monic orthogonal
polynomials `Pₙ`, that is `γₙ^{1/n} → 1 / cap(supp μ)` for their orthonormal leading
coefficients. -/
def HasRegularNthRootAsymptotics (μ : Measure ℝ) : Prop :=
  Tendsto (fun n : ℕ => Real.sqrt (normSq μ (monic μ) n) ^ (1 / (n : ℝ))) atTop
    (𝓝 (transfiniteDiameter (Complex.ofReal '' μ.support)))

section Layer3

/-- 3.1 `c_μ ≤ liminf ‖Pₙ‖^{1/n} ≤ limsup ‖Pₙ‖^{1/n} ≤ d(supp μ)`. -/
theorem minimalCarrierCapacity_le_liminf_and_limsup_le {μ : Measure ℝ}
    (hμ : IsOrthogonalityMeasure μ) (hS : IsCompact μ.support) :
    minimalCarrierCapacity μ ≤
        liminf (fun n : ℕ =>
          ENNReal.ofReal (Real.sqrt (normSq μ (monic μ) n) ^ (1 / (n : ℝ)))) atTop ∧
      limsup (fun n : ℕ =>
          ENNReal.ofReal (Real.sqrt (normSq μ (monic μ) n) ^ (1 / (n : ℝ)))) atTop ≤
        ENNReal.ofReal (transfiniteDiameter (Complex.ofReal '' μ.support)) := by
  sorry

/-- 3.2 Erdős–Turán criterion: a measure whose density with respect to the equilibrium measure
of its support is positive almost everywhere is regular. -/
theorem hasRegularNthRootAsymptotics_of_ae_rnDeriv_pos {μ : Measure ℝ}
    (hμ : IsOrthogonalityMeasure μ) (hS : IsCompact μ.support) {ω : Measure ℂ}
    (hω : IsEquilibriumMeasure (Complex.ofReal '' μ.support) ω)
    (hpos : ∀ᵐ z ∂ω, 0 < (μ.map Complex.ofReal).rnDeriv ω z) : HasRegularNthRootAsymptotics μ := by
  sorry

/-- 3.3 Zeros of real-rooted monic polynomials of asymptotically minimal sup norm on `[-1, 1]`
are distributed by the arcsine law. -/
theorem tendsto_integral_rootMeasure_of_limsup_le {p : ℕ → ℝ[X]} (hmon : ∀ n, (p n).Monic)
    (hdeg : ∀ n, (p n).natDegree = n) (hcard : ∀ n, (p n).roots.card = n)
    (hroots : ∀ n, ∀ x ∈ (p n).roots, x ∈ Icc (-1 : ℝ) 1)
    (hnorm : limsup (fun n : ℕ =>
        ENNReal.ofReal ((⨆ x : Icc (-1 : ℝ) 1, |(p n).eval (x : ℝ)|) ^ (1 / (n : ℝ)))) atTop ≤
      ENNReal.ofReal (1 / 2))
    {f : ℝ → ℝ} (hf : Continuous f) :
    Tendsto (fun n : ℕ => ∫ x, f x ∂rootMeasure (p n)) atTop
      (𝓝 (Real.pi⁻¹ * ∫ x, f x ∂Polynomial.Chebyshev.measureT)) := by
  sorry

end Layer3

/-! ## Layer 4: classical asymptotics of Jacobi and Laguerre polynomials -/

section Layer4

/-- 4.1 The generating function of the Jacobi polynomials near `t = 0`:
`∑ Pₙ^{(α,β)}(x) tⁿ = 2^{α+β} R⁻¹ (1 - t + R)^{-α} (1 + t + R)^{-β}`, `R = √(1 - 2xt + t²)`. -/
theorem hasSum_jacobi_generatingFunction (α β : ℂ) (x : ℂ) :
    ∃ ε > (0 : ℝ), ∀ t : ℂ, ‖t‖ < ε →
      HasSum (fun n : ℕ => (jacobi α β n).eval x * t ^ n)
        ((2 : ℂ) ^ (α + β) * ((1 - 2 * x * t + t ^ 2) ^ (1 / 2 : ℂ))⁻¹ *
          (1 - t + (1 - 2 * x * t + t ^ 2) ^ (1 / 2 : ℂ)) ^ (-α) *
          (1 + t + (1 - 2 * x * t + t ^ 2) ^ (1 / 2 : ℂ)) ^ (-β)) := by
  sorry

/-- 4.2 Darboux asymptotics inside `(-1, 1)`:
`√n Pₙ^{(α,β)}(cos θ) - k(θ) cos(Nθ + γ) → 0` for `0 < θ < π`, with `N = n + (α + β + 1)/2`,
`γ = -(α + 1/2)π/2` and `k(θ) = π^{-1/2} sin(θ/2)^{-α-1/2} cos(θ/2)^{-β-1/2}`. -/
theorem tendsto_jacobi_cos_darboux (α β : ℝ) {θ : ℝ} (hθ : θ ∈ Ioo 0 Real.pi) :
    Tendsto (fun n : ℕ => Real.sqrt n * (jacobi α β n).eval (Real.cos θ) -
        Real.sqrt Real.pi⁻¹ * Real.sin (θ / 2) ^ (-α - 1 / 2) * Real.cos (θ / 2) ^ (-β - 1 / 2) *
          Real.cos ((n + (α + β + 1) / 2) * θ - (α + 1 / 2) * Real.pi / 2))
      atTop (𝓝 0) := by
  sorry

/-- 4.2 Darboux asymptotics off `(-∞, 1]`: `Pₙ^{(α,β)}(x)` divided by
`(x-1)^{-α/2} (x+1)^{-β/2} ((x+1)^{1/2} + (x-1)^{1/2})^{α+β} (x-1)^{-1/4} (x+1)^{-1/4}
w^{n+1/2} / √(2πn)`, with `w = x + (x-1)^{1/2} (x+1)^{1/2}`, tends to `1`. -/
theorem tendsto_jacobi_div_darboux (α β : ℝ) {x : ℂ} (hx : x - 1 ∈ Complex.slitPlane) :
    Tendsto (fun n : ℕ => (jacobi (α : ℂ) (β : ℂ) n).eval x /
        ((x - 1) ^ (-(α : ℂ) / 2) * (x + 1) ^ (-(β : ℂ) / 2) *
          ((x + 1) ^ (1 / 2 : ℂ) + (x - 1) ^ (1 / 2 : ℂ)) ^ ((α : ℂ) + β) *
          (x - 1) ^ (-1 / 4 : ℂ) * (x + 1) ^ (-1 / 4 : ℂ) *
          (x + (x - 1) ^ (1 / 2 : ℂ) * (x + 1) ^ (1 / 2 : ℂ)) ^ ((n : ℂ) + 1 / 2) /
          (Real.sqrt (2 * Real.pi * n) : ℂ)))
      atTop (𝓝 1) := by
  sorry

/-- 4.3 Mehler–Heine for Jacobi polynomials:
`n^{-α} Pₙ^{(α,β)}(cos(z/n)) → (z/2)^{-α} J_α(z) = ₀F̃₁(; α + 1; -z²/4)` locally uniformly
on `ℂ`. -/
theorem tendstoLocallyUniformly_jacobi_mehlerHeine (α β : ℝ) :
    TendstoLocallyUniformly
      (fun (n : ℕ) (z : ℂ) =>
        (n : ℂ) ^ (-(α : ℂ)) * (jacobi (α : ℂ) (β : ℂ) n).eval (Complex.cos (z / n)))
      (fun z => Complex.regularizedHGFun 0 {(α : ℂ) + 1} (-(z / 2) ^ 2)) atTop := by
  sorry

/-- 4.3 Mehler–Heine for Laguerre polynomials:
`n^{-α} Lₙ^{(α)}(z/n) → z^{-α/2} J_α(2√z) = ₀F̃₁(; α + 1; -z)` locally uniformly on `ℂ`. -/
theorem tendstoLocallyUniformly_laguerre_mehlerHeine (α : ℝ) :
    TendstoLocallyUniformly
      (fun (n : ℕ) (z : ℂ) => (n : ℂ) ^ (-(α : ℂ)) * (laguerre (α : ℂ) n).eval (z / n))
      (fun z => Complex.regularizedHGFun 0 {(α : ℂ) + 1} (-z)) atTop := by
  sorry

/-- 4.4 The largest zeros of the Jacobi polynomials: with `x_{n,k} = cos θ_{n,k}` the `k`th
largest zero of `Pₙ^{(α,β)}`, `n θ_{n,k} → j_{α,k}` for `α, β > -1` and `k ≥ 1`. -/
theorem tendsto_mul_arccos_jacobi_root {α β : ℝ} (hα : -1 < α) (hβ : -1 < β) {k : ℕ}
    (hk : 1 ≤ k) :
    Tendsto (fun n : ℕ =>
        (n : ℝ) * Real.arccos (((jacobi α β n).roots.sort (· ≤ ·)).getD (n - k) 0))
      atTop (𝓝 (Real.besselJZero α k)) := by
  sorry

end Layer4

/-! ## Library declarations named in the README -/

-- Mathlib API used by the proof routes.
#check @EReal.toENNReal
#check @HarmonicAt.analyticAt
#check @AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero
#check @InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq
#check @Complex.eqOn_of_isPreconnected_of_isMaxOn_norm
#check @MeasureTheory.lintegral_iSup
#check @isCompact_closure_of_isTightMeasureSet
#check @IsCompact.exists_isMaxOn
#check @Polynomial.Chebyshev.integral_measureT_eq_integral_cos
#check @circleAverage_log_norm_sub_const_eq_posLog
#check @MeasureTheory.Measure.rnDeriv
#check @Complex.besselJ_def
#check @tendsto_tsum_of_dominated_convergence
#check @TendstoLocallyUniformlyOn.deriv
#check @intermediate_value_Icc

end TauCetiRoadmap.AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials
