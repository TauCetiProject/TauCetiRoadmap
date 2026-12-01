module

public import Mathlib
public import TauCeti.Probability.Distributions.Gaussian.Density
public import TauCeti.Probability.Distributions.Gaussian.Affine
public import TauCeti.Probability.Distributions.Gaussian.Multivariate
public import TauCeti.Probability.Distributions.Gaussian.Conditional.Basic
public import TauCeti.Probability.Independence.Conditional
public import TauCeti.LinearAlgebra.Matrix.Cholesky.Basic

/-!
# Gaussian Markov random fields and the SPDE link: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The bullets of the README without a
Lean name are definitions given in prose, results supplied by Mathlib, Tau Ceti or another
roadmap, or facts about a single definition that follow in one step from it; these are API
lemmas, not headlines.

Conventions, as in the README. A Gaussian vector indexed by a finite type `ι` lives on `ι → ℝ`;
`gaussianLaw μ S` is Mathlib's `multivariateGaussian` read in coordinates, and the canonical
law `gaussianCanonical b Q` is `N(Q⁻¹ b, Q⁻¹)`. Conditional independence is Mathlib's
`CondIndepFun` of coordinate restrictions `Finset.restrict`, as in
GraphicalModelsAndConditionalIndependence 1.2. Stationary fields on the lattice are indexed by
`Fin d → ℤ`, frequencies range over `[−π, π]^d ⊆ Fin d → ℝ`, and lattice spectral densities are
taken with respect to Lebesgue measure there. Fields on `ℝ^d` are indexed by
`EuclideanSpace ℝ (Fin d)`.

Definitions owned by other roadmaps are roadmap-local verbatim copies of the current
`Suggested.lean` of their owner, each with a docstring naming owner and section:
`Separates`, `margin`, `CondIndep` and the three finite Markov properties
(GraphicalModelsAndConditionalIndependence §§1.1, 2.1–2.2), `siteNormalizer` and
`fullConditional` (MarkovRandomFieldsAndAutoModels §1.1), the second-order vocabulary and the
Matérn correlation (SecondOrderRandomFields §§1.1, 1.3, 1.5, 4.1, with the K-Bessel kernel of
AnalyticNumberTheoryPartI §2.1a), and `IsIsonormal` (WienerChaosAndMalliavinCalculus §1.1).
The implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Finset Filter Topology Laplacian
open scoped ENNReal NNReal Matrix InnerProductSpace RealInnerProductSpace

namespace TauCetiRoadmap.GaussianMarkovRandomFieldsAndTheSPDELink

/-! ## Local copies of vocabulary owned elsewhere -/

section GraphicalModelsCopies

variable {V : Type*} [Fintype V] [DecidableEq V] {X : V → Type*} [∀ v, Fintype (X v)]
  [∀ v, DecidableEq (X v)]

/-- Local copy of `GraphicalModelsAndConditionalIndependence` 1.1: the margin of `p` on the set
`A` at the configuration `x`, the total mass of the configurations that agree with `x` on `A`. -/
def margin (p : (∀ v, X v) → ℝ≥0) (A : Finset V) (x : ∀ v, X v) : ℝ≥0 :=
  ∑ y ∈ univ.filter (fun y => ∀ v ∈ A, y v = x v), p y

/-- Local copy of `GraphicalModelsAndConditionalIndependence` 1.1: the variables in `A` and in
`B` are conditionally independent given those in `S` under `p`. -/
def CondIndep (p : (∀ v, X v) → ℝ≥0) (A B S : Finset V) : Prop :=
  ∀ x, margin p S x * margin p (A ∪ B ∪ S) x = margin p (A ∪ S) x * margin p (B ∪ S) x

/-- Local copy of `GraphicalModelsAndConditionalIndependence` 2.1: `S` separates `A` from `B`
in `G`: every walk from a vertex of `A` to a vertex of `B` visits a vertex of `S`. -/
def Separates (G : SimpleGraph V) (S A B : Finset V) : Prop :=
  ∀ a ∈ A, ∀ b ∈ B, ∀ w : G.Walk a b, ∃ v ∈ w.support, v ∈ S

/-- Local copy of `GraphicalModelsAndConditionalIndependence` 2.2: the pairwise Markov
property: any two distinct non-adjacent vertices are conditionally independent given all the
other vertices. -/
def IsPairwiseMarkov (G : SimpleGraph V) (p : (∀ v, X v) → ℝ≥0) : Prop :=
  ∀ u v, u ≠ v → ¬G.Adj u v → CondIndep p {u} {v} (univ \ {u, v})

/-- Local copy of `GraphicalModelsAndConditionalIndependence` 2.2: the local Markov property:
every vertex is conditionally independent of the vertices that are neither it nor its
neighbours, given its neighbours. -/
def IsLocalMarkov (G : SimpleGraph V) [DecidableRel G.Adj] (p : (∀ v, X v) → ℝ≥0) : Prop :=
  ∀ v, CondIndep p {v} (univ \ insert v (G.neighborFinset v)) (G.neighborFinset v)

/-- Local copy of `GraphicalModelsAndConditionalIndependence` 2.2: the global Markov property:
for pairwise disjoint `A`, `B`, `S` with `S` separating `A` from `B`, the variables in `A` and
in `B` are conditionally independent given those in `S`. -/
def IsGlobalMarkov (G : SimpleGraph V) (p : (∀ v, X v) → ℝ≥0) : Prop :=
  ∀ A B S : Finset V, Disjoint A B → Disjoint A S → Disjoint B S → Separates G S A B →
    CondIndep p A B S

end GraphicalModelsCopies

section MarkovRandomFieldsCopies

variable {S : Type*} [Fintype S] [DecidableEq S] {E : S → Type*} [∀ i, MeasurableSpace (E i)]

/-- Local copy of `MarkovRandomFieldsAndAutoModels` 1.1: the normalizer of the full conditional
at site `i` and configuration `x`, `∫ π(x with x_i := z) dρ_i(z)`; it does not depend on
`x i`. -/
def siteNormalizer (ρ : ∀ i, Measure (E i)) (π : (∀ i, E i) → ℝ≥0) (i : S) (x : ∀ i, E i) :
    ℝ≥0∞ :=
  ∫⁻ z, (π (Function.update x i z) : ℝ≥0∞) ∂ρ i

/-- Local copy of `MarkovRandomFieldsAndAutoModels` 1.1: the full conditional density
`π_i(y ∣ x_{-i})` with respect to `ρ i`. It is the junk value `π(x with x_i := y) / 0` or
`… / ∞` where the normalizer is `0` or `∞`. -/
def fullConditional (ρ : ∀ i, Measure (E i)) (π : (∀ i, E i) → ℝ≥0) (i : S) (x : ∀ i, E i)
    (y : E i) : ℝ≥0∞ :=
  π (Function.update x i y) / siteNormalizer ρ π i x

end MarkovRandomFieldsCopies

section SecondOrderCopies

