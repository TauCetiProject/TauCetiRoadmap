module

public import Mathlib

/-!
# Geometric wave equations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and each with `sorry`, headline theorems of the roadmap, with the few definitions their statements
need. Everything else the roadmap plans, including every API bullet and every Check, lives in the
README.

The headline theorems of the README's Summary that are not stated here, and what stating them
would need:

* the Besov theory with scattering in `d = 2, 3` (§8.3): homogeneous Besov norms of maps;
* the Lorenz-gauge theorem for Maxwell–Klein–Gordon (§10.3): distributional finite-energy
  solutions;
* the finite-energy Yang–Mills developments (§11.3): local `H¹` developments in the temporal gauge;
* the local theory of the Zakharov system (§12.2): solutions in restriction spaces;
* every statement about rough data: solutions that are not smooth.

* `timeDeriv` and `waveOp` are `∂_t` and `P = ∂_t² − Δ` on functions of `(t, x) ∈ ℝ × E`.
  `homSobolevSq s` and `sobolevSq s` are the squares of the `Ḣ^s` and `H^s` norms of the
  Conventions, through Mathlib's Fourier transform, and `homSobolevSqVec` and `sobolevSqVec` sum
  them over the components of a map into `ℝ^m`.
* `nullFormQ₀` is `Q₀` (§1.1), and `IsFreeWave` a smooth solution of `Pu = 0` with Schwartz data
  (§1.3). `waveSobolevSq s θ` is the square of the `H^{s,θ}` norm of a function on space-time
  `WithLp 2 (ℝ × E)` (§2.1), `stTimeDeriv` its time derivative, and `nullFormST` is `Q₀` there.
* `IsSmoothRetract N` says that `N ⊆ ℝ^m` is compact and a smooth retract of an open neighbourhood,
  so that its components are compact smooth submanifolds without boundary, possibly of different
  dimensions (Layer 3). `IsWaveMapOn`
  and `IsWaveMapData` are the wave maps of §3.1 and their smooth data of §3.4.
* `IsZakharovSolution` is a smooth solution of the Zakharov system in the Hamiltonian form of
  Layer 12, `zakharovEnergySq` the square of its energy norm, `zakharovHamiltonian` the Hamiltonian
  `H` of §12.1, and `zakharovGN` the best constant `C_GN` of §12.3.
* On `E3 = ℝ³`, `partialDeriv j` is `∂_j`, and `ymCurvature` and `covDeriv` are `F_{jk}` and `D_j`
  for matrix-valued potentials. `IsTemporalYangMills r` is a smooth `U(r)` Yang–Mills field in the
  temporal gauge (§9.1), with matrices carrying the Frobenius norm. `mkgCov` and `mkgCov₀` are `D_j`
  and `D₀`, and `IsMKGSolution` is a smooth solution of the massless Maxwell–Klein–Gordon equation
  with potential `(a₀, a)` (Layer 10). `IsSmoothCoulombMKG` adds the Coulomb gauge, decay of the
  potentials and `H^∞` fields, `mkgNormSq` is the sum of the squares of the four norms in `𝓘` of
  §10.2, and `MemHInfty` says that every derivative of a function is square integrable.
-/

@[expose] public section

open MeasureTheory Set Module Real
open scoped ENNReal NNReal InnerProductSpace SchwartzMap FourierTransform Laplacian ContDiff Matrix

noncomputable section

namespace TauCetiRoadmap.GeometricWaveEquations

/-! ## Conventions -/

section Space

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

section Derivatives

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The time derivative `∂_tu(t, x)` of a function of `(t, x) ∈ ℝ × E`. -/
def timeDeriv (u : ℝ → E → F) (t : ℝ) (x : E) : F :=
  deriv (fun s ↦ u s x) t

/-- The wave operator `Pu = ∂_t²u − Δu`, with Mathlib's Laplacian in `x`. -/
def waveOp (u : ℝ → E → F) (t : ℝ) (x : E) : F :=
  deriv (deriv fun s ↦ u s x) t - Δ (u t) x

end Derivatives

/-- The square `∫ (2π|ξ|)^{2s}|𝓕f(ξ)|² dξ` of the `Ḣ^s` norm, for integrable `f`: `𝓕` is the
Fourier integral, which is `0` for non-integrable `f`. -/
def homSobolevSq (s : ℝ) (f : E → ℂ) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((2 * π * ‖ξ‖) ^ (2 * s)) * ‖𝓕 f ξ‖ₑ ^ 2

/-- The square `∫ (1 + |ξ|²)^s |𝓕f(ξ)|² dξ` of the `H^s` norm, for integrable `f`: `𝓕` is the
Fourier integral, which is `0` for non-integrable `f`. -/
def sobolevSq (s : ℝ) (f : E → ℂ) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((1 + ‖ξ‖ ^ 2) ^ s) * ‖𝓕 f ξ‖ₑ ^ 2

/-! ## Layer 1: null forms -/

/-- The null form `Q₀(φ, ψ) = ∂_tφ∂_tψ − ∇φ·∇ψ` of real functions of `(t, x)` (§1.1). -/
def nullFormQ₀ (φ ψ : ℝ → E → ℝ) (t : ℝ) (x : E) : ℝ :=
  timeDeriv φ t x * timeDeriv ψ t x - ⟪gradient (φ t) x, gradient (ψ t) x⟫_ℝ

/-- §1.1: `2Q₀(φ, ψ) = P(φψ) − φPψ − ψPφ` for `C²` functions. -/
theorem two_mul_nullFormQ₀ {φ ψ : ℝ → E → ℝ} (hφ : ContDiff ℝ 2 (Function.uncurry φ))
    (hψ : ContDiff ℝ 2 (Function.uncurry ψ)) (t : ℝ) (x : E) :
    2 * nullFormQ₀ φ ψ t x =
      waveOp (fun s y ↦ φ s y * ψ s y) t x - φ t x * waveOp ψ t x - ψ t x * waveOp φ t x := by
  sorry

