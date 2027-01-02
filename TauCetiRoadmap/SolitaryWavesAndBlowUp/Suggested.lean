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
is self-contained. In the same way `waveStrichartzExponent` and `IsKleinGordonSolution` are the
`strichartzExponent` and `IsNLWSolution` of the roadmap SemilinearWaveEquations, for the
Klein–Gordon equation `∂ₜ²u - Δu + u = |u|^α u`, that is mass `m = 1`, `μ = -1` and `p = α + 1`.

Stated here:
- the Brezis–Lieb lemma (§1.2);
- the Berestycki–Lions theorem (§2.4);
- Weinstein's sharp Gagliardo–Nirenberg inequality with its equality case (§3.3, §4.5);
- existence, uniqueness and regularity of the ground state, the description of the ground states
  and of the nonnegative bound states (§4.5), and nondegeneracy (§5.4);
- orbital stability below the mass-critical power (§6.1);
- the lower bound on the blow-up rate (§7.2) and instability by blow-up (§7.3);
- the mass threshold, minimal-mass blow-up solutions, mass concentration and Merle's theorem at
  the mass-critical power (§8.1–§8.4);
- conservation of the charge and the standing waves (§9.1), and the orbital stability (§9.3) and
  strong instability (§9.4) of the standing waves of the Klein–Gordon equation;
- the genus of spheres (§10.1), the minimax values of even functionals on spheres and their
  critical points (§10.2), infinitely many radial bound states (§10.3), and the linear instability
  of real radial bound states for both equations (§10.4).

Every headline theorem of the README is stated. The targets of §2.5, §6.5 and §6.6 that do not need
function spaces are stated and proved in `VariationalReductions.lean`.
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

/-! ## Layer 9: the Klein–Gordon equation, as in SemilinearWaveEquations -/

variable (E) in
/-- The exponent `2(d + 1)/(d - 2)` of the space-time norm of the energy class of the wave
equation (SemilinearWaveEquations, `strichartzExponent`). -/
def waveStrichartzExponent : ℝ :=
  2 * (finrank ℝ E + 1) / (finrank ℝ E - 2)

