import Mathlib
import TauCeti.Probability.ImportanceSampling.Basic
import TauCeti.Probability.RestrictedBoltzmannMachine.Laws
import TauCeti.Statistics.MissingData.EM

/-!
# Evidence lower bounds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. Every headline theorem of the README is
statable at the pins and is stated here. The README's remaining API lists and Checks are not
restated.

The importance weight and estimate are Tau Ceti's `TauCeti.isWeight` and `TauCeti.isEstimator`;
the restricted Boltzmann machines, their laws and conditional kernels are those of
`TauCeti.RestrictedBoltzmannMachine`; the EM objects are Tau Ceti's
`MeasureTheory.Measure.obsLikelihood`, `MeasureTheory.Measure.obsLogLikelihood` and
`MeasureTheory.Measure.missingLaw`. One definition is a verbatim copy, because a roadmap's Lean
file cannot import another roadmap's module: `snisEstimator` from
ImportanceSamplingAndVarianceReduction 2.1, whose `isWeight` here is Tau Ceti's.

The latent variable lives in a measurable space `Z`. For a fixed observation the model is a
finite measure `p` on `Z` (the joint density at the observation, integrated against a reference
measure), its total mass `p univ` is the evidence and `(p univ)⁻¹ • p` is the posterior. The
proposal `q` is a probability measure on `Z`, and the importance weight is `isWeight p q`, the
Radon–Nikodym derivative `dp/dq` read in `ℝ`. Independent samples are the coordinates of
`Measure.infinitePi fun _ : ℕ ↦ q`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory InformationTheory Filter Finset TauCeti
  TauCeti.RestrictedBoltzmannMachine
open scoped ENNReal NNReal Topology

namespace TauCetiRoadmap.EvidenceLowerBound

/-! ## Layer 1: importance weights, the posterior and the two bounds -/

section Bayes

/-- 1.2 Bayes' formula with a likelihood density: if every `κ z` has density `ℓ z` with respect
to a σ-finite `ν`, jointly measurable, then for `(κ ∘ₘ μ)`-almost every observation `x` the joint
measure `μ.withDensity (ℓ · x)` has positive finite mass (the evidence) and Mathlib's posterior
`(κ†μ) x` is that measure normalized. -/
theorem posterior_ae_eq_smul_withDensity {Z X : Type*} {mZ : MeasurableSpace Z}
    {mX : MeasurableSpace X} [StandardBorelSpace Z] [Nonempty Z] (μ : Measure Z)
    [IsFiniteMeasure μ] (κ : Kernel Z X) [IsFiniteKernel κ] (ν : Measure X) [SigmaFinite ν]
    (ℓ : Z → X → ℝ≥0∞) (hℓ : Measurable (Function.uncurry ℓ))
    (hκ : ∀ z, κ z = ν.withDensity (ℓ z)) :
    ∀ᵐ x ∂(κ ∘ₘ μ), 0 < (μ.withDensity fun z ↦ ℓ z x) Set.univ ∧
      (μ.withDensity fun z ↦ ℓ z x) Set.univ < ∞ ∧
      (κ†μ) x = ((μ.withDensity fun z ↦ ℓ z x) Set.univ)⁻¹ • μ.withDensity fun z ↦ ℓ z x :=
  sorry

end Bayes

section Bounds

variable {Z : Type*} {mZ : MeasurableSpace Z}

/-- 1.3 The evidence lower bound `∫ log (dp/dr) dr` of a probability measure `r` on the latent
space, for the joint measure `p`. -/
def elbo (p r : Measure Z) : ℝ :=
  ∫ z, Real.log (isWeight p r z) ∂r

/-- 1.3 The importance-weighted bound `L_k = E log ((1/k) ∑_{i<k} w(zᵢ))`, with `z₀, z₁, …`
independent of law `q` (the coordinates of the infinite product). -/
def iwElbo (p q : Measure Z) (k : ℕ) : ℝ :=
  ∫ ω, Real.log (isEstimator p q (fun _ ↦ 1) (fun i ω ↦ ω i) k ω)
    ∂Measure.infinitePi fun _ : ℕ ↦ q

/-- 1.4 The evidence lower bound identity: for a finite `p`, a probability measure `r ≪ p` with
`log (dp/dr)` `r`-integrable has finite relative entropy from the posterior, its evidence lower
bound plus that relative entropy is the log-evidence, and the bound equals the log-evidence
exactly when `r` is the posterior. -/
theorem elbo_add_toReal_klDiv_eq_log (p r : Measure Z) [IsFiniteMeasure p]
    [IsProbabilityMeasure r] (hrp : r ≪ p)
    (hlog : Integrable (fun z ↦ Real.log (isWeight p r z)) r) :
    klDiv r ((p Set.univ)⁻¹ • p) ≠ ∞ ∧
      elbo p r + (klDiv r ((p Set.univ)⁻¹ • p)).toReal = Real.log (p.real Set.univ) ∧
      (elbo p r = Real.log (p.real Set.univ) ↔ r = (p Set.univ)⁻¹ • p) :=
  sorry