/-- A smooth solution of `Pu = 0` on `ℝ × E` whose data `u(0)` and `∂_tu(0)` are Schwartz
functions. -/
def IsFreeWave (u : ℝ → E → ℝ) : Prop :=
  ContDiff ℝ ∞ (Function.uncurry u) ∧ (∀ t x, waveOp u t x = 0) ∧
    (∃ f : 𝓢(E, ℝ), u 0 = f) ∧ ∃ g : 𝓢(E, ℝ), timeDeriv u 0 = g

/-- §1.3, the Klainerman–Machedon estimate: for free waves `φ, ψ` in `d ≥ 1`,
`∫∫ |Q₀(φ, ψ)|² ≤ C ‖φ[0]‖²_{Ḣ^{(d+1)/2} × Ḣ^{(d−1)/2}} ‖ψ[0]‖²_{Ḣ¹ × L²}`. -/
theorem exists_lintegral_nullFormQ₀_sq_le [Nontrivial E] :
    ∃ C : ℝ≥0, ∀ φ ψ : ℝ → E → ℝ, IsFreeWave φ → IsFreeWave ψ →
      ∫⁻ t, ∫⁻ x, ‖nullFormQ₀ φ ψ t x‖ₑ ^ 2 ≤
        C * (homSobolevSq (((finrank ℝ E : ℝ) + 1) / 2) (fun x ↦ (φ 0 x : ℂ)) +
              homSobolevSq (((finrank ℝ E : ℝ) - 1) / 2) (fun x ↦ ((timeDeriv φ 0 x : ℝ) : ℂ))) *
          (homSobolevSq 1 (fun x ↦ (ψ 0 x : ℂ)) +
            homSobolevSq 0 (fun x ↦ ((timeDeriv ψ 0 x : ℝ) : ℂ))) := by
  sorry

/-- §1.3, failure without null structure: in `d = 3` no bound
`∫∫ |∂_t(φψ)|² ≤ C‖φ₁‖₂²‖ψ₁‖₂²` holds for free waves with data `(0, φ₁)` and `(0, ψ₁)`. -/
theorem not_exists_lintegral_timeDeriv_mul_sq_le (hd : finrank ℝ E = 3) :
    ¬∃ C : ℝ≥0, ∀ φ ψ : ℝ → E → ℝ, IsFreeWave φ → IsFreeWave ψ → φ 0 = 0 → ψ 0 = 0 →
      ∫⁻ t, ∫⁻ x, ‖timeDeriv (fun s y ↦ φ s y * ψ s y) t x‖ₑ ^ 2 ≤
        C * homSobolevSq 0 (fun x ↦ ((timeDeriv φ 0 x : ℝ) : ℂ)) *
          homSobolevSq 0 (fun x ↦ ((timeDeriv ψ 0 x : ℝ) : ℂ)) := by
  sorry

/-! ## Layer 2: the spaces `H^{s,θ}` -/

/-- The square `∫ ⟨ξ⟩^{2s}⟨|τ| − |ξ|⟩^{2θ}|𝓕f(τ, ξ)|²` of the `H^{s,θ}` norm of a function on
space-time `WithLp 2 (ℝ × E)`, with `⟨r⟩ = (1 + r²)^{1/2}` (§2.1). -/
def waveSobolevSq (s θ : ℝ) (f : WithLp 2 (ℝ × E) → ℂ) : ℝ≥0∞ :=
  ∫⁻ z : WithLp 2 (ℝ × E), ENNReal.ofReal ((1 + ‖z.snd‖ ^ 2) ^ s *
    (1 + (|z.fst| - ‖z.snd‖) ^ 2) ^ θ) * ‖𝓕 f z‖ₑ ^ 2

/-- The time derivative `∂_tf` of a function on space-time `WithLp 2 (ℝ × E)`. -/
def stTimeDeriv (f : WithLp 2 (ℝ × E) → ℂ) (z : WithLp 2 (ℝ × E)) : ℂ :=
  lineDeriv ℝ f z (WithLp.toLp 2 ((1 : ℝ), (0 : E)))

/-- The null form `Q₀(f, g) = ∂_tf∂_tg − Σ_j ∂_jf∂_jg` of functions on space-time
`WithLp 2 (ℝ × E)`, in an orthonormal basis of `E`. -/
def nullFormST (f g : WithLp 2 (ℝ × E) → ℂ) (z : WithLp 2 (ℝ × E)) : ℂ :=
  stTimeDeriv f z * stTimeDeriv g z -
    ∑ i, lineDeriv ℝ f z (WithLp.toLp 2 ((0 : ℝ), stdOrthonormalBasis ℝ E i)) *
      lineDeriv ℝ g z (WithLp.toLp 2 ((0 : ℝ), stdOrthonormalBasis ℝ E i))

/-- §2.4, the algebra property: for `d ≥ 2`, `s > d/2` and `1/2 < θ ≤ s − (d − 1)/2`,
`‖uv‖_{s,θ} ≤ C‖u‖_{s,θ}‖v‖_{s,θ}`, stated for Schwartz functions. -/
theorem exists_waveSobolevSq_mul_le (hd : 2 ≤ finrank ℝ E) {s θ : ℝ}
    (hs : (finrank ℝ E : ℝ) / 2 < s) (hθ : 1 / 2 < θ)
    (hθs : θ ≤ s - ((finrank ℝ E : ℝ) - 1) / 2) :
    ∃ C : ℝ≥0, ∀ f g : 𝓢(WithLp 2 (ℝ × E), ℂ),
      waveSobolevSq s θ (fun z ↦ f z * g z) ≤ C * waveSobolevSq s θ f * waveSobolevSq s θ g := by
  sorry

