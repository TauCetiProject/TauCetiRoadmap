module

import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.InnerProductSpace.Orthogonal
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.ContDiff.Defs
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.Data.EReal.Operations
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.ContinuousMap
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Measure.Count
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Order.Interval.Set.ProjIcc
import Mathlib.Topology.UniformSpace.UniformConvergence
import Mathlib.Topology.UnitInterval
import TauCeti.Analysis.SpecialFunctions.Airy.Real
import TauCeti.Probability.Determinantal.PointProcess
import TauCeti.Probability.BrownianMotion.Bridge.Standard
import TauCeti.Probability.BrownianMotion.WienerMeasure
import TauCeti.Probability.Malliavin.Isonormal

/-!
# The KPZ universality class, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
their statements need.

Stated here:

* the one-point law of a stationary Airy line ensemble, `P(A₁(t) ≤ s) = F₂(s)` (README 1.2);
* positivity of the acceptance probability of avoiding Brownian bridge ensembles (README 2.1);
* the Dirichlet metric is a directed metric of negative sign, and its geodesics are exactly the
  straight segments (README 3.1 and 4.3);
* uniqueness of the Skorokhod integral in L¹ form, and its value `F · W(h)` on the product of a
  bounded functional of the noise on a subspace with a deterministic integrand orthogonal to it
  (README 5.3);
* the Robin heat kernel on `[0, L]`: a classical eigenbasis exists, the eigenfunction series
  converges uniformly on `[t₁, ∞) × [0, L]²`, its sum does not depend on the eigenbasis, it has
  the Chapman–Kolmogorov property, and for `μ = ν = c` it multiplies `e^(cx)` by `e^(c²t/2)`
  (README 6.1);
* the Hariya–Yor weight has finite positive mean under two independent Brownian motions
  (README 8.3).

Not statable at the pins: the agreement of the Skorokhod integral with the Malliavin divergence
when the noise generates the σ-algebra (README 5.3) needs the divergence operator and its domain,
which neither Mathlib nor Tau Ceti has at the pins (WienerChaosAndMalliavinCalculus §5.1 plans
them). The identification of `F · W(h)` with the Walsh integral of `F h` for space-time white noise,
when `F` is measurable for the noise before a time `a` and `h` vanishes before `a` (README
5.2–5.3), needs the Walsh integral of README 5.2, with its noise filtration, elementary integrands
and limits in probability, which this file does not define and the pins lack.

Conventions. Curves of a line ensemble are indexed by `ℕ`, the curve `i` being `A_(i+1)` of the
README. A space-time point is `p = (x, s) : ℝ × ℝ`, space first. `F₂` is written as its Fredholm
series, a local copy of the object RandomMatrices §8.4 owns.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal NNReal RealInnerProductSpace

namespace TauCetiRoadmap.KPZUniversalityClassDictionary

/-! ## Layer 1: line ensembles and the Airy line ensemble -/

/-- The extended Airy kernel `K(s, x; t, y)`: `∫₀^∞ e^(−u(s−t)) Ai(x+u) Ai(y+u) du` when
`s ≥ t`, and `−∫_(−∞)^0 e^(−u(s−t)) Ai(x+u) Ai(y+u) du` when `s < t` (AH21 Definition 2.6,
AH23 Definition 2.3; PS02 (4.8) writes its transpose). -/
def extendedAiryKernel (s x t y : ℝ) : ℝ :=
  if t ≤ s then
    ∫ u in Ioi (0 : ℝ), Real.exp (-(u * (s - t))) * (Real.airyAi (x + u) * Real.airyAi (y + u))
  else
    -∫ u in Iio (0 : ℝ), Real.exp (-(u * (s - t))) * (Real.airyAi (x + u) * Real.airyAi (y + u))

/-- The GUE Tracy–Widom distribution function `F₂(s) = det(I − K_Ai)` on `L²(s, ∞)`, written as
its Fredholm series `∑ₖ ((−1)^k / k!) ∫_((s, ∞)^k) det[K_Ai(xᵢ, xⱼ)] dx`, with
`K_Ai(x, y) = K(0, x; 0, y)` the Airy kernel. RandomMatrices §8.4 owns `F₂`. -/
def tracyWidomCDF (s : ℝ) : ℝ :=
  ∑' k : ℕ, ((-1 : ℝ) ^ k / k.factorial) *
    ∫ x in univ.pi (fun _ : Fin k => Ioi s),
      (Matrix.of fun i j => extendedAiryKernel 0 (x i) 0 (x j)).det