/-! ## Layer 2: the importance-weighted bounds -/

/-- 2.1 Burda–Grosse–Salakhutdinov, Theorem 1 (parts 1 and 2): for `k ≥ 1` the bounds increase
with `k` and lie below the log-evidence, when `q ≪ p` and `log w` is `q`-integrable. -/
theorem iwElbo_monotoneOn_and_le_log (p q : Measure Z) [IsFiniteMeasure p]
    [IsProbabilityMeasure q] (hqp : q ≪ p)
    (hlog : Integrable (fun z ↦ Real.log (isWeight p q z)) q) :
    MonotoneOn (iwElbo p q) (Set.Ici 1) ∧
      ∀ k, 1 ≤ k → iwElbo p q k ≤ Real.log (p.real Set.univ) :=
  sorry

/-- 2.2 Convergence of the importance-weighted bounds to the log-evidence, for mutually
absolutely continuous `p` and `q` with `log w` integrable (in place of the bounded weights of
Burda–Grosse–Salakhutdinov, Theorem 1, part 3). -/
theorem tendsto_iwElbo (p q : Measure Z) [IsFiniteMeasure p] [IsProbabilityMeasure q]
    (hpq : p ≪ q) (hqp : q ≪ p) (hlog : Integrable (fun z ↦ Real.log (isWeight p q z)) q) :
    Tendsto (iwElbo p q) atTop (𝓝 (Real.log (p.real Set.univ))) :=
  sorry

/-- 2.3 Equality and strictness: under the hypotheses of 2.1 (no `p ≪ q`), for `k ≥ 1`, `L_k`
equals the log-evidence exactly when `q` is the posterior; if moreover `p ≪ q` and `q` is not the
posterior, the bounds increase strictly in `k ≥ 1`. -/
theorem iwElbo_eq_log_iff_and_strictMonoOn (p q : Measure Z) [IsFiniteMeasure p]
    [IsProbabilityMeasure q] (hqp : q ≪ p)
    (hlog : Integrable (fun z ↦ Real.log (isWeight p q z)) q) :
    (∀ k, 1 ≤ k → (iwElbo p q k = Real.log (p.real Set.univ) ↔ q = (p Set.univ)⁻¹ • p)) ∧
      (p ≪ q → q ≠ (p Set.univ)⁻¹ • p → StrictMonoOn (iwElbo p q) (Set.Ici 1)) :=
  sorry

/-! ## Layer 3: the augmented proposal -/

/-- 3.1 The augmented proposal `q_{n+1}` on `Z × Zⁿ` (the selected sample and the `n` others):
the product `q ⊗ qⁿ` with density `w(z) / ((n + 1)⁻¹ (w(z) + ∑ᵢ w(zᵢ')))`. -/
def iwJoint (p q : Measure Z) (n : ℕ) : Measure (Z × (Fin n → Z)) :=
  (q.prod (Measure.pi fun _ : Fin n ↦ q)).withDensity fun x ↦
    ENNReal.ofReal (isWeight p q x.1 /
      ((n + 1 : ℝ)⁻¹ * (isWeight p q x.1 + ∑ i, isWeight p q (x.2 i))))

/-- 3.1 Domke–Sheldon, Theorem 1, eq. (6): `iwJoint p q n` is the law of the selection process
(draw `n + 1` independent samples of law `q`, select index `m` with probability proportional to
its weight, put the selected sample first and keep the others in order; no output when all the
weights vanish, so the right side can have mass below `1`). -/
theorem iwJoint_eq_bind (p q : Measure Z) [IsProbabilityMeasure q] (n : ℕ) :
    iwJoint p q n = (Measure.pi fun _ : Fin (n + 1) ↦ q).bind fun y ↦
      ∑ m, ENNReal.ofReal (isWeight p q (y m) / ∑ j, isWeight p q (y j)) •
        Measure.dirac (y m, Fin.removeNth m y) :=
  sorry