/-- §2.5, the null-form estimate: for `d ≥ 2`, `s > d/2` and `1/2 < θ ≤ s − (d − 1)/2`,
`‖Q₀(u, v)‖_{s−1,θ−1} ≤ C|u|_{s,θ}|v|_{s,θ}`, where `|u|_{s,θ}` adds `‖∂_tu‖_{s−1,θ}` to
`‖u‖_{s,θ}`; stated for Schwartz functions. -/
theorem exists_waveSobolevSq_nullFormST_le (hd : 2 ≤ finrank ℝ E) {s θ : ℝ}
    (hs : (finrank ℝ E : ℝ) / 2 < s) (hθ : 1 / 2 < θ)
    (hθs : θ ≤ s - ((finrank ℝ E : ℝ) - 1) / 2) :
    ∃ C : ℝ≥0, ∀ f g : 𝓢(WithLp 2 (ℝ × E), ℂ),
      waveSobolevSq (s - 1) (θ - 1) (nullFormST f g) ≤
        C * (waveSobolevSq s θ f + waveSobolevSq (s - 1) θ (stTimeDeriv f)) *
          (waveSobolevSq s θ g + waveSobolevSq (s - 1) θ (stTimeDeriv g)) := by
  sorry

/-! ## Layers 3–8: wave maps -/

section WaveMaps

variable {m : ℕ}

/-- The square of the `Ḣ^s` norm of a map into `ℝ^m`, summed over the components. -/
def homSobolevSqVec (s : ℝ) (f : E → EuclideanSpace ℝ (Fin m)) : ℝ≥0∞ :=
  ∑ i, homSobolevSq s (fun x ↦ (f x i : ℂ))

/-- The square of the `H^s` norm of a map into `ℝ^m`, summed over the components. -/
def sobolevSqVec (s : ℝ) (f : E → EuclideanSpace ℝ (Fin m)) : ℝ≥0∞ :=
  ∑ i, sobolevSq s (fun x ↦ (f x i : ℂ))

/-- `N ⊆ ℝ^m` is compact and is the image of a smooth retraction of an open neighbourhood of `N`;
its components are compact smooth submanifolds of `ℝ^m` without boundary, possibly of different
dimensions (Layer 3). -/
def IsSmoothRetract (N : Set (EuclideanSpace ℝ (Fin m))) : Prop :=
  IsCompact N ∧ ∃ U : Set (EuclideanSpace ℝ (Fin m)), IsOpen U ∧ N ⊆ U ∧
    ∃ r : EuclideanSpace ℝ (Fin m) → EuclideanSpace ℝ (Fin m), ContDiffOn ℝ ∞ r U ∧
      MapsTo r U N ∧ ∀ x ∈ N, r x = x

/-- A wave map on `I × E` into `N` (§3.1): `u` is smooth on `I × E`, takes values in `N`, and
`Pu(t, x)` is orthogonal to the tangent cone of `N` at `u(t, x)`. Time derivatives are two-sided,
so `I` should be open. -/
def IsWaveMapOn (N : Set (EuclideanSpace ℝ (Fin m))) (I : Set ℝ)
    (u : ℝ → E → EuclideanSpace ℝ (Fin m)) : Prop :=
  ContDiffOn ℝ ∞ (Function.uncurry u) (I ×ˢ univ) ∧ ∀ t ∈ I, ∀ x, u t x ∈ N ∧
    ∀ v ∈ tangentConeAt ℝ N (u t x), ⟪waveOp u t x, v⟫_ℝ = 0

/-- Smooth data for a wave map into `N` near `p` (§3.4): `f` and `g` are smooth, `f − p` and `g`
have compact support, `f` takes values in `N` and `g(x)` is tangent to `N` at `f(x)`. -/
def IsWaveMapData (N : Set (EuclideanSpace ℝ (Fin m))) (p : EuclideanSpace ℝ (Fin m))
    (f g : E → EuclideanSpace ℝ (Fin m)) : Prop :=
  ContDiff ℝ ∞ f ∧ ContDiff ℝ ∞ g ∧ HasCompactSupport (fun x ↦ f x - p) ∧ HasCompactSupport g ∧
    ∀ x, f x ∈ N ∧ g x ∈ tangentConeAt ℝ N (f x)

/-- §3.1: a smooth map into the unit sphere is a wave map exactly when
`Pu = (|∇u|² − |∂_tu|²)u`. -/
theorem isWaveMapOn_sphere_iff {I : Set ℝ} (hI : IsOpen I)
    {u : ℝ → E → EuclideanSpace ℝ (Fin m)} (hu : ContDiffOn ℝ ∞ (Function.uncurry u) (I ×ˢ univ))
    (h1 : ∀ t ∈ I, ∀ x, u t x ∈ Metric.sphere 0 1) :
    IsWaveMapOn (Metric.sphere 0 1) I u ↔ ∀ t ∈ I, ∀ x, waveOp u t x =
      (∑ i, ‖fderiv ℝ (u t) x (stdOrthonormalBasis ℝ E i)‖ ^ 2 - ‖timeDeriv u t x‖ ^ 2) •
        u t x := by
  sorry