/-- Local copy of SecondOrderRandomFields's `positiveAxisBesselK` (itself a copy of
AnalyticNumberTheoryPartI's `besselK`, its §2.1a), the K-Bessel kernel
`K_ν(c) = ½ ∫₀^∞ exp(−c(u + u⁻¹)/2) u^ν du/u` for complex order and real `c > 0`. -/
def positiveAxisBesselK (ν : ℂ) (c : ℝ) : ℂ :=
  (1 / 2 : ℂ) * ∫ u : ℝ in Set.Ioi 0,
    Complex.exp (-(c : ℂ) * ((u : ℂ) + (u : ℂ)⁻¹) / 2) *
      Complex.exp (ν * (Real.log u : ℂ)) / (u : ℂ)

/-- Local copy of SecondOrderRandomFields 4.1: the **Matérn correlation**
`φ_{ν,θ}(t) = 2^{1−ν}/Γ(ν) (|t|/θ)^ν K_ν(|t|/θ)`, with the value `1` at `t = 0`. -/
def maternCorrelation (ν θ t : ℝ) : ℝ :=
  if t = 0 then 1 else
    2 ^ (1 - ν) / Real.Gamma ν * (|t| / θ) ^ ν * (positiveAxisBesselK ν (|t| / θ)).re

variable {Ω T : Type*} [MeasurableSpace Ω]

/-- Local copy of SecondOrderRandomFields 1.1: a **second-order field**: every `Z t` is square
integrable. -/
def IsSecondOrderField (Z : T → Ω → ℝ) (P : Measure Ω) : Prop :=
  ∀ t, MemLp (Z t) 2 P

variable {G : Type*} [AddCommGroup G]

/-- Local copy of SecondOrderRandomFields 1.3: a **second-order stationary field**: second
order, with constant mean and covariance invariant under translation of both arguments. -/
def IsSecondOrderStationary (Z : G → Ω → ℝ) (P : Measure Ω) : Prop :=
  IsSecondOrderField Z P ∧ (∀ s t, P[Z s] = P[Z t]) ∧
    ∀ s t h, cov[Z (s + h), Z (t + h); P] = cov[Z s, Z t; P]

/-- Local copy of SecondOrderRandomFields 1.3: the **stationary covariance**
`C(h) = Cov(Z(h), Z(0))`. -/
def stationaryCov (Z : G → Ω → ℝ) (P : Measure Ω) (h : G) : ℝ :=
  cov[Z h, Z 0; P]

/-- Local copy of SecondOrderRandomFields 1.5: a field on a topological space is **mean-square
continuous** when `E (Z t − Z s)² → 0` as `t → s`, for every `s`. -/
def IsMeanSquareContinuous [TopologicalSpace T] (Z : T → Ω → ℝ) (P : Measure Ω) : Prop :=
  ∀ s, Tendsto (fun t ↦ ∫ ω, (Z t ω - Z s ω) ^ 2 ∂P) (𝓝 s) (𝓝 0)

end SecondOrderCopies

section WienerChaosCopies

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
variable {Ω : Type*} [MeasurableSpace Ω]

/-- Local copy of `WienerChaosAndMalliavinCalculus` 1.1: an isonormal Gaussian process on `H`:
a centred Gaussian family of measurable random variables indexed by `H` whose covariance is
the inner product. -/
structure IsIsonormal (W : H → Ω → ℝ) (P : Measure Ω) : Prop where
  /-- Each `W h` is measurable. -/
  measurable : ∀ h, Measurable (W h)
  /-- The family is jointly Gaussian. -/
  isGaussianProcess : IsGaussianProcess W P
  /-- The family is centred. -/
  integral_eq_zero : ∀ h, ∫ ω, W h ω ∂P = 0
  /-- The covariance is the inner product. -/
  integral_mul : ∀ h g, ∫ ω, W h ω * W g ω ∂P = ⟪h, g⟫_ℝ

end WienerChaosCopies

-- Each library declaration that the README names in code font is pinned here by `#check`, so
-- that a rename at a later pin fails in this file rather than leaving a stale name in the README.

-- Mathlib: Gaussian laws, conditional laws and conditional independence.
#check @multivariateGaussian
#check @ProbabilityTheory.gaussianReal
#check @ProbabilityTheory.gaussianPDF
#check @ProbabilityTheory.IsGaussianProcess
#check @ProbabilityTheory.HasLaw
#check @ProbabilityTheory.IndepFun
#check @ProbabilityTheory.condDistrib
#check @ProbabilityTheory.condDistrib_ae_eq_of_measure_eq_compProd
#check @ProbabilityTheory.CondIndepFun
#check @ProbabilityTheory.condIndepFun_iff_condDistrib_prod_ae_eq_prodMkRight
#check @Finset.restrict
#check @Finset.measurable_restrict
#check @MeasureTheory.charFun
#check @MeasureTheory.Measure.ext_of_charFun
#check @ProbabilityTheory.IsGaussianProcess.indepFun_of_covariance_eq_zero
#check @Matrix.inv
-- Mathlib: linear algebra, graphs and analysis.
#check @Matrix.PosDef
#check @Matrix.PosSemidef
#check @Matrix.toBlocks₁₁
#check @Matrix.rank
#check @Matrix.charpoly
#check @Polynomial.trailingCoeff
#check @Polynomial.natTrailingDegree
#check @SimpleGraph.neighborFinset
#check @SimpleGraph.edist
#check @Finsupp.mapDomain
#check @AddMonoidAlgebra.supDegree_mul
#check @Submodule.starProjection
#check @ContinuousLinearMap.adjoint
#check @Laplacian.laplacian
#check @InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis
#check @Real.tsum_eq_tsum_fourier_of_rpow_decay
-- Tau Ceti: Gaussian densities, affine images and conditioning.
#check @TauCeti.Probability.multivariateGaussianPDFReal
#check @TauCeti.Probability.multivariateGaussian_eq_withDensity
#check @TauCeti.Probability.map_affine_multivariateGaussian
#check @TauCeti.Probability.multivariateGaussian_zero_right
#check @TauCeti.Probability.indepFun_sumEquivProd_multivariateGaussian_iff
#check @TauCeti.Probability.condDistrib_multivariateGaussian
#check @EuclideanSpace.gaussianCondKernel
#check @EuclideanSpace.gaussianCondMean
#check @Matrix.gaussianCondCov
#check @ProbabilityTheory.HasLaw.indepFun_gaussianResidual
-- Tau Ceti: weak union of conditional independence and the Cholesky factor.
#check @TauCeti.Probability.condIndep_of_condIndep_of_le_of_le
#check @TauCeti.Probability.condIndepFun_domRestrict_of_subset
#check @TauCeti.cholesky
#check @TauCeti.cholesky_mul_transpose

/-! ## Layer 1: Gaussian vectors through their precision matrix -/

section Layer1

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 1.1. The Gaussian law `N(μ, S)` on `ι → ℝ`: Mathlib's `multivariateGaussian` on
`EuclideanSpace ℝ ι`, read in coordinates. -/
def gaussianLaw (μ : ι → ℝ) (S : Matrix ι ι ℝ) : Measure (ι → ℝ) :=
  (multivariateGaussian (WithLp.toLp 2 μ) S).map WithLp.ofLp

