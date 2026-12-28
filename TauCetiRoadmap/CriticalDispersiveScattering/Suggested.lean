module

public import Mathlib

/-!
# Profile decompositions and scattering for critical dispersive equations: target signatures

The roadmap is `README.md`, and this file is not the roadmap. It states the headline theorems of the
README's summary against the pinned Mathlib, each with `sorry`, with the definitions their
statements need, except the parts listed at the end of this note. Everything else the roadmap
plans, including every API bullet and every check, lives in the README.

* `E` is a real inner product space of dimension `d = finrank ℝ E`, with Lebesgue measure.
  Functions of `x` are elements of `L²(E; ℂ)`; `kineticEnergy f` is `‖∇f‖₂²`, computed through the
  Fourier transform on `L²`, so `kineticEnergy f ≠ ⊤` says that `f ∈ H¹`.
* `IsNLSSolutionOn μ α I u` says that `u` is a weak solution of `i∂ₜu + Δu = μ|u|^α u` on an
  interval `I ∋ 0`, continuous into `L²`, with the Strichartz integrability of
  NonlinearSchrodingerEquations on compact parts of `I`. `IsH1SolutionOn` adds continuity of the
  kinetic energy. `μ = 1` is the defocusing sign and `μ = -1` the focusing one.
* `IsWaveSolutionOn μ I u v` says that `(u, v)` is a weak solution of
  `∂ₜ²u − Δu + μ|u|^{4/(d−2)}u = 0` with `∂ₜu = v`, with `u` continuous in `Ḣ¹`, `v` continuous in
  `L²`, and `u` in `L^{2(d+1)/(d−2)}` on compact parts of `I`.
* Scattering is stated through the profiles in Fourier variables: `fourierProfile` for the
  Schrödinger equation, `waveProfile` for the wave equation.
* The thresholds are `W(x) = (1 + |x|²/(d(d − 2)))^{−(d−2)/2}` (`groundStateW`) and, on `ℝ³`, the
  positive radial solution `Q` of `−ΔQ + Q = Q³` (`IsCubicGroundState`).
* Statements are for data in `L²`: data in `Ḣ¹ ∖ L²` are treated in the README only.

Stated here:
* `kineticEnergyW_eq` and `integral_rpow_mul_kineticEnergyW_le`: the identities for `W` and the
  sharp Sobolev inequality;
* `exists_isH1SolutionOn_scattersInH1_of_energy_lt` and
  `exists_le_of_energy_lt_of_lt_kineticEnergy`: the radial energy-critical Schrödinger equation
  below `W`;
* `exists_isWaveSolutionOn_scattersInEnergySpace_of_waveEnergy_lt` and
  `exists_le_of_waveEnergy_lt_of_lt_kineticEnergy`: the energy-critical wave equation below `W`;
* `exists_isH1SolutionOn_scattersInH1_of_mass_mul_energy_lt` and
  `exists_le_of_mass_mul_energy_lt_of_lt_kineticEnergy`: the focusing cubic equation on `ℝ³`
  below and above `Q`;
* `exists_isH1SolutionOn_not_scattersInH1_of_isCubicGroundState` and
  `exists_ae_eq_groundStateW_not_scatters`: solutions on the thresholds that do not scatter,
  `e^{it}Q`, and `W` and `(W, 0)` for `d = 5`;
* `lintegral_rpow_four_le_of_defocusing`, `exists_isH1SolutionOn_scattersInH1_of_defocusing`,
  `exists_isNLSSolutionOn_scattersInSobolev` (§10.4, `4/5 < s < 1`) and
  `exists_isNLSSolutionOn_scattersInSobolev_of_five_div_seven_lt` (§11.4, `5/7 < s < 1`): the
  interaction Morawetz estimate and the defocusing theorems on `ℝ³`.

Stated in the README only:
* the bounds `M(δ₀)` of §9.1 and §9.2, which depend only on `d` and `δ₀`, and their degeneration
  at the thresholds (§9.4): the theorems here state the qualitative part, a finite space-time
  norm;
* the solutions `W` and `(W, 0)` of §9.4 for `d = 3, 4`, and the blow-up of §9.1 for data in
  `Ḣ¹ ∖ L²`: `W ∉ L²` for `d = 3, 4`, and these data are not elements of `L²`.