/-- 3.2 Domke–Sheldon, Theorem 1, eq. (7): `iwJoint p q n` is a probability measure and its
divergence from the augmented posterior `post ⊗ qⁿ` is the gap `log p(Z) − L_{n+1}`. -/
theorem isProbabilityMeasure_iwJoint_and_klDiv_eq (p q : Measure Z) [IsFiniteMeasure p]
    [IsProbabilityMeasure q] (hpq : p ≪ q) (hqp : q ≪ p)
    (hlog : Integrable (fun z ↦ Real.log (isWeight p q z)) q) (n : ℕ) :
    IsProbabilityMeasure (iwJoint p q n) ∧
      klDiv (iwJoint p q n) (((p Set.univ)⁻¹ • p).prod (Measure.pi fun _ : Fin n ↦ q)) =
        ENNReal.ofReal (Real.log (p.real Set.univ) - iwElbo p q (n + 1)) :=
  sorry

/-- 3.3 Domke–Sheldon, Theorem 2 and eq. (8): the augmented divergence splits into the
divergence of the first marginal from the posterior and the divergence of `iwJoint` from the
product of its first marginal with `qⁿ`; hence `L_{n+1}` lies below the evidence lower bound of
the first marginal, which lies below the log-evidence. -/
theorem klDiv_iwJoint_eq_add_and_iwElbo_le_elbo (p q : Measure Z) [IsFiniteMeasure p]
    [IsProbabilityMeasure q] (hpq : p ≪ q) (hqp : q ≪ p)
    (hlog : Integrable (fun z ↦ Real.log (isWeight p q z)) q) (n : ℕ) :
    klDiv (iwJoint p q n) (((p Set.univ)⁻¹ • p).prod (Measure.pi fun _ : Fin n ↦ q)) =
        klDiv (iwJoint p q n).fst ((p Set.univ)⁻¹ • p) +
          klDiv (iwJoint p q n) ((iwJoint p q n).fst.prod (Measure.pi fun _ : Fin n ↦ q)) ∧
      iwElbo p q (n + 1) ≤ elbo p (iwJoint p q n).fst ∧
      elbo p (iwJoint p q n).fst ≤ Real.log (p.real Set.univ) :=
  sorry

section CopiedSnis

variable {α Ω : Type*} {mα : MeasurableSpace α} {mΩ : MeasurableSpace Ω}

