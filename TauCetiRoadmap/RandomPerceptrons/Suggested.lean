import Mathlib
import TauCeti.Combinatorics.Optimization.QuadraticBinary.Basic
import TauCeti.Probability.Distributions.Gibbs.Basic
import TauCetiRoadmap.SherringtonKirkpatrickModel.Suggested

/-!
# Random perceptrons, their free energy and their capacity: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, and it is definitive. This file
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the definitions they need; every definition has a real body. The forms are
suggestions. The README's remaining targets, API lists and Checks are not restated.

Both priors are probability measures on `EuclideanSpace ℝ (Fin N)`. An Ising configuration
`x : Fin N → Bool` enters through `spinVec x`, whose coordinates are the spins `TauCeti.spin x i`;
a spherical configuration is a point of the sphere of radius `√N`. The patterns are
`g : Fin M → Fin N → ℝ`, pattern index first, with independent standard Gaussian entries, and the
field of pattern `k` at `y` is `S_k(y) = N^{-1/2} Σ_i g k i * y i`. The pressure of a
log-potential `f` is `N⁻¹ log ∫ exp (Σ_k f (S_k y)) dμ(y)` for the uniform probability `μ` on the
configurations. `Ψ(x) = P(G ≥ x)` is the standard Gaussian tail.

`gaussianTail` and `invMillsRatio` are written out here; README §8.1 uses Tau Ceti's
`TauCeti.Probability.gaussianHazard`.
-/

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Finset TauCeti
open scoped ENNReal NNReal RealInnerProductSpace

namespace TauCetiRoadmap.RandomPerceptrons

variable {N : ℕ}

/-! ## Layer 1: the model and first facts -/

/-- 1.1: the spins of an Ising configuration, as a point of the sphere of radius `√N`. -/
def spinVec (x : Fin N → Bool) : EuclideanSpace ℝ (Fin N) :=
  WithLp.toLp 2 (spin x)

/-- 1.1: the uniform probability on the cube, carried by the spin vectors. -/
def cubeLaw (N : ℕ) : Measure (EuclideanSpace ℝ (Fin N)) :=
  (uniformOn (Set.univ : Set (Fin N → Bool))).map spinVec

/-- 1.1: the uniform probability on the sphere of radius `√N`: the normalised surface measure
`Measure.toSphere` of the unit sphere, scaled by `√N`. -/
def sphereUniform (N : ℕ) : Measure (EuclideanSpace ℝ (Fin N)) :=
  (((volume : Measure (EuclideanSpace ℝ (Fin N))).toSphere Set.univ)⁻¹ •
      (volume : Measure (EuclideanSpace ℝ (Fin N))).toSphere).map
    fun v : Metric.sphere (0 : EuclideanSpace ℝ (Fin N)) 1 ↦
      √(N : ℝ) • (v : EuclideanSpace ℝ (Fin N))

/-- 1.1: the law of `M` patterns with independent standard Gaussian entries. -/
def patternLaw (M N : ℕ) : Measure (Fin M → Fin N → ℝ) :=
  Measure.pi fun _ ↦ Measure.pi fun _ ↦ gaussianReal 0 1

/-- 1.1: the law of an infinite sequence of independent Gaussian patterns. -/
def patternSeqLaw (N : ℕ) : Measure (ℕ → Fin N → ℝ) :=
  Measure.infinitePi fun _ ↦ Measure.pi fun _ : Fin N ↦ gaussianReal 0 1