/-- §3.5: for `d ≥ 2` and `s > d/2`, smooth data have a smooth wave map on a time interval that
depends only on the `H^s × H^{s−1}` norm of `(f − p, g)`. -/
theorem exists_isWaveMapOn_of_sobolev (hd : 2 ≤ finrank ℝ E)
    {N : Set (EuclideanSpace ℝ (Fin m))} (hN : IsSmoothRetract N) {p : EuclideanSpace ℝ (Fin m)}
    (hp : p ∈ N) {s : ℝ} (hs : (finrank ℝ E : ℝ) / 2 < s) (R : ℝ≥0) :
    ∃ T > (0 : ℝ), ∀ f g : E → EuclideanSpace ℝ (Fin m), IsWaveMapData N p f g →
      sobolevSqVec s (fun x ↦ f x - p) + sobolevSqVec (s - 1) g ≤ R →
      ∃ u : ℝ → E → EuclideanSpace ℝ (Fin m), IsWaveMapOn N (Ioo (-T) T) u ∧ u 0 = f ∧
        timeDeriv u 0 = g := by
  sorry

/-- §3.5: for `d ≥ 2` and `s > d/2`, on a time interval depending only on a bound `R` for the
`H^s × H^{s−1}` norms of the data, smooth wave maps depend Lipschitz continuously on their data. -/
theorem exists_sobolevSqVec_sub_le (hd : 2 ≤ finrank ℝ E)
    {N : Set (EuclideanSpace ℝ (Fin m))} (hN : IsSmoothRetract N) {p : EuclideanSpace ℝ (Fin m)}
    (hp : p ∈ N) {s : ℝ} (hs : (finrank ℝ E : ℝ) / 2 < s) (R : ℝ≥0) :
    ∃ T > (0 : ℝ), ∃ C : ℝ≥0, ∀ (f g f' g' : E → EuclideanSpace ℝ (Fin m))
      (u u' : ℝ → E → EuclideanSpace ℝ (Fin m)), IsWaveMapData N p f g → IsWaveMapData N p f' g' →
      sobolevSqVec s (fun x ↦ f x - p) + sobolevSqVec (s - 1) g ≤ R →
      sobolevSqVec s (fun x ↦ f' x - p) + sobolevSqVec (s - 1) g' ≤ R →
      IsWaveMapOn N (Ioo (-T) T) u → u 0 = f → timeDeriv u 0 = g →
      IsWaveMapOn N (Ioo (-T) T) u' → u' 0 = f' → timeDeriv u' 0 = g' → ∀ t ∈ Ioo (-T) T,
        sobolevSqVec s (u t - u' t) + sobolevSqVec (s - 1) (timeDeriv u t - timeDeriv u' t) ≤
          C * (sobolevSqVec s (f - f') + sobolevSqVec (s - 1) (g - g')) := by
  sorry

/-- §3.5, ill-posedness for `N = S³` in `d = 3`: for every `s < 3/2` there are smooth data,
arbitrarily small in `H^s × H^{s−1}` around a point `p` of `S³`, with no global smooth wave map. -/
theorem exists_isWaveMapData_not_exists_global_of_lt (hd : finrank ℝ E = 3)
    {p : EuclideanSpace ℝ (Fin 4)} (hp : p ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)
    {s : ℝ} (hs : s < 3 / 2) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ f g : E → EuclideanSpace ℝ (Fin 4), IsWaveMapData (Metric.sphere 0 1) p f g ∧
      sobolevSqVec s (fun x ↦ f x - p) + sobolevSqVec (s - 1) g < ε ∧
      ¬∃ u : ℝ → E → EuclideanSpace ℝ (Fin 4), IsWaveMapOn (Metric.sphere 0 1) univ u ∧
        u 0 = f ∧ timeDeriv u 0 = g := by
  sorry

/-- §4.1: in `d = 3`, smooth data supported in the unit ball with small `H⁴ × H³` norm have a
global smooth wave map. -/
theorem exists_global_isWaveMapOn_of_finrank_eq_three_of_small (hd : finrank ℝ E = 3)
    {N : Set (EuclideanSpace ℝ (Fin m))} (hN : IsSmoothRetract N) {p : EuclideanSpace ℝ (Fin m)}
    (hp : p ∈ N) :
    ∃ ε > (0 : ℝ≥0∞), ∀ f g : E → EuclideanSpace ℝ (Fin m), IsWaveMapData N p f g →
      tsupport (fun x ↦ f x - p) ⊆ Metric.closedBall 0 1 → tsupport g ⊆ Metric.closedBall 0 1 →
      sobolevSqVec 4 (fun x ↦ f x - p) + sobolevSqVec 3 g < ε →
      ∃ u : ℝ → E → EuclideanSpace ℝ (Fin m), IsWaveMapOn N univ u ∧ u 0 = f ∧
        timeDeriv u 0 = g := by
  sorry

/-- §4.2: in `d = 1`, smooth data with `f − p` and `g` compactly supported have a global smooth
wave map. -/
theorem exists_global_isWaveMapOn_of_finrank_eq_one (hd : finrank ℝ E = 1)
    {N : Set (EuclideanSpace ℝ (Fin m))} (hN : IsSmoothRetract N) {p : EuclideanSpace ℝ (Fin m)}
    {f g : E → EuclideanSpace ℝ (Fin m)} (hfg : IsWaveMapData N p f g) :
    ∃ u : ℝ → E → EuclideanSpace ℝ (Fin m), IsWaveMapOn N univ u ∧ u 0 = f ∧
      timeDeriv u 0 = g := by
  sorry

/-- §5.3: in `d ≥ 4`, smooth data with small `Ḣ^{d/2} × Ḣ^{d/2−1}` norm have a global smooth wave
map. -/
theorem exists_global_isWaveMapOn_of_four_le_finrank_of_small (hd : 4 ≤ finrank ℝ E)
    {N : Set (EuclideanSpace ℝ (Fin m))} (hN : IsSmoothRetract N) {p : EuclideanSpace ℝ (Fin m)}
    (hp : p ∈ N) :
    ∃ ε > (0 : ℝ≥0∞), ∀ f g : E → EuclideanSpace ℝ (Fin m), IsWaveMapData N p f g →
      homSobolevSqVec ((finrank ℝ E : ℝ) / 2) (fun x ↦ f x - p) +
          homSobolevSqVec ((finrank ℝ E : ℝ) / 2 - 1) g < ε →
      ∃ u : ℝ → E → EuclideanSpace ℝ (Fin m), IsWaveMapOn N univ u ∧ u 0 = f ∧
        timeDeriv u 0 = g := by
  sorry

/-- §6.3: in `d ≥ 5`, for `|s′ − d/2| < 1/2`, smooth data in the unit sphere with small
`Ḣ^{d/2} × Ḣ^{d/2−1}` norm have a global smooth wave map, whose `Ḣ^{s′} × Ḣ^{s′−1}` norm stays
bounded by that of the data; `ε` and `C` depend on `s′`. -/
theorem exists_global_isWaveMapOn_sphere_of_five_le_finrank_of_small (hd : 5 ≤ finrank ℝ E)
    {p : EuclideanSpace ℝ (Fin m)} (hp : p ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin m)) 1)
    {s' : ℝ} (hs' : |s' - (finrank ℝ E : ℝ) / 2| < 1 / 2) :
    ∃ ε > (0 : ℝ≥0∞), ∃ C : ℝ≥0, ∀ f g : E → EuclideanSpace ℝ (Fin m),
      IsWaveMapData (Metric.sphere 0 1) p f g →
      homSobolevSqVec ((finrank ℝ E : ℝ) / 2) (fun x ↦ f x - p) +
          homSobolevSqVec ((finrank ℝ E : ℝ) / 2 - 1) g < ε →
      ∃ u : ℝ → E → EuclideanSpace ℝ (Fin m), IsWaveMapOn (Metric.sphere 0 1) univ u ∧
        u 0 = f ∧ timeDeriv u 0 = g ∧ ∀ t,
          homSobolevSqVec s' (fun x ↦ u t x - p) + homSobolevSqVec (s' - 1) (timeDeriv u t) ≤
            C * (homSobolevSqVec s' (fun x ↦ f x - p) + homSobolevSqVec (s' - 1) g) := by
  sorry