/-- 3.4 (copied verbatim from ImportanceSamplingAndVarianceReduction 2.1, which owns it; this copy
is to be replaced by that declaration, and its `isWeight` is Tau Ceti's `TauCeti.isWeight`): the
self-normalized importance sampling estimate `∑ f(Xᵢ) w(Xᵢ) / ∑ w(Xᵢ)` (`0` when the weights sum
to `0`). -/
def snisEstimator (p q : Measure α) (f : α → ℝ) (X : ℕ → Ω → α) (n : ℕ) (ω : Ω) : ℝ :=
  (∑ i ∈ range n, f (X i ω) * isWeight p q (X i ω)) / ∑ i ∈ range n, isWeight p q (X i ω)

end CopiedSnis

/-- 3.4 The first marginal of `iwJoint p q n` integrates a bounded `t` to the mean of the
self-normalized importance sampling estimate with `n + 1` samples (Domke–Sheldon, Lemma 4), and
the bias of that estimate is at most `C √(2 (log p(Z) − L_{n+1}))` when `|t| ≤ C`. -/
theorem integral_fst_iwJoint_eq_and_abs_sub_le (p q : Measure Z) [IsFiniteMeasure p]
    [IsProbabilityMeasure q] (hpq : p ≪ q) (hqp : q ≪ p)
    (hlog : Integrable (fun z ↦ Real.log (isWeight p q z)) q) (n : ℕ) {t : Z → ℝ}
    (ht : Measurable t) {C : ℝ} (htC : ∀ z, |t z| ≤ C) :
    ∫ z, t z ∂(iwJoint p q n).fst =
        ∫ ω, snisEstimator p q t (fun i ω ↦ ω i) (n + 1) ω ∂Measure.infinitePi (fun _ : ℕ ↦ q) ∧
      |∫ ω, snisEstimator p q t (fun i ω ↦ ω i) (n + 1) ω ∂Measure.infinitePi (fun _ : ℕ ↦ q) -
          (p.real Set.univ)⁻¹ * ∫ z, t z ∂p| ≤
        C * √(2 * (Real.log (p.real Set.univ) - iwElbo p q (n + 1))) :=
  sorry

/-- 3.5 The law of the selected sample converges to the posterior in relative entropy. -/
theorem tendsto_klDiv_fst_iwJoint (p q : Measure Z) [IsFiniteMeasure p] [IsProbabilityMeasure q]
    (hpq : p ≪ q) (hqp : q ≪ p) (hlog : Integrable (fun z ↦ Real.log (isWeight p q z)) q) :
    Tendsto (fun n ↦ klDiv (iwJoint p q n).fst ((p Set.univ)⁻¹ • p)) atTop (𝓝 0) :=
  sorry

end Bounds

/-! ## Layer 4: the greedy layer-wise bound for deep belief networks -/

section Greedy

variable {ι κ κ' : Type*} [Fintype ι] [Fintype κ] [Fintype κ']

/-- 4.1 The greedy step (Hinton–Osindero–Teh, §4): keep the visible kernel of an RBM and replace
its hidden law by any law `p'` charging every hidden configuration that fits the aggregated
posterior `q.bind (hiddenKernel θ)` at least as well in average log-likelihood; the average
log-likelihood of the data law `q` does not decrease. -/
theorem integral_log_visibleLaw_le_bind_visibleKernel (θ : Params ι κ) (q : Measure (ι → Bool))
    [IsProbabilityMeasure q] (p' : Measure (κ → Bool)) [IsProbabilityMeasure p']
    (hp' : ∀ h, 0 < p' {h})
    (hfit : ∫ h, Real.log ((hiddenLaw θ).real {h}) ∂(q.bind (hiddenKernel θ)) ≤
      ∫ h, Real.log (p'.real {h}) ∂(q.bind (hiddenKernel θ))) :
    ∫ v, Real.log ((visibleLaw θ).real {v}) ∂q ≤
      ∫ v, Real.log ((p'.bind (visibleKernel θ)).real {v}) ∂q :=
  sorry

/-- 4.2 The transposed machine: visible and hidden units exchanged, weights transposed, the two
bias vectors exchanged. -/
def transposeParams (θ : Params ι κ) : Params κ ι :=
  WithLp.toLp 2 (Sum.elim (fun p : ι × κ ↦ θ (Sum.inl (p.2, p.1)))
    (Sum.elim (fun i : κ ↦ θ (Sum.inr (Sum.inr i))) (fun j : ι ↦ θ (Sum.inr (Sum.inl j)))))

/-- 4.2 Adding a layer to a deep belief network (Hinton–Osindero–Teh, §4): if a second RBM
`θ'` on the hidden units fits the aggregated posterior at least as well as the transposed
machine, the two-layer model `(visibleLaw θ').bind (visibleKernel θ)` has average
log-likelihood under `q` at least that of the RBM `θ`. -/
theorem integral_log_visibleLaw_le_dbn (θ : Params ι κ) (θ' : Params κ κ')
    (q : Measure (ι → Bool)) [IsProbabilityMeasure q]
    (hfit : ∫ h, Real.log ((visibleLaw (transposeParams θ)).real {h})
        ∂(q.bind (hiddenKernel θ)) ≤
      ∫ h, Real.log ((visibleLaw θ').real {h}) ∂(q.bind (hiddenKernel θ))) :
    ∫ v, Real.log ((visibleLaw θ).real {v}) ∂q ≤
      ∫ v, Real.log (((visibleLaw θ').bind (visibleKernel θ)).real {v}) ∂q :=
  sorry

end Greedy

/-! ## Layer 5: the free-energy view of EM -/

section EM

variable {E Z : Type*} [MeasurableSpace Z] (ρ : Measure Z)

/-- 5.1 Global maxima (Neal–Hinton, Theorem 2, global part, with its converse): a pair
`(q⋆, θ⋆)` maximizes the evidence lower bound over probability measures `q ≪ ρ` and `θ ∈ Θ`
exactly when `θ⋆` maximizes the observed-data log-likelihood over `Θ` and `q⋆` is
`ρ.missingLaw f θ⋆`. -/
theorem elbo_le_iff_obsLogLikelihood_le [Fintype Z] [MeasurableSingletonClass Z]
    [IsFiniteMeasure ρ] (f : E → Z → ℝ) (Θ : Set E) (hpos : ∀ θ ∈ Θ, ∀ z, 0 < f θ z)
    (qs : Measure Z) [IsProbabilityMeasure qs] (hqs : qs ≪ ρ) {θs : E} (hθs : θs ∈ Θ) :
    (∀ θ ∈ Θ, ∀ q : Measure Z, IsProbabilityMeasure q → q ≪ ρ →
        elbo (ρ.withDensity fun z ↦ ENNReal.ofReal (f θ z)) q ≤
          elbo (ρ.withDensity fun z ↦ ENNReal.ofReal (f θs z)) qs) ↔
      (∀ θ ∈ Θ, ρ.obsLogLikelihood f θ ≤ ρ.obsLogLikelihood f θs) ∧ qs = ρ.missingLaw f θs :=
  sorry

end EM

end TauCetiRoadmap.EvidenceLowerBound