/-- A stationary Airy line ensemble (AH21 Definition 2.7, AH23 Definition 2.4): a measurable
`ℕ`-indexed line ensemble on `ℝ`, almost surely strictly ordered, such that at every finite set of
times `τ₀ < ⋯ < τ_(m−1)` the point measure `∑ⱼ ∑ᵢ δ_(j, A_i(τⱼ))` on `Fin m × ℝ` is, almost surely,
a determinantal point process with the extended Airy kernel `((j, x), (j', y)) ↦ K(τⱼ, x; τⱼ', y)`
and reference measure counting measure times Lebesgue measure. -/
structure IsStationaryAiryLineEnsemble {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (A : Ω → C(ℕ × ℝ, ℝ)) : Prop where
  /-- The ensemble is a random variable in the compact-open Borel structure. -/
  measurable : Measurable A
  /-- Almost surely the curves are strictly ordered, `A_(i+1)(t) < A_i(t)`. -/
  ae_lt : ∀ᵐ ω ∂P, ∀ (i : ℕ) (t : ℝ), A ω (i + 1, t) < A ω (i, t)
  /-- At every increasing finite set of times the points form a determinantal point process with
  the extended Airy kernel. -/
  isDeterminantal : ∀ (m : ℕ) (τ : Fin m → ℝ), StrictMono τ →
    ∃ N : Ω → TauCeti.PointMeasure (Fin m × ℝ),
      (∀ᵐ ω ∂P, (N ω : Measure (Fin m × ℝ)) =
        Measure.sum fun p : Fin m × ℕ => Measure.dirac (p.1, A ω (p.2, τ p.1))) ∧
      TauCeti.IsDeterminantal P N
        (fun p q : Fin m × ℝ => extendedAiryKernel (τ p.1) p.2 (τ q.1) q.2)
        (Measure.count.prod volume)

/-- **One-point law of the Airy line ensemble.** The top curve of a stationary Airy line ensemble
has the GUE Tracy–Widom law at every time: `P(A₁(t) ≤ s) = F₂(s)` (AH21 Definition 2.7 with
RandomMatrices §8.4; README 1.2). -/
theorem IsStationaryAiryLineEnsemble.measure_le {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} {A : Ω → C(ℕ × ℝ, ℝ)} (hA : IsStationaryAiryLineEnsemble P A) (t s : ℝ) :
    P {ω | A ω (0, t) ≤ s} = ENNReal.ofReal (tracyWidomCDF s) := by
  sorry

/-! ## Layer 2: avoiding bridges and the Brownian Gibbs property -/

/-- The rate-`θ` Brownian bridge from `(a, x)` to `(b, y)` read off a standard Brownian bridge
path `X` on `[0, 1]`: `x + ((t − a)/(b − a))(y − x) + √(θ(b − a)) X((t − a)/(b − a))`, the time
argument clamped to `[0, 1]`. -/
def bridgePath (a b θ x y : ℝ) (X : C(unitInterval, ℝ)) (t : ℝ) : ℝ :=
  x + (t - a) / (b - a) * (y - x) +
    Real.sqrt (θ * (b - a)) * X (projIcc 0 1 zero_le_one ((t - a) / (b - a)))

/-- **Positivity of the acceptance probability** (CH14 Definitions 2.2–2.3; README 2.1). Let
`a < b`, `θ > 0`, strictly decreasing entrance and exit data `x, y : Fin k → ℝ`, and barriers
`f, g : ℝ → [−∞, +∞]`, continuous on `[a, b]`, with `g < f` on `[a, b]` and the data strictly
between the barriers at both ends. Then `k` independent rate-`θ` Brownian bridges, the `i`-th from
`(a, xᵢ)` to `(b, yᵢ)`, stay strictly ordered and strictly between `g` and `f` on `[a, b]` with
positive probability. -/
theorem avoidingAcceptance_pos {k : ℕ} {a b θ : ℝ} (hab : a < b) (hθ : 0 < θ)
    {x y : Fin k → ℝ} (hx : StrictAnti x) (hy : StrictAnti y) {f g : ℝ → EReal}
    (hf : ContinuousOn f (Icc a b)) (hg : ContinuousOn g (Icc a b))
    (hgf : ∀ t ∈ Icc a b, g t < f t)
    (ha : ∀ i, g a < x i ∧ (x i : EReal) < f a) (hb : ∀ i, g b < y i ∧ (y i : EReal) < f b) :
    0 < Measure.pi (fun _ : Fin k => TauCeti.standardBrownianBridgeMeasure)
      {X | ∀ t ∈ Icc a b,
        (∀ i, g t < (bridgePath a b θ (x i) (y i) (X i) t : EReal) ∧
          (bridgePath a b θ (x i) (y i) (X i) t : EReal) < f t) ∧
        ∀ i j, i < j →
          bridgePath a b θ (x j) (y j) (X j) t < bridgePath a b θ (x i) (y i) (X i) t} := by
  sorry

/-! ## Layer 3: directed metrics and last passage -/

/-- A directed metric of negative sign on `X` (DDV Definition 3.1): a
function into `[−∞, +∞)` that vanishes on the diagonal and satisfies the reverse triangle
inequality `e(x, y) + e(y, z) ≤ e(x, z)`. -/
def IsNegativeDirectedMetric {X : Type*} (e : X → X → EReal) : Prop :=
  (∀ x, e x x = 0) ∧ (∀ x y, e x y ≠ ⊤) ∧ ∀ x y z, e x y + e y z ≤ e x z

/-- The Dirichlet metric on space-time points `p = (x, s)`: `−(y − x)²/(t − s)` from `(x, s)` to
`(y, t)` when `s < t` (DDV (1.1)), `0` on the diagonal, and `−∞` on every other pair. -/
def dirichletMetric (p q : ℝ × ℝ) : EReal :=
  if p = q then 0
  else if p.2 < q.2 then ((-((q.1 - p.1) ^ 2 / (q.2 - p.2)) : ℝ) : EReal) else ⊥

/-- **The Dirichlet metric is a directed metric of negative sign** on `ℝ²` (DDV §1 and §3;
README 3.1). -/
theorem isNegativeDirectedMetric_dirichletMetric :
    IsNegativeDirectedMetric dirichletMetric := by
  sorry

/-! ## Layer 4: the Airy sheet, the directed landscape and geodesics -/

/-- The length of a path `γ` on `[s, t]` for a function `e` on space-time pairs: the infimum,
over partitions `s = τ₀ < ⋯ < τ_(n+1) = t`, of `∑ᵢ e((γ(τᵢ), τᵢ); (γ(τᵢ₊₁), τᵢ₊₁))` (DDV (1.3);
Dau23 (2)). -/
def pathLength (e : ℝ × ℝ → ℝ × ℝ → EReal) (γ : ℝ → ℝ) (s t : ℝ) : EReal :=
  ⨅ (n : ℕ) (τ : Fin (n + 2) → ℝ) (_ : StrictMono τ) (_ : τ 0 = s)
      (_ : τ (Fin.last (n + 1)) = t),
    ∑ i : Fin (n + 1), e (γ (τ i.castSucc), τ i.castSucc) (γ (τ i.succ), τ i.succ)

/-- A path `γ` on `[s, t]` is a geodesic for `e` when its length is `e` of its endpoints. -/
def IsGeodesic (e : ℝ × ℝ → ℝ × ℝ → EReal) (γ : ℝ → ℝ) (s t : ℝ) : Prop :=
  pathLength e γ s t = e (γ s, s) (γ t, t)

/-- **The geodesics of the Dirichlet metric are the straight segments** (README 4.3): for
`s < t`, a path is a geodesic on `[s, t]` exactly when it is affine there. -/
theorem isGeodesic_dirichletMetric_iff {γ : ℝ → ℝ} {s t : ℝ} (hst : s < t) :
    IsGeodesic dirichletMetric γ s t ↔
      ∀ r ∈ Icc s t, γ r = γ s + (r - s) / (t - s) * (γ t - γ s) := by
  sorry

/-! ## Layer 5: white noise and stochastic integrals -/

section Skorokhod

variable {Ω H : Type*} [MeasurableSpace Ω] [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- The Skorokhod integral in L¹ form, sequence version (QRV Definition 8): for an isonormal
process `W` on `H` with a fixed Hilbert basis `e`, the random sequence `G`, each `G n` integrable
and measurable for the noise, is Skorokhod integrable with integral `S` when `S` is integrable,
measurable for the noise, and `E[S F(ξ₀, …, ξ_(n−1))] = E[∑_(j<n) G_j ∂_jF(ξ₀, …, ξ_(n−1))]`, with
`ξ_j = W(e_j)`, for every bounded `C¹` function `F` on `ℝⁿ` with bounded derivative. QRV admit
every bounded differentiable `F` with bounded gradient; by QRV Remark 9 the integrals agree. -/
def IsSkorokhodIntegral (P : Measure Ω) (W : H → Ω → ℝ) (e : HilbertBasis ℕ ℝ H)
    (G : ℕ → Ω → ℝ) (S : Ω → ℝ) : Prop :=
  (∀ n, Integrable (G n) P ∧ Measurable[TauCeti.isonormalSigma W] (G n)) ∧
    Integrable S P ∧ Measurable[TauCeti.isonormalSigma W] S ∧
    ∀ (n : ℕ) (F : (Fin n → ℝ) → ℝ), ContDiff ℝ 1 F → (∃ C, ∀ z, |F z| ≤ C) →
      (∃ C, ∀ z, ‖fderiv ℝ F z‖ ≤ C) →
      ∫ ω, S ω * F (fun i => W (e i) ω) ∂P =
        ∫ ω, ∑ j : Fin n, G j ω * fderiv ℝ F (fun i => W (e i) ω) (Pi.single j 1) ∂P

/-- **Uniqueness of the Skorokhod integral** (QRV Proposition 12, item 1; README 5.3): two
Skorokhod integrals of the same sequence agree almost surely. -/
theorem IsSkorokhodIntegral.ae_eq {P : Measure Ω} {W : H → Ω → ℝ}
    (hW : TauCeti.IsIsonormal W P) {e : HilbertBasis ℕ ℝ H} {G : ℕ → Ω → ℝ} {S S' : Ω → ℝ}
    (hS : IsSkorokhodIntegral P W e G S) (hS' : IsSkorokhodIntegral P W e G S') :
    S =ᵐ[P] S' := by
  sorry

/-- **The Skorokhod integral of a past functional times a future integrand** (README 5.3): for a
subspace `K` of `H`, a bounded `F` measurable for the noise on `K`, and a deterministic `h`
orthogonal to `K`, the sequence `(F ⟪e_n, h⟫)_n` is Skorokhod integrable with integral `F W(h)`.
For space-time white noise, `K` the functions vanishing outside `(t₀, a] × D` and `h` vanishing
outside `(a, b] × D`, README 5.2 identifies `F W(h)` with the Walsh integral of `F h`; this file
does not state that identification, which needs the Walsh integral. -/
theorem isSkorokhodIntegral_mul {P : Measure Ω} {W : H → Ω → ℝ}
    (hW : TauCeti.IsIsonormal W P) (e : HilbertBasis ℕ ℝ H) (K : Submodule ℝ H) {F : Ω → ℝ}
    (hF : Measurable[TauCeti.isonormalSigma fun k : K => W k] F) (hFb : ∃ C, ∀ ω, |F ω| ≤ C)
    {h : H} (hh : h ∈ Kᗮ) :
    IsSkorokhodIntegral P W e (fun n ω => F ω * ⟪e n, h⟫) (fun ω => F ω * W h ω) := by
  sorry

end Skorokhod

/-! ## Layer 6: heat kernels -/

/-- A Robin eigenbasis of `[0, L]` for the boundary data `u′(0) = μu(0)`, `u′(L) = νu(L)`
(README 6.1; BCY Definition 4.1 and (100)–(101)): `C²` functions `φ n` with
`−φ_n″ = λ_n φ_n` on `[0, L]` and the Robin conditions at both ends, which agree almost everywhere
on `[0, L]` with a Hilbert basis of `L²(0, L)`. -/
def IsRobinEigenbasis (L μ ν : ℝ) (φ : ℕ → ℝ → ℝ) (eig : ℕ → ℝ) : Prop :=
  (∀ n, ContDiff ℝ 2 (φ n)) ∧
    (∀ n, ∀ x ∈ Icc 0 L, iteratedDeriv 2 (φ n) x = -(eig n * φ n x)) ∧
    (∀ n, deriv (φ n) 0 = μ * φ n 0 ∧ deriv (φ n) L = ν * φ n L) ∧
    ∃ b : HilbertBasis ℕ ℝ (Lp ℝ 2 (volume.restrict (Icc (0 : ℝ) L))),
      ∀ n, (b n : ℝ → ℝ) =ᵐ[volume.restrict (Icc (0 : ℝ) L)] φ n

/-- The heat kernel of `∂_t = ½∂²_x` with Robin data, as the eigenfunction series
`p_t(x, y) = ∑ₙ e^(−λₙ t/2) φₙ(x) φₙ(y)` (README 6.1). -/
def robinHeatKernel (φ : ℕ → ℝ → ℝ) (eig : ℕ → ℝ) (t x y : ℝ) : ℝ :=
  ∑' n, Real.exp (-(eig n * t / 2)) * (φ n x * φ n y)

/-- **Existence of a Robin eigenbasis** for every `L > 0` and real `μ, ν` (README 6.1). -/
theorem exists_isRobinEigenbasis {L : ℝ} (hL : 0 < L) (μ ν : ℝ) :
    ∃ φ eig, IsRobinEigenbasis L μ ν φ eig := by
  sorry

/-- **Uniform convergence of the Robin eigenfunction series** on `[t₁, ∞) × [0, L]²` for every
`t₁ > 0` (README 6.1). -/
theorem IsRobinEigenbasis.tendstoUniformlyOn_robinHeatKernel {L μ ν : ℝ} {φ : ℕ → ℝ → ℝ}
    {eig : ℕ → ℝ} (h : IsRobinEigenbasis L μ ν φ eig) {t₁ : ℝ} (ht₁ : 0 < t₁) :
    TendstoUniformlyOn
      (fun N (p : ℝ × ℝ × ℝ) => ∑ n ∈ Finset.range N,
        Real.exp (-(eig n * p.1 / 2)) * (φ n p.2.1 * φ n p.2.2))
      (fun p => robinHeatKernel φ eig p.1 p.2.1 p.2.2) atTop
      (Ici t₁ ×ˢ (Icc 0 L ×ˢ Icc 0 L)) := by
  sorry

/-- **The Robin heat kernel does not depend on the eigenbasis** (README 6.1). -/
theorem IsRobinEigenbasis.robinHeatKernel_eq {L μ ν : ℝ} {φ φ' : ℕ → ℝ → ℝ} {eig eig' : ℕ → ℝ}
    (h : IsRobinEigenbasis L μ ν φ eig) (h' : IsRobinEigenbasis L μ ν φ' eig') {t x y : ℝ}
    (ht : 0 < t) (hx : x ∈ Icc 0 L) (hy : y ∈ Icc 0 L) :
    robinHeatKernel φ eig t x y = robinHeatKernel φ' eig' t x y := by
  sorry

/-- **Chapman–Kolmogorov identity** for the Robin heat kernel (README 6.1):
`∫₀^L p_r(x, z) p_t(z, y) dz = p_(r+t)(x, y)` for `r, t > 0`. -/
theorem IsRobinEigenbasis.integral_robinHeatKernel_mul {L μ ν : ℝ} {φ : ℕ → ℝ → ℝ}
    {eig : ℕ → ℝ} (h : IsRobinEigenbasis L μ ν φ eig) {r t x y : ℝ} (hr : 0 < r) (ht : 0 < t)
    (hx : x ∈ Icc 0 L) (hy : y ∈ Icc 0 L) :
    ∫ z in (0 : ℝ)..L, robinHeatKernel φ eig r x z * robinHeatKernel φ eig t z y =
      robinHeatKernel φ eig (r + t) x y := by
  sorry

/-- **The exponential eigenfunction** (README 6.1): for `μ = ν = c` the Robin heat flow
multiplies `e^(cx)` by `e^(c²t/2)`; at `c = 0` this is conservation of mass for the Neumann
kernel. -/
theorem IsRobinEigenbasis.integral_robinHeatKernel_mul_exp {L c : ℝ} {φ : ℕ → ℝ → ℝ}
    {eig : ℕ → ℝ} (h : IsRobinEigenbasis L c c φ eig) {t x : ℝ} (ht : 0 < t)
    (hx : x ∈ Icc 0 L) :
    ∫ y in (0 : ℝ)..L, robinHeatKernel φ eig t x y * Real.exp (c * y) =
      Real.exp (c ^ 2 * t / 2) * Real.exp (c * x) := by
  sorry

/-! ## Layer 8: the KPZ equation -/

/-- The Hariya–Yor weight `(∫₀^L e^(−(B₁(s) − B₂(s))) ds)^(−(u+v)) e^(−v(B₁(L) − B₂(L)))` of a
pair of paths (BCY Definition 1.7, (8)–(10); README 8.3). -/
def hariyaYorWeight (L u v : ℝ) (ω : C(ℝ≥0, ℝ) × C(ℝ≥0, ℝ)) : ℝ :=
  (∫ s in (0 : ℝ)..L, Real.exp (-(ω.1 s.toNNReal - ω.2 s.toNNReal))) ^ (-(u + v)) *
    Real.exp (-(v * (ω.1 L.toNNReal - ω.2 L.toNNReal)))

/-- **The Hariya–Yor weight has finite positive mean** under two independent standard Brownian
motions, for every `L > 0` and all real `u, v` (README 8.3). -/
theorem integrable_hariyaYorWeight {L : ℝ} (hL : 0 < L) (u v : ℝ) :
    Integrable (hariyaYorWeight L u v) (TauCeti.wienerMeasure.prod TauCeti.wienerMeasure) ∧
      0 < ∫ ω, hariyaYorWeight L u v ω ∂(TauCeti.wienerMeasure.prod TauCeti.wienerMeasure) := by
  sorry

end TauCetiRoadmap.KPZUniversalityClassDictionary
