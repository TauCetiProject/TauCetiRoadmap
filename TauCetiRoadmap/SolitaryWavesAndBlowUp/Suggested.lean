module

public import Mathlib

/-!
# Solitary waves and blow-up: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and each with `sorry`, the headline theorems of the roadmap and some of its other targets, with the
few definitions their statements need. The remaining targets and every Check are in the README.

The conventions are the README's. `E` is a finite-dimensional real inner product space of
dimension `d ≥ 1` with Lebesgue measure, and the Fourier transform is Mathlib's
`𝓕 f (ξ) = ∫ exp(-2πi⟪x, ξ⟫) f(x) dx`. The equation is the focusing equation
`i ∂ₜu + Δu + |u|^α u = 0`, that is `i ∂ₜu + Δu = μ |u|^α u` with `μ = -1`. The definitions up to
`h1DistSq` are those of the roadmap NonlinearSchrodingerEquations, restated here so that this file
is self-contained.

Stated here:
- the Brezis–Lieb lemma (§1.2);
- the Berestycki–Lions theorem (§2.4);
- Weinstein's sharp Gagliardo–Nirenberg inequality with its equality case (§3.3, §4.5);
- existence, uniqueness and regularity of the ground state, the description of the ground states
  and of the nonnegative bound states (§4.5), and nondegeneracy (§5.4);
- orbital stability below the mass-critical power (§6.1);
- the lower bound on the blow-up rate (§7.2) and instability by blow-up (§7.3);
- the mass threshold, minimal-mass blow-up solutions, mass concentration and Merle's theorem at
  the mass-critical power (§8.1–§8.4).

Every headline theorem of the README is stated.
-/

@[expose] public section

open MeasureTheory Real FourierTransform Module Set Filter Topology
open scoped ENNReal NNReal InnerProductSpace SchwartzMap FourierTransform Laplacian

noncomputable section

namespace TauCetiRoadmap.SolitaryWavesAndBlowUp

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-! ## Layer 1: the Brezis–Lieb lemma -/

/-- **The Brezis–Lieb lemma** (§1.2). If `(f n)` is bounded in `Lᵖ`, `0 < p < ∞`, and converges
almost everywhere to `g`, then `∫ ||f n|^p - |f n - g|^p - |g|^p| → 0`. -/
theorem tendsto_integral_abs_norm_rpow_sub_sub {X : Type*} [MeasurableSpace X] {ν : Measure X}
    {p : ℝ} (hp : 0 < p) {f : ℕ → X → ℂ} {g : X → ℂ}
    (hf : ∀ n, MemLp (f n) (ENNReal.ofReal p) ν) {C : ℝ≥0∞} (hC : C ≠ ⊤)
    (hbdd : ∀ n, eLpNorm (f n) (ENNReal.ofReal p) ν ≤ C)
    (hlim : ∀ᵐ x ∂ν, Tendsto (fun n ↦ f n x) atTop (𝓝 (g x))) :
    Tendsto (fun n ↦ ∫ x, |‖f n x‖ ^ p - ‖f n x - g x‖ ^ p - ‖g x‖ ^ p| ∂ν) atTop (𝓝 0) := by
  sorry

/-! ## The equation, as in NonlinearSchrodingerEquations -/

/-- The **power nonlinearity** `μ |z|^α z`. -/
def powerNonlinearity (μ α : ℝ) (z : ℂ) : ℂ :=
  ((μ * ‖z‖ ^ α : ℝ) : ℂ) * z

variable (E) in
/-- The **Strichartz time exponent** `q = 4(α + 2)/(dα)` of the space exponent `α + 2`. -/
def strichartzExponent (α : ℝ) : ℝ :=
  4 * (α + 2) / (finrank ℝ E * α)