/-- §8.1: in `d ≥ 2`, smooth data in the unit sphere with small `Ḣ^{d/2} × Ḣ^{d/2−1}` norm have a
global smooth wave map. -/
theorem exists_global_isWaveMapOn_sphere_of_small (hd : 2 ≤ finrank ℝ E)
    {p : EuclideanSpace ℝ (Fin m)} (hp : p ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin m)) 1) :
    ∃ ε > (0 : ℝ≥0∞), ∀ f g : E → EuclideanSpace ℝ (Fin m),
      IsWaveMapData (Metric.sphere 0 1) p f g →
      homSobolevSqVec ((finrank ℝ E : ℝ) / 2) (fun x ↦ f x - p) +
          homSobolevSqVec ((finrank ℝ E : ℝ) / 2 - 1) g < ε →
      ∃ u : ℝ → E → EuclideanSpace ℝ (Fin m), IsWaveMapOn (Metric.sphere 0 1) univ u ∧
        u 0 = f ∧ timeDeriv u 0 = g := by
  sorry

/-- §8.2 for `d = 2`: smooth data with small `Ḣ¹ × L²` norm have a global smooth wave map into a
compact target, whose `Ḣ^s × Ḣ^{s−1}` norm stays bounded by that of the data for `s ≥ 1`. -/
theorem exists_global_isWaveMapOn_of_finrank_eq_two_of_small (hd : finrank ℝ E = 2)
    {N : Set (EuclideanSpace ℝ (Fin m))} (hN : IsSmoothRetract N) {p : EuclideanSpace ℝ (Fin m)}
    (hp : p ∈ N) :
    ∃ ε > (0 : ℝ≥0∞),
      (∀ f g : E → EuclideanSpace ℝ (Fin m), IsWaveMapData N p f g →
        homSobolevSqVec 1 (fun x ↦ f x - p) + homSobolevSqVec 0 g < ε →
        ∃ u : ℝ → E → EuclideanSpace ℝ (Fin m), IsWaveMapOn N univ u ∧ u 0 = f ∧
          timeDeriv u 0 = g) ∧
      ∀ s : ℝ, 1 ≤ s → ∃ C : ℝ≥0,
        ∀ (f g : E → EuclideanSpace ℝ (Fin m)) (u : ℝ → E → EuclideanSpace ℝ (Fin m)),
        IsWaveMapData N p f g → homSobolevSqVec 1 (fun x ↦ f x - p) + homSobolevSqVec 0 g < ε →
        IsWaveMapOn N univ u → u 0 = f → timeDeriv u 0 = g → ∀ t,
          homSobolevSqVec s (fun x ↦ u t x - p) + homSobolevSqVec (s - 1) (timeDeriv u t) ≤
            C * (homSobolevSqVec s (fun x ↦ f x - p) + homSobolevSqVec (s - 1) g) := by
  sorry

end WaveMaps

/-! ## Layer 12: the Zakharov system -/

/-- A smooth solution on `I × E` of the Zakharov system in Hamiltonian form (Layer 12):
`i∂_tu + Δu = nu`, `∂_tn = −div V` and `∂_tV = −∇(n + |u|²)`. Time derivatives are two-sided, so
`I` should be open. -/
def IsZakharovSolution (I : Set ℝ) (u : ℝ → E → ℂ) (n : ℝ → E → ℝ) (V : ℝ → E → E) : Prop :=
  ContDiffOn ℝ ∞ (Function.uncurry u) (I ×ˢ univ) ∧
    ContDiffOn ℝ ∞ (Function.uncurry n) (I ×ˢ univ) ∧
    ContDiffOn ℝ ∞ (Function.uncurry V) (I ×ˢ univ) ∧ ∀ t ∈ I, ∀ x,
      Complex.I * timeDeriv u t x + Δ (u t) x = (n t x : ℂ) * u t x ∧
      timeDeriv n t x = -LinearMap.trace ℝ E (fderiv ℝ (V t) x).toLinearMap ∧
      timeDeriv V t x = -gradient (fun y ↦ n t y + ‖u t y‖ ^ 2) x