instance (μ : ι → ℝ) (S : Matrix ι ι ℝ) : IsProbabilityMeasure (gaussianLaw μ S) := by
  rw [gaussianLaw]
  infer_instance

/-- 1.1. The Gaussian law in **canonical parametrisation**, `N_C(b, Q) = N(Q⁻¹ b, Q⁻¹)`. -/
def gaussianCanonical (b : ι → ℝ) (Q : Matrix ι ι ℝ) : Measure (ι → ℝ) :=
  gaussianLaw (Q⁻¹ *ᵥ b) Q⁻¹

instance (b : ι → ℝ) (Q : Matrix ι ι ℝ) : IsProbabilityMeasure (gaussianCanonical b Q) := by
  rw [gaussianCanonical]
  infer_instance

/-- 1.1. **The canonical density**: for positive definite `Q`, `N_C(b, Q)` has the density
`(2π)^{-n/2} (det Q)^{1/2} exp(−bᵀQ⁻¹b/2) exp(−xᵀQx/2 + bᵀx)`. -/
theorem gaussianCanonical_eq_withDensity (b : ι → ℝ) {Q : Matrix ι ι ℝ} (hQ : Q.PosDef) :
    gaussianCanonical b Q = volume.withDensity fun x ↦ ENNReal.ofReal
      ((2 * Real.pi) ^ (-(Fintype.card ι : ℝ) / 2) * Real.sqrt Q.det *
        Real.exp (-(b ⬝ᵥ Q⁻¹ *ᵥ b) / 2) * Real.exp (-(x ⬝ᵥ Q *ᵥ x) / 2 + b ⬝ᵥ x)) := by
  sorry