/-- `(u, v)` **solves** `∂ₜ²u - Δu + u = |u|^α u` **on `[0, T)`** (Conventions;
SemilinearWaveEquations §1.1 with `m = 1`, `μ = -1` and `p = α + 1`): `u` is differentiable in `L²`
with derivative `v`, `v` is continuous into `L²`, `u` is continuous into `H¹`, for `d ≥ 3` it lies
in `L^{2(d+1)/(d-2)}([0, T') × E)` for every `T' < T`, and for every Schwartz `φ` and
`t ∈ [0, T)`,
`⟪φ, v(t)⟫ = ⟪φ, v(0)⟫ + ∫₀ᵗ (⟪Δφ, u(s)⟫ - ⟪φ, u(s)⟫ + ∫ conj(φ) |u(s)|^α u(s) dx) ds`.
It is `IsNLWSolution (-1) 1 (α + 1)` of SemilinearWaveEquations up to `1 ^ 2 = 1` and
`α + 1 - 1 = α`, whose `powerNonlinearity μ p z = μ‖z‖^{p-1}z` appears here as
`powerNonlinearity (-1) α`. -/
def IsKleinGordonSolution (α T : ℝ) (u v : ℝ → Lp ℂ 2 (volume : Measure E)) : Prop :=
  (∀ t ∈ Ico 0 T, HasDerivWithinAt u (v t) (Ico 0 T) t) ∧ ContinuousOn v (Ico 0 T) ∧
  (∀ t ∈ Ico 0 T, kineticEnergy (u t) ≠ ⊤) ∧
  ContinuousOn (fun t ↦ (kineticEnergy (u t)).toReal) (Ico 0 T) ∧
  (3 ≤ finrank ℝ E → ∀ T' < T,
    ∫⁻ t in Ico 0 T', ∫⁻ x, ‖(u t : E → ℂ) x‖ₑ ^ waveStrichartzExponent E < ⊤) ∧
  ∀ φ : 𝓢(E, ℂ), ∀ t ∈ Ico 0 T,
    ⟪φ.toLp 2, v t⟫_ℂ = ⟪φ.toLp 2, v 0⟫_ℂ +
      ∫ s in Ioc 0 t, (⟪(Δ φ).toLp 2, u s⟫_ℂ - ⟪φ.toLp 2, u s⟫_ℂ -
        ∫ x, (starRingEnd ℂ) (φ x) * powerNonlinearity (-1) α ((u s : E → ℂ) x))

/-- The **charge** `𝓠(f, g) = Im ∫ conj(f) g` of a position `f` and a velocity `g`
(Conventions). -/
def charge (f g : Lp ℂ 2 (volume : Measure E)) : ℝ :=
  (⟪f, g⟫_ℂ).im

/-- The square of the distance in the energy space `H¹ × L²` between `(f, g)` and `(f', g')`
(Conventions). -/
def energyDistSq (f g f' g' : Lp ℂ 2 (volume : Measure E)) : ℝ≥0∞ :=
  h1DistSq f f' + ‖g - g'‖ₑ ^ 2

/-- `f` is **real and radial** (§10.3): almost everywhere equal to a real radial function. -/
def IsRealRadial (f : Lp ℂ 2 (volume : Measure E)) : Prop :=
  ∃ ψ : E → ℝ, Function.IsRadial ψ ∧ (f : E → ℂ) =ᵐ[volume] fun x ↦ (ψ x : ℂ)

/-- **Conservation of charge** (§9.1). Every solution of the Klein–Gordon equation on `[0, T)`
keeps its charge. -/
theorem charge_eq_of_isKleinGordonSolution {α T : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {u v : ℝ → Lp ℂ 2 (volume : Measure E)}
    (huv : IsKleinGordonSolution α T u v) {t : ℝ} (ht : t ∈ Ico 0 T) :
    charge (u t) (v t) = charge (u 0) (v 0) := by
  sorry

/-- **Standing waves** (§9.1). For `φ ≠ 0` in `H¹`, `(e^{iωt}φ, iωe^{iωt}φ)` solves the
Klein–Gordon equation on every `[0, T)` exactly when `φ` is a bound state of frequency `1 - ω²`. -/
theorem isKleinGordonSolution_standingWave_iff {α ω : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {φ : Lp ℂ 2 (volume : Measure E)} (hφ0 : φ ≠ 0)
    (hφ : kineticEnergy φ ≠ ⊤) :
    (∀ T, IsKleinGordonSolution α T
      (fun t ↦ Complex.exp (((ω * t : ℝ) : ℂ) * Complex.I) • φ)
      (fun t ↦ ((ω : ℂ) * Complex.I * Complex.exp (((ω * t : ℝ) : ℂ) * Complex.I)) • φ)) ↔
      IsNLSBoundState α (1 - ω ^ 2) φ := by
  sorry

/-- **Orbital stability of Klein–Gordon standing waves** (Shatah, §9.3). Let `d ≥ 2`, `|ω| < 1` and
`α < (4 - (d - 1)α)ω²`, that is `dα < 4` and `ω_c < |ω|`, and let `Q` be the positive radial
solution of frequency `1 - ω²`. Data close in `H¹ × L²` to the orbit of `(Q, iωQ)` under phases and
translations have a global solution, and every solution from them stays close to the orbit. -/
theorem exists_energyDistSq_orbit_lt_of_lt_mul_sq {α ω : ℝ} (hd : 2 ≤ finrank ℝ E)
    (hα : 0 < α) (hω : |ω| < 1) (hωc : α < (4 - ((finrank ℝ E : ℝ) - 1) * α) * ω ^ 2)
    {Q : E → ℝ} (hQ : IsPositiveRadialSolution α (1 - ω ^ 2) Q) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ δ : ℝ≥0∞, 0 < δ ∧ ∀ f g : Lp ℂ 2 (volume : Measure E),
      (∃ w, IsOnOrbit Q w ∧ energyDistSq f g w ((ω * Complex.I) • w) < δ) →
      (∃ u v : ℝ → Lp ℂ 2 (volume : Measure E), u 0 = f ∧ v 0 = g ∧
        ∀ T, IsKleinGordonSolution α T u v) ∧
      ∀ (T : ℝ) (u v : ℝ → Lp ℂ 2 (volume : Measure E)), IsKleinGordonSolution α T u v →
        u 0 = f → v 0 = g → ∀ t ∈ Ico 0 T,
          ∃ w, IsOnOrbit Q w ∧ energyDistSq (u t) (v t) w ((ω * Complex.I) • w) < ε := by
  sorry

/-- **Strong instability of Klein–Gordon standing waves** (Ohta–Todorova, §9.4). Let `d ≥ 2`,
`|ω| < 1` and `(4 - (d - 1)α)ω² ≤ α`, that is `dα ≥ 4`, or `dα < 4` and `|ω| ≤ ω_c`, and let `φ` be
a ground state of frequency `1 - ω²`. For every `λ > 1`, no global solution with the data
`λ(φ, iωφ)` is bounded in `H¹ × L²`. These data tend to `(φ, iωφ)` as `λ → 1`. -/
theorem exists_lt_energyDistSq_of_mul_sq_le {α ω : ℝ} (hd : 2 ≤ finrank ℝ E)
    (hα : 0 < α) (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : |ω| < 1)
    (hωc : (4 - ((finrank ℝ E : ℝ) - 1) * α) * ω ^ 2 ≤ α)
    {φ : Lp ℂ 2 (volume : Measure E)} (hφ : IsNLSGroundState α (1 - ω ^ 2) φ)
    {l : ℝ} (hl : 1 < l) {u v : ℝ → Lp ℂ 2 (volume : Measure E)}
    (huv : ∀ T, IsKleinGordonSolution α T u v) (hu : u 0 = (l : ℂ) • φ)
    (hv : v 0 = (((l * ω : ℝ) : ℂ) * Complex.I) • φ) {C : ℝ≥0∞} (hC : C ≠ ⊤) :
    ∃ t, 0 ≤ t ∧ C < energyDistSq (u t) (v t) 0 0 := by
  sorry

/-- **Strong instability at `±ω_c`** (Ohta–Todorova, §9.4). For `d ≥ 2`, `dα < 4` and
`(4 - (d - 1)α)ω² = α`, that is `|ω| = ω_c` (which forces `|ω| < 1`), the conclusion of
`exists_lt_energyDistSq_of_mul_sq_le` holds for every radial bound state of frequency `1 - ω²`. -/
theorem exists_lt_energyDistSq_of_isNLSBoundState {α ω : ℝ}
    (hd : 2 ≤ finrank ℝ E) (hα : 0 < α) (hαd : finrank ℝ E * α < 4)
    (hωc : (4 - ((finrank ℝ E : ℝ) - 1) * α) * ω ^ 2 = α)
    {φ : Lp ℂ 2 (volume : Measure E)} (hφ : IsNLSBoundState α (1 - ω ^ 2) φ)
    (hrad : ∃ ψ : E → ℂ, Function.IsRadial ψ ∧ (φ : E → ℂ) =ᵐ[volume] ψ)
    {l : ℝ} (hl : 1 < l) {u v : ℝ → Lp ℂ 2 (volume : Measure E)}
    (huv : ∀ T, IsKleinGordonSolution α T u v) (hu : u 0 = (l : ℂ) • φ)
    (hv : v 0 = (((l * ω : ℝ) : ℂ) * Complex.I) • φ) {C : ℝ≥0∞} (hC : C ≠ ⊤) :
    ∃ t, 0 ≤ t ∧ C < energyDistSq (u t) (v t) 0 0 := by
  sorry

/-! ## Layer 10: excited states -/

/-- The **genus** (§10.1) of a set `A`: the least `n` for which some map `A → ℝⁿ` is continuous on
`A`, odd on `A` (`h (-x) = -h x` whenever `x` and `-x` lie in `A`) and without zeros on `A`, and
`⊤` if there is none. -/
def genus {X : Type*} [TopologicalSpace X] [Neg X] (A : Set X) : ℕ∞ :=
  ⨅ (n : ℕ) (_ : ∃ h : X → EuclideanSpace ℝ (Fin n), ContinuousOn h A ∧
    (∀ x ∈ A, -x ∈ A → h (-x) = -h x) ∧ ∀ x ∈ A, h x ≠ 0), (n : ℕ∞)

/-- **The genus of spheres** (§10.1, from the Borsuk–Ulam theorem). The sphere of radius `r > 0` of
a subspace of finite dimension `n` has genus `n`. -/
theorem genus_sphere_inter {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (V : Submodule ℝ X) [FiniteDimensional ℝ V] {r : ℝ} (hr : 0 < r) :
    genus (Metric.sphere (0 : X) r ∩ (V : Set X)) = finrank ℝ V := by
  sorry

/-- The spheres of a subspace of infinite dimension have genus `⊤` (§10.1). -/
theorem genus_sphere_inter_eq_top {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (V : Submodule ℝ X) (hV : ¬FiniteDimensional ℝ V) {r : ℝ} (hr : 0 < r) :
    genus (Metric.sphere (0 : X) r ∩ (V : Set X)) = ⊤ := by
  sorry

/-- The **minimax value** `c_j` of `f` on the sphere of radius `r` (§10.2): the supremum, over the
compact sets `A` of the sphere with `A = -A` and genus at least `j`, of the minimum of `f` on
`A`. -/
def sphereMinimax {X : Type*} [NormedAddCommGroup X] (f : X → ℝ) (r : ℝ) (j : ℕ) : ℝ :=
  sSup ((fun A ↦ sInf (f '' A)) '' {A | A ⊆ Metric.sphere (0 : X) r ∧ IsCompact A ∧
    (∀ x ∈ A, -x ∈ A) ∧ (j : ℕ∞) ≤ genus A})

/-- **Even functionals on spheres** (Rabinowitz, §10.2). Let `X` be an infinite-dimensional
separable real Hilbert space and `f` an even `C¹` functional with `f(0) = 0`, `f > 0` and `∇f ≠ 0`
away from `0`, whose gradient maps weakly convergent sequences to convergent sequences. Then the
minimax values `c_j`, `j ≥ 1`, on the sphere of radius `r` are positive and decrease to `0`, each is
a critical value (at some `u` on the sphere, `f(u) = c_j` and `∇f(u)` is a multiple of `u`), and if
`p` consecutive ones are equal, the critical set at that level has genus at least `p`. -/
theorem critical_sphereMinimax_of_even {X : Type*} [NormedAddCommGroup X]
    [InnerProductSpace ℝ X] [CompleteSpace X] [TopologicalSpace.SeparableSpace X]
    (hX : ¬FiniteDimensional ℝ X) {f : X → ℝ} (hf : ContDiff ℝ 1 f) (heven : ∀ u, f (-u) = f u)
    (h0 : f 0 = 0) (hpos : ∀ u, u ≠ 0 → 0 < f u) (hgrad : ∀ u, u ≠ 0 → gradient f u ≠ 0)
    (hcc : ∀ (u : ℕ → X) (w : X), (∀ y, Tendsto (fun n ↦ ⟪u n, y⟫_ℝ) atTop (𝓝 ⟪w, y⟫_ℝ)) →
      Tendsto (fun n ↦ gradient f (u n)) atTop (𝓝 (gradient f w)))
    {r : ℝ} (hr : 0 < r) :
    Antitone (fun k ↦ sphereMinimax f r (k + 1)) ∧ (∀ k, 0 < sphereMinimax f r (k + 1)) ∧
      Tendsto (fun k ↦ sphereMinimax f r (k + 1)) atTop (𝓝 0) ∧
      (∀ k, ∃ u ∈ Metric.sphere (0 : X) r, f u = sphereMinimax f r (k + 1) ∧
        ∃ ν : ℝ, gradient f u = ν • u) ∧
      ∀ (k p : ℕ) (c₀ : ℝ), (∀ i < p, sphereMinimax f r (k + 1 + i) = c₀) →
        (p : ℕ∞) ≤
          genus {u ∈ Metric.sphere (0 : X) r | f u = c₀ ∧ ∃ ν : ℝ, gradient f u = ν • u} := by
  sorry

/-- **Infinitely many radial bound states** (Strauss, Berestycki–Lions, §10.3). For `d ≥ 2` there
are real radial bound states of frequency `ω` whose action tends to infinity. -/
theorem exists_isNLSBoundState_tendsto_action {α ω : ℝ} (hd : 2 ≤ finrank ℝ E) (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : 0 < ω) :
    ∃ φ : ℕ → Lp ℂ 2 (volume : Measure E),
      (∀ k, IsNLSBoundState α ω (φ k) ∧ IsRealRadial (φ k)) ∧
      Tendsto (fun k ↦ action α ω (φ k)) atTop atTop := by
  sorry

/-- The operator `-Δ + c - σ|φ|^α` applied to `f` and tested against `ψ` (§10.4):
`⟪ψ, (-Δ + c - σ|φ|^α) f⟫`. The operators `L₊` and `L₋` of a bound state `φ` of frequency `c` have
`σ = α + 1` and `σ = 1`. -/
def linearizedPairing (α c σ : ℝ) (φ f : Lp ℂ 2 (volume : Measure E)) (ψ : 𝓢(E, ℂ)) : ℂ :=
  -⟪(Δ ψ).toLp 2, f⟫_ℂ + (c : ℂ) * ⟪ψ.toLp 2, f⟫_ℂ -
    (σ : ℂ) * ∫ x, (starRingEnd ℂ) (ψ x) * (((‖(φ : E → ℂ) x‖ ^ α : ℝ) : ℂ) * (f : E → ℂ) x)

/-- **Linear instability for the Schrödinger equation** (Grillakis, §10.4). For `dα > 4` and a real
radial bound state `φ` of frequency `ω` (so `ω > 0` by §2.2), the linearization
`∂ₜ(a, b) = (L₋b, -L₊a)` at `e^{iωt}φ` has a solution `e^{lt}(a, b)` with `l > 0` and real radial
`a, b` in `H¹` (in `H²` by §2.1), not both `0`: `la = L₋b` and `lb = -L₊a` in the weak form, tested
against Schwartz functions, with `L₊ = -Δ + ω - (α + 1)|φ|^α` and `L₋ = -Δ + ω - |φ|^α`. -/
theorem exists_pos_eigenvalue_linearized_nls {α ω : ℝ} (hα : 4 < finrank ℝ E * α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) {φ : Lp ℂ 2 (volume : Measure E)}
    (hφ : IsNLSBoundState α ω φ) (hrad : IsRealRadial φ) :
    ∃ l > (0 : ℝ), ∃ a b : Lp ℂ 2 (volume : Measure E), (a ≠ 0 ∨ b ≠ 0) ∧ IsRealRadial a ∧
      IsRealRadial b ∧ kineticEnergy a ≠ ⊤ ∧ kineticEnergy b ≠ ⊤ ∧ ∀ ψ : 𝓢(E, ℂ),
        (l : ℂ) * ⟪ψ.toLp 2, a⟫_ℂ = linearizedPairing α ω 1 φ b ψ ∧
        (l : ℂ) * ⟪ψ.toLp 2, b⟫_ℂ = -linearizedPairing α ω (α + 1) φ a ψ := by
  sorry

/-- **Linear instability for the Klein–Gordon equation** (Grillakis, §10.4). Let `|ω| < 1` with
`(4 - (d - 1)α)ω² < α`, and let `φ` be a real radial bound state of frequency `c = 1 - ω²`. The
linearization at `e^{iωt}φ`, for perturbations `e^{iωt}(a + ib)`, has a solution `e^{lt}(a, b)`
with `l > 0` and real radial `a, b` in `H¹` (in `H²` by §2.1), not both `0`:
`l²a - 2ωlb + L₊a = 0` and `l²b + 2ωla + L₋b = 0` in the weak form, tested against Schwartz
functions, with `L₊ = -Δ + c - (α + 1)|φ|^α` and `L₋ = -Δ + c - |φ|^α`. -/
theorem exists_pos_eigenvalue_linearized_kleinGordon {α ω : ℝ} (hα : 0 < α)
    (hαd : ((finrank ℝ E : ℝ) - 2) * α < 4) (hω : |ω| < 1)
    (hωc : (4 - ((finrank ℝ E : ℝ) - 1) * α) * ω ^ 2 < α)
    {φ : Lp ℂ 2 (volume : Measure E)} (hφ : IsNLSBoundState α (1 - ω ^ 2) φ)
    (hrad : IsRealRadial φ) :
    ∃ l > (0 : ℝ), ∃ a b : Lp ℂ 2 (volume : Measure E), (a ≠ 0 ∨ b ≠ 0) ∧ IsRealRadial a ∧
      IsRealRadial b ∧ kineticEnergy a ≠ ⊤ ∧ kineticEnergy b ≠ ⊤ ∧ ∀ ψ : 𝓢(E, ℂ),
        ((l ^ 2 : ℝ) : ℂ) * ⟪ψ.toLp 2, a⟫_ℂ - ((2 * ω * l : ℝ) : ℂ) * ⟪ψ.toLp 2, b⟫_ℂ +
            linearizedPairing α (1 - ω ^ 2) (α + 1) φ a ψ = 0 ∧
        ((l ^ 2 : ℝ) : ℂ) * ⟪ψ.toLp 2, b⟫_ℂ + ((2 * ω * l : ℝ) : ℂ) * ⟪ψ.toLp 2, a⟫_ℂ +
            linearizedPairing α (1 - ω ^ 2) 1 φ b ψ = 0 := by
  sorry

end TauCetiRoadmap.SolitaryWavesAndBlowUp
