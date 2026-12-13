module

public import Mathlib
public import TauCeti.Analysis.Complex.Laurent.Basic
public import TauCeti.Analysis.Contour.StarConvex

/-!
# Analytic combinatorics: singularity analysis and saddle points: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The README's other headlines are
targets of the same standing, stated there in prose with their locators or proof routes, and are
not stated here: the leading term read off from the expansion of §2.2, the single-singularity
form of §3.3 and its little-o variant, the termwise expansions of §§4.1–4.2, the periodic case
of §5.2, and the saddle-point bound of §6.1.

The conventions of the README are used throughout. A generating function is a function
`f : ℂ → ℂ` together with its coefficient sequence `a : ℕ → ℂ`, tied by
`∀ z ∈ Metric.ball 0 r, HasSum (fun n ↦ a n * z ^ n) (f z)`. Powers of complex numbers are
Mathlib's principal `cpow`; comparison functions are real and use `Real.rpow` of norms. Mathlib's
`Complex.Gamma` vanishes at the poles `0, -1, -2, …`, so `(Gamma α)⁻¹` is the entire function
`1/Γ(α)` without exception. The definitions carry no `sorry`. The implementation namespace of the
README is `TauCeti`; the prototypes live in this roadmap's namespace.
-/

@[expose] public section

noncomputable section

open Filter Asymptotics Set Complex
open scoped Topology ENNReal Real

namespace TauCetiRoadmap.AnalyticCombinatoricsSingularityAnalysis

/-! ## Layer 1: Δ-domains -/

section DeltaDomains

/-- 1.1: the Δ-domain `Δ(φ, R) = {z : |z| < R, z ≠ 1, |arg(z − 1)| > φ}` at `1`
(Flajolet–Sedgewick, Definition VI.1). -/
def deltaDomain (φ R : ℝ) : Set ℂ :=
  {z | ‖z‖ < R ∧ z ≠ 1 ∧ φ < |arg (z - 1)|}

/-- 1.1: the Δ-domain at `ζ`, the image of `Δ(φ, R)` under `z ↦ ζ z` for `ζ ≠ 0`. -/
def deltaDomainAt (ζ : ℂ) (φ R : ℝ) : Set ℂ :=
  {z | z / ζ ∈ deltaDomain φ R}