/-- `u` **solves** `i ∂ₜu + Δu = μ |u|^α u` **on `[0, T)`**: it is continuous into `L²`, lies in
`L^q(0, T'; L^{α+2})` for every `T' < T`, and satisfies the equation against Schwartz functions. -/
def IsNLSSolution (μ α T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  ContinuousOn u (Ico 0 T) ∧
  (∀ T' < T, ∫⁻ t in Ico 0 T', (∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ (α + 2)) ^
      (strichartzExponent E α / (α + 2)) < ⊤) ∧
  ∀ φ : 𝓢(E, ℂ), ∀ t ∈ Ico 0 T,
    ⟪φ.toLp 2, u t⟫_ℂ = ⟪φ.toLp 2, u 0⟫_ℂ + Complex.I *
      ((∫ s in Ioc 0 t, ⟪(Δ φ).toLp 2, u s⟫_ℂ) -
        ∫ s in Ioc 0 t, ∫ x, (starRingEnd ℂ) (φ x) * powerNonlinearity μ α ((u s : E → ℂ) x))

/-- The **mass** `M(f) = ‖f‖₂²`. -/
def mass (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ‖f‖ ^ 2

/-- The **kinetic energy** `‖∇f‖₂² = ∫ (2π‖ξ‖)² |𝓕 f(ξ)|² dξ`, finite exactly on `H¹`. -/
def kineticEnergy (f : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((2 * π * ‖ξ‖) ^ 2) *
    ‖((𝓕 f : Lp ℂ 2 (volume : Measure E)) : E → ℂ) ξ‖ₑ ^ 2

/-- The **potential term** `∫ |f|^{α+2}`. -/
def potentialEnergy (α : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  ∫ x, ‖(f : E → ℂ) x‖ ^ (α + 2)

/-- The **energy** `E(f) = ½ ‖∇f‖₂² + μ/(α + 2) ∫ |f|^{α+2}`. -/
def energy (μ α : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  (kineticEnergy f).toReal / 2 + μ / (α + 2) * potentialEnergy α f

/-- The square of the `H¹` distance `‖f - g‖₂² + ‖∇(f - g)‖₂²`. -/
def h1DistSq (f g : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  ‖f - g‖ₑ ^ 2 + kineticEnergy (f - g)

/-- `u` is an **`H¹` solution** of the focusing equation on `[0, T)`: a solution whose kinetic
energy is finite and continuous in time. -/
def IsFocusingH1Solution (α T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  IsNLSSolution (-1) α T u ∧ (∀ t ∈ Ico 0 T, kineticEnergy (u t) ≠ ⊤) ∧
    ContinuousOn (fun t ↦ kineticEnergy (u t)) (Ico 0 T)

/-! ## Layers 2–4: bound states, ground states and the orbit -/

/-- The **action** (Conventions) `S_ω(f) = E(f) + (ω/2) M(f)`. -/
def action (α ω : ℝ) (f : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  energy (-1) α f + ω / 2 * mass f

/-- A **bound state** (§2.1): a nonzero `φ ∈ H¹` with `-Δφ + ωφ = |φ|^α φ`, tested against Schwartz
functions. Then `e^{iωt} φ` solves the focusing equation. -/
def IsNLSBoundState (α ω : ℝ) (φ : Lp ℂ 2 (volume : Measure E)) : Prop :=
  φ ≠ 0 ∧ kineticEnergy φ ≠ ⊤ ∧ ∀ ψ : 𝓢(E, ℂ),
    -⟪(Δ ψ).toLp 2, φ⟫_ℂ + ω * ⟪ψ.toLp 2, φ⟫_ℂ =
      ∫ x, (starRingEnd ℂ) (ψ x) * powerNonlinearity 1 α ((φ : E → ℂ) x)

/-- A **ground state** (§3.4): a bound state of least action among the bound states of the same
frequency. -/
def IsNLSGroundState (α ω : ℝ) (φ : Lp ℂ 2 (volume : Measure E)) : Prop :=
  IsNLSBoundState α ω φ ∧ ∀ ψ : Lp ℂ 2 (volume : Measure E), IsNLSBoundState α ω ψ →
    action α ω φ ≤ action α ω ψ

/-- A **positive radial solution** (§4.5) of `-ΔQ + ωQ = Q^{α+1}` that vanishes at infinity. -/
structure IsPositiveRadialSolution (α ω : ℝ) (Q : E → ℝ) : Prop where
  contDiff : ContDiff ℝ 2 Q
  pos : ∀ x, 0 < Q x
  radial : Function.IsRadial Q
  tendsto : Tendsto Q (cocompact E) (𝓝 0)
  eq : ∀ x, -(Δ Q) x + ω * Q x = Q x ^ (α + 1)

/-- `g` lies on the **orbit** (Conventions, §4.5) of `Q` under phases and translations:
`g = e^{iθ} Q(· - y)`. -/
def IsOnOrbit (Q : E → ℝ) (g : Lp ℂ 2 (volume : Measure E)) : Prop :=
  ∃ (θ : ℝ) (y : E), (g : E → ℂ) =ᵐ[volume]
    fun x ↦ Complex.exp ((θ : ℂ) * Complex.I) * (Q (x - y) : ℂ)

/-! ## Layer 2: general nonlinearities -/

omit [MeasurableSpace E] [BorelSpace E] in
/-- **The Berestycki–Lions theorem** (§2.4). For `d ≥ 3` and `g` continuous and odd with
`-m's ≤ g(s) ≤ -ms` near `0⁺` for some `m > 0`, with `limsup g(s)/s^{(d+2)/(d-2)} ≤ 0` at infinity
and `∫₀^ζ g > 0` for some `ζ > 0`, the equation `-Δu = g(u)` has a positive radial solution that is
nonincreasing in `‖x‖` and decays exponentially together with its derivatives of order at most
`2`. -/
theorem exists_radial_solution_of_berestyckiLions (hd : 3 ≤ finrank ℝ E) {g : ℝ → ℝ}
    (hg : Continuous g) (hodd : ∀ s, g (-s) = -g s)
    (h0 : ∃ m > 0, ∃ m' : ℝ, ∀ᶠ s in 𝓝[>] (0 : ℝ), -m' * s ≤ g s ∧ g s ≤ -m * s)
    (htop : ∀ ε > 0, ∀ᶠ s in atTop,
      g s ≤ ε * s ^ (((finrank ℝ E : ℝ) + 2) / ((finrank ℝ E : ℝ) - 2)))
    (hG : ∃ ζ > 0, 0 < ∫ s in (0 : ℝ)..ζ, g s) :
    ∃ u : E → ℝ, ContDiff ℝ 2 u ∧ (∀ x, 0 < u x) ∧ (∀ x y, ‖x‖ ≤ ‖y‖ → u y ≤ u x) ∧
      (∃ ε > 0, ∃ C, ∀ n : ℕ, n ≤ 2 → ∀ x,
        ‖iteratedFDeriv ℝ n u x‖ ≤ C * Real.exp (-ε * ‖x‖)) ∧
      ∀ x, -(Δ u) x = g (u x) := by
  sorry

/-! ## Layers 4 and 5: uniqueness and nondegeneracy -/

omit [MeasurableSpace E] [BorelSpace E] in
/-- **Existence and uniqueness** (§4.5). For `0 < α`, `(d - 2)α < 4` and `ω > 0` there is exactly
one positive radial solution that vanishes at infinity (Kwong's theorem for `d ≥ 2`). -/
theorem existsUnique_isPositiveRadialSolution [Nontrivial E] {α ω : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : 0 < ω) :
    ∃! Q : E → ℝ, IsPositiveRadialSolution α ω Q := by
  sorry

omit [MeasurableSpace E] [BorelSpace E] in
/-- The positive radial solution (§4.5) is smooth, its radial derivative is negative away from `0`,
and it decays exponentially together with its derivatives of order at most `2`. -/
theorem IsPositiveRadialSolution.contDiff_and_decay [Nontrivial E] {α ω : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : 0 < ω) {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution α ω Q) :
    ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) Q ∧ (∀ x, x ≠ 0 → fderiv ℝ Q x x < 0) ∧
      ∃ ε > 0, ∃ C, ∀ n : ℕ, n ≤ 2 → ∀ x,
        ‖iteratedFDeriv ℝ n Q x‖ ≤ C * Real.exp (-ε * ‖x‖) := by
  sorry

/-- **Ground states are unique up to phase and translation** (§4.5). -/
theorem isNLSGroundState_iff [Nontrivial E] {α ω : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : 0 < ω) {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution α ω Q) (φ : Lp ℂ 2 (volume : Measure E)) :
    IsNLSGroundState α ω φ ↔ IsOnOrbit Q φ := by
  sorry

/-- **Nonnegative bound states** (§4.5) are translates of the positive radial solution (moving
planes and uniqueness). -/
theorem exists_ae_eq_translate_of_nonneg [Nontrivial E] {α ω : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : 0 < ω) {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution α ω Q) {φ : Lp ℂ 2 (volume : Measure E)}
    (hφ : IsNLSBoundState α ω φ)
    (hnn : ∀ᵐ x ∂(volume : Measure E), ∃ r : ℝ, 0 ≤ r ∧ (φ : E → ℂ) x = r) :
    ∃ y : E, (φ : E → ℂ) =ᵐ[volume] fun x ↦ (Q (x - y) : ℂ) := by
  sorry

/-- **Nondegeneracy** (§5.4). Every `f ∈ H¹` in the kernel of the linearized operator
`L₊ = -Δ + ω - (α + 1)Q^α` is a (complex) combination of the partial derivatives of `Q`. -/
theorem exists_ae_eq_fderiv_of_linearized [Nontrivial E] {α ω : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : 0 < ω) {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution α ω Q) {f : Lp ℂ 2 (volume : Measure E)}
    (hf : kineticEnergy f ≠ ⊤)
    (hker : ∀ ψ : 𝓢(E, ℂ), -⟪(Δ ψ).toLp 2, f⟫_ℂ + ω * ⟪ψ.toLp 2, f⟫_ℂ =
      ∫ x, (starRingEnd ℂ) (ψ x) * ((((α + 1) * Q x ^ α : ℝ) : ℂ) * (f : E → ℂ) x)) :
    ∃ v w : E, (f : E → ℂ) =ᵐ[volume]
      fun x ↦ (fderiv ℝ Q x v : ℂ) + (fderiv ℝ Q x w : ℂ) * Complex.I := by
  sorry

/-! ## Layers 3, 4 and 8: the sharp Gagliardo–Nirenberg inequality and the mass threshold -/

variable (E) in
/-- The **best constant** (§3.3) `(2(α + 2)/k) (k/(dα))^{dα/4} m^{-α/2}`, `k = 4 - (d - 2)α`, of the
Gagliardo–Nirenberg inequality in terms of the mass `m = ‖Q‖₂²` of the ground state with `ω = 1`. -/
def gagliardoNirenbergConst (α m : ℝ) : ℝ :=
  2 * (α + 2) / (4 - ((finrank ℝ E : ℝ) - 2) * α) *
    ((4 - ((finrank ℝ E : ℝ) - 2) * α) / (finrank ℝ E * α)) ^ (finrank ℝ E * α / 4 : ℝ) *
    m ^ (-(α / 2))

/-- **Weinstein's sharp Gagliardo–Nirenberg inequality** (§3.3, §4.5). For `f ∈ H¹`,
`‖f‖_{α+2}^{α+2} ≤ C ‖∇f‖₂^{dα/2} ‖f‖₂^{α+2-dα/2}` with the best constant of the ground state, and
for `f ≠ 0` equality holds exactly for `f = c Q(λ(· - y))`. -/
theorem potentialEnergy_le_gagliardoNirenbergConst_mul [Nontrivial E] {α : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {Q : E → ℝ} (hQ : IsPositiveRadialSolution α 1 Q)
    {f : Lp ℂ 2 (volume : Measure E)} (hf : kineticEnergy f ≠ ⊤) :
    potentialEnergy α f ≤ gagliardoNirenbergConst E α (∫ x, Q x ^ 2) *
        (kineticEnergy f).toReal ^ (finrank ℝ E * α / 4 : ℝ) *
        mass f ^ ((4 - ((finrank ℝ E : ℝ) - 2) * α) / 4) ∧
      (f ≠ 0 → (potentialEnergy α f = gagliardoNirenbergConst E α (∫ x, Q x ^ 2) *
          (kineticEnergy f).toReal ^ (finrank ℝ E * α / 4 : ℝ) *
          mass f ^ ((4 - ((finrank ℝ E : ℝ) - 2) * α) / 4) ↔
        ∃ (c : ℂ) (r : ℝ) (y : E), c ≠ 0 ∧ 0 < r ∧
          (f : E → ℂ) =ᵐ[volume] fun x ↦ c * (Q (r • (x - y)) : ℂ))) := by
  sorry

/-- **The mass threshold** (§8.1). At the mass-critical power `α = 4/d`, data in `H¹` with mass
below that of the ground state have global solutions that stay bounded in `H¹`. -/
theorem exists_global_isNLSSolution_of_mass_lt [Nontrivial E] {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution (4 / finrank ℝ E) 1 Q) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hu₀ : kineticEnergy u₀ ≠ ⊤) (hm : mass u₀ < ∫ x, Q x ^ 2) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = u₀ ∧
      (∀ T, IsNLSSolution (-1) (4 / finrank ℝ E) T u) ∧
      ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ t, 0 ≤ t → kineticEnergy (u t) ≤ C := by
  sorry

/-! ## Layers 6 and 7: stability, instability and blow-up -/

/-- **Orbital stability** (Cazenave–Lions, §6.1). For `dα < 4` a solution that starts close in `H¹`
to the orbit of the ground state stays close to the orbit for all times. Every solution from data
in `H¹` extends to a global one (NonlinearSchrodingerEquations §4.1 and §8.1), so stating this for
global solutions loses nothing. -/
theorem exists_h1DistSq_orbit_lt_of_mul_lt_four [Nontrivial E] {α ω : ℝ} (hα : 0 < α)
    (hαd : finrank ℝ E * α < 4) (hω : 0 < ω) {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution α ω Q) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ δ : ℝ≥0∞, 0 < δ ∧ ∀ u : ℝ → Lp ℂ 2 (volume : Measure E),
      (∀ T, IsNLSSolution (-1) α T u) →
      (∃ g, IsOnOrbit Q g ∧ h1DistSq (u 0) g < δ) →
      ∀ t, 0 ≤ t → ∃ g, IsOnOrbit Q g ∧ h1DistSq (u t) g < ε := by
  sorry

/-- **Instability by blow-up** (Weinstein, Berestycki–Cazenave, §7.3). For `4 ≤ dα` and
`(d - 2)α < 4`, every `H¹` neighbourhood of a ground state contains data from which no `H¹` solution
exists beyond a finite time. -/
theorem exists_h1DistSq_lt_forall_le_of_four_le_mul [Nontrivial E] {α ω : ℝ}
    (hα : 4 ≤ finrank ℝ E * α) (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : 0 < ω)
    {φ : Lp ℂ 2 (volume : Measure E)} (hφ : IsNLSGroundState α ω φ) {δ : ℝ≥0∞} (hδ : 0 < δ) :
    ∃ u₀ : Lp ℂ 2 (volume : Measure E), h1DistSq u₀ φ < δ ∧
      ∃ T₀ : ℝ, ∀ (T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)),
        IsFocusingH1Solution α T u → u 0 = u₀ → T ≤ T₀ := by
  sorry

/-- **Instability of every bound state at the mass-critical power** (§7.3). -/
theorem exists_h1DistSq_lt_forall_le_of_isNLSBoundState [Nontrivial E] {ω : ℝ}
    {φ : Lp ℂ 2 (volume : Measure E)} (hφ : IsNLSBoundState (4 / finrank ℝ E) ω φ)
    {δ : ℝ≥0∞} (hδ : 0 < δ) :
    ∃ u₀ : Lp ℂ 2 (volume : Measure E), h1DistSq u₀ φ < δ ∧
      ∃ T₀ : ℝ, ∀ (T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)),
        IsFocusingH1Solution (4 / finrank ℝ E) T u → u 0 = u₀ → T ≤ T₀ := by
  sorry

/-- **The lower bound on the blow-up rate** (§7.2). For `4 ≤ dα` and `(d - 2)α < 4`, an `H¹`
solution that blows up at `T` satisfies `‖∇u(t)‖₂ ≥ δ (T - t)^{-(1/α - (d-2)/4)}` on `[0, T)` for
some `δ > 0`. -/
theorem exists_mul_rpow_le_kineticEnergy [Nontrivial E] {α : ℝ}
    (hα : 4 ≤ finrank ℝ E * α) (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {T : ℝ} (hT : 0 < T)
    {u : ℝ → Lp ℂ 2 (volume : Measure E)} (hu : IsFocusingH1Solution α T u)
    (hblow : Tendsto (fun t ↦ kineticEnergy (u t)) (𝓝[<] T) (𝓝 ⊤)) :
    ∃ δ > 0, ∀ t ∈ Ico 0 T,
      ENNReal.ofReal (δ * (T - t) ^ (-(2 / α - ((finrank ℝ E : ℝ) - 2) / 2))) ≤
        kineticEnergy (u t) := by
  sorry

/-! ## Layer 8: the mass-critical equation -/

/-- The **minimal-mass blow-up profile** (§8.2) at the mass-critical power, with blow-up time `T`:
`(r/(T-t))^{d/2} exp(i(θ - ‖x-x₁‖²/(4(T-t)) + r²/(T-t))) Q((r/(T-t))(x - x₁ - (T-t)x₀))`. -/
def minimalMassProfile (Q : E → ℝ) (T r θ : ℝ) (x₀ x₁ : E) (t : ℝ) (x : E) : ℂ :=
  (((r / (T - t)) ^ (finrank ℝ E / 2 : ℝ) : ℝ) : ℂ) *
    Complex.exp (((θ - ‖x - x₁‖ ^ 2 / (4 * (T - t)) + r ^ 2 / (T - t) : ℝ) : ℂ) * Complex.I) *
    (Q ((r / (T - t)) • (x - x₁ - (T - t) • x₀)) : ℂ)

/-- **Pseudo-conformal blow-up** (§8.2). The minimal-mass profile is an `H¹` solution on `[0, T)`,
has the mass of the ground state, and blows up at the rate `‖∇u(t)‖₂ ~ r ‖∇Q‖₂/(T - t)`. -/
theorem exists_isFocusingH1Solution_minimalMassProfile [Nontrivial E] {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution (4 / finrank ℝ E) 1 Q) {T r : ℝ} (hT : 0 < T) (hr : 0 < r)
    (θ : ℝ) (x₀ x₁ : E) :
    ∃ u : ℝ → Lp ℂ 2 (volume : Measure E), IsFocusingH1Solution (4 / finrank ℝ E) T u ∧
      (∀ t ∈ Ico 0 T, (u t : E → ℂ) =ᵐ[volume] minimalMassProfile Q T r θ x₀ x₁ t) ∧
      (∀ t ∈ Ico 0 T, mass (u t) = ∫ x, Q x ^ 2) ∧
      Tendsto (fun t ↦ ENNReal.ofReal ((T - t) ^ 2) * kineticEnergy (u t)) (𝓝[<] T)
        (𝓝 (ENNReal.ofReal (r ^ 2 * ∫ x, ‖fderiv ℝ Q x‖ ^ 2))) := by
  sorry

/-- **Mass concentration** (§8.3). If an `H¹` solution blows up at `T` and `r(t)/√(T - t) → ∞`, then
some ball of radius `r(t)` carries, in the limit `t → T`, at least the mass of the ground state. -/
theorem integral_sq_le_liminf_iSup_lintegral_ball [Nontrivial E] {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution (4 / finrank ℝ E) 1 Q) {T : ℝ} (hT : 0 < T)
    {u : ℝ → Lp ℂ 2 (volume : Measure E)} (hu : IsFocusingH1Solution (4 / finrank ℝ E) T u)
    (hblow : Tendsto (fun t ↦ kineticEnergy (u t)) (𝓝[<] T) (𝓝 ⊤)) {r : ℝ → ℝ}
    (hr : Tendsto (fun t ↦ r t / √(T - t)) (𝓝[<] T) atTop) :
    ENNReal.ofReal (∫ x, Q x ^ 2) ≤
      liminf (fun t ↦ ⨆ y : E, ∫⁻ x in Metric.ball y (r t), ‖(u t : E → ℂ) x‖ₑ ^ 2)
        (𝓝[<] T) := by
  sorry

/-- **Merle's theorem** (§8.4). An `H¹` solution with the mass of the ground state that blows up at
`T` is one of the minimal-mass profiles. -/
theorem exists_ae_eq_minimalMassProfile_of_mass_eq [Nontrivial E] {Q : E → ℝ}
    (hQ : IsPositiveRadialSolution (4 / finrank ℝ E) 1 Q) {T : ℝ} (hT : 0 < T)
    {u : ℝ → Lp ℂ 2 (volume : Measure E)} (hu : IsFocusingH1Solution (4 / finrank ℝ E) T u)
    (hm : mass (u 0) = ∫ x, Q x ^ 2)
    (hblow : Tendsto (fun t ↦ kineticEnergy (u t)) (𝓝[<] T) (𝓝 ⊤)) :
    ∃ (r θ : ℝ) (x₀ x₁ : E), 0 < r ∧
      ∀ t ∈ Ico 0 T, (u t : E → ℂ) =ᵐ[volume] minimalMassProfile Q T r θ x₀ x₁ t := by
  sorry

end TauCetiRoadmap.SolitaryWavesAndBlowUp