/-- The square `‖u(t)‖₂² + ‖∇u(t)‖₂² + ‖n(t)‖₂² + ‖V(t)‖₂²` of the energy norm of §12.3. -/
def zakharovEnergySq (u : ℝ → E → ℂ) (n : ℝ → E → ℝ) (V : ℝ → E → E) (t : ℝ) : ℝ≥0∞ :=
  (∫⁻ x, ‖u t x‖ₑ ^ 2) + (∫⁻ x, ∑ i, ‖fderiv ℝ (u t) x (stdOrthonormalBasis ℝ E i)‖ₑ ^ 2) +
    (∫⁻ x, ‖n t x‖ₑ ^ 2) + ∫⁻ x, ‖V t x‖ₑ ^ 2

/-- The Hamiltonian `H = ∫ (|∇u|² + ½(n² + |V|²) + n|u|²)` of Schwartz data (§12.1). -/
def zakharovHamiltonian (u : 𝓢(E, ℂ)) (n : 𝓢(E, ℝ)) (V : 𝓢(E, E)) : ℝ :=
  ∫ x, ((∑ i, ‖fderiv ℝ u x (stdOrthonormalBasis ℝ E i)‖ ^ 2) + (n x ^ 2 + ‖V x‖ ^ 2) / 2 +
    n x * ‖u x‖ ^ 2)

variable (E) in
/-- The best constant `C_GN` of `∫|f|⁴ ≤ C‖∇f‖₂²‖f‖₂²` over Schwartz functions (§12.3). The
inequality holds only for `d = 2`, where `C_GN = 2‖Q‖₂^{−2}` for the ground state `Q` of
`−ΔQ + Q = Q³` (SolitaryWavesAndBlowUp's `gagliardoNirenbergConst E 2 (∫ Q²)`); for `d ≠ 2` the
set is empty and the value is the junk `0`. -/
def zakharovGN : ℝ :=
  sInf {C : ℝ | 0 ≤ C ∧ ∀ f : 𝓢(E, ℂ), ∫ x, ‖f x‖ ^ 4 ≤
    C * (∫ x, ∑ i, ‖fderiv ℝ f x (stdOrthonormalBasis ℝ E i)‖ ^ 2) * ∫ x, ‖f x‖ ^ 2}

/-- §12.3 for `d = 2`: Schwartz data with `C_GN‖u₀‖₂² < 2` have a global smooth solution of the
Zakharov system, bounded in the energy norm. -/
theorem exists_global_isZakharovSolution_of_mass_lt (hd : finrank ℝ E = 2) (u₀ : 𝓢(E, ℂ))
    (n₀ : 𝓢(E, ℝ)) (V₀ : 𝓢(E, E)) (hu₀ : zakharovGN E * ∫ x, ‖u₀ x‖ ^ 2 < 2) :
    ∃ (u : ℝ → E → ℂ) (n : ℝ → E → ℝ) (V : ℝ → E → E), IsZakharovSolution univ u n V ∧
      u 0 = u₀ ∧ n 0 = n₀ ∧ V 0 = V₀ ∧ ∃ M : ℝ≥0, ∀ t, zakharovEnergySq u n V t ≤ M := by
  sorry

/-- §12.3 for `d = 3`: there is `c > 0` such that Schwartz data with `‖u₀‖₂²‖∇u₀‖₂² < c` and
`‖u₀‖₂²H(0) < c` have a global smooth solution of the Zakharov system, bounded in the energy
norm. -/
theorem exists_global_isZakharovSolution_of_finrank_eq_three_of_small (hd : finrank ℝ E = 3) :
    ∃ c > (0 : ℝ), ∀ (u₀ : 𝓢(E, ℂ)) (n₀ : 𝓢(E, ℝ)) (V₀ : 𝓢(E, E)),
      (∫ x, ‖u₀ x‖ ^ 2) * (∫ x, ∑ i, ‖fderiv ℝ u₀ x (stdOrthonormalBasis ℝ E i)‖ ^ 2) < c →
      (∫ x, ‖u₀ x‖ ^ 2) * zakharovHamiltonian u₀ n₀ V₀ < c →
      ∃ (u : ℝ → E → ℂ) (n : ℝ → E → ℝ) (V : ℝ → E → E), IsZakharovSolution univ u n V ∧
        u 0 = u₀ ∧ n 0 = n₀ ∧ V 0 = V₀ ∧ ∃ M : ℝ≥0, ∀ t, zakharovEnergySq u n V t ≤ M := by
  sorry

end Space

/-! ## Layers 9–10: gauge theories on `ℝ³` -/

section Gauge

/-- Space `ℝ³`. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- The partial derivative `∂_jf` on `ℝ³`. -/
def partialDeriv {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M] (j : Fin 3) (f : E3 → M)
    (x : E3) : M :=
  fderiv ℝ f x (EuclideanSpace.single j 1)

attribute [local instance] Matrix.frobeniusNormedAddCommGroup Matrix.frobeniusNormedSpace

variable {r : ℕ}

/-- The magnetic part `F_{jk} = ∂_jA_k − ∂_kA_j + [A_j, A_k]` of the curvature of a matrix-valued
potential on `ℝ³`. -/
def ymCurvature (A : E3 → Fin 3 → Matrix (Fin r) (Fin r) ℂ) (x : E3) (j k : Fin 3) :
    Matrix (Fin r) (Fin r) ℂ :=
  partialDeriv j (fun y ↦ A y k) x - partialDeriv k (fun y ↦ A y j) x +
    (A x j * A x k - A x k * A x j)

/-- The covariant derivative `D_jB = ∂_jB + [A_j, B]` of a matrix-valued function on `ℝ³`. -/
def covDeriv (A : E3 → Fin 3 → Matrix (Fin r) (Fin r) ℂ) (j : Fin 3)
    (B : E3 → Matrix (Fin r) (Fin r) ℂ) (x : E3) : Matrix (Fin r) (Fin r) ℂ :=
  partialDeriv j B x + (A x j * B x - B x * A x j)

variable (r) in
/-- A smooth solution on `I × ℝ³` of the Yang–Mills equation with structure group `U(r)` in the
temporal gauge `A₀ = 0` (§9.1): the potential is skew-Hermitian, `∂_t²A_k = Σ_j D_jF_{jk}`, and
the constraint `Σ_j D_j∂_tA_j = 0` holds. Time derivatives are two-sided, so `I` should be open. -/
def IsTemporalYangMills (I : Set ℝ) (A : ℝ → E3 → Fin 3 → Matrix (Fin r) (Fin r) ℂ) : Prop :=
  ContDiffOn ℝ ∞ (Function.uncurry A) (I ×ˢ univ) ∧ ∀ t ∈ I, ∀ x,
    (∀ j, (A t x j)ᴴ = -A t x j) ∧
    (∀ k, deriv (deriv fun s ↦ A s x k) t =
      ∑ j, covDeriv (A t) j (fun y ↦ ymCurvature (A t) y j k) x) ∧
    ∑ j, covDeriv (A t) j (fun y ↦ deriv (fun s ↦ A s y j) t) x = 0

/-- §9.4 for `G = U(r)`: smooth compactly supported skew-Hermitian data `(A(0), ∂_tA(0)) = (f, g)`
that satisfy the constraint have a global smooth Yang–Mills field in the temporal gauge. -/
theorem exists_global_isTemporalYangMills (f g : E3 → Fin 3 → Matrix (Fin r) (Fin r) ℂ)
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f)
    (hgc : HasCompactSupport g) (hfs : ∀ x j, (f x j)ᴴ = -f x j)
    (hgs : ∀ x j, (g x j)ᴴ = -g x j) (hC : ∀ x, ∑ j, covDeriv f j (fun y ↦ g y j) x = 0) :
    ∃ A : ℝ → E3 → Fin 3 → Matrix (Fin r) (Fin r) ℂ, IsTemporalYangMills r univ A ∧
      A 0 = f ∧ (fun x j ↦ deriv (fun s ↦ A s x j) 0) = g := by
  sorry