-/

@[expose] public section

open MeasureTheory Real FourierTransform Module Set Filter Topology
open scoped ENNReal NNReal InnerProductSpace SchwartzMap FourierTransform Laplacian

noncomputable section

namespace TauCetiRoadmap.CriticalDispersiveScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- The **power nonlinearity** `μ |z|^α z`. -/
def powerNonlinearity (μ α : ℝ) (z : ℂ) : ℂ :=
  ((μ * ‖z‖ ^ α : ℝ) : ℂ) * z

variable (E) in
/-- The **Strichartz time exponent** `q = 4(α + 2)/(dα)` of the space exponent `α + 2`. -/
def strichartzExponent (α : ℝ) : ℝ :=
  4 * (α + 2) / (finrank ℝ E * α)

variable (E) in
/-- The **energy-critical power** `4/(d - 2)`. -/
def energyCriticalPower : ℝ :=
  4 / (finrank ℝ E - 2)

variable (E) in
/-- The **critical Sobolev exponent** `2* = 2d/(d - 2)`. -/
def sobolevExponent : ℝ :=
  2 * finrank ℝ E / (finrank ℝ E - 2)

/-- `u` is a weak solution of `i∂ₜu + Δu = μ|u|^α u` on an interval `I ∋ 0`: continuous into
`L²`, in `L^q L^{α+2}` on compact parts of `I` with `q = strichartzExponent E α`, and satisfying
the weak form of the equation against Schwartz functions. -/
def IsNLSSolutionOn (μ α : ℝ) (I : Set ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  ContinuousOn u I ∧
  (∀ a ∈ I, ∀ b ∈ I, ∫⁻ t in Icc a b, (∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ (α + 2)) ^
      (strichartzExponent E α / (α + 2)) < ⊤) ∧
  ∀ φ : 𝓢(E, ℂ), ∀ t ∈ I,
    ⟪φ.toLp 2, u t⟫_ℂ = ⟪φ.toLp 2, u 0⟫_ℂ + Complex.I *
      ((∫ s in (0 : ℝ)..t, ⟪(Δ φ).toLp 2, u s⟫_ℂ) -
        ∫ s in (0 : ℝ)..t, ∫ x, (starRingEnd ℂ) (φ x) * powerNonlinearity μ α ((u s : E → ℂ) x))

/-- The **mass** `‖f‖₂²`. -/
def mass (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ‖f‖ ^ 2

/-- The **kinetic energy** `‖∇f‖₂² = ∫ (2π|ξ|)²|𝓕f(ξ)|² dξ ∈ [0, ∞]`. -/
def kineticEnergy (f : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((2 * π * ‖ξ‖) ^ 2) *
    ‖((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2

/-- `‖D^{1/2} f‖₂² = ∫ 2π|ξ||𝓕f(ξ)|² dξ ∈ [0, ∞]`. -/
def halfDerivNormSq (f : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal (2 * π * ‖ξ‖) *
    ‖((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2

/-- The **potential term** `∫|f|^{α+2}`. -/
def potentialEnergy (α : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ∫ x, ‖(f : E → ℂ) x‖ ^ (α + 2)

/-- The **energy** `½‖∇f‖₂² + μ/(α + 2) ∫|f|^{α+2}`. -/
def energy (μ α : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  (kineticEnergy f).toReal / 2 + μ / (α + 2) * potentialEnergy α f

/-- The squared `Hˢ` norm `∫ (1 + |ξ|²)^s |𝓕f(ξ)|² dξ`. -/
def sobolevNormSq (s : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((1 + ‖ξ‖ ^ 2) ^ s) *
    ‖((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2

/-- The Fourier transform of the profile `e^{−itΔ}f`, `e^{4π²it|ξ|²}𝓕f(ξ)`. -/
def fourierProfile (t : ℝ) (f : Lp ℂ 2 (volume : Measure E)) (ξ : E) : ℂ :=
  Complex.exp (((4 * π ^ 2 * t * ‖ξ‖ ^ 2 : ℝ) : ℂ) * Complex.I) *
    ((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ

/-- `u` is an `H¹` solution on `I`: a solution whose kinetic energy is finite and continuous
on `I`. -/
def IsH1SolutionOn (μ α : ℝ) (I : Set ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  IsNLSSolutionOn μ α I u ∧ (∀ t ∈ I, kineticEnergy (u t) ≠ ⊤) ∧
    ContinuousOn (fun t ↦ kineticEnergy (u t)) I

/-- `u` scatters in `H¹` along `l`: there is `g ∈ H¹` with `‖e^{−itΔ}u(t) − g‖_{H¹} → 0`. -/
def ScattersInH1 (l : Filter ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  ∃ g : Lp ℂ 2 (volume : Measure E), kineticEnergy g ≠ ⊤ ∧
    Tendsto (fun t ↦ ∫⁻ ξ, ENNReal.ofReal (1 + (2 * π * ‖ξ‖) ^ 2) *
      ‖fourierProfile t (u t) ξ - ((𝓕 g : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2) l (𝓝 0)

/-- `u` scatters in `Hˢ` along `l`: there is `g ∈ Hˢ` with `‖e^{−itΔ}u(t) − g‖_{Hˢ} → 0`. -/
def ScattersInSobolev (s : ℝ) (l : Filter ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  ∃ g : Lp ℂ 2 (volume : Measure E), sobolevNormSq s g ≠ ⊤ ∧
    Tendsto (fun t ↦ ∫⁻ ξ, ENNReal.ofReal ((1 + ‖ξ‖ ^ 2) ^ s) *
      ‖fourierProfile t (u t) ξ - ((𝓕 g : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2) l (𝓝 0)

/-- `f` agrees almost everywhere with a radial function. -/
def IsRadialL2 (f : Lp ℂ 2 (volume : Measure E)) : Prop :=
  ∃ g : E → ℂ, Function.IsRadial g ∧ (f : E → ℂ) =ᵐ[volume] g

/-- The space-time integral `∫_I ∫ |u(t, x)|^p dx dt`. -/
def spaceTimeIntegral (p : ℝ) (I : Set ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ t in I, ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ p

variable (E) in
/-- The ground state `W(x) = (1 + |x|²/(d(d − 2)))^{−(d−2)/2}` of `−ΔW = W^{(d+2)/(d−2)}`. -/
def groundStateW (x : E) : ℝ :=
  (1 + ‖x‖ ^ 2 / (finrank ℝ E * (finrank ℝ E - 2))) ^ (-((finrank ℝ E : ℝ) - 2) / 2)

variable (E) in
/-- `‖∇W‖₂²`. -/
def kineticEnergyW : ℝ :=
  ∫ x, ‖fderiv ℝ (groundStateW E) x‖ ^ 2

variable (E) in
/-- The energy `E(W) = ½‖∇W‖₂² − ‖W‖_{2*}^{2*}/2*` of the focusing equation. -/
def energyW : ℝ :=
  kineticEnergyW E / 2 - (∫ x, groundStateW E x ^ sobolevExponent E) / sobolevExponent E

/-- The identities for `W`: `‖∇W‖₂² = ‖W‖_{2*}^{2*} = (d(d − 2)/4)^{d/2}|S^d|` and
`E(W) = ‖∇W‖₂²/d`. -/
theorem kineticEnergyW_eq (hd : 3 ≤ finrank ℝ E) :
    kineticEnergyW E = ∫ x, groundStateW E x ^ sobolevExponent E ∧
      kineticEnergyW E = ((finrank ℝ E : ℝ) * (finrank ℝ E - 2) / 4) ^ ((finrank ℝ E : ℝ) / 2) *
        (2 * π ^ (((finrank ℝ E : ℝ) + 1) / 2) / Real.Gamma (((finrank ℝ E : ℝ) + 1) / 2)) ∧
      energyW E = kineticEnergyW E / finrank ℝ E := by
  sorry

/-- **The sharp Sobolev inequality** for complex functions in `H¹`, with `W` extremal. -/
theorem integral_rpow_mul_kineticEnergyW_le (hd : 3 ≤ finrank ℝ E)
    {f : Lp ℂ 2 (volume : Measure E)} (hf : kineticEnergy f ≠ ⊤) :
    (∫ x, ‖(f : E → ℂ) x‖ ^ sobolevExponent E) ^ (2 / sobolevExponent E) * kineticEnergyW E ≤
      (∫ x, groundStateW E x ^ sobolevExponent E) ^ (2 / sobolevExponent E) *
        (kineticEnergy f).toReal := by
  sorry

/-- **Kenig–Merle**: a radial datum in `H¹` with `E(u₀) < E(W)` and `‖∇u₀‖₂ < ‖∇W‖₂` has a global
solution of the focusing energy-critical equation, with finite `L^{2(d+2)/(d−2)}` norm, that
scatters in `H¹` in both directions. -/
theorem exists_isH1SolutionOn_scattersInH1_of_energy_lt (hd₃ : 3 ≤ finrank ℝ E)
    (hd₅ : finrank ℝ E ≤ 5) {u₀ : Lp ℂ 2 (volume : Measure E)} (hk : kineticEnergy u₀ ≠ ⊤)
    (hrad : IsRadialL2 u₀) (hE : energy (-1) (energyCriticalPower E) u₀ < energyW E)
    (hK : (kineticEnergy u₀).toReal < kineticEnergyW E) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧
      IsH1SolutionOn (-1) (energyCriticalPower E) univ u ∧
      spaceTimeIntegral (2 * (finrank ℝ E + 2) / (finrank ℝ E - 2)) univ u < ⊤ ∧
      ScattersInH1 atTop u ∧ ScattersInH1 atBot u := by
  sorry

/-- **Kenig–Merle**: a radial datum in `H¹` with `E(u₀) < E(W)` and `‖∇u₀‖₂ > ‖∇W‖₂` has no
`H¹` solution beyond a finite time in either direction. -/
theorem exists_le_of_energy_lt_of_lt_kineticEnergy (hd₃ : 3 ≤ finrank ℝ E)
    (hd₅ : finrank ℝ E ≤ 5) {u₀ : Lp ℂ 2 (volume : Measure E)} (hk : kineticEnergy u₀ ≠ ⊤)
    (hrad : IsRadialL2 u₀) (hE : energy (-1) (energyCriticalPower E) u₀ < energyW E)
    (hK : kineticEnergyW E < (kineticEnergy u₀).toReal) :
    ∃ T₀ > 0, ∀ (T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)), u 0 = u₀ →
      (IsH1SolutionOn (-1) (energyCriticalPower E) (Ico 0 T) u ∨
        IsH1SolutionOn (-1) (energyCriticalPower E) (Ioc (-T) 0) u) → T ≤ T₀ := by
  sorry

/-- **The interaction Morawetz estimate** on `ℝ³` for defocusing powers `0 < α < 4`. -/
theorem lintegral_rpow_four_le_of_defocusing (hd : finrank ℝ E = 3) {α : ℝ} (hα : 0 < α)
    (hα₄ : α < 4) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (a b : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)), a ≤ 0 → 0 ≤ b →
      IsH1SolutionOn 1 α (Icc a b) u →
        spaceTimeIntegral 4 (Icc a b) u ≤
          C * ‖u 0‖ₑ ^ 2 * ⨆ t ∈ Icc a b, halfDerivNormSq (u t) := by
  sorry

/-- Global existence and scattering in `H¹` on `ℝ³` for defocusing powers `4/3 < α < 4`. -/
theorem exists_isH1SolutionOn_scattersInH1_of_defocusing (hd : finrank ℝ E = 3) {α : ℝ}
    (hα : 4 / 3 < α) (hα₄ : α < 4) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hk : kineticEnergy u₀ ≠ ⊤) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ IsH1SolutionOn 1 α univ u ∧
      ScattersInH1 atTop u ∧ ScattersInH1 atBot u := by
  sorry

/-- **Colliander–Keel–Staffilani–Takaoka–Tao**: for `4/5 < s < 1`, every datum in `Hˢ(ℝ³)` has a
global solution of the defocusing cubic equation that stays in `Hˢ` and scatters in `Hˢ`. -/
theorem exists_isNLSSolutionOn_scattersInSobolev (hd : finrank ℝ E = 3) {s : ℝ}
    (hs : 4 / 5 < s) (hs₁ : s < 1) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hu₀ : sobolevNormSq s u₀ ≠ ⊤) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ IsNLSSolutionOn 1 2 univ u ∧
      (∀ t, sobolevNormSq s (u t) ≠ ⊤) ∧ Continuous (fun t ↦ (sobolevNormSq s (u t)).toReal) ∧
      ScattersInSobolev s atTop u ∧ ScattersInSobolev s atBot u := by
  sorry

/-- **Dodson**: for `5/7 < s < 1`, every datum in `Hˢ(ℝ³)` has a global solution of the defocusing
cubic equation that stays in `Hˢ` and scatters in `Hˢ`. -/
theorem exists_isNLSSolutionOn_scattersInSobolev_of_five_div_seven_lt (hd : finrank ℝ E = 3)
    {s : ℝ} (hs : 5 / 7 < s) (hs₁ : s < 1) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hu₀ : sobolevNormSq s u₀ ≠ ⊤) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ IsNLSSolutionOn 1 2 univ u ∧
      (∀ t, sobolevNormSq s (u t) ≠ ⊤) ∧ Continuous (fun t ↦ (sobolevNormSq s (u t)).toReal) ∧
      ScattersInSobolev s atTop u ∧ ScattersInSobolev s atBot u := by
  sorry

/-- `Q` is a positive radial `C²` solution of `−ΔQ + Q = Q³` that tends to `0` at infinity. -/
def IsCubicGroundState (Q : E → ℝ) : Prop :=
  ContDiff ℝ 2 Q ∧ (∀ x, 0 < Q x) ∧ Function.IsRadial Q ∧ Tendsto Q (cocompact E) (𝓝 0) ∧
    ∀ x, -(Δ Q) x + Q x = Q x ^ 3

/-- The mass `‖Q‖₂²`. -/
def massQ (Q : E → ℝ) : ℝ :=
  ∫ x, Q x ^ 2

/-- `‖∇Q‖₂²`. -/
def kineticEnergyQ (Q : E → ℝ) : ℝ :=
  ∫ x, ‖fderiv ℝ Q x‖ ^ 2

/-- The energy `E(Q) = ½‖∇Q‖₂² − ¼∫Q⁴` of the focusing cubic equation. -/
def energyQ (Q : E → ℝ) : ℝ :=
  kineticEnergyQ Q / 2 - (∫ x, Q x ^ 4) / 4

/-- **Holmer–Roudenko and Duyckaerts–Holmer–Roudenko**: a datum in `H¹(ℝ³)` with
`M(u₀)E(u₀) < M(Q)E(Q)` and `M(u₀)‖∇u₀‖₂² < M(Q)‖∇Q‖₂²` has a global solution of the focusing cubic
equation, with finite `L⁵` norm, that scatters in `H¹` in both directions. -/
theorem exists_isH1SolutionOn_scattersInH1_of_mass_mul_energy_lt (hd : finrank ℝ E = 3)
    {Q : E → ℝ} (hQ : IsCubicGroundState Q) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hk : kineticEnergy u₀ ≠ ⊤) (hE : mass u₀ * energy (-1) 2 u₀ < massQ Q * energyQ Q)
    (hK : mass u₀ * (kineticEnergy u₀).toReal < massQ Q * kineticEnergyQ Q) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧ IsH1SolutionOn (-1) 2 univ u ∧
      spaceTimeIntegral 5 univ u < ⊤ ∧ ScattersInH1 atTop u ∧ ScattersInH1 atBot u := by
  sorry

/-- **Holmer–Roudenko**: a datum in `H¹(ℝ³)` that is radial or has finite variance, with
`M(u₀)E(u₀) < M(Q)E(Q)` and `M(u₀)‖∇u₀‖₂² > M(Q)‖∇Q‖₂²`, has no `H¹` solution of the focusing
cubic equation beyond a finite time in either direction. -/
theorem exists_le_of_mass_mul_energy_lt_of_lt_kineticEnergy (hd : finrank ℝ E = 3)
    {Q : E → ℝ} (hQ : IsCubicGroundState Q) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hk : kineticEnergy u₀ ≠ ⊤)
    (hu₀ : IsRadialL2 u₀ ∨ ∫⁻ x, ‖x‖ₑ ^ 2 * ‖(u₀ : E → ℂ) x‖ₑ ^ 2 ≠ ⊤)
    (hE : mass u₀ * energy (-1) 2 u₀ < massQ Q * energyQ Q)
    (hK : massQ Q * kineticEnergyQ Q < mass u₀ * (kineticEnergy u₀).toReal) :
    ∃ T₀ > 0, ∀ (T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)), u 0 = u₀ →
      (IsH1SolutionOn (-1) 2 (Ico 0 T) u ∨ IsH1SolutionOn (-1) 2 (Ioc (-T) 0) u) → T ≤ T₀ := by
  sorry

/-- **Sharpness for the cubic equation**: `e^{it}Q` is a global `H¹` solution on the threshold,
with infinite `L⁵` norm on `[0, ∞)` and on `(−∞, 0]`, that scatters in neither direction. -/
theorem exists_isH1SolutionOn_not_scattersInH1_of_isCubicGroundState (hd : finrank ℝ E = 3)
    {Q : E → ℝ} (hQ : IsCubicGroundState Q) :
    ∃ q : Lp ℂ 2 (volume : Measure E), (q : E → ℂ) =ᵐ[volume] (fun x ↦ (Q x : ℂ)) ∧
      ∀ u : ℝ → Lp ℂ 2 (volume : Measure E),
        (∀ t, u t = Complex.exp ((t : ℂ) * Complex.I) • q) →
        IsH1SolutionOn (-1) 2 univ u ∧ spaceTimeIntegral 5 (Ici 0) u = ⊤ ∧
          spaceTimeIntegral 5 (Iic 0) u = ⊤ ∧ ¬ ScattersInH1 atTop u ∧ ¬ ScattersInH1 atBot u := by
  sorry

variable (E) in
/-- The exponent `2(d + 1)/(d − 2)` of the space-time norm of SemilinearWaveEquations. -/
def waveStrichartzExponent : ℝ :=
  2 * (finrank ℝ E + 1) / (finrank ℝ E - 2)

/-- `(u, v)` is an energy solution of `∂ₜ²u − Δu + μ|u|^{4/(d−2)}u = 0` on an interval `I ∋ 0`,
with `∂ₜu = v`. -/
def IsWaveSolutionOn (μ : ℝ) (I : Set ℝ) (u v : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  (∀ t ∈ I, HasDerivWithinAt u (v t) I t) ∧ ContinuousOn v I ∧
  (∀ t ∈ I, kineticEnergy (u t) ≠ ⊤) ∧ ContinuousOn (fun t ↦ (kineticEnergy (u t)).toReal) I ∧
  (∀ a ∈ I, ∀ b ∈ I,
    ∫⁻ t in Icc a b, ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ waveStrichartzExponent E < ⊤) ∧
  ∀ φ : 𝓢(E, ℂ), ∀ t ∈ I,
    ⟪φ.toLp 2, v t⟫_ℂ = ⟪φ.toLp 2, v 0⟫_ℂ +
      ∫ s in (0 : ℝ)..t, (⟪(Δ φ).toLp 2, u s⟫_ℂ -
        ∫ x, (starRingEnd ℂ) (φ x) *
          powerNonlinearity μ (energyCriticalPower E) ((u s : E → ℂ) x))

/-- The energy `½‖g‖₂² + ½‖∇f‖₂² + μ(d − 2)/(2d) ∫|f|^{2*}` of data `(f, g)`. -/
def waveEnergy (μ : ℝ) (f g : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ‖g‖ ^ 2 / 2 + energy μ (energyCriticalPower E) f

/-- The scattering profiles `e^{2πist|ξ|}(2π|ξ|𝓕f(ξ) + is𝓕g(ξ))`, `s = ±1`, of
SemilinearWaveEquations. -/
def waveProfile (s t : ℝ) (f g : Lp ℂ 2 (volume : Measure E)) (ξ : E) : ℂ :=
  Complex.exp ((s * (2 * π * t * ‖ξ‖) : ℝ) * Complex.I) *
    (((2 * π * ‖ξ‖ : ℝ) : ℂ) * ((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ +
      (s : ℂ) * Complex.I * ((𝓕 g : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ)

/-- `(u, v)` scatters in `Ḣ¹ × L²` along `l`: both profiles converge in `L²`. -/
def ScattersInEnergySpace (l : Filter ℝ) (u v : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  ∀ s : ℝ, (s = 1 ∨ s = -1) → ∃ φ : Lp ℂ 2 (volume : Measure E),
    Tendsto (fun t ↦ ∫⁻ ξ, ‖waveProfile s t (u t) (v t) ξ - (φ : E → ℂ) ξ‖ₑ ^ 2) l (𝓝 0)

/-- `f` is real valued almost everywhere. -/
def IsRealL2 (f : Lp ℂ 2 (volume : Measure E)) : Prop :=
  ∀ᵐ x ∂volume, ((f : E → ℂ) x).im = 0

/-- **Kenig–Merle**: real data in `H¹ × L²` with `E(f, g) < E(W)` and `‖∇f‖₂ < ‖∇W‖₂` have a global
solution of the focusing energy-critical wave equation, with finite `L^{2(d+1)/(d−2)}` norm, that
scatters in `Ḣ¹ × L²` in both directions. -/
theorem exists_isWaveSolutionOn_scattersInEnergySpace_of_waveEnergy_lt
    (hd₃ : 3 ≤ finrank ℝ E) (hd₅ : finrank ℝ E ≤ 5) {f g : Lp ℂ 2 (volume : Measure E)}
    (hf : kineticEnergy f ≠ ⊤) (hfr : IsRealL2 f) (hgr : IsRealL2 g)
    (hE : waveEnergy (-1) f g < energyW E) (hK : (kineticEnergy f).toReal < kineticEnergyW E) :
    ∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
      IsWaveSolutionOn (-1) univ u v ∧ spaceTimeIntegral (waveStrichartzExponent E) univ u < ⊤ ∧
      ScattersInEnergySpace atTop u v ∧ ScattersInEnergySpace atBot u v := by
  sorry

/-- **Kenig–Merle**: real data in `H¹ × L²` with `E(f, g) < E(W)` and `‖∇f‖₂ > ‖∇W‖₂` have no energy
solution beyond a finite time in either direction. -/
theorem exists_le_of_waveEnergy_lt_of_lt_kineticEnergy (hd₃ : 3 ≤ finrank ℝ E)
    (hd₅ : finrank ℝ E ≤ 5) {f g : Lp ℂ 2 (volume : Measure E)} (hf : kineticEnergy f ≠ ⊤)
    (hfr : IsRealL2 f) (hgr : IsRealL2 g) (hE : waveEnergy (-1) f g < energyW E)
    (hK : kineticEnergyW E < (kineticEnergy f).toReal) :
    ∃ T₀ > 0, ∀ (T : ℝ) (u v : ℝ → Lp ℂ 2 (volume : Measure E)), u 0 = f → v 0 = g →
      (IsWaveSolutionOn (-1) (Ico 0 T) u v ∨ IsWaveSolutionOn (-1) (Ioc (-T) 0) u v) →
        T ≤ T₀ := by
  sorry

/-- **Sharpness for `W`** in dimension `5`, where `W ∈ L²`: the constant `W` is a global `H¹`
solution of the energy-critical Schrödinger equation and `(W, 0)` a global solution of the wave
equation, both on the threshold, with infinite space-time norms on `[0, ∞)` and on `(−∞, 0]`, and
neither scatters in either direction. -/
theorem exists_ae_eq_groundStateW_not_scatters (hd : finrank ℝ E = 5) :
    ∃ w : Lp ℂ 2 (volume : Measure E), (w : E → ℂ) =ᵐ[volume] (fun x ↦ (groundStateW E x : ℂ)) ∧
      ∀ u v : ℝ → Lp ℂ 2 (volume : Measure E), (∀ t, u t = w) → (∀ t, v t = 0) →
        (IsH1SolutionOn (-1) (energyCriticalPower E) univ u ∧
          spaceTimeIntegral (2 * (finrank ℝ E + 2) / (finrank ℝ E - 2)) (Ici 0) u = ⊤ ∧
          spaceTimeIntegral (2 * (finrank ℝ E + 2) / (finrank ℝ E - 2)) (Iic 0) u = ⊤ ∧
          ¬ ScattersInH1 atTop u ∧ ¬ ScattersInH1 atBot u) ∧
        (IsWaveSolutionOn (-1) univ u v ∧
          spaceTimeIntegral (waveStrichartzExponent E) (Ici 0) u = ⊤ ∧
          spaceTimeIntegral (waveStrichartzExponent E) (Iic 0) u = ⊤ ∧
          ¬ ScattersInEnergySpace atTop u v ∧ ¬ ScattersInEnergySpace atBot u v) := by
  sorry

end TauCetiRoadmap.CriticalDispersiveScattering