/-- 1.1: for `0 ≤ φ ≤ π/2` and `R ≥ 1`, `Δ(φ, R)` is open, star-shaped about `0`, contains the
open unit disc and has `1` in its closure. -/
theorem deltaDomain_basic {φ R : ℝ} (hφ : 0 ≤ φ) (hφ' : φ ≤ π / 2) (hR : 1 ≤ R) :
    IsOpen (deltaDomain φ R) ∧ StarConvex ℝ 0 (deltaDomain φ R) ∧
      Metric.ball (0 : ℂ) 1 ⊆ deltaDomain φ R ∧ (1 : ℂ) ∈ closure (deltaDomain φ R) := by
  sorry

end DeltaDomains

/-! ## Layer 2: the standard scale -/

section StandardScale

/-- 2.1: the coefficients `d_j(α) = (−1)^(j+1) (B_{j+1}(α) − B_{j+1}(1)) / (j (j + 1))` for
`j ≥ 1`, and `d_0 = 0`, of the expansion of `log Γ(n + α) − log Γ(n + 1) − (α − 1) log n`
in powers of `1/n`. -/
def gammaRatioLogCoeff (α : ℂ) (j : ℕ) : ℂ :=
  if j = 0 then 0 else
    (-1) ^ (j + 1) * (Polynomial.aeval α (Polynomial.bernoulli (j + 1)) -
      Polynomial.aeval (1 : ℂ) (Polynomial.bernoulli (j + 1))) / ((j : ℂ) * (j + 1))

/-- 2.1: the coefficient `e_k(α)` of `n^(−k)` in the expansion of `[zⁿ](1 − z)^(−α)` relative to
`n^(α−1)/Γ(α)`: the `k`-th coefficient of `exp (∑_j d_j(α) w^j)`. -/
def standardScaleCoeff (α : ℂ) (k : ℕ) : ℂ :=
  PowerSeries.coeff k
    ((PowerSeries.subst (PowerSeries.mk (gammaRatioLogCoeff α)) (PowerSeries.exp ℂ) :
      PowerSeries ℂ))

/-- 2.1: the full expansion of the coefficients of `(1 − z)^(−α)` in descending powers of `n`
(Flajolet–Sedgewick, Theorem VI.1; DLMF 5.11.13 with `a = α`, `b = 1`), with its leading term. -/
theorem ringChoose_expansion (α : ℂ) :
    (∀ N : ℕ, (fun n : ℕ ↦ Ring.choose (α + n - 1) n -
        (n : ℂ) ^ (α - 1) * (Gamma α)⁻¹ *
          ∑ k ∈ Finset.range N, standardScaleCoeff α k / (n : ℂ) ^ k)
      =O[atTop] fun n ↦ (n : ℝ) ^ (α.re - 1 - N)) ∧
    (fun n : ℕ ↦ Ring.choose (α + n - 1) n) ~[atTop]
      fun n ↦ (n : ℂ) ^ (α - 1) * (Gamma α)⁻¹ := by
  sorry

/-- 2.1: `e_k` is a polynomial in `α` of degree at most `2k`, and for `k ≥ 1` it is divisible
by `α (α − 1) ⋯ (α − k)` (for `k = 0`, `e₀ = 1`). -/
theorem standardScaleCoeff_polynomial (k : ℕ) :
    ∃ P : Polynomial ℂ, P.natDegree ≤ 2 * k ∧ (1 ≤ k → descPochhammer ℂ (k + 1) ∣ P) ∧
      ∀ α : ℂ, standardScaleCoeff α k = P.eval α := by
  sorry

/-- 2.2: the logarithmic factor `λ(z) = z⁻¹ log (1/(1 − z))`, with its removable value `1`
at `0` (Flajolet–Sedgewick, (29) of Chapter VI). -/
def logFactor (z : ℂ) : ℂ :=
  if z = 0 then 1 else -log (1 - z) / z

/-- 2.2: the functions `(1 − z)^(−α) λ(z)^β` of the standard scale. -/
def standardFn (α β : ℂ) (z : ℂ) : ℂ :=
  (1 - z) ^ (-α) * logFactor z ^ β

/-- 2.2: the Taylor coefficients of `standardFn α β` at `0`. -/
def standardCoeff (α β : ℂ) (n : ℕ) : ℂ :=
  iteratedDeriv n (standardFn α β) 0 / n.factorial

/-- 2.2: `λ` is holomorphic off the ray `[1, ∞)`, has positive real part on the closed unit disc
minus `1`, and has the Taylor series `∑ zⁿ/(n + 1)` on the unit disc. -/
theorem logFactor_basic :
    DifferentiableOn ℂ logFactor {z | 1 - z ∈ slitPlane} ∧
      (∀ z : ℂ, ‖z‖ ≤ 1 → z ≠ 1 → 0 < (logFactor z).re) ∧
      ∀ z ∈ Metric.ball (0 : ℂ) 1,
        HasSum (fun n : ℕ ↦ z ^ n / (n + 1 : ℂ)) (logFactor z) := by
  sorry

/-- 2.2: the expansion of the coefficients of `(1 − z)^(−α) λ(z)^β` in descending powers of
`log n` (Flajolet–Sedgewick, Theorem VI.2), for all complex `α` and `β`. -/
theorem standardCoeff_expansion (α β : ℂ) (N : ℕ) :
    (fun n : ℕ ↦ standardCoeff α β n -
        (n : ℂ) ^ (α - 1) * (Real.log n : ℂ) ^ β *
          ∑ k ∈ Finset.range N, (descPochhammer ℂ k).eval β / (k.factorial : ℂ) *
            iteratedDeriv k (fun s : ℂ ↦ (Gamma s)⁻¹) α / (Real.log n : ℂ) ^ k)
      =O[atTop] fun n ↦ (n : ℝ) ^ (α.re - 1) * Real.log n ^ (β.re - N) := by
  sorry

/-- 2.3: the exact coefficients of `(1 − z)^(−α) log (1/(1 − z))` through the shifted harmonic
numbers (Flajolet–Sedgewick, Note VI.8). -/
theorem hasSum_one_sub_cpow_mul_log {α : ℂ} (hα : ∀ m : ℕ, α ≠ -m) {z : ℂ}
    (hz : z ∈ Metric.ball (0 : ℂ) 1) :
    HasSum (fun n : ℕ ↦ Ring.choose (α + n - 1) n *
        (∑ j ∈ Finset.range n, (j + α)⁻¹) * z ^ n)
      ((1 - z) ^ (-α) * -log (1 - z)) := by
  sorry

end StandardScale

/-! ## Layer 3: transfer theorems -/

section Transfer

variable {φ R : ℝ} {f : ℂ → ℂ} {a : ℕ → ℂ}

/-- 3.1: big-O transfer (Flajolet–Sedgewick, Theorem VI.3 (i)). -/
theorem coeff_isBigO_of_isBigO (hφ' : φ < π / 2) (hR : 1 < R) {α β : ℝ}
    (hf : DifferentiableOn ℂ f (deltaDomain φ R))
    (ha : ∀ z ∈ Metric.ball (0 : ℂ) 1, HasSum (fun n ↦ a n * z ^ n) (f z))
    (hO : f =O[𝓝[deltaDomain φ R] 1] fun z ↦ ‖1 - z‖ ^ (-α) * Real.log ‖1 - z‖⁻¹ ^ β) :
    a =O[atTop] fun n ↦ (n : ℝ) ^ (α - 1) * Real.log n ^ β := by
  sorry

/-- 3.1: little-o transfer (Flajolet–Sedgewick, Theorem VI.3 (ii)). -/
theorem coeff_isLittleO_of_isLittleO (hφ' : φ < π / 2) (hR : 1 < R) {α β : ℝ}
    (hf : DifferentiableOn ℂ f (deltaDomain φ R))
    (ha : ∀ z ∈ Metric.ball (0 : ℂ) 1, HasSum (fun n ↦ a n * z ^ n) (f z))
    (ho : f =o[𝓝[deltaDomain φ R] 1] fun z ↦ ‖1 - z‖ ^ (-α) * Real.log ‖1 - z‖⁻¹ ^ β) :
    a =o[atTop] fun n ↦ (n : ℝ) ^ (α - 1) * Real.log n ^ β := by
  sorry

/-- 3.2: transfer of an algebraic singularity at a dominant singularity `ρ`
(Flajolet–Sedgewick, Corollary VI.1 and Theorem VI.4). -/
theorem coeff_isEquivalent_of_isEquivalent (hφ' : φ < π / 2) (hR : 1 < R)
    {ρ C α : ℂ} (hρ : ρ ≠ 0) (hα : ∀ m : ℕ, α ≠ -m)
    (hf : DifferentiableOn ℂ f (deltaDomainAt ρ φ R))
    (ha : ∀ z ∈ Metric.ball (0 : ℂ) ‖ρ‖, HasSum (fun n ↦ a n * z ^ n) (f z))
    (hfe : f ~[𝓝[deltaDomainAt ρ φ R] ρ] fun z ↦ C * (1 - z / ρ) ^ (-α)) :
    a ~[atTop] fun n ↦ C * ρ⁻¹ ^ n * (n : ℂ) ^ (α - 1) * (Gamma α)⁻¹ := by
  sorry

/-- 3.3: singularity analysis with finitely many dominant singularities `ζ i`, `|ζ i| = ρ`
(Flajolet–Sedgewick, Theorems VI.4 and VI.5). The singular part at `ζ i` is
`∑_{k ∈ s} c i k · standardFn (α i k) (β i k) (z/ζ i)`. -/
theorem coeff_sub_isBigO_of_singularExpansions (hφ' : φ < π / 2) (hR : 1 < R)
    {r : ℕ} {ζ : Fin r → ℂ} {ρ : ℝ} (hρ : 0 < ρ) (hζ : ∀ i, ‖ζ i‖ = ρ)
    (hinj : Function.Injective ζ) {ι : Type*} (s : Finset ι) (c α β : Fin r → ι → ℂ)
    {A B : ℝ} (hf : DifferentiableOn ℂ f (⋂ i, deltaDomainAt (ζ i) φ R))
    (ha : ∀ z ∈ Metric.ball (0 : ℂ) ρ, HasSum (fun n ↦ a n * z ^ n) (f z))
    (hexp : ∀ i, (fun z ↦ f z - ∑ k ∈ s, c i k * standardFn (α i k) (β i k) (z / ζ i))
      =O[𝓝[⋂ j, deltaDomainAt (ζ j) φ R] (ζ i)]
        fun z ↦ ‖1 - z / ζ i‖ ^ (-A) * Real.log ‖1 - z / ζ i‖⁻¹ ^ B) :
    (fun n ↦ a n - ∑ i, (ζ i)⁻¹ ^ n * ∑ k ∈ s, c i k * standardCoeff (α i k) (β i k) n)
      =O[atTop] fun n ↦ ρ⁻¹ ^ n * (n : ℝ) ^ (A - 1) * Real.log n ^ B := by
  sorry

/-- 3.4: transfer of large negative exponents from the whole unit disc, with no continuation
(Flajolet–Sedgewick, Note VI.10). -/
theorem coeff_isBigO_of_norm_le_on_ball {α C : ℝ} (hα : 1 < α)
    (hf : DifferentiableOn ℂ f (Metric.ball 0 1))
    (ha : ∀ z ∈ Metric.ball (0 : ℂ) 1, HasSum (fun n ↦ a n * z ^ n) (f z))
    (hC : ∀ z ∈ Metric.ball (0 : ℂ) 1, ‖f z‖ ≤ C * ‖1 - z‖ ^ (-α)) :
    a =O[atTop] fun n ↦ (n : ℝ) ^ (α - 1) := by
  sorry

end Transfer

/-! ## Layer 4: closure under differentiation and integration -/

section Closure

variable {φ R A : ℝ}

/-- 4.1: singular differentiation (Flajolet–Sedgewick, Theorem VI.8): a bound
`O(|1 − z|^A)` near `1` in `Δ(φ, R)` gives `O(|1 − z|^(A−1))` for the derivative near `1` in
every narrower `Δ(φ', R)`. -/
theorem deriv_isBigO_of_isBigO {φ' : ℝ} (hφφ' : φ < φ') (hφ' : φ' < π / 2)
    (hR : 1 < R) {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g (deltaDomain φ R))
    (hO : g =O[𝓝[deltaDomain φ R] 1] fun z ↦ ‖1 - z‖ ^ A) :
    deriv g =O[𝓝[deltaDomain φ' R] 1] fun z ↦ ‖1 - z‖ ^ (A - 1) := by
  sorry

/-- 4.2: singular integration (Flajolet–Sedgewick, Theorem VI.9) for a remainder `g`, with the
primitive `∫₀ᶻ g` taken along the segment `[0, z]`. -/
theorem integral_isBigO_of_isBigO (hφ : 0 ≤ φ) (hφ' : φ < π / 2) (hR : 1 < R) {g : ℂ → ℂ}
    (hg : DifferentiableOn ℂ g (deltaDomain φ R))
    (hO : g =O[𝓝[deltaDomain φ R] 1] fun z ↦ ‖1 - z‖ ^ A) :
    (A < -1 → (fun z : ℂ ↦ ∫ t in (0 : ℝ)..1, z * g (t * z))
        =O[𝓝[deltaDomain φ R] 1] fun z ↦ ‖1 - z‖ ^ (A + 1)) ∧
    (-1 < A → IntervalIntegrable (fun t : ℝ ↦ g t) MeasureTheory.volume 0 1 ∧
      (fun z : ℂ ↦ (∫ t in (0 : ℝ)..1, z * g (t * z)) - ∫ t in (0 : ℝ)..1, g t)
        =O[𝓝[deltaDomain φ R] 1] fun z ↦ ‖1 - z‖ ^ (A + 1)) := by
  sorry

end Closure

/-! ## Layer 5: nonnegative coefficients and inverse functions -/

section Inverse

/-- 5.1: Pringsheim's theorem (Flajolet–Sedgewick, Theorem IV.6): a power series with
nonnegative coefficients and radius `R` does not continue analytically to a neighbourhood of
`R`. -/
theorem not_analyticAt_radius {a : ℕ → ℝ} (ha : ∀ n, 0 ≤ a n) {R : ℝ} (hR : 0 < R)
    (hrad : (FormalMultilinearSeries.ofScalars ℂ fun n ↦ (a n : ℂ)).radius = ENNReal.ofReal R) :
    ¬ ∃ g : ℂ → ℂ, AnalyticAt ℂ g R ∧
      ∀ z ∈ Metric.ball (0 : ℂ) R, HasSum (fun n ↦ (a n : ℂ) * z ^ n) (g z) := by
  sorry

/-- 5.1: the Daffodil lemma (Flajolet–Sedgewick, Lemma IV.1): for nonnegative aperiodic
coefficients, `|f(z)| < f(|z|)` off the nonnegative real axis inside the disc of convergence. -/
theorem norm_tsum_lt_of_aperiodic {a : ℕ → ℝ} (ha : ∀ n, 0 ≤ a n)
    (hper : ∀ d : ℕ, 2 ≤ d → ∃ m n, a m ≠ 0 ∧ a n ≠ 0 ∧ ¬ m ≡ n [MOD d])
    {R : ℝ} (hsum : ∀ r : ℝ, 0 ≤ r → r < R → Summable fun n ↦ a n * r ^ n)
    {z : ℂ} (hz : ‖z‖ < R) (hz' : z.im ≠ 0 ∨ z.re < 0) :
    ‖∑' n, (a n : ℂ) * z ^ n‖ < ∑' n, a n * ‖z‖ ^ n := by
  sorry

/-- 5.2: the function `φ(u) = ∑ cₙ uⁿ` of a tree variety. -/
def treeKernel (c : ℕ → ℝ) (u : ℂ) : ℂ :=
  ∑' n, (c n : ℂ) * u ^ n

/-- 5.2: the tree function: under (H1)–(H2), the equation `y = z φ(y)` has a solution
`y = ∑ aₙ zⁿ` with nonnegative coefficients, `a 0 = 0` and radius exactly `ρ = τ/φ(τ)`
(Flajolet–Sedgewick, Proposition IV.5), and its coefficients are unique. -/
theorem treeFunction_exists {c : ℕ → ℝ} (hc : ∀ n, 0 ≤ c n) (hc0 : c 0 ≠ 0) {Rφ : ℝ}
    (hsum : ∀ r : ℝ, 0 ≤ r → r < Rφ → Summable fun n ↦ c n * r ^ n)
    {τ : ℝ} (hτ : 0 < τ) (hτR : τ < Rφ)
    (hchar : treeKernel c τ = τ * deriv (treeKernel c) τ) :
    ∃ a : ℕ → ℝ, (∀ n, 0 ≤ a n) ∧ a 0 = 0 ∧
      (FormalMultilinearSeries.ofScalars ℂ fun n ↦ (a n : ℂ)).radius =
        ENNReal.ofReal (τ / (treeKernel c τ).re) ∧
      (∀ z ∈ Metric.ball (0 : ℂ) (τ / (treeKernel c τ).re),
        ‖∑' n, (a n : ℂ) * z ^ n‖ < Rφ ∧
          ∑' n, (a n : ℂ) * z ^ n = z * treeKernel c (∑' n, (a n : ℂ) * z ^ n)) ∧
      ∀ b : ℕ → ℂ, b 0 = 0 → (∀ᶠ z in 𝓝 (0 : ℂ), HasSum (fun n ↦ b n * z ^ n)
          (z * treeKernel c (∑' n, b n * z ^ n))) → ∀ n, b n = a n := by
  sorry

/-- 5.2: the square-root singularity of an aperiodic tree function (Flajolet–Sedgewick,
Theorem VI.6): `y` continues to a Δ-domain at `ρ`, where `y(z) = τ − d₁ √(1 − z/ρ) + O(|1 − z/ρ|)`
with `d₁ = √(2φ(τ)/φ''(τ))`. -/
theorem treeFunction_singularExpansion {c : ℕ → ℝ} (hc : ∀ n, 0 ≤ c n) (hc0 : c 0 ≠ 0)
    (hper : ∀ d : ℕ, 2 ≤ d → ∃ m n, c m ≠ 0 ∧ c n ≠ 0 ∧ ¬ m ≡ n [MOD d])
    {Rφ : ℝ}
    (hsum : ∀ r : ℝ, 0 ≤ r → r < Rφ → Summable fun n ↦ c n * r ^ n)
    {τ : ℝ} (hτ : 0 < τ) (hτR : τ < Rφ)
    (hchar : treeKernel c τ = τ * deriv (treeKernel c) τ)
    {a : ℕ → ℝ} (ha0 : a 0 = 0)
    (ha : ∀ z ∈ Metric.ball (0 : ℂ) (τ / (treeKernel c τ).re),
      HasSum (fun n ↦ (a n : ℂ) * z ^ n) (z * treeKernel c (∑' n, (a n : ℂ) * z ^ n))) :
    ∃ φ₀ R₀ : ℝ, 0 < φ₀ ∧ φ₀ < π / 2 ∧ 1 < R₀ ∧ ∃ y : ℂ → ℂ,
      DifferentiableOn ℂ y (deltaDomainAt (τ / (treeKernel c τ).re) φ₀ R₀) ∧
      (∀ z ∈ Metric.ball (0 : ℂ) (τ / (treeKernel c τ).re), y z = ∑' n, (a n : ℂ) * z ^ n) ∧
      (fun z ↦ y z - (τ - (2 * treeKernel c τ / iteratedDeriv 2 (treeKernel c) τ) ^ (1 / 2 : ℂ) *
          (1 - z / (τ / (treeKernel c τ).re)) ^ (1 / 2 : ℂ)))
        =O[𝓝[deltaDomainAt (τ / (treeKernel c τ).re) φ₀ R₀] ((τ / (treeKernel c τ).re : ℝ) : ℂ)]
          fun z ↦ ‖1 - z / (τ / (treeKernel c τ).re)‖ := by
  sorry

/-- 5.2: the coefficients of an aperiodic tree function,
`[zⁿ] y ∼ √(φ(τ)/(2 φ''(τ))) ρ^(−n) / √(π n³)` (Flajolet–Sedgewick, Theorem VI.6). -/
theorem treeFunction_coeff_isEquivalent {c : ℕ → ℝ} (hc : ∀ n, 0 ≤ c n) (hc0 : c 0 ≠ 0)
    (hper : ∀ d : ℕ, 2 ≤ d → ∃ m n, c m ≠ 0 ∧ c n ≠ 0 ∧ ¬ m ≡ n [MOD d])
    {Rφ : ℝ}
    (hsum : ∀ r : ℝ, 0 ≤ r → r < Rφ → Summable fun n ↦ c n * r ^ n)
    {τ : ℝ} (hτ : 0 < τ) (hτR : τ < Rφ)
    (hchar : treeKernel c τ = τ * deriv (treeKernel c) τ)
    {a : ℕ → ℝ} (ha0 : a 0 = 0)
    (ha : ∀ z ∈ Metric.ball (0 : ℂ) (τ / (treeKernel c τ).re),
      HasSum (fun n ↦ (a n : ℂ) * z ^ n) (z * treeKernel c (∑' n, (a n : ℂ) * z ^ n))) :
    a ~[atTop] fun n ↦
      Real.sqrt ((treeKernel c τ).re / (2 * (iteratedDeriv 2 (treeKernel c) τ).re)) *
        ((treeKernel c τ).re / τ) ^ n / Real.sqrt (π * (n : ℝ) ^ 3) := by
  sorry

end Inverse

/-! ## Layer 6: saddle points and Hayman admissibility -/

section Hayman

/-- 6.1: the filter of real `r` tending to `ρ` from below, for `ρ ∈ (0, ∞]`; it is `atTop`
when `ρ = ∞`. -/
def leftNhdsRadius (ρ : ℝ≥0∞) : Filter ℝ :=
  Filter.comap ENNReal.ofReal (𝓝[<] ρ)

/-- 6.1: Hayman's `a(r) = r G′(r)/G(r)` on the positive axis. -/
def haymanA (G : ℂ → ℂ) (r : ℝ) : ℝ :=
  ((r : ℂ) * deriv G r / G r).re

/-- 6.1: Hayman's `b(r) = r a′(r)`. -/
def haymanB (G : ℂ → ℂ) (r : ℝ) : ℝ :=
  r * deriv (haymanA G) r

/-- 6.1: the saddle-point equation has its root increasing: for coefficients `aₙ ≥ 0`, not all
supported at one index, `a(r)` is strictly increasing on `(0, ρ)`
(Flajolet–Sedgewick, Note VIII.4). -/
theorem haymanA_strictMonoOn {a : ℕ → ℝ} (ha : ∀ n, 0 ≤ a n)
    (hmono : ∃ m n, m ≠ n ∧ a m ≠ 0 ∧ a n ≠ 0) {ρ : ℝ≥0∞} {G : ℂ → ℂ}
    (hG : ∀ z ∈ Metric.eball (0 : ℂ) ρ, HasSum (fun n ↦ (a n : ℂ) * z ^ n) (G z)) :
    StrictMonoOn (haymanA G) {r | 0 < r ∧ ENNReal.ofReal r < ρ} := by
  sorry

/-- 6.2: Hayman admissibility (Flajolet–Sedgewick, Definition VIII.1, with the capture condition
in Hayman's form `b(r) → ∞` of Note VIII.10): `G` is holomorphic on the disc of radius `ρ`, real
and positive on `(R₀, ρ)`, `b(r) → ∞` as `r → ρ⁻`, and for one function `θ₀` with values in
`(0, π)` the locality condition (H2) and the decay condition (H3) hold. -/
structure IsHaymanAdmissible (G : ℂ → ℂ) (R₀ : ℝ) (ρ : ℝ≥0∞) : Prop where
  differentiableOn : DifferentiableOn ℂ G (Metric.eball 0 ρ)
  nonneg : 0 ≤ R₀
  lt_radius : ENNReal.ofReal R₀ < ρ
  pos : ∀ r : ℝ, R₀ < r → ENNReal.ofReal r < ρ → (G r).im = 0 ∧ 0 < (G r).re
  tendsto_b : Tendsto (haymanB G) (leftNhdsRadius ρ) atTop
  locality_decay : ∃ θ₀ : ℝ → ℝ,
    (∀ r : ℝ, R₀ < r → ENNReal.ofReal r < ρ → 0 < θ₀ r ∧ θ₀ r < π) ∧
    (∀ ε > (0 : ℝ), ∀ᶠ r in leftNhdsRadius ρ, ∀ θ : ℝ, |θ| ≤ θ₀ r →
      ‖G (r * exp (θ * I)) -
          G r * exp (θ * haymanA G r * I - θ ^ 2 * haymanB G r / 2)‖ ≤
        ε * (G r).re * Real.exp (-(θ ^ 2 * haymanB G r / 2))) ∧
    (∀ ε > (0 : ℝ), ∀ᶠ r in leftNhdsRadius ρ, ∀ θ : ℝ, θ₀ r ≤ |θ| → |θ| ≤ π →
      ‖G (r * exp (θ * I))‖ ≤ ε * (G r).re / Real.sqrt (haymanB G r))

/-- 6.3: the local Gaussian law of the Boltzmann probabilities `aₙ rⁿ / G(r)`
(Flajolet–Sedgewick, Proposition VIII.5; Wong, Chapter II, Lemma 2), uniformly in all integers
`n`, with `aₙ = 0` for `n < 0`. -/
theorem IsHaymanAdmissible.boltzmann_gaussian {G : ℂ → ℂ} {R₀ : ℝ} {ρ : ℝ≥0∞}
    (hG : IsHaymanAdmissible G R₀ ρ) {a : ℕ → ℂ}
    (ha : ∀ z ∈ Metric.eball (0 : ℂ) ρ, HasSum (fun n ↦ a n * z ^ n) (G z)) :
    ∀ ε > (0 : ℝ), ∀ᶠ r : ℝ in leftNhdsRadius ρ, ∀ n : ℤ,
      ‖(if 0 ≤ n then a n.toNat else 0) * (r : ℂ) ^ n / G r -
          Real.exp (-((haymanA G r - n) ^ 2 / (2 * haymanB G r))) /
            Real.sqrt (2 * π * haymanB G r)‖ ≤ ε / Real.sqrt (haymanB G r) := by
  sorry

/-- 6.3: the capture condition `a(r) → ∞` follows from the others (Flajolet–Sedgewick,
Note VIII.10; Wong, Chapter II, Lemma 3). -/
theorem IsHaymanAdmissible.tendsto_haymanA {G : ℂ → ℂ} {R₀ : ℝ} {ρ : ℝ≥0∞}
    (hG : IsHaymanAdmissible G R₀ ρ) : Tendsto (haymanA G) (leftNhdsRadius ρ) atTop := by
  sorry

/-- 6.3: Hayman's theorem (Flajolet–Sedgewick, Theorem VIII.4): the saddle-point equation
`a(ζ) = n` has roots `ζₙ → ρ`, and along any such roots
`[zⁿ] G ∼ G(ζₙ) / (ζₙⁿ √(2π b(ζₙ)))`. -/
theorem IsHaymanAdmissible.coeff_isEquivalent {G : ℂ → ℂ} {R₀ : ℝ} {ρ : ℝ≥0∞}
    (hG : IsHaymanAdmissible G R₀ ρ) {a : ℕ → ℂ}
    (ha : ∀ z ∈ Metric.eball (0 : ℂ) ρ, HasSum (fun n ↦ a n * z ^ n) (G z)) :
    (∃ ζ : ℕ → ℝ, Tendsto ζ atTop (leftNhdsRadius ρ) ∧ ∀ᶠ n in atTop, haymanA G (ζ n) = n) ∧
    ∀ ζ : ℕ → ℝ, Tendsto ζ atTop (leftNhdsRadius ρ) → (∀ᶠ n in atTop, haymanA G (ζ n) = n) →
      a ~[atTop] fun n ↦
        G (ζ n) / ((ζ n : ℂ) ^ n * (Real.sqrt (2 * π * haymanB G (ζ n)) : ℂ)) := by
  sorry

/-- 6.4: closure under products, for every radius `ρ` (Flajolet–Sedgewick, Theorem VIII.5 (i),
first clause; the proof is the route of the README). -/
theorem IsHaymanAdmissible.mul {G H : ℂ → ℂ} {R₁ R₂ : ℝ} {ρ : ℝ≥0∞}
    (hG : IsHaymanAdmissible G R₁ ρ) (hH : IsHaymanAdmissible H R₂ ρ) :
    ∃ R₀, IsHaymanAdmissible (fun z ↦ G z * H z) R₀ ρ := by
  sorry

/-- 6.5: `e^(P(z))` is admissible, with `ρ = ∞`, for a polynomial `P` with nonnegative
coefficients whose support has gcd `1` (the hypothesis of Flajolet–Sedgewick, Corollary VIII.2;
the proof is the direct route of the README, not Theorem VIII.5 (iii)). -/
theorem isHaymanAdmissible_exp_polynomial (P : Polynomial ℝ) (hP : ∀ j, 0 ≤ P.coeff j)
    (hgcd : ∀ d : ℕ, 2 ≤ d → ∃ j, P.coeff j ≠ 0 ∧ ¬ d ∣ j) :
    ∃ R₀, IsHaymanAdmissible (fun z ↦ exp (Polynomial.aeval z P)) R₀ ⊤ := by
  sorry

/-- 6.5: exponentials of aperiodic polynomials with nonnegative coefficients
(Flajolet–Sedgewick, Corollary VIII.2): `[zⁿ] e^(P(z)) ∼ e^(P(r)) / (rⁿ √(2π λ))` with
`r P′(r) = n` and `λ = r (d/dr)(r P′(r))`. -/
theorem coeff_exp_polynomial_isEquivalent (P : Polynomial ℝ) (hP : ∀ j, 0 ≤ P.coeff j)
    (hgcd : ∀ d : ℕ, 2 ≤ d → ∃ j, P.coeff j ≠ 0 ∧ ¬ d ∣ j)
    {a : ℕ → ℝ} (ha : ∀ z : ℂ, HasSum (fun n ↦ (a n : ℂ) * z ^ n) (exp (Polynomial.aeval z P)))
    {r : ℕ → ℝ} (hr : ∀ᶠ n in atTop, 0 < r n ∧ r n * P.derivative.eval (r n) = n) :
    a ~[atTop] fun n ↦ Real.exp (P.eval (r n)) / (r n ^ n *
      Real.sqrt (2 * π * (r n * P.derivative.eval (r n) +
        r n ^ 2 * P.derivative.derivative.eval (r n)))) := by
  sorry

end Hayman

-- Supplier contracts and the other library declarations the README names.

-- Mathlib: the binomial series and the Gamma function.
#check @Complex.one_div_one_sub_cpow_hasFPowerSeriesOnBall_zero
#check @Complex.GammaSeq_tendsto_Gamma
#check @Complex.Gamma_mul_Gamma_one_sub
#check @Complex.Gamma_neg_nat_eq_zero
#check @Complex.differentiable_one_div_Gamma
#check @Stirling.factorial_isEquivalent_stirling
-- Mathlib: power series, Bernoulli polynomials, radius of convergence, analytic inverse.
#check @PowerSeries.subst
#check @PowerSeries.exp
#check @Polynomial.bernoulli
#check @FormalMultilinearSeries.ofScalars
#check @FormalMultilinearSeries.radius
#check @FormalMultilinearSeries.radius_inv_eq_limsup
#check @AnalyticAt.analyticAt_localInverse
#check @Complex.slitPlane
#check @Complex.arg
#check @circleIntegral
#check @integral_gaussian
#check @HasFPowerSeriesOnBall.fderiv
#check @intervalIntegral.integral_eq_sub_of_hasDerivAt
#check @Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le
-- Tau Ceti: Cauchy's integral formula on a star-shaped domain, and the circle coefficient.
#check @TauCeti.Contour.cauchyIntegralFormula_iteratedDeriv_starConvex
#check @TauCeti.Contour.cauchyTheorem_starConvex
#check @TauCeti.circleLaurentCoeff
#check @TauCeti.norm_circleLaurentCoeff_le
#check @TauCeti.circleLaurentCoeff_eq_of_differentiable_on_annulus_off_countable

end TauCetiRoadmap.AnalyticCombinatoricsSingularityAnalysis