/-- 1.1: the overlap `⟪y, y'⟫ / N` of two configurations. -/
def innerOverlap (y y' : EuclideanSpace ℝ (Fin N)) : ℝ :=
  ⟪y, y'⟫ / N

/-- 1.1: the field `S_k(y) = N^{-1/2} Σ_i g k i * y i` of pattern `k` at `y`. -/
def patternField {ι : Type*} (g : ι → Fin N → ℝ) (k : ι) (y : EuclideanSpace ℝ (Fin N)) : ℝ :=
  (√(N : ℝ))⁻¹ * ∑ i, g k i * y i

/-- 1.1: the energy `Σ_k f (S_k y)` of `y`. -/
def energy {M : ℕ} (f : ℝ → ℝ) (g : Fin M → Fin N → ℝ) (y : EuclideanSpace ℝ (Fin N)) : ℝ :=
  ∑ k, f (patternField g k y)

/-- 1.1: the pressure `p_N(f) = N⁻¹ log ∫ exp (Σ_k f (S_k y)) dμ(y)`. -/
def pressure {M : ℕ} (μ : Measure (EuclideanSpace ℝ (Fin N))) (f : ℝ → ℝ)
    (g : Fin M → Fin N → ℝ) : ℝ :=
  (N : ℝ)⁻¹ * Real.log (∫ y, Real.exp (energy f g y) ∂μ)

/-- 1.1: the Gibbs law, the exponential tilt of the prior by the energy. -/
def gibbsLaw {M : ℕ} (μ : Measure (EuclideanSpace ℝ (Fin N))) (f : ℝ → ℝ)
    (g : Fin M → Fin N → ℝ) : Measure (EuclideanSpace ℝ (Fin N)) :=
  μ.tilted (energy f g)

/-- 1.1: the points at which every pattern satisfies the constraint set `C`; the margin `κ` is
`C = Set.Ici κ`. -/
def solutions {ι : Type*} (C : Set ℝ) (g : ι → Fin N → ℝ) : Set (EuclideanSpace ℝ (Fin N)) :=
  {y | ∀ k, patternField g k y ∈ C}

/-- 1.1: the Ising configurations that are solutions. -/
def isingSolutions {ι : Type*} (C : Set ℝ) (g : ι → Fin N → ℝ) : Set (Fin N → Bool) :=
  spinVec ⁻¹' solutions C g

/-- 1.1: the largest number of the first patterns of `g` that a point of `X` satisfies. -/
def criticalNumber (X : Set (EuclideanSpace ℝ (Fin N))) (C : Set ℝ) (g : ℕ → Fin N → ℝ) : ℕ∞ :=
  ⨆ (M : ℕ) (_ : (X ∩ solutions C fun k : Fin M ↦ g k).Nonempty), (M : ℕ∞)

/-- 1.2: the standard Gaussian tail `Ψ(x) = P(G ≥ x)`. -/
def gaussianTail (x : ℝ) : ℝ :=
  (gaussianReal 0 1).real (Set.Ici x)

/-- 1.1: spin vectors lie on the sphere of radius `√N`, and their overlap is the overlap of
SherringtonKirkpatrickModel. -/
theorem norm_spinVec (x y : Fin N → Bool) :
    ‖spinVec x‖ = √(N : ℝ) ∧ innerOverlap (spinVec x) (spinVec y) =
      SherringtonKirkpatrickModel.overlap x y := by
  sorry

/-- 1.1: on the cube, the Gibbs law is Tau Ceti's Gibbs law of the energy. -/
theorem map_spinVec_gibbs {M : ℕ} (f : ℝ → ℝ) (g : Fin M → Fin N → ℝ) :
    (gibbs (fun x ↦ -energy f g (spinVec x)) 1).map spinVec = gibbsLaw (cubeLaw N) f g := by
  sorry

/-- 1.1: `sphereUniform N` is the law of `√N v / ‖v‖` for a standard Gaussian vector `v`. -/
theorem map_stdGaussian_eq_sphereUniform (hN : 1 ≤ N) :
    (stdGaussian (EuclideanSpace ℝ (Fin N))).map (fun v ↦ (√(N : ℝ) / ‖v‖) • v) =
      sphereUniform N := by
  sorry

/-- 1.2: the mean number of Ising solutions is `2^N Ψ(κ)^M`. -/
theorem integral_ncard_isingSolutions {M : ℕ} (hN : 1 ≤ N) (κ : ℝ) :
    ∫ g, ((isingSolutions (Set.Ici κ) g).ncard : ℝ) ∂patternLaw M N =
      2 ^ N * gaussianTail κ ^ M := by
  sorry

/-- 1.3: the Efron–Stein bound on the variance of the pressure of a bounded measurable `f`. -/
theorem variance_pressure_le {M : ℕ} (hN : 1 ≤ N) (μ : Measure (EuclideanSpace ℝ (Fin N)))
    [IsProbabilityMeasure μ] {f : ℝ → ℝ} (hf : Measurable f) {a b : ℝ}
    (hab : ∀ s, f s ∈ Set.Icc a b) :
    variance (pressure μ f) (patternLaw M N) ≤ M * (b - a) ^ 2 / (4 * N ^ 2) := by
  sorry

/-! ## Layer 2: counting and the capacity of the sphere -/

/-- 2.1: Cover's count `2 Σ_{j<N} binom(M − 1, j)`. -/
def coverCount (M N : ℕ) : ℕ :=
  2 * ∑ j ∈ range N, (M - 1).choose j

/-- 2.1: every `N` or fewer of the vectors are linearly independent. -/
def InGeneralPosition {M : ℕ} (v : Fin M → EuclideanSpace ℝ (Fin N)) : Prop :=
  ∀ s : Finset (Fin M), s.card ≤ N → LinearIndependent ℝ fun i : s ↦ v i

/-- 2.1: the labels `y` are homogeneously linearly separable: some `w` has
`0 < spin y k * ⟪w, v k⟫` for every `k`. -/
def IsHomSeparable {M : ℕ} (v : Fin M → EuclideanSpace ℝ (Fin N)) (y : Fin M → Bool) : Prop :=
  ∃ w : EuclideanSpace ℝ (Fin N), ∀ k, 0 < spin y k * ⟪w, v k⟫

/-- 2.1: Cover's function-counting theorem. -/
theorem ncard_isHomSeparable_eq_coverCount {M : ℕ} (hM : 1 ≤ M)
    (v : Fin M → EuclideanSpace ℝ (Fin N)) (hv : InGeneralPosition v) :
    {y : Fin M → Bool | IsHomSeparable v y}.ncard = coverCount M N := by
  sorry

/-- 2.1: Wendel's theorem: the probability that `M` Gaussian patterns admit a spherical solution
at margin `0`. -/
theorem measureReal_sphereSolutions_zero_nonempty {M : ℕ} (hN : 1 ≤ N) (hM : 1 ≤ M) :
    (patternLaw M N).real
        {g | (Metric.sphere (0 : EuclideanSpace ℝ (Fin N)) √(N : ℝ) ∩
          solutions (Set.Ici 0) g).Nonempty} =
      coverCount M N / 2 ^ M := by
  sorry

/-- 2.2: Gardner's function `E((κ − G)₊²)`. -/
def gardnerFun (κ : ℝ) : ℝ :=
  ∫ x, max (κ - x) 0 ^ 2 ∂gaussianReal 0 1

/-- 2.2: Gardner's capacity `1 / E((κ − G)₊²)` of the sphere. -/
def gardnerCapacity (κ : ℝ) : ℝ :=
  (gardnerFun κ)⁻¹

/-- 2.2: for `κ ≥ 0`, solutions on the sphere exist with probability tending to `1` below
Gardner's capacity and to `0` above it. -/
theorem tendsto_sphere_solutions_nonempty {κ α : ℝ} (hκ : 0 ≤ κ) {M : ℕ → ℕ}
    (hM : Tendsto (fun N ↦ (M N : ℝ) / N) atTop (𝓝 α)) :
    (α < gardnerCapacity κ → Tendsto (fun N ↦ (patternLaw (M N) N).real
        {g | (Metric.sphere (0 : EuclideanSpace ℝ (Fin N)) √(N : ℝ) ∩
          solutions (Set.Ici κ) g).Nonempty}) atTop (𝓝 1)) ∧
    (gardnerCapacity κ < α → Tendsto (fun N ↦ (patternLaw (M N) N).real
        {g | (Metric.sphere (0 : EuclideanSpace ℝ (Fin N)) √(N : ℝ) ∩
          solutions (Set.Ici κ) g).Nonempty}) atTop (𝓝 0)) := by
  sorry

/-! ## Layer 3: the Ising perceptron at small load -/

/-- Layer 3 notation: Talagrand's `r̂(q) = E (E_ξ[u'(θ) e^{u(θ)}] / E_ξ[e^{u(θ)}])²`, with
`θ = √q z + √(1 − q) ξ`. -/
def rsRHat (u : ℝ → ℝ) (q : ℝ) : ℝ :=
  ∫ z, ((∫ ξ, deriv u (√q * z + √(1 - q) * ξ) * Real.exp (u (√q * z + √(1 - q) * ξ))
      ∂gaussianReal 0 1) /
    ∫ ξ, Real.exp (u (√q * z + √(1 - q) * ξ)) ∂gaussianReal 0 1) ^ 2 ∂gaussianReal 0 1

/-- 3.4: the replica-symmetric functional
`𝓕(α, r, q) = −r(1 − q)/2 + E log cosh(z √r) + α E log E_ξ exp u(θ)`. -/
def isingRSFunctional (u : ℝ → ℝ) (α r q : ℝ) : ℝ :=
  -r * (1 - q) / 2 + ∫ z, Real.log (Real.cosh (z * √r)) ∂gaussianReal 0 1 +
    α * ∫ z, Real.log (∫ ξ, Real.exp (u (√q * z + √(1 - q) * ξ)) ∂gaussianReal 0 1)
      ∂gaussianReal 0 1

/-- 3.4 (Talagrand, Theorem 2.4.2): at small load the mean pressure is the replica-symmetric
functional at the solution of the replica-symmetric equations, up to `C/N`. -/
theorem exists_abs_integral_pressure_sub_isingRSFunctional_le (D : ℝ) :
    ∃ K C : ℝ, 0 < K ∧ ∀ u : ℝ → ℝ, (∀ j < 3, Differentiable ℝ (iteratedDeriv j u)) →
      (∀ j ≤ 3, ∀ x, |iteratedDeriv j u x| ≤ D) → ∀ N M : ℕ, 1 ≤ N → K * M ≤ N →
      ∀ q r : ℝ, q ∈ Set.Icc 0 1 → 0 ≤ r →
      q = ∫ z, Real.tanh (z * √r) ^ 2 ∂gaussianReal 0 1 → r = M / N * rsRHat u q →
      |∫ g, pressure (cubeLaw N) u g ∂patternLaw M N - isingRSFunctional u (M / N) r q| ≤
        C / N := by
  sorry

/-! ## Layer 4: the spherical perceptron at positive temperature -/

/-- 4.7: the Gardner–Derrida functional
`GD(α, κ, q) = α E log Ψ((κ − z√q)/√(1 − q)) + q/(2(1 − q)) + ½ log(1 − q)`. -/
def gardnerDerridaFunctional (α κ q : ℝ) : ℝ :=
  α * ∫ z, Real.log (gaussianTail ((κ - z * √q) / √(1 - q))) ∂gaussianReal 0 1 +
    q / (2 * (1 - q)) + Real.log (1 - q) / 2

/-- 4.7: Gardner's volume formula `GD(α, κ) = inf_{0 ≤ q < 1} GD(α, κ, q)`; it is finite and
attained for `α < gardnerCapacity κ`, the case the theorems use. -/
def gardnerFormula (α κ : ℝ) : ℝ :=
  ⨅ q : Set.Ico (0 : ℝ) 1, gardnerDerridaFunctional α κ q

/-- 4.7: the truncated log-volume `F_N^A = N⁻¹ log max(V_N(g, κ), e^{−AN})` of the fraction
`V_N(g, κ)` of the sphere that satisfies all constraints. -/
def sphericalFreeEntropy {M : ℕ} (κ A : ℝ) (g : Fin M → Fin N → ℝ) : ℝ :=
  (N : ℝ)⁻¹ *
    Real.log (max ((sphereUniform N).real (solutions (Set.Ici κ) g)) (Real.exp (-(A * N))))

/-- 4.7 (Shcherbina–Tirozzi, Theorem 3, for Gaussian patterns): the truncated log-volume
concentrates at Gardner's formula. -/
theorem tendsto_sphericalFreeEntropy {κ α : ℝ} (hκ : 0 ≤ κ) (hα : 0 ≤ α)
    (hαc : α < gardnerCapacity κ) {M : ℕ → ℕ}
    (hM : Tendsto (fun N ↦ (M N : ℝ) / N) atTop (𝓝 α)) :
    ∃ A₀ : ℝ, ∀ A ≥ A₀,
      Tendsto (fun N ↦ ∫ g, sphericalFreeEntropy κ A g ∂patternLaw (M N) N) atTop
          (𝓝 (gardnerFormula α κ)) ∧
        Tendsto (fun N ↦ variance (sphericalFreeEntropy κ A) (patternLaw (M N) N)) atTop
          (𝓝 0) := by
  sorry

/-! ## Layer 5: the variational formula for the Ising perceptron -/

/-- 5.1: `Λ_t` of a law `μ` on `ℝ`: `t⁻¹ log ∫ e^{ty} dμ` for `t ≠ 0`, and the mean for `t = 0`. -/
def logMeanExp (t : ℝ) (μ : Measure ℝ) : ℝ :=
  if t = 0 then ∫ y, y ∂μ else Real.log (∫ y, Real.exp (t * y) ∂μ) / t

/-- 5.1: one Gaussian step `Γ_{s,t} U (x) = Λ_t U(x + √s G)`. -/
def gaussianStep (s t : ℝ) (U : ℝ → ℝ) (x : ℝ) : ℝ :=
  logMeanExp t ((gaussianReal 0 1).map fun z ↦ U (x + √s * z))

/-- 5.2: a step path: a partition `0 = ζ_0 < ⋯ < ζ_k = 1` and values `q_0 ≤ ⋯ ≤ q_{k−1}`, the
value `q_i` being taken on `[ζ_i, ζ_{i+1})`. -/
structure StepPath where
  /-- The number of steps. -/
  k : ℕ
  /-- The partition points. -/
  ζ : Fin (k + 1) → ℝ
  ζ_zero : ζ 0 = 0
  ζ_last : ζ (Fin.last k) = 1
  strictMono_ζ : StrictMono ζ
  /-- The values. -/
  q : Fin k → ℝ
  monotone_q : Monotone q

namespace StepPath

/-- 5.2: the variance level `q_i` of step `i < k`, and the total variance `T` at `i = k`. -/
def level (p : StepPath) (T : ℝ) (i : ℕ) : ℝ :=
  if h : i < p.k then p.q ⟨i, h⟩ else T

/-- 5.2: the weight `ζ_i` of step `i ≤ k`. -/
def weight (p : StepPath) (i : ℕ) : ℝ :=
  if h : i ≤ p.k then p.ζ ⟨i, Nat.lt_succ_of_le h⟩ else 1

/-- 5.4: the path as a function on `(0, 1)`. -/
def toFun (p : StepPath) (u : ℝ) : ℝ :=
  ∑ i : Fin p.k, if p.ζ i.castSucc ≤ u ∧ u < p.ζ i.succ then p.q i else 0

end StepPath

/-- 5.2: the recursion of a step path from the terminal function `U` with total variance `T`:
`U_k = U`, `U_{i−1} = Γ_{q_i − q_{i−1}, ζ_i} U_i` with `q_{−1} = 0` and `q_k = T`, evaluated at
`0`. -/
def stepRecursion (U : ℝ → ℝ) (T : ℝ) (p : StepPath) : ℝ :=
  (List.range (p.k + 1)).foldr
    (fun i V ↦ gaussianStep (p.level T i - if i = 0 then 0 else p.level T (i - 1)) (p.weight i) V)
    U 0

/-- 5.2: the pattern functional `V_f(q)` of a step path. -/
def patternFunctional (f : ℝ → ℝ) (p : StepPath) : ℝ :=
  stepRecursion f 1 p

/-- 5.2: the field functional `ℓ(h)` of a step path, with terminal function `log cosh − h_{k−1}/2`
at the total variance `h_{k−1}`. -/
def isingFieldFunctional (h : StepPath) : ℝ :=
  stepRecursion (fun x ↦ Real.log (Real.cosh x) - h.level 0 (h.k - 1) / 2) (h.level 0 (h.k - 1)) h

/-- 5.4: the nondecreasing paths `q : (0, 1) → [0, 1]`. -/
def OverlapPath : Set (ℝ → ℝ) :=
  {q | MonotoneOn q (Set.Ioo 0 1) ∧ ∀ u ∈ Set.Ioo (0 : ℝ) 1, q u ∈ Set.Icc 0 1}

/-- 5.4: the pattern functional of an overlap path, the infimum over the step paths below it.
The infimum is over a subtype, nonempty (it contains the zero path) and, for bounded `f`, bounded
below, so it carries no junk value. -/
def patternFunctionalPath (f : ℝ → ℝ) (q : ℝ → ℝ) : ℝ :=
  ⨅ p : {p : StepPath // (∀ i, p.q i ∈ Set.Icc 0 1) ∧ ∀ u ∈ Set.Ioo (0 : ℝ) 1, p.toFun u ≤ q u},
    patternFunctional f p

/-- 5.4: the entropy of the cube, `S(q) = sup_h (ℓ(h) + ½ ∫_0^1 h q)` over step fields `h ≥ 0`. -/
def isingEntropy (q : ℝ → ℝ) : EReal :=
  ⨆ (h : StepPath) (_ : ∀ i, 0 ≤ h.q i),
    ((isingFieldFunctional h + (∫ u in (0 : ℝ)..1, h.toFun u * q u) / 2 : ℝ) : EReal)

/-- 5.4: the variational value `P_f(α) = inf_q (α V_f(q) + S(q))`. -/
def perceptronParisiValue (f : ℝ → ℝ) (α : ℝ) : ℝ :=
  (⨅ (q : ℝ → ℝ) (_ : q ∈ OverlapPath),
    ((α * patternFunctionalPath f q : ℝ) : EReal) + isingEntropy q).toReal

/-- 5.20 (OAI-I, Theorem 2.3): the pressure of the Ising perceptron converges to the variational
value, in mean and in probability, for every bounded measurable `f`. -/
theorem tendsto_pressure {f : ℝ → ℝ} (hf : Measurable f) {B : ℝ} (hB : ∀ s, |f s| ≤ B)
    {α : ℝ} (hα : 0 ≤ α) {M : ℕ → ℕ} (hM : Tendsto (fun N ↦ (M N : ℝ) / N) atTop (𝓝 α)) :
    Tendsto (fun N ↦ ∫ g, pressure (cubeLaw N) f g ∂patternLaw (M N) N) atTop
        (𝓝 (perceptronParisiValue f α)) ∧
      ∀ ε > 0, Tendsto (fun N ↦ (patternLaw (M N) N).real
        {g | ε ≤ |pressure (cubeLaw N) f g - perceptronParisiValue f α|}) atTop (𝓝 0) := by
  sorry

/-! ## Layer 6: the spherical perceptron at every margin -/

/-- 6.3: `D_q(t) = 1 − t − ∫_0^1 (q(u) − t)₊ du`. -/
def sphericalTail (q : ℝ → ℝ) (t : ℝ) : ℝ :=
  1 - t - ∫ u in (0 : ℝ)..1, max (q u - t) 0

/-- 6.3: the Crisanti–Sommers entropy `S(q) = ½ ∫_0^1 (1/D_q(t) − 1/(1 − t)) dt ∈ [0, ∞]`. -/
def sphericalEntropy (q : ℝ → ℝ) : ℝ≥0∞ :=
  (∫⁻ t in Set.Ioo (0 : ℝ) 1,
    (ENNReal.ofReal (sphericalTail q t))⁻¹ - (ENNReal.ofReal (1 - t))⁻¹) / 2

/-- 6.8: the spherical variational value `P_f^sph(α) = inf_q (α V_f(q) + S(q))`. -/
def sphericalParisiValue (f : ℝ → ℝ) (α : ℝ) : ℝ :=
  (⨅ (q : ℝ → ℝ) (_ : q ∈ OverlapPath),
    ((α * patternFunctionalPath f q : ℝ) : EReal) + (sphericalEntropy q : EReal)).toReal

/-- 6.8 (OAI-S, Theorem 1): the pressure of the spherical perceptron converges to the spherical
variational value, in mean and in probability, for every bounded measurable `f`. -/
theorem tendsto_pressure_sphere {f : ℝ → ℝ} (hf : Measurable f) {B : ℝ} (hB : ∀ s, |f s| ≤ B)
    {α : ℝ} (hα : 0 ≤ α) {M : ℕ → ℕ} (hM : Tendsto (fun N ↦ (M N : ℝ) / N) atTop (𝓝 α)) :
    Tendsto (fun N ↦ ∫ g, pressure (sphereUniform N) f g ∂patternLaw (M N) N) atTop
        (𝓝 (sphericalParisiValue f α)) ∧
      ∀ ε > 0, Tendsto (fun N ↦ (patternLaw (M N) N).real
        {g | ε ≤ |pressure (sphereUniform N) f g - sphericalParisiValue f α|}) atTop (𝓝 0) := by
  sorry

/-- 6.9: the hard-wall pattern value `V^hard_κ(q)`, the decreasing limit of `V_{f_{β,κ}}(q)` for
`f_{β,κ}(s) = −β min((κ − s)₊, 1)` as `β → ∞`. -/
def hardPatternValue (κ : ℝ) (q : ℝ → ℝ) : EReal :=
  ⨅ β : ℕ, ((patternFunctionalPath (fun s ↦ -(β * min (max (κ - s) 0) 1)) q : ℝ) : EReal)

/-- 6.9: `P_∞(α, κ)`, the infimum of `S(q) + α V^hard_κ(q)` over the overlap paths with finite
entropy (Fu–Sohn, before Theorem 1.7). -/
def hardSphericalValue (α κ : ℝ) : EReal :=
  ⨅ (q : ℝ → ℝ) (_ : q ∈ OverlapPath ∧ sphericalEntropy q < ⊤),
    (sphericalEntropy q : EReal) + (α : EReal) * hardPatternValue κ q

/-- 6.10: the spherical capacity `α_c^S(κ)`, the supremum of the loads `α ≥ 0` with
`P_∞(α, κ) > −∞` (Fu–Sohn, before Theorem 1.9). -/
def sphericalCapacity (κ : ℝ) : ℝ :=
  sSup {α : ℝ | 0 ≤ α ∧ ⊥ < hardSphericalValue α κ}

/-- 6.10 (Fu–Sohn, Theorem 1.9): at every margin, the solutions of the spherical perceptron have
positive volume with probability tending to `1` below `α_c^S(κ)` and to `0` above it. -/
theorem tendsto_prob_feasible_sphere {κ α : ℝ} (hα : 0 < α)
    (hαc : α ≠ sphericalCapacity κ) {M : ℕ → ℕ}
    (hM : Tendsto (fun N ↦ (M N : ℝ) / N) atTop (𝓝 α)) :
    Tendsto (fun N ↦ (patternLaw (M N) N).real
        {g | 0 < (sphereUniform N).real (solutions (Set.Ici κ) g)}) atTop
      (𝓝 (if α < sphericalCapacity κ then 1 else 0)) := by
  sorry

/-- 6.10: for nonnegative margins the spherical capacity is Gardner's capacity. -/
theorem sphericalCapacity_eq_gardnerCapacity {κ : ℝ} (hκ : 0 ≤ κ) :
    sphericalCapacity κ = gardnerCapacity κ := by
  sorry

/-! ## Layer 7: the capacity of the Ising perceptron -/

/-- 7.5 (Nakajima–Sun, Corollary 1.10): the capacity at margin `κ` has a sharp threshold
sequence. -/
theorem exists_sharp_threshold_sequence_perceptron (κ : ℝ) :
    ∃ αN : ℕ → ℝ, (∃ a b : ℝ, 0 < a ∧ ∀ N, αN N ∈ Set.Icc a b) ∧ ∀ ε > 0,
      Tendsto (fun N ↦ (patternLaw ⌊(αN N - ε) * N⌋₊ N).real
        {g | (isingSolutions (Set.Ici κ) g).Nonempty}) atTop (𝓝 1) ∧
      Tendsto (fun N ↦ (patternLaw ⌊(αN N + ε) * N⌋₊ N).real
        {g | (isingSolutions (Set.Ici κ) g).Nonempty}) atTop (𝓝 0) := by
  sorry

/-- 7.7 (after Altschuler–Tikhomirov): above the load `(1 + log 2)/2`, the Ising perceptron at
margin `0` has no solution with probability tending to `1`. -/
theorem tendsto_measure_isingSolutions_nonempty_of_gt {α : ℝ} (hα : (1 + Real.log 2) / 2 < α) :
    Tendsto (fun N : ℕ ↦ (patternLaw ⌊α * N⌋₊ N).real
      {g | (isingSolutions (Set.Ici 0) g).Nonempty}) atTop (𝓝 0) := by
  sorry

/-! ## Layer 8: approximate message passing and the Krauth–Mézard threshold -/

/-- 8.1: the inverse Mills ratio `ℰ(x) = φ(x)/Ψ(x)`. -/
def invMillsRatio (x : ℝ) : ℝ :=
  gaussianPDFReal 0 1 x / gaussianTail x

/-- 8.1: `F_{1−q}(x) = (1 − q)^{−1/2} ℰ((κ − x)/(1 − q)^{1/2})`. -/
def kmF (κ q x : ℝ) : ℝ :=
  invMillsRatio ((κ - x) / √(1 - q)) / √(1 - q)

/-- 8.1: `P(ψ) = E th(√ψ G)²`. -/
def kmP (ψ : ℝ) : ℝ :=
  ∫ z, Real.tanh (√ψ * z) ^ 2 ∂gaussianReal 0 1

/-- 8.1: `R(q) = α E F_{1−q}(√q G)²`. -/
def kmR (κ q α : ℝ) : ℝ :=
  α * ∫ z, kmF κ q (√q * z) ^ 2 ∂gaussianReal 0 1

/-- 8.1: the Krauth–Mézard entropy
`−ψ(1 − q)/2 + E log(2 ch(√ψ G)) + α E log Ψ((κ − √q G)/√(1 − q))`. -/
def kmEntropy (κ α q ψ : ℝ) : ℝ :=
  -ψ * (1 - q) / 2 + ∫ z, Real.log (2 * Real.cosh (√ψ * z)) ∂gaussianReal 0 1 +
    α * ∫ z, Real.log (gaussianTail ((κ - √q * z) / √(1 - q))) ∂gaussianReal 0 1

open Classical in
/-- 8.2: a solution `(q, ψ) ∈ [0, 1) × [0, ∞)` of `q = P(ψ)`, `ψ = R(q)`, and `(0, 0)` when there
is none. It is unique for `κ ≥ 0` and `0 < α < α_GD(κ)` (Nakajima, Theorem 1). -/
def kmFixedPoint (κ α : ℝ) : ℝ × ℝ :=
  if h : ∃ p : ℝ × ℝ, p.1 ∈ Set.Ico 0 1 ∧ 0 ≤ p.2 ∧ p.1 = kmP p.2 ∧ p.2 = kmR κ p.1 α then
    h.choose
  else (0, 0)

/-- 8.2: `G⋆(α)`, the entropy at the fixed point. -/
def kmFixedEntropy (κ α : ℝ) : ℝ :=
  kmEntropy κ α (kmFixedPoint κ α).1 (kmFixedPoint κ α).2

/-- 8.2: the replica-symmetric capacity `α_GD(κ) = 2/(π E((κ − G)₊²))` of Gardner and Derrida. -/
def gardnerDerridaCapacity (κ : ℝ) : ℝ :=
  2 / (Real.pi * gardnerFun κ)

/-- 8.2: the Krauth–Mézard threshold `α⋆(κ)`, the root of `G⋆` in `(0, α_GD(κ))`. -/
def krauthMezardThreshold (κ : ℝ) : ℝ :=
  sInf {α | 0 < α ∧ α < gardnerDerridaCapacity κ ∧ kmFixedEntropy κ α ≤ 0}

/-- 8.2: the contraction hypothesis of Ding–Sun, (5), and Huang, Condition 3.1. -/
def KMContraction (κ : ℝ) : Prop :=
  ∃ αlb αub qlb qub c : ℝ, 0 < αlb ∧ αlb < krauthMezardThreshold κ ∧
    krauthMezardThreshold κ < αub ∧
    0 < qlb ∧ qlb < qub ∧ qub < 1 ∧ c < 1 ∧
    (∀ α ∈ Set.Ioo αlb αub, (kmFixedPoint κ α).1 ∈ Set.Ioo qlb qub) ∧
    ∀ α ∈ Set.Ioo αlb αub, ∀ q ∈ Set.Ioo qlb qub, deriv (fun q ↦ kmP (kmR κ q α)) q ≤ c

/-- 8.2: the Almeida–Thouless quantity
`AT(κ, α) = α E[th'(√ψ_α G)²] E[(kmF κ q_α)'(√q_α G)²]` at the fixed point of load `α`. -/
def almeidaThoulessValue (κ α : ℝ) : ℝ :=
  let q := (kmFixedPoint κ α).1
  let ψ := (kmFixedPoint κ α).2
  α * (∫ z, deriv Real.tanh (√ψ * z) ^ 2 ∂gaussianReal 0 1) *
    (∫ z, deriv (kmF κ q) (√q * z) ^ 2 ∂gaussianReal 0 1)

/-- 8.2: the Almeida–Thouless condition of Huang, Condition 3.3, at `α⋆(κ)`. -/
def AlmeidaThouless (κ : ℝ) : Prop :=
  almeidaThoulessValue κ (krauthMezardThreshold κ) < 1

/-- 8.2: Huang, Condition 3.4: `inf_{z > −1} λ(z) < 0`. -/
def HuangSpectral (κ : ℝ) : Prop :=
  let α := krauthMezardThreshold κ
  let q := (kmFixedPoint κ α).1
  let ψ := (kmFixedPoint κ α).2
  let m : ℝ → ℝ := fun w ↦ ∫ z, (w + Real.cosh (√ψ * z) ^ 2)⁻¹ ∂gaussianReal 0 1
  let fhat : ℝ → ℝ := fun x ↦
    deriv invMillsRatio ((κ - x) / √(1 - q)) /
      ((1 - q) * (1 - deriv invMillsRatio ((κ - x) / √(1 - q))))
  let d := α * ∫ z, deriv (kmF κ q) (√q * z) ∂gaussianReal 0 1
  ∃ w > -1, w - α * (∫ z, fhat (√q * z) / (1 + m w * fhat (√q * z)) ∂gaussianReal 0 1) - d < 0

/-- 8.12: the Shannon entropy of the law of a pair of spins with means `th H` and correlation
parameter `D` (Ding–Sun, (36)). -/
def dingSunPairEntropy (H D : ℝ) : ℝ :=
  let m := Real.tanh H
  Real.negMulLog (((1 + m) ^ 2 + D) / 4) + 2 * Real.negMulLog ((1 - m ^ 2 - D) / 4) +
    Real.negMulLog (((1 - m) ^ 2 + D) / 4)

/-- 8.12: Ding–Sun, (37). -/
def dingSunD (H A : ℝ) : ℝ :=
  let m := Real.tanh H
  (A ^ 2 - 1) * (1 - m ^ 2) ^ 2 / (√(A ^ 2 + m ^ 2 - A ^ 2 * m ^ 2) + 1) ^ 2

/-- 8.12: the rate `S⋆(λ)` of Ding–Sun, (34)–(48), at `κ = 0`, `α = α⋆(0)` and its fixed point. -/
def dingSunRate (l : ℝ) : ℝ :=
  let α := krauthMezardThreshold 0
  let q := (kmFixedPoint 0 α).1
  let ψ := (kmFixedPoint 0 α).2
  let γ := gaussianReal 0 1
  let Hstar := -ψ * (1 - q) + ∫ z, Real.log (2 * Real.cosh (√ψ * z)) ∂γ
  let Pstar := ψ * (1 - q) / 2 + α * ∫ z, Real.log (gaussianTail (-(√q * z) / √(1 - q))) ∂γ
  let L : ℝ → ℝ := fun A ↦ (∫ z, dingSunD (√ψ * z) A ∂γ) / (1 - q)
  let A := Function.invFunOn L (Set.Ici 0) l
  let Hrate := -2 * Hstar + ∫ z, dingSunPairEntropy (√ψ * z) (dingSunD (√ψ * z) A) ∂γ
  let ξ : ℝ → ℝ := fun z ↦ -(√q * z) / √(1 - q)
  let I : ℝ → ℝ := fun s ↦ α * ∫ z, ∫ ν in Set.Ici (ξ z),
      Real.log (gaussianTail ((ξ z - l * ν) / √(1 - l ^ 2) -
        invMillsRatio (ξ z) * s / √(ψ * (1 - q)))) *
        (gaussianPDFReal 0 1 ν / gaussianTail (ξ z)) ∂volume ∂γ
  let Prate := -Pstar + ψ * (1 - q) * (1 - l) / (2 * (1 + l)) + I 0
  let B : ℝ → ℝ := fun s ↦
    s ^ 2 / 2 - √(ψ * (1 - q)) * s * √((1 - l) / (1 + l)) + I s - I 0
  Hrate + Prate + ⨅ s : ℝ, B s

/-- 8.12: Ding–Sun, Condition 1.2 (journal form): `S⋆ < 0` on `[λ_min, 1) ∖ {0}` and
`S⋆''(0) < 0`, where `λ_min = −E(1 − |th(√ψ G)|)²/(1 − q)` (Ding–Sun, (39)). The journal form's
third clause, `lim_{λ↑1} S⋆'(λ) > 0`, is omitted because Ding–Sun prove `S⋆' → +∞`. -/
def DingSunCondition : Prop :=
  let α := krauthMezardThreshold 0
  let q := (kmFixedPoint 0 α).1
  let ψ := (kmFixedPoint 0 α).2
  let lmin := -(∫ z, (1 - |Real.tanh (√ψ * z)|) ^ 2 ∂gaussianReal 0 1) / (1 - q)
  (∀ l ∈ Set.Ico lmin 1, l ≠ 0 → dingSunRate l < 0) ∧ iteratedDeriv 2 dingSunRate 0 < 0

/-- 8.16: Huang's rate `inf_{s ≥ 0}` of (7) at the profile `Λ(x) = th(l₁ x + l₂ th x)`
(Huang, (6)–(8)), at `α = α⋆(κ)` and its fixed point. The infimum is taken in `EReal`: for `κ ≥ 0`
and `(l₁, l₂) = (0, 0)` the family is unbounded below and the rate is `⊥`. -/
def huangRate₂ (κ l₁ l₂ : ℝ) : EReal :=
  let α := krauthMezardThreshold κ
  let q := (kmFixedPoint κ α).1
  let ψ := (kmFixedPoint κ α).2
  let γ := gaussianReal 0 1
  let Λ : ℝ → ℝ := fun x ↦ Real.tanh (l₁ * x + l₂ * Real.tanh x)
  let ent := ∫ z, Real.binEntropy ((1 + Λ (√ψ * z)) / 2) ∂γ
  let a := (∫ z, Real.tanh (√ψ * z) * Λ (√ψ * z) ∂γ) / q
  let b := (∫ z, √ψ * z * Λ (√ψ * z) ∂γ) / ψ
  let c := q * a ^ 2
  ⨅ s : Set.Ici (0 : ℝ), (((s : ℝ) ^ 2 * ψ / 2 + ent + α * ∫ z, Real.log (gaussianTail
    ((κ - a * (√q * z) - b * kmF κ q (√q * z)) / √(1 - c) + s * kmF κ q (√q * z))) ∂γ : ℝ) :
      EReal)

/-- 8.16: Huang, Condition 1.3. -/
def HuangCondition (κ : ℝ) : Prop :=
  ∀ l₁ l₂ : ℝ, huangRate₂ κ l₁ l₂ ≤ 0

/-- 8.18: under the numerical conditions of Ding–Sun and Huang, the capacity of the Ising
perceptron at margin `0` is the Krauth–Mézard threshold. -/
theorem tendsto_criticalNumber_div_krauthMezard (h₁ : KMContraction 0) (h₂ : AlmeidaThouless 0)
    (h₃ : HuangSpectral 0) (h₄ : DingSunCondition) (h₅ : HuangCondition 0) (ε : ℝ) (hε : 0 < ε) :
    Tendsto (fun N ↦ (patternSeqLaw N).real {g | ε ≤
      |((criticalNumber (Set.range (spinVec (N := N))) (Set.Ici 0) g).toNat : ℝ) / N -
        krauthMezardThreshold 0|}) atTop (𝓝 0) := by
  sorry

end TauCetiRoadmap.RandomPerceptrons