variable {ι' : Type*} [Fintype ι'] [DecidableEq ι']

/-- 1.2. **Conditioning in canonical form**: for `x ~ N_C(b, Q)` on a split index set `ι ⊕ ι'`,
the conditional law of the `ι`-block given the `ι'`-block `y` is
`N_C(b_ι − Q_{ιι'} y, Q_{ιι})`. -/
theorem condDistrib_gaussianCanonical (b : ι ⊕ ι' → ℝ) {Q : Matrix (ι ⊕ ι') (ι ⊕ ι') ℝ}
    (hQ : Q.PosDef) :
    let P := gaussianCanonical b Q
    let X : (ι ⊕ ι' → ℝ) → ι → ℝ := fun x i ↦ x (Sum.inl i)
    let Y : (ι ⊕ ι' → ℝ) → ι' → ℝ := fun x k ↦ x (Sum.inr k)
    ∀ᵐ y ∂(P.map Y), condDistrib X Y P y =
      gaussianCanonical (fun i ↦ b (Sum.inl i) - ∑ k, Q (Sum.inl i) (Sum.inr k) * y k)
        Q.toBlocks₁₁ := by
  sorry

/-- 1.2. **Conditioning on noisy observations**: if `X ~ N_C(b, Q)` and `E ~ N(0, R⁻¹)` are
independent, the conditional law of `X` given `X + E = y` is `N_C(b + R y, Q + R)`. -/
theorem condDistrib_add_gaussianCanonical {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X E : Ω → ι → ℝ} (b : ι → ℝ) {Q R : Matrix ι ι ℝ}
    (hQ : Q.PosDef) (hR : R.PosDef) (hX : HasLaw X (gaussianCanonical b Q) P)
    (hE : HasLaw E (gaussianLaw 0 R⁻¹) P) (hXE : IndepFun X E P) :
    ∀ᵐ y ∂(P.map (X + E)), condDistrib X (X + E) P y = gaussianCanonical (b + R *ᵥ y) (Q + R) := by
  sorry

/-- 1.3. **Conditional mean and variance of one coordinate**:
`E(x_i ∣ x_{-i}) = μ_i − Q_{ii}⁻¹ ∑_{j ≠ i} Q_{ij}(x_j − μ_j)` and the conditional variance of
`x_i` is `Q_{ii}⁻¹`. -/
theorem condExp_gaussianLaw_coord (μ : ι → ℝ) {Q : Matrix ι ι ℝ} (hQ : Q.PosDef) (i : ι) :
    let P := gaussianLaw μ Q⁻¹
    let m := MeasurableSpace.comap ((univ.erase i).restrict (π := fun _ ↦ ℝ)) inferInstance
    let r : (ι → ℝ) → ℝ := fun x ↦ μ i - (Q i i)⁻¹ * ∑ j ∈ univ.erase i, Q i j * (x j - μ j)
    P[fun x ↦ x i | m] =ᵐ[P] r ∧ P[fun x ↦ (x i - r x) ^ 2 | m] =ᵐ[P] fun _ ↦ (Q i i)⁻¹ := by
  sorry

/-- 1.3. **Zero precision entries are conditional independence**: for `i ≠ j`, `x_i` and `x_j`
are conditionally independent given the other coordinates if and only if `Q_{ij} = 0`. -/
theorem condIndepFun_iff_precision_eq_zero (μ : ι → ℝ) {Q : Matrix ι ι ℝ} (hQ : Q.PosDef)
    {i j : ι} (hij : i ≠ j) :
    (fun x : ι → ℝ ↦ x i) ⟂ᵢ[(univ \ {i, j}).restrict, Finset.measurable_restrict _;
      gaussianLaw μ Q⁻¹] (fun x : ι → ℝ ↦ x j) ↔ Q i j = 0 := by
  sorry

/-- 1.3. **Partial correlations**: the conditional correlation of `x_i` and `x_j` given the other
coordinates, formed from the conditional moments of the residuals, is
`−Q_{ij}/(Q_{ii} Q_{jj})^{1/2}`. -/
theorem condCorr_gaussianLaw_coord (μ : ι → ℝ) {Q : Matrix ι ι ℝ} (hQ : Q.PosDef) {i j : ι}
    (hij : i ≠ j) :
    let P := gaussianLaw μ Q⁻¹
    let m := MeasurableSpace.comap ((univ \ {i, j}).restrict (π := fun _ ↦ ℝ)) inferInstance
    let r : ι → (ι → ℝ) → ℝ := fun k x ↦ x k - P[fun y ↦ y k | m] x
    (fun x ↦ P[fun y ↦ r i y * r j y | m] x /
        Real.sqrt (P[fun y ↦ r i y ^ 2 | m] x * P[fun y ↦ r j y ^ 2 | m] x)) =ᵐ[P]
      fun _ ↦ -Q i j / Real.sqrt (Q i i * Q j j) := by
  sorry

end Layer1

/-! ## Layer 2: Markov properties of laws on a product -/

section Layer2

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {α : Type*} [MeasurableSpace α] [StandardBorelSpace α]

/-- 2.1. The **pairwise Markov property** of a law on `ι → α`: non-adjacent coordinates are
conditionally independent given all the others. -/
def IsPairwiseMarkovLaw (G : SimpleGraph ι) (P : Measure (ι → α)) [IsFiniteMeasure P] : Prop :=
  ∀ i j, i ≠ j → ¬G.Adj i j →
    ({i} : Finset ι).restrict ⟂ᵢ[(univ \ {i, j}).restrict, Finset.measurable_restrict _; P]
      ({j} : Finset ι).restrict

/-- 2.1. The **local Markov property** of a law on `ι → α`: each coordinate is conditionally
independent of the coordinates that are neither it nor its neighbours, given its neighbours. -/
def IsLocalMarkovLaw (G : SimpleGraph ι) [DecidableRel G.Adj] (P : Measure (ι → α))
    [IsFiniteMeasure P] : Prop :=
  ∀ i, ({i} : Finset ι).restrict ⟂ᵢ[(G.neighborFinset i).restrict,
    Finset.measurable_restrict _; P] (univ \ insert i (G.neighborFinset i)).restrict

/-- 2.1. The **global Markov property** of a law on `ι → α`: for pairwise disjoint `A`, `B`, `S`
with `S` separating `A` from `B`, the blocks `x_A` and `x_B` are conditionally independent given
`x_S`. -/
def IsGlobalMarkovLaw (G : SimpleGraph ι) (P : Measure (ι → α)) [IsFiniteMeasure P] : Prop :=
  ∀ A B S : Finset ι, Disjoint A B → Disjoint A S → Disjoint B S → Separates G S A B →
    A.restrict ⟂ᵢ[S.restrict, Finset.measurable_restrict S; P] B.restrict

/-- 2.1. **Global implies local** for every finite law. -/
theorem IsGlobalMarkovLaw.isLocalMarkovLaw {G : SimpleGraph ι} [DecidableRel G.Adj]
    {P : Measure (ι → α)} [IsFiniteMeasure P] (h : IsGlobalMarkovLaw G P) :
    IsLocalMarkovLaw G P := by
  sorry

/-- 2.1. **Local implies pairwise** for every finite law. -/
theorem IsLocalMarkovLaw.isPairwiseMarkovLaw {G : SimpleGraph ι} [DecidableRel G.Adj]
    {P : Measure (ι → α)} [IsFiniteMeasure P] (h : IsLocalMarkovLaw G P) :
    IsPairwiseMarkovLaw G P := by
  sorry

/-- 2.1. **Agreement with the finite theory**: on a finite discrete state space the three
Markov properties of a probability measure are those of its mass function in
GraphicalModelsAndConditionalIndependence. -/
theorem isMarkovLaw_iff_isMarkov [Fintype α] [DecidableEq α] [DiscreteMeasurableSpace α]
    (G : SimpleGraph ι) [DecidableRel G.Adj] (P : Measure (ι → α)) [IsProbabilityMeasure P] :
    let p : (ι → α) → ℝ≥0 := fun x ↦ (P {x}).toNNReal
    (IsPairwiseMarkovLaw G P ↔ IsPairwiseMarkov (X := fun _ ↦ α) G p) ∧
      (IsLocalMarkovLaw G P ↔ IsLocalMarkov (X := fun _ ↦ α) G p) ∧
      (IsGlobalMarkovLaw G P ↔ IsGlobalMarkov (X := fun _ ↦ α) G p) := by
  sorry

/-- 2.2. **The Markov properties of a Gaussian law**: for `N(μ, Q⁻¹)` with `Q` positive definite
and any graph, the pairwise, local and global Markov properties are equivalent, and each holds if
and only if `Q_{ij} = 0` for every non-adjacent pair `i ≠ j`. -/
theorem gaussianLaw_markov_tfae (G : SimpleGraph ι) [DecidableRel G.Adj] (μ : ι → ℝ)
    {Q : Matrix ι ι ℝ} (hQ : Q.PosDef) :
    List.TFAE [∀ i j, i ≠ j → ¬G.Adj i j → Q i j = 0,
      IsPairwiseMarkovLaw G (gaussianLaw μ Q⁻¹), IsLocalMarkovLaw G (gaussianLaw μ Q⁻¹),
      IsGlobalMarkovLaw G (gaussianLaw μ Q⁻¹)] := by
  sorry

/-- 2.2. `Q` is a **GMRF precision for `G`**: positive definite, with `Q_{ij} ≠ 0` exactly on
the edges of `G`. -/
def IsGMRFPrecision (G : SimpleGraph ι) (Q : Matrix ι ι ℝ) : Prop :=
  Q.PosDef ∧ ∀ i j, i ≠ j → (Q i j ≠ 0 ↔ G.Adj i j)

/-- 2.2. **A GMRF is globally Markov for its graph, and the graph is the least pairwise Markov
graph.** -/
theorem IsGMRFPrecision.isGlobalMarkovLaw_and_le {G : SimpleGraph ι} {Q : Matrix ι ι ℝ}
    (hQ : IsGMRFPrecision G Q) (μ : ι → ℝ) :
    IsGlobalMarkovLaw G (gaussianLaw μ Q⁻¹) ∧
      ∀ G' : SimpleGraph ι, IsPairwiseMarkovLaw G' (gaussianLaw μ Q⁻¹) → G ≤ G' := by
  sorry

end Layer2

/-! ## Layer 3: the Cholesky factor of a precision matrix -/

section Layer3

variable {n : ℕ}

/-- 3.1. The lower Cholesky factor `L` of a positive definite precision matrix, `Q = L Lᵀ`, from
Tau Ceti's `TauCeti.cholesky`. -/
def precisionCholesky (Q : Matrix (Fin n) (Fin n) ℝ) (hQ : Q.PosDef) :
    Matrix (Fin n) (Fin n) ℝ :=
  (TauCeti.cholesky ⟨⟨Q, hQ.isHermitian⟩, hQ⟩).1

/-- 3.1. **Sampling through the Cholesky factor**: if `Z ~ N(0, I)`, then
`μ + L⁻ᵀ Z ~ N(μ, Q⁻¹)`. -/
theorem hasLaw_cholesky_sample {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {Q : Matrix (Fin n) (Fin n) ℝ} (hQ : Q.PosDef) (μ : Fin n → ℝ) {Z : Ω → Fin n → ℝ}
    (hZ : HasLaw Z (gaussianLaw 0 1) P) :
    HasLaw (fun ω ↦ μ + ((precisionCholesky Q hQ)ᵀ)⁻¹ *ᵥ Z ω) (gaussianLaw μ Q⁻¹) P := by
  sorry

/-- 3.1. **Conditioning on the future**: under `N(μ, Q⁻¹)`, the conditional law of `x_i` given
`x_j`, `j > i`, is `N(μ_i − L_{ii}⁻¹ ∑_{j > i} L_{ji}(x_j − μ_j), L_{ii}⁻²)`. -/
theorem condDistrib_cholesky_future {Q : Matrix (Fin n) (Fin n) ℝ} (hQ : Q.PosDef)
    (μ : Fin n → ℝ) (i : Fin n) :
    let L := precisionCholesky Q hQ
    let F : Finset (Fin n) := univ.filter (i < ·)
    let P := gaussianLaw μ Q⁻¹
    ∀ᵐ y ∂(P.map F.restrict), condDistrib (fun x : Fin n → ℝ ↦ x i) F.restrict P y =
      gaussianReal (μ i - (L i i)⁻¹ * ∑ j : F, L (j : Fin n) i * (y j - μ j))
        ((L i i ^ 2)⁻¹).toNNReal := by
  sorry

/-- 3.2. **Zeros of the Cholesky factor**: for `i < j`, `L_{ji} = 0` if and only if `x_i` and
`x_j` are conditionally independent given `x_k`, `k > i`, `k ≠ j`. -/
theorem cholesky_eq_zero_iff_condIndepFun {Q : Matrix (Fin n) (Fin n) ℝ} (hQ : Q.PosDef)
    (μ : Fin n → ℝ) {i j : Fin n} (hij : i < j) :
    precisionCholesky Q hQ j i = 0 ↔
      (fun x : Fin n → ℝ ↦ x i) ⟂ᵢ[(univ.filter fun k ↦ i < k ∧ k ≠ j).restrict,
        Finset.measurable_restrict _; gaussianLaw μ Q⁻¹] (fun x : Fin n → ℝ ↦ x j) := by
  sorry

/-- 3.2. **Separation forces a zero**: if `Q` vanishes off the edges of `G`, `i < j`, and the
future of `i` except `j` separates `i` from `j` in `G`, then `L_{ji} = 0`. -/
theorem cholesky_eq_zero_of_separates {G : SimpleGraph (Fin n)} {Q : Matrix (Fin n) (Fin n) ℝ}
    (hQ : Q.PosDef) (hG : ∀ k l, k ≠ l → ¬G.Adj k l → Q k l = 0) {i j : Fin n} (hij : i < j)
    (hsep : Separates G (univ.filter fun k ↦ i < k ∧ k ≠ j) {i} {j}) :
    precisionCholesky Q hQ j i = 0 := by
  sorry

/-- 3.3. **Band matrices**: if `Q` has lower bandwidth `p`, so has its Cholesky factor. -/
theorem cholesky_eq_zero_of_bandwidth {p : ℕ} {Q : Matrix (Fin n) (Fin n) ℝ} (hQ : Q.PosDef)
    (hband : ∀ k l : Fin n, (k : ℕ) + p < l → Q l k = 0) {i j : Fin n} (hij : (i : ℕ) + p < j) :
    precisionCholesky Q hQ j i = 0 := by
  sorry

end Layer3

/-! ## Layer 4: improper and intrinsic Gaussian Markov random fields -/

section Layer4

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 4.1. The **generalized determinant** `|Q|*`, the product of the nonzero eigenvalues for a
symmetric matrix: up to sign, the lowest nonzero coefficient of the characteristic polynomial.
It is `1` for the zero matrix. -/
def pseudoDet (Q : Matrix ι ι ℝ) : ℝ :=
  (-1) ^ (Fintype.card ι - Q.charpoly.natTrailingDegree) * Q.charpoly.trailingCoeff

/-- 4.1. The **improper Gaussian density** of rank `r = rank Q`,
`(2π)^{-r/2} (|Q|*)^{1/2} exp(−(x − μ)ᵀQ(x − μ)/2)`. -/
def improperDensity (μ : ι → ℝ) (Q : Matrix ι ι ℝ) (x : ι → ℝ) : ℝ≥0 :=
  ((2 * Real.pi) ^ (-(Q.rank : ℝ) / 2) * Real.sqrt (pseudoDet Q) *
    Real.exp (-((x - μ) ⬝ᵥ Q *ᵥ (x - μ)) / 2)).toNNReal

/-- 4.1. **Full conditionals of an improper density**: for positive semidefinite `Q` with
`Q_{ii} > 0`, the full conditional at `i` is `N(μ_i − Q_{ii}⁻¹ ∑_{j ≠ i} Q_{ij}(x_j − μ_j),
Q_{ii}⁻¹)`. -/
theorem fullConditional_improperDensity (μ : ι → ℝ) {Q : Matrix ι ι ℝ} (hQ : Q.PosSemidef)
    {i : ι} (hi : 0 < Q i i) (x : ι → ℝ) :
    fullConditional (E := fun _ ↦ ℝ) (fun _ ↦ volume) (improperDensity μ Q) i x =
      gaussianPDF (μ i - (Q i i)⁻¹ * ∑ j ∈ univ.erase i, Q i j * (x j - μ j))
        (Q i i)⁻¹.toNNReal := by
  sorry

/-- 4.1. **Invariance along the null space**: for symmetric `Q` and `Q v = 0`, the improper
density is unchanged by adding `v`. -/
theorem improperDensity_add_of_mulVec_eq_zero (μ : ι → ℝ) {Q : Matrix ι ι ℝ}
    (hQ : Q.IsHermitian) {v : ι → ℝ} (hv : Q *ᵥ v = 0) (x : ι → ℝ) :
    improperDensity μ Q (x + v) = improperDensity μ Q x := by
  sorry

/-- 4.2. The first-difference matrix `D` of size `n × (n + 1)`, `(Dx)_r = x_{r+1} − x_r`. -/
def rw1Difference (n : ℕ) : Matrix (Fin n) (Fin (n + 1)) ℝ :=
  fun r c ↦ if (c : ℕ) = r + 1 then 1 else if (c : ℕ) = r then -1 else 0

/-- 4.2. The precision `κ DᵀD` of the first-order random walk on `n + 1` sites. -/
def rw1Precision (n : ℕ) (κ : ℝ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ :=
  κ • ((rw1Difference n)ᵀ * rw1Difference n)

/-- 4.2. **The first-order random walk**: `κ DᵀD` is positive semidefinite, annihilates the
constants, has rank `n`, the cosine vectors `cos(πk(j + 1/2)/(n + 1))` are eigenvectors with
eigenvalues `κ(2 − 2 cos(πk/(n + 1)))`, and the generalized determinant is `κⁿ (n + 1)`. -/
theorem rw1Precision_spectrum (n : ℕ) {κ : ℝ} (hκ : 0 < κ) :
    (rw1Precision n κ).PosSemidef ∧ rw1Precision n κ *ᵥ (fun _ ↦ 1) = 0 ∧
      (rw1Precision n κ).rank = n ∧
      (∀ k : Fin (n + 1),
        rw1Precision n κ *ᵥ
            (fun j : Fin (n + 1) ↦
              Real.cos (Real.pi * (k : ℕ) * ((j : ℕ) + 1 / 2) / (n + 1))) =
          (κ * (2 - 2 * Real.cos (Real.pi * (k : ℕ) / (n + 1)))) •
            fun j : Fin (n + 1) ↦ Real.cos (Real.pi * (k : ℕ) * ((j : ℕ) + 1 / 2) / (n + 1))) ∧
      pseudoDet (rw1Precision n κ) = κ ^ n * (n + 1) := by
  sorry

end Layer4

/-! ## Layer 5: stationary autoregressions on the lattice -/

section Layer5

variable {d : ℕ}

/-- 5.1. The pairing `⟨s, u⟩ = ∑_k s_k u_k` of a lattice point and a frequency. -/
def latticePairing (s : Fin d → ℤ) (u : Fin d → ℝ) : ℝ :=
  ∑ k, (s k : ℝ) * u k

/-- 5.1. The frequency cube `[−π, π]^d`. -/
def torusCube (d : ℕ) : Set (Fin d → ℝ) :=
  Set.pi Set.univ fun _ ↦ Set.Icc (-Real.pi) Real.pi

/-- 5.1. The **symbol** `P*(u) = 1 − ∑_s c_s cos⟨s, u⟩` of a conditional autoregression. -/
def carSymbol (c : (Fin d → ℤ) →₀ ℝ) (u : Fin d → ℝ) : ℝ :=
  1 - c.sum fun s cs ↦ cs * Real.cos (latticePairing s u)

/-- 5.1. The **conditional residual** `e_t = x_t − ∑_s c_s x_{t+s}`. -/
def carResidual (c : (Fin d → ℤ) →₀ ℝ) (t : Fin d → ℤ) (x : (Fin d → ℤ) → ℝ) : ℝ :=
  x t - c.sum fun s cs ↦ cs * x (t + s)

/-- 5.1. **Existence of the stationary conditional autoregression**: for symmetric finitely
supported `c` with `c_0 = 0` and nonvanishing symbol, and `σ_e² ≥ 0`, there is a centred
Gaussian field on `ℤ^d` with spectral density `σ_e² (2π)^{-d}/P*`, whose conditional residuals
are uncorrelated with the field at the other sites, have variance `σ_e²`, and have covariance
`−σ_e² c_s` at lag `s ≠ 0`. -/
theorem exists_car (c : (Fin d → ℤ) →₀ ℝ) (hc0 : c 0 = 0) (hc : ∀ s, c (-s) = c s)
    (hP : ∀ u, carSymbol c u ≠ 0) {σ2 : ℝ} (hσ : 0 ≤ σ2) :
    ∃ P : Measure ((Fin d → ℤ) → ℝ), IsProbabilityMeasure P ∧
      IsGaussianProcess (fun t (x : (Fin d → ℤ) → ℝ) ↦ x t) P ∧ (∀ t, ∫ x, x t ∂P = 0) ∧
      (∀ s t, cov[fun x ↦ x s, fun x ↦ x t; P] =
        ∫ u in torusCube d, Real.cos (latticePairing (s - t) u) *
          (σ2 * (2 * Real.pi) ^ (-(d : ℝ)) / carSymbol c u)) ∧
      (∀ s t, cov[carResidual c s, fun x ↦ x t; P] = if s = t then σ2 else 0) ∧
      ∀ t s, cov[carResidual c t, carResidual c (t + s); P] =
        σ2 * ((if s = 0 then 1 else 0) - c s) := by
  sorry

/-- 5.1. **The conditional autoregression property**: for a centred Gaussian field with this
covariance, the conditional mean of `x_t` given the field off `t` is `∑_s c_s x_{t+s}`, and the
conditional variance is `σ_e²`. No sign condition on `σ_e²` is needed. -/
theorem condExp_car (c : (Fin d → ℤ) →₀ ℝ) (hc0 : c 0 = 0) (hc : ∀ s, c (-s) = c s)
    (hP : ∀ u, carSymbol c u ≠ 0) {σ2 : ℝ} {P : Measure ((Fin d → ℤ) → ℝ)}
    [IsProbabilityMeasure P] (hG : IsGaussianProcess (fun t (x : (Fin d → ℤ) → ℝ) ↦ x t) P)
    (hmean : ∀ t, ∫ x, x t ∂P = 0)
    (hcov : ∀ s t, cov[fun x ↦ x s, fun x ↦ x t; P] =
      ∫ u in torusCube d, Real.cos (latticePairing (s - t) u) *
        (σ2 * (2 * Real.pi) ^ (-(d : ℝ)) / carSymbol c u))
    (t : Fin d → ℤ) :
    let m := MeasurableSpace.comap
      (fun (x : (Fin d → ℤ) → ℝ) (s : {s // s ≠ t}) ↦ x s) inferInstance
    P[fun x ↦ x t | m] =ᵐ[P] (fun x ↦ c.sum fun s cs ↦ cs * x (t + s)) ∧
      P[fun x ↦ carResidual c t x ^ 2 | m] =ᵐ[P] fun _ ↦ σ2 := by
  sorry

/-- 5.2. The **symbol** `P(u) = 1 − ∑_s b_s e^{i⟨s, u⟩}` of a simultaneous autoregression. -/
def sarSymbol (b : (Fin d → ℤ) →₀ ℝ) (u : Fin d → ℝ) : ℂ :=
  1 - b.sum fun s bs ↦ (bs : ℂ) * Complex.exp ((latticePairing s u : ℂ) * Complex.I)

/-- 5.2. The **innovation** `ε_t = x_t − ∑_s b_s x_{t+s}`. -/
def sarResidual (b : (Fin d → ℤ) →₀ ℝ) (t : Fin d → ℤ) (x : (Fin d → ℤ) → ℝ) : ℝ :=
  x t - b.sum fun s bs ↦ bs * x (t + s)

/-- 5.2. **Existence of the stationary simultaneous autoregression**: for finitely supported
`b` with nonvanishing symbol and `σ² ≥ 0` there is a centred Gaussian field with
spectral density `σ² (2π)^{-d}/|P|²` whose innovations are white noise of variance `σ²`. -/
theorem exists_sar (b : (Fin d → ℤ) →₀ ℝ) (hP : ∀ u, sarSymbol b u ≠ 0)
    {σ2 : ℝ} (hσ : 0 ≤ σ2) :
    ∃ P : Measure ((Fin d → ℤ) → ℝ), IsProbabilityMeasure P ∧
      IsGaussianProcess (fun t (x : (Fin d → ℤ) → ℝ) ↦ x t) P ∧ (∀ t, ∫ x, x t ∂P = 0) ∧
      (∀ s t, cov[fun x ↦ x s, fun x ↦ x t; P] =
        ∫ u in torusCube d, Real.cos (latticePairing (s - t) u) *
          (σ2 * (2 * Real.pi) ^ (-(d : ℝ)) / ‖sarSymbol b u‖ ^ 2)) ∧
      ∀ s t, cov[sarResidual b s, sarResidual b t; P] = if s = t then σ2 else 0 := by
  sorry

/-- 5.2. The **conditional coefficients of a simultaneous autoregression**,
`c_h = (b_h + b_{−h} − ∑_s b_{s+h} b_s)/(1 + ∑_s b_s²)` for `h ≠ 0`, and `c_0 = 0`. -/
def sarToCar (b : (Fin d → ℤ) →₀ ℝ) : (Fin d → ℤ) →₀ ℝ :=
  (1 + b.sum fun _ bs ↦ bs ^ 2)⁻¹ •
    ((b + b.mapDomain Neg.neg) -
      b.sum fun s bs ↦ b.sum fun s' bs' ↦ Finsupp.single (s - s') (bs * bs')).erase 0

/-- 5.2. **The symbol identity**: the coefficients `sarToCar b` are symmetric with `c_0 = 0`,
and if `b_0 = 0`, `|P(u)|² = (1 + ∑_s b_s²) P*(u)`. -/
theorem sarSymbol_normSq_eq (b : (Fin d → ℤ) →₀ ℝ) :
    sarToCar b 0 = 0 ∧ (∀ s, sarToCar b (-s) = sarToCar b s) ∧
      (b 0 = 0 → ∀ u,
        ‖sarSymbol b u‖ ^ 2 = (1 + b.sum fun _ bs ↦ bs ^ 2) * carSymbol (sarToCar b) u) := by
  sorry

/-- 5.3. **On `ℤ` every conditional autoregression is a simultaneous one**, with innovations at
positive lags only. -/
theorem exists_sar_eq_car_of_dim_one (c : (Fin 1 → ℤ) →₀ ℝ) (hc0 : c 0 = 0)
    (hc : ∀ s, c (-s) = c s) (hP : ∀ u, carSymbol c u ≠ 0) {σ2 : ℝ} (hσ : 0 < σ2) :
    ∃ (b : (Fin 1 → ℤ) →₀ ℝ) (τ2 : ℝ), b 0 = 0 ∧ 0 < τ2 ∧ (∀ s ∈ b.support, 0 < s 0) ∧
      (∀ u, sarSymbol b u ≠ 0) ∧ ∀ u, σ2 / carSymbol c u = τ2 / ‖sarSymbol b u‖ ^ 2 := by
  sorry

/-- 5.3. The **nearest-neighbour conditional autoregression** on `ℤ^d`, `c_{±e_k} = c`. -/
def nearestNeighbourCar (d : ℕ) (c : ℝ) : (Fin d → ℤ) →₀ ℝ :=
  ∑ k : Fin d, (Finsupp.single (Pi.single k 1) c + Finsupp.single (-Pi.single k 1) c)

/-- 5.3. **In dimension `d ≥ 2` the inclusion is strict**: for `c ≠ 0` no simultaneous
autoregression has a spectral density proportional to `σ_e²/P*` for the nearest-neighbour
coefficients. The conditional autoregression exists when `2d|c| < 1`; for `d ≥ 3` also at
`2d|c| = 1`. -/
theorem not_exists_sar_nearestNeighbourCar (hd : 2 ≤ d) {c : ℝ} (hc : c ≠ 0) {σ2 : ℝ}
    (hσ : 0 < σ2) :
    ¬∃ (b : (Fin d → ℤ) →₀ ℝ) (τ2 : ℝ),
      ∀ u, σ2 / carSymbol (nearestNeighbourCar d c) u = τ2 / ‖sarSymbol b u‖ ^ 2 := by
  sorry

end Layer5

/-! ## Layer 6: Whittle's equation and the Matérn field -/

section Layer6

/-- 6.1. The **Whittle spectral density** `(2π)^{-d} (κ² + ‖k‖²)^{-(ν + d/2)}`. -/
def whittleDensity (d : ℕ) (ν κ : ℝ) (k : EuclideanSpace ℝ (Fin d)) : ℝ :=
  (2 * Real.pi) ^ (-(d : ℝ)) * (κ ^ 2 + ‖k‖ ^ 2) ^ (-(ν + d / 2))

/-- 6.1. The **marginal variance** `σ² = Γ(ν)/(Γ(ν + d/2) (4π)^{d/2} κ^{2ν})`. -/
def whittleVariance (d : ℕ) (ν κ : ℝ) : ℝ :=
  Real.Gamma ν / (Real.Gamma (ν + d / 2) * (4 * Real.pi) ^ ((d : ℝ) / 2) * κ ^ (2 * ν))

/-- 6.1. A measure `F` **solves Whittle's equation in spectral form**:
`(κ² + ‖k‖²)^{ν + d/2} F = (2π)^{-d} dk`. -/
def IsWhittleSpectral (d : ℕ) (ν κ : ℝ) (F : Measure (EuclideanSpace ℝ (Fin d))) : Prop :=
  F.withDensity (fun k ↦ ENNReal.ofReal ((κ ^ 2 + ‖k‖ ^ 2) ^ (ν + d / 2))) =
    ENNReal.ofReal ((2 * Real.pi) ^ (-(d : ℝ))) • volume

/-- 6.1. **The spectral equation has a unique finite solution**: a finite measure solves
Whittle's equation in spectral form if and only if it has the density `whittleDensity`. For
`ν ≤ 0` and `d ≥ 1` that density measure is infinite and both sides are false. -/
theorem isWhittleSpectral_iff {d : ℕ} {ν κ : ℝ} (hκ : 0 < κ)
    (F : Measure (EuclideanSpace ℝ (Fin d))) [IsFiniteMeasure F] :
    IsWhittleSpectral d ν κ F ↔
      F = volume.withDensity fun k ↦ ENNReal.ofReal (whittleDensity d ν κ k) := by
  sorry

/-- 6.1. **The Whittle measure is Matérn**: it is finite, and its characteristic function is
`σ² φ_{ν,1/κ}(‖h‖)` with `σ² = whittleVariance d ν κ`. -/
theorem charFun_whittleMeasure {d : ℕ} {ν κ : ℝ} (hν : 0 < ν) (hκ : 0 < κ) :
    IsFiniteMeasure (volume.withDensity fun k ↦ ENNReal.ofReal (whittleDensity d ν κ k)) ∧
      ∀ h, charFun (volume.withDensity fun k ↦ ENNReal.ofReal (whittleDensity d ν κ k)) h =
        ((whittleVariance d ν κ * maternCorrelation ν (1 / κ) ‖h‖ : ℝ) : ℂ) := by
  sorry

/-- 6.2. **Stationary solutions of Whittle's equation are Matérn fields**: for a mean-square
continuous second-order stationary field on `ℝ^d`, every finite measure whose characteristic
function is the covariance solves Whittle's equation in spectral form if and only if the
covariance is `σ² φ_{ν,1/κ}(‖h‖)`. -/
theorem IsSecondOrderStationary.whittle_iff {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {d : ℕ} {ν κ : ℝ} (hν : 0 < ν) (hκ : 0 < κ)
    {Z : EuclideanSpace ℝ (Fin d) → Ω → ℝ} (hZ : IsSecondOrderStationary Z P)
    (hms : IsMeanSquareContinuous Z P) :
    (∀ F : Measure (EuclideanSpace ℝ (Fin d)), IsFiniteMeasure F →
        (∀ h, charFun F h = (stationaryCov Z P h : ℂ)) → IsWhittleSpectral d ν κ F) ↔
      ∀ h, stationaryCov Z P h = whittleVariance d ν κ * maternCorrelation ν (1 / κ) ‖h‖ := by
  sorry

/-- 6.2. **Nonstationary null solutions**: for a unit vector `e`, `x ↦ exp(κ⟪e, x⟫)` solves
`(κ² − Δ) u = 0`. -/
theorem helmholtz_exp_inner {d : ℕ} (κ : ℝ) {e : EuclideanSpace ℝ (Fin d)} (he : ‖e‖ = 1)
    (x : EuclideanSpace ℝ (Fin d)) :
    κ ^ 2 * Real.exp (κ * ⟪e, x⟫) -
      Δ (fun y : EuclideanSpace ℝ (Fin d) ↦ Real.exp (κ * ⟪e, y⟫)) x = 0 := by
  sorry

end Layer6

/-! ## Layer 7: the finite-element approximation -/

section Layer7

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 7.1. The **finite-element precision matrices** `Q_0 = C`, `Q_1 = K`,
`Q_{α+2} = K C⁻¹ Q_α C⁻¹ K`, so that `Q_2 = K C⁻¹ K`. -/
def femPrecision (K C : Matrix ι ι ℝ) : ℕ → Matrix ι ι ℝ
  | 0 => C
  | 1 => K
  | α + 2 => K * C⁻¹ * femPrecision K C α * C⁻¹ * K

/-- 7.1. **The precisions are positive definite**: for positive definite `C`, positive
semidefinite `G` and `κ > 0`, every `Q_α` built from `K = κ²C + G` is positive definite. -/
theorem femPrecision_posDef {C G : Matrix ι ι ℝ} (hC : C.PosDef) (hG : G.PosSemidef) {κ : ℝ}
    (hκ : 0 < κ) (α : ℕ) : (femPrecision (κ ^ 2 • C + G) C α).PosDef := by
  sorry

/-- 7.1. **Galerkin weights are Gaussian**: for an isonormal process `W` on `H`, vectors
`ψ_i ∈ H` with Gram matrix `M` and positive definite `K`, the weights `K⁻¹ (W ψ_i)_i` have law
`N(0, K⁻¹ M K⁻¹)`; this is `N(0, Q_1⁻¹)` when `M = K` and `N(0, Q_2⁻¹)` when `M = C` is positive
definite. -/
theorem hasLaw_galerkinWeights {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : H → Ω → ℝ} (hW : IsIsonormal W P) (ψ : ι → H) {K : Matrix ι ι ℝ} (hK : K.PosDef) :
    let M : Matrix ι ι ℝ := Matrix.of fun i j ↦ ⟪ψ i, ψ j⟫_ℝ
    let w : Ω → ι → ℝ := fun ω ↦ K⁻¹ *ᵥ fun i ↦ W (ψ i) ω
    HasLaw w (gaussianLaw 0 (K⁻¹ * M * K⁻¹)) P ∧
      (∀ C : Matrix ι ι ℝ, M = K → HasLaw w (gaussianLaw 0 (femPrecision K C 1)⁻¹) P) ∧
      (∀ C : Matrix ι ι ℝ, C.PosDef → M = C →
        HasLaw w (gaussianLaw 0 (femPrecision K C 2)⁻¹) P) := by
  sorry

/-- 7.1. **The iterated equation**: if `w ~ N(0, Q_α⁻¹)`, then `K⁻¹ C w ~ N(0, Q_{α+2}⁻¹)`. -/
theorem hasLaw_femPrecision_add_two {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {K C : Matrix ι ι ℝ} (hK : K.PosDef) (hC : C.PosDef) (α : ℕ) {w : Ω → ι → ℝ}
    (hw : HasLaw w (gaussianLaw 0 (femPrecision K C α)⁻¹) P) :
    HasLaw (fun ω ↦ (K⁻¹ * C) *ᵥ w ω) (gaussianLaw 0 (femPrecision K C (α + 2))⁻¹) P := by
  sorry

/-- 7.2. **Markov structure of the lumped approximation**: with diagonal `C` and `K` supported
on the edges of a graph, `Q_α` vanishes between vertices at graph distance greater than `α`.
No positivity of `C` is needed: a singular `C` has the junk inverse `0`. -/
theorem femPrecision_eq_zero_of_lt_edist (Gr : SimpleGraph ι) {K C : Matrix ι ι ℝ}
    (hC : ∀ i j, i ≠ j → C i j = 0)
    (hK : ∀ i j, i ≠ j → ¬ Gr.Adj i j → K i j = 0) (α : ℕ) {i j : ι}
    (hij : (α : ℕ∞) < Gr.edist i j) : femPrecision K C α i j = 0 := by
  sorry

/-- 7.3. **Convergence of Galerkin covariances**: for a bounded operator `J : V → H` between
Hilbert spaces and subspaces `U n` of `V` that approximate every vector, the operators
`(J P_{U n} J†)^α` converge weakly to `(J J†)^α`. -/
theorem tendsto_inner_galerkinCovariance {V H : Type*}
    [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    (J : V →L[ℝ] H) (U : ℕ → Submodule ℝ V) [∀ n, (U n).HasOrthogonalProjection]
    (hU : ∀ v : V, ∃ w : ℕ → V, (∀ n, w n ∈ U n) ∧ Tendsto w atTop (𝓝 v))
    (f g : H) (α : ℕ) :
    Tendsto (fun n ↦ ⟪f, ((J.comp ((U n).starProjection.comp J.adjoint)) ^ α) g⟫)
      atTop (𝓝 ⟪f, ((J.comp J.adjoint) ^ α) g⟫) := by
  sorry

/-- 7.4. **The Neumann problem on an interval is the folded Matérn field**: for `α > 1/2`,
`κ > 0` and `L > 0`, the cosine series with coefficients `λ_0 = (κ^{2α} L)⁻¹` and
`λ_k = 2 L⁻¹ (κ² + (πk/L)²)^{-α}` converges and equals the sum of the Matérn covariance
`r = σ² φ_{α−1/2,1/κ}` over the reflections `v ∓ u − 2kL`. -/
theorem neumannCovariance_eq_folded {α κ L : ℝ} (hα : 1 / 2 < α) (hκ : 0 < κ) (hL : 0 < L)
    (u v : ℝ) :
    let r : ℝ → ℝ := fun h ↦
      whittleVariance 1 (α - 1 / 2) κ * maternCorrelation (α - 1 / 2) (1 / κ) h
    let lam : ℕ → ℝ := fun k ↦
      (if k = 0 then 1 / L else 2 / L) * (κ ^ 2 + (Real.pi * k / L) ^ 2) ^ (-α)
    Summable (fun k : ℕ ↦
        lam k * Real.cos (Real.pi * k * u / L) * Real.cos (Real.pi * k * v / L)) ∧
      Summable (fun k : ℤ ↦ r (v - u - 2 * k * L) + r (v + u - 2 * k * L)) ∧
      ∑' k : ℕ, lam k * Real.cos (Real.pi * k * u / L) * Real.cos (Real.pi * k * v / L) =
        ∑' k : ℤ, (r (v - u - 2 * k * L) + r (v + u - 2 * k * L)) := by
  sorry

/-- 7.5. **Variance of the lattice approximation**: as `a ↓ 4`,
`(a − 4)^ν (2π)^{-2} ∫_{[−π,π]²} (a − 2cos ω₁ − 2cos ω₂)^{-(ν+1)} dω → 1/(4πν)`. -/
theorem tendsto_latticeMaternVariance {ν : ℝ} (hν : 0 < ν) :
    Tendsto (fun a : ℝ ↦ (a - 4) ^ ν * ((2 * Real.pi) ^ (-2 : ℝ) *
        ∫ ω in torusCube 2, (a - 2 * Real.cos (ω 0) - 2 * Real.cos (ω 1)) ^ (-(ν + 1))))
      (𝓝[>] 4) (𝓝 (1 / (4 * Real.pi * ν))) := by
  sorry

end Layer7

end TauCetiRoadmap.GaussianMarkovRandomFieldsAndTheSPDELink