/-- The covariant derivative `D_jφ = ∂_jφ + ia_jφ` of the Maxwell–Klein–Gordon equation. -/
def mkgCov (a : E3 → E3) (j : Fin 3) (φ : E3 → ℂ) (x : E3) : ℂ :=
  partialDeriv j φ x + Complex.I * (a x j : ℂ) * φ x

/-- The covariant time derivative `D₀φ = ∂_tφ + ia₀φ`. -/
def mkgCov₀ (a₀ : ℝ → E3 → ℝ) (φ : ℝ → E3 → ℂ) (t : ℝ) (x : E3) : ℂ :=
  deriv (fun s ↦ φ s x) t + Complex.I * (a₀ t x : ℂ) * φ t x

/-- A smooth solution on `I × ℝ³` of the massless Maxwell–Klein–Gordon equation
`∂^αF_{αβ} = Im(φ̄D_βφ)`, `D^αD_αφ = 0` with potential `(a₀, a)`, `D_α = ∂_α + ia_α` and the metric
`diag(−1, 1, 1, 1)` (Layer 10). Time derivatives are two-sided, so `I` should be open. -/
def IsMKGSolution (I : Set ℝ) (a₀ : ℝ → E3 → ℝ) (a : ℝ → E3 → E3) (φ : ℝ → E3 → ℂ) : Prop :=
  ContDiffOn ℝ ∞ (Function.uncurry a₀) (I ×ˢ univ) ∧
    ContDiffOn ℝ ∞ (Function.uncurry a) (I ×ˢ univ) ∧
    ContDiffOn ℝ ∞ (Function.uncurry φ) (I ×ˢ univ) ∧ ∀ t ∈ I, ∀ x,
      ∑ j, partialDeriv j (fun y ↦ partialDeriv j (a₀ t) y - deriv (fun s ↦ a s y j) t) x =
        ((starRingEnd ℂ) (φ t x) * mkgCov₀ a₀ φ t x).im ∧
      (∀ k, -deriv (fun s ↦ deriv (fun σ ↦ a σ x k) s - partialDeriv k (a₀ s) x) t +
          ∑ j, partialDeriv j (fun y ↦ partialDeriv j (fun z ↦ a t z k) y -
            partialDeriv k (fun z ↦ a t z j) y) x =
        ((starRingEnd ℂ) (φ t x) * mkgCov (a t) k (φ t) x).im) ∧
      deriv (fun s ↦ mkgCov₀ a₀ φ s x) t + Complex.I * (a₀ t x : ℂ) * mkgCov₀ a₀ φ t x =
        ∑ j, mkgCov (a t) j (mkgCov (a t) j (φ t)) x

/-- The sum `‖∇a(t)‖₂² + ‖∂_ta(t)‖₂² + ‖φ(t)‖₂² + ‖∇φ(t)‖₂² + ‖∂_tφ(t)‖₂²`, comparable to the
square of `𝓘(t) = ‖∇a(t)‖₂ + ‖∂_ta(t)‖₂ + ‖φ(t)‖_{H¹} + ‖∂_tφ(t)‖₂` of §10.2. -/
def mkgNormSq (a : ℝ → E3 → E3) (φ : ℝ → E3 → ℂ) (t : ℝ) : ℝ≥0∞ :=
  (∑ j, ∑ k, ∫⁻ x, ‖partialDeriv k (fun y ↦ a t y j) x‖ₑ ^ 2) +
    (∑ j, ∫⁻ x, ‖deriv (fun s ↦ a s x j) t‖ₑ ^ 2) + (∫⁻ x, ‖φ t x‖ₑ ^ 2) +
    (∑ k, ∫⁻ x, ‖partialDeriv k (φ t) x‖ₑ ^ 2) + ∫⁻ x, ‖deriv (fun s ↦ φ s x) t‖ₑ ^ 2

/-- A smooth function on `ℝ³` all of whose derivatives are square integrable. -/
def MemHInfty {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M] (f : E3 → M) : Prop :=
  ContDiff ℝ ∞ f ∧ ∀ k : ℕ, MemLp (fun x ↦ iteratedFDeriv ℝ k f x) 2

/-- §9.4 for `G = U(1)`: smooth compactly supported data `(a(0), ∂_ta(0), φ(0), ∂_tφ(0))` that
satisfy the constraint `Σ_k ∂_k∂_ta_k = −Im(φ̄∂_tφ)` have a global smooth solution of the
Maxwell–Klein–Gordon equation in the temporal gauge. -/
theorem exists_global_isMKGSolution_temporal (ad ed : E3 → E3) (φ₀ φ₁ : E3 → ℂ)
    (ha : ContDiff ℝ ∞ ad) (he : ContDiff ℝ ∞ ed) (hφ₀ : ContDiff ℝ ∞ φ₀) (hφ₁ : ContDiff ℝ ∞ φ₁)
    (hac : HasCompactSupport ad) (hec : HasCompactSupport ed) (hφ₀c : HasCompactSupport φ₀)
    (hφ₁c : HasCompactSupport φ₁)
    (hC : ∀ x, ∑ k, partialDeriv k (fun y ↦ ed y k) x = -((starRingEnd ℂ) (φ₀ x) * φ₁ x).im) :
    ∃ (a : ℝ → E3 → E3) (φ : ℝ → E3 → ℂ), IsMKGSolution univ (fun _ _ ↦ 0) a φ ∧ a 0 = ad ∧
      (fun x ↦ deriv (fun s ↦ a s x) 0) = ed ∧ φ 0 = φ₀ ∧
      (fun x ↦ deriv (fun s ↦ φ s x) 0) = φ₁ := by
  sorry

/-- A smooth global solution of the Maxwell–Klein–Gordon equation in the Coulomb gauge `div a = 0`
(§10.2) whose potentials `a₀(t)` and `a(t)` tend to `0` at infinity and whose fields `∇a₀`, `∇a`,
`∂_ta`, `φ` and `∂_tφ` have square-integrable derivatives of every order at each time. The decay
excludes the gauge transformations by `e^{iχ(t)}` and `e^{ic·x}` that keep the other conditions. -/
def IsSmoothCoulombMKG (a₀ : ℝ → E3 → ℝ) (a : ℝ → E3 → E3) (φ : ℝ → E3 → ℂ) : Prop :=
  IsMKGSolution univ a₀ a φ ∧ (∀ t x, ∑ j, partialDeriv j (fun y ↦ a t y j) x = 0) ∧ ∀ t,
    Filter.Tendsto (a₀ t) (Filter.cocompact E3) (nhds 0) ∧
    Filter.Tendsto (a t) (Filter.cocompact E3) (nhds 0) ∧
    MemHInfty (fderiv ℝ (a₀ t)) ∧ MemHInfty (fderiv ℝ (a t)) ∧
    MemHInfty (fun x ↦ deriv (fun s ↦ a s x) t) ∧ MemHInfty (φ t) ∧
    MemHInfty (fun x ↦ deriv (fun s ↦ φ s x) t)

/-- §10.2, the bound (i) for smooth Coulomb solutions: for every `R` there is `C` with
`𝓘(t)² ≤ C(1 + |t|)²𝓘(0)²` when `𝓘(0)² ≤ R`. -/
theorem exists_mkgNormSq_le (R : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ (a₀ : ℝ → E3 → ℝ) (a : ℝ → E3 → E3) (φ : ℝ → E3 → ℂ),
      IsSmoothCoulombMKG a₀ a φ → mkgNormSq a φ 0 ≤ R → ∀ t : ℝ,
        mkgNormSq a φ t ≤ C * ENNReal.ofReal ((1 + |t|) ^ 2) * mkgNormSq a φ 0 := by
  sorry

/-- §10.2, continuous dependence for smooth Coulomb solutions: for every `R` and `T` there is `C`
with `𝓘[difference](t)² ≤ C 𝓘[difference](0)²` for `|t| ≤ T` when both solutions have
`𝓘(0)² ≤ R`. -/
theorem exists_mkgNormSq_sub_le (R T : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ (a₀ a₀' : ℝ → E3 → ℝ) (a a' : ℝ → E3 → E3) (φ φ' : ℝ → E3 → ℂ),
      IsSmoothCoulombMKG a₀ a φ → IsSmoothCoulombMKG a₀' a' φ' →
      mkgNormSq a φ 0 ≤ R → mkgNormSq a' φ' 0 ≤ R → ∀ t : ℝ, |t| ≤ T →
      mkgNormSq (a - a') (φ - φ') t ≤ C * mkgNormSq (a - a') (φ - φ') 0 := by
  sorry

end Gauge

end TauCetiRoadmap.GeometricWaveEquations
