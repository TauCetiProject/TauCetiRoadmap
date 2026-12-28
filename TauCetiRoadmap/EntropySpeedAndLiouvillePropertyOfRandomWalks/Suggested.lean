import Mathlib
import TauCeti.Probability.Process.MarkovChain
import TauCeti.Probability.Process.PathLaw.Basic
import TauCeti.Probability.Process.Tail.Basic
import TauCeti.InformationTheory.CondExpPartitionEntropy.Countable
import TauCeti.MeasureTheory.Group.Convolution.Power

/-!
# Entropy, speed and the Liouville property of random walks: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states the headline theorems of the README against the pinned Mathlib and Tau Ceti,
each with `sorry`, together with the definitions they need; every definition has a real body.
Every numbered target of the README is statable at the pins and is stated here under its README
number. Two sections are credited and not counted as new targets: 1.1 (`markovChainLaw_mulWalk`),
the multiplicative form of Tau Ceti's `TauCeti.Probability.hasLaw_markovChainLaw_partialSums`, and
3.1 (`tendsto_integral_div_walkSpeed`), which PaperLib (google-deepmind/formal-papers) proves on
the space of steps. Both are stated on this roadmap's objects because later targets use them.

Conventions. A group `Γ` is countable with the discrete σ-algebra, and a step law is a probability
measure `μ` on `Γ`. The walk moves by right multiplication: `mulWalk μ` sends `x` to the law of
`x * g` with `g ∼ μ`, and its path law from `x` is Tau Ceti's
`TauCeti.Probability.markovChainLaw (Measure.dirac x) (mulWalk μ)` on `ℕ → Γ`. The law of the
walk at time `n` from `1` is Tau Ceti's `Measure.mconvolutionPower μ n`. Entropies are Tau Ceti's
`TauCeti.countablePartitionEntropy` and `TauCeti.condExpCountablePartitionEntropy`, in `ℝ≥0∞` and
natural units. Word lengths are Mathlib's `Group.Generators.wordLength`. Harmonic functions and
the Liouville property are stated for a Markov kernel on a countable space and used for
`mulWalk μ`. The tail and shift-invariant σ-algebras of path space are Tau Ceti's
`TauCeti.Probability.pathTail` and Mathlib's `MeasurableSpace.invariants` of
`TauCeti.Probability.shift`.

Copied definitions. `conv`, `convPow`, `returnProb` and `walkSpectralRadius` are copied verbatim
from the roadmap KestenAmenabilityAndSpectralRadius, section 1.1, whose `convPow` (1.1) and
`walkSpectralRadius` (2.2, route of 6.1) are used here; each copy is to be replaced by that
declaration.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open TauCeti TauCeti.Probability
open scoped ENNReal

namespace TauCetiRoadmap.EntropySpeedAndLiouvillePropertyOfRandomWalks

/-! ## Layer 1: The walk and its laws -/

section KestenCopies

variable {G : Type*} [Group G]

/-- 1.1: copy of `conv` from KestenAmenabilityAndSpectralRadius 1.1, to be replaced by that
declaration: the convolution `(μ * ν)(g) = Σ_a μ(a) ν(a⁻¹ g)` of two real functions. -/
def conv (μ ν : G → ℝ) : G → ℝ :=
  fun g => ∑' a, μ a * ν (a⁻¹ * g)

/-- 1.1: copy of `convPow` from KestenAmenabilityAndSpectralRadius 1.1, to be replaced by that
declaration: `μ^{*0}` is the point mass at `1` and `μ^{*(n+1)} = μ * μ^{*n}`. -/
def convPow (μ : G → ℝ) : ℕ → G → ℝ
  | 0 => Set.indicator {1} 1
  | n + 1 => conv μ (convPow μ n)

/-- 1.1: copy of `returnProb` from KestenAmenabilityAndSpectralRadius 1.1, to be replaced by
that declaration: the return probability `μ^{*n}(1)`. -/
def returnProb (μ : G → ℝ) (n : ℕ) : ℝ :=
  convPow μ n 1

/-- 1.1: copy of `walkSpectralRadius` from KestenAmenabilityAndSpectralRadius 1.1, to be
replaced by that declaration: `ρ(μ) = limsup_n p_n^(1/n)`. -/
def walkSpectralRadius (μ : G → ℝ) : ℝ :=
  limsup (fun n : ℕ => returnProb μ n ^ ((n : ℝ)⁻¹)) atTop

end KestenCopies

section Walk

variable {Γ : Type*} [Group Γ] [MeasurableSpace Γ]

/-- 1.1: the step kernel of the random walk with step law `μ`: from `x` the walk moves to `x * g`
with `g ∼ μ`. It is the multiplicative counterpart of Tau Ceti's `Measure.additiveWalk`. -/
def mulWalk (μ : Measure Γ) : Kernel Γ Γ :=
  (Kernel.id ×ₖ Kernel.const Γ μ).map (fun p => p.1 * p.2)

/-- 1.1: for a probability measure `μ` the step kernel is a Markov kernel. -/
instance [MeasurableMul₂ Γ] (μ : Measure Γ) [IsProbabilityMeasure μ] :
    IsMarkovKernel (mulWalk μ) :=
  ⟨fun x => by
    rw [mulWalk, Kernel.map_apply _ (by fun_prop)]
    exact (Measure.isProbabilityMeasure_map_iff (by fun_prop)).2 inferInstance⟩

variable [Countable Γ] [DiscreteMeasurableSpace Γ]

/-- 1.1: **the walk as a random product.** Started at `x`, the walk is `x g₀ g₁ ⋯ g_{n-1}` for
i.i.d. steps `gᵢ ∼ μ`; its law at time `n` is the translate by `x` of the `n`-th convolution
power of `μ`, whose point masses are Kesten's convolution powers of the mass function of `μ`.
Credited, not counted as a new target: the multiplicative form of Tau Ceti's
`TauCeti.Probability.hasLaw_markovChainLaw_partialSums`. -/
theorem markovChainLaw_mulWalk (μ : Measure Γ) [IsProbabilityMeasure μ] (x : Γ) :
    markovChainLaw (Measure.dirac x) (mulWalk μ) =
      (Measure.infinitePi fun _ : ℕ => μ).map
        (fun ω n => x * (List.ofFn fun i : Fin n => ω i).prod) ∧
    (∀ n : ℕ, (markovChainLaw (Measure.dirac x) (mulWalk μ)).map (fun ω => ω n) =
      (μ.mconvolutionPower n).map (x * ·)) ∧
    ∀ (n : ℕ) (g : Γ), (μ.mconvolutionPower n).real {g} = convPow (fun a => μ.real {a}) n g := by
  sorry

/-! ## Layer 2: Avez entropy -/

/-- 2.1: the **Avez entropy** `h(μ) = inf_{n ≥ 1} H(μ^{*n}) / n`, in `ℝ≥0∞`; it is `∞` when
`H(μ) = ∞`. -/
def avezEntropy (μ : Measure Γ) : ℝ≥0∞ :=
  ⨅ n : ℕ, countablePartitionEntropy (μ.mconvolutionPower (n + 1)) id / (n + 1)

/-- 2.1: **Avez entropy.** The entropies `H(μ^{*n})` are subadditive and nondecreasing in `n`,
`H(μ^{*n}) / n` converges to `h(μ)`, and `h(μ) ≤ H(μ)`. -/
theorem tendsto_avezEntropy (μ : Measure Γ) [IsProbabilityMeasure μ] :
    (∀ m n : ℕ, countablePartitionEntropy (μ.mconvolutionPower (m + n)) id ≤
      countablePartitionEntropy (μ.mconvolutionPower m) id +
        countablePartitionEntropy (μ.mconvolutionPower n) id) ∧
    Monotone (fun n : ℕ => countablePartitionEntropy (μ.mconvolutionPower n) id) ∧
    Tendsto (fun n : ℕ => countablePartitionEntropy (μ.mconvolutionPower (n + 1)) id / (n + 1))
      atTop (𝓝 (avezEntropy μ)) ∧
    avezEntropy μ ≤ countablePartitionEntropy μ id := by
  sorry

/-- 2.2: **Avez's lower bound.** For a symmetric step law, `h(μ) ≥ 2 log (1/ρ(μ))`, with `ρ` the
spectral radius of KestenAmenabilityAndSpectralRadius 1.1 for the mass function of `μ`. -/
theorem two_mul_log_inv_walkSpectralRadius_le_avezEntropy (μ : Measure Γ)
    [IsProbabilityMeasure μ] (hsymm : ∀ g : Γ, μ {g⁻¹} = μ {g}) :
    ENNReal.ofReal (2 * Real.log (walkSpectralRadius fun g => μ.real {g})⁻¹) ≤
      avezEntropy μ := by
  sorry

/-- 2.3: **entropy and the tail.** If `H(μ) < ∞`, then under the walk from `1`,
`H(X_k | tail) + k h = H(X_k)` for every `k`, the increments `H(X_{n+1}) − H(X_n)` tend to `h`,
and the tail σ-algebra is trivial exactly when `h = 0`. -/
theorem condExpEntropy_pathTail_add_avezEntropy (μ : Measure Γ) [IsProbabilityMeasure μ]
    (hH : countablePartitionEntropy μ id ≠ ∞) :
    (∀ k : ℕ, condExpCountablePartitionEntropy (markovChainLaw (Measure.dirac 1) (mulWalk μ))
        (pathTail Γ) (fun ω => ω k) + k * avezEntropy μ =
      countablePartitionEntropy (μ.mconvolutionPower k) id) ∧
    Tendsto (fun n : ℕ => countablePartitionEntropy (μ.mconvolutionPower (n + 1)) id -
      countablePartitionEntropy (μ.mconvolutionPower n) id) atTop (𝓝 (avezEntropy μ)) ∧
    ((∀ A : Set (ℕ → Γ), MeasurableSet[pathTail Γ] A →
        markovChainLaw (Measure.dirac 1) (mulWalk μ) A = 0 ∨
          markovChainLaw (Measure.dirac 1) (mulWalk μ) A = 1) ↔ avezEntropy μ = 0) := by
  sorry

/-! ## Layer 3: Speed, growth and pathwise entropy -/

/-- 3.1: the **speed** `l(μ, ℓ) = inf_{n ≥ 1} E ℓ(X_n) / n` of the walk for a length function
`ℓ`. It is meaningful for `μ`-integrable `ℓ`; otherwise the integrals take Mathlib's junk value. -/
def walkSpeed (μ : Measure Γ) (ℓ : Γ → ℝ) : ℝ :=
  ⨅ n : ℕ, (∫ g, ℓ g ∂μ.mconvolutionPower (n + 1)) / (n + 1)

/-- 3.1: **the speed is a limit.** For a nonnegative subadditive length with finite first moment,
`E ℓ(X_n) / n → l(μ, ℓ)`, and `0 ≤ l(μ, ℓ) ≤ E ℓ(X_1)`. Credited to PaperLib, not counted as a
new target: kept here as the provider for 3.2, 5.1, 5.3 and 6.1. -/
theorem tendsto_integral_div_walkSpeed (μ : Measure Γ) [IsProbabilityMeasure μ] {ℓ : Γ → ℝ}
    (hℓ0 : ∀ g, 0 ≤ ℓ g) (hℓ : ∀ g h, ℓ (g * h) ≤ ℓ g + ℓ h) (hint : Integrable ℓ μ) :
    Tendsto (fun n : ℕ => (∫ g, ℓ g ∂μ.mconvolutionPower n) / n) atTop
      (𝓝 (walkSpeed μ ℓ)) ∧ 0 ≤ walkSpeed μ ℓ ∧ walkSpeed μ ℓ ≤ ∫ g, ℓ g ∂μ := by
  sorry

end Walk

section Growth

variable {Γ : Type*} [Group Γ] {ι : Type*}

/-- 3.2: the growth function `n ↦ |B(n)|`, the number of elements of word length at most `n`. -/
def growth (P : Group.Generators Γ ι) (n : ℕ) : ℕ :=
  {g : Γ | P.wordLength g ≤ n}.ncard

/-- 3.2: the volume growth exponent `v = inf_{n ≥ 1} log |B(n)| / n`. -/
def growthExponent (P : Group.Generators Γ ι) : ℝ :=
  ⨅ n : ℕ, Real.log (growth P (n + 1)) / (n + 1)

end Growth

section Speed

variable {Γ : Type*} [Group Γ] [MeasurableSpace Γ] [Countable Γ] [DiscreteMeasurableSpace Γ]

/-- 3.2: **the fundamental inequality.** For a finite generating family and a step law with finite
first moment, `log |B(n)| / n → v`, `H(μ) < ∞`, and `h ≤ l v`. -/
theorem avezEntropy_le_walkSpeed_mul_growthExponent {ι : Type*} [Finite ι]
    (P : Group.Generators Γ ι) (μ : Measure Γ) [IsProbabilityMeasure μ]
    (hint : Integrable (fun g => (P.wordLength g : ℝ)) μ) :
    Tendsto (fun n : ℕ => Real.log (growth P n) / n) atTop (𝓝 (growthExponent P)) ∧
    countablePartitionEntropy μ id ≠ ∞ ∧
    avezEntropy μ ≤
      ENNReal.ofReal (walkSpeed μ (fun g => (P.wordLength g : ℝ)) * growthExponent P) := by
  sorry

/-- 3.3: **pathwise entropy.** If `H(μ) < ∞`, then almost surely under the walk from `1`,
`−(1/n) log μ^{*n}(X_n) → h(μ)`. -/
theorem ae_tendsto_neg_log_mconvolutionPower_div (μ : Measure Γ) [IsProbabilityMeasure μ]
    (hH : countablePartitionEntropy μ id ≠ ∞) :
    ∀ᵐ ω ∂(markovChainLaw (Measure.dirac 1) (mulWalk μ)),
      Tendsto (fun n : ℕ => -Real.log ((μ.mconvolutionPower n).real {ω n}) / n) atTop
        (𝓝 (avezEntropy μ).toReal) := by
  sorry

end Speed

/-! ## Layer 4: Harmonic functions and the path space -/

section Harmonic

variable {α : Type*} [MeasurableSpace α]

/-- 4.1: `u` is harmonic for the kernel `κ`: `u x = ∫ u dκ(x)` at every `x`. It is meant for a
countable space with measurable singletons, where every function is measurable. -/
def IsHarmonic (κ : Kernel α α) (u : α → ℝ) : Prop :=
  ∀ x, u x = ∫ y, u y ∂κ x

/-- 4.1: the Liouville property of `κ`: every bounded harmonic function is constant. It is meant
for a countable space with measurable singletons, where every function is measurable. -/
def HasLiouvilleProperty (κ : Kernel α α) : Prop :=
  ∀ u : α → ℝ, (∃ C, ∀ x, |u x| ≤ C) → IsHarmonic κ u → ∀ x y, u x = u y

variable [Countable α] [MeasurableSingletonClass α]

/-- 4.1: **invariant functions and bounded harmonic functions.** For a bounded shift-invariant
`f`, `x ↦ E_x f` is harmonic and `limsup_n E_{X_n} f = f` almost surely from every start; for a
bounded harmonic `u`, `u x = E_x limsup_n u(X_n)`. -/
theorem isHarmonic_integral_of_measurable_invariants (κ : Kernel α α) [IsMarkovKernel κ] :
    (∀ f : (ℕ → α) → ℝ, Measurable[MeasurableSpace.invariants (shift α)] f →
      (∃ C, ∀ ω, |f ω| ≤ C) →
      IsHarmonic κ (fun x => ∫ ω, f ω ∂markovChainLaw (Measure.dirac x) κ) ∧
      ∀ x, ∀ᵐ ω ∂markovChainLaw (Measure.dirac x) κ,
        limsup (fun n => ∫ ω', f ω' ∂markovChainLaw (Measure.dirac (ω n)) κ) atTop = f ω) ∧
    ∀ u : α → ℝ, (∃ C, ∀ x, |u x| ≤ C) → IsHarmonic κ u →
      ∀ x, u x = ∫ ω, limsup (fun n => u (ω n)) atTop ∂markovChainLaw (Measure.dirac x) κ := by
  sorry

/-- 4.1: **triviality of the invariant σ-algebra.** For an irreducible kernel, bounded invariant
functions that agree almost surely from one start have the same expectations from every start,
and the invariant σ-algebra is trivial from `o` exactly when the Liouville property holds. -/
theorem hasLiouvilleProperty_iff_invariants_trivial (κ : Kernel α α) [IsMarkovKernel κ]
    [Kernel.IsIrreducible Measure.count κ] (o : α) :
    (∀ f g : (ℕ → α) → ℝ, Measurable[MeasurableSpace.invariants (shift α)] f →
      Measurable[MeasurableSpace.invariants (shift α)] g →
      (∃ C, ∀ ω, |f ω| ≤ C) → (∃ C, ∀ ω, |g ω| ≤ C) →
      f =ᵐ[markovChainLaw (Measure.dirac o) κ] g →
      ∀ x, ∫ ω, f ω ∂markovChainLaw (Measure.dirac x) κ =
        ∫ ω, g ω ∂markovChainLaw (Measure.dirac x) κ) ∧
    ((∀ A : Set (ℕ → α), MeasurableSet[MeasurableSpace.invariants (shift α)] A →
        markovChainLaw (Measure.dirac o) κ A = 0 ∨ markovChainLaw (Measure.dirac o) κ A = 1) ↔
      HasLiouvilleProperty κ) := by
  sorry

/-- 4.2: **tail and invariant σ-algebras of a lazy chain.** If `κ x {x} ≥ 1/2` for every `x`,
then from every start each tail event agrees, up to a null set, with a shift-invariant event. -/
theorem exists_measurableSet_invariants_ae_eq_of_lazy (κ : Kernel α α) [IsMarkovKernel κ]
    (hlazy : ∀ x, (2 : ℝ≥0∞)⁻¹ ≤ κ x {x}) (x : α) {A : Set (ℕ → α)}
    (hA : MeasurableSet[pathTail α] A) :
    ∃ B : Set (ℕ → α), MeasurableSet[MeasurableSpace.invariants (shift α)] B ∧
      markovChainLaw (Measure.dirac x) κ (symmDiff A B) = 0 := by
  sorry

end Harmonic

/-! ## Layer 5: The Liouville property of random walks on groups -/

section Liouville

variable {Γ : Type*} [Group Γ] [MeasurableSpace Γ] [Countable Γ] [DiscreteMeasurableSpace Γ]

/-- 5.1: the lazy version `(δ₁ + μ) / 2` of a step law. -/
def lazyStep (μ : Measure Γ) : Measure Γ :=
  (2 : ℝ≥0∞)⁻¹ • (Measure.dirac 1 + μ)

/-- 5.1: **lazy halving.** The lazy walk has half the Avez entropy and, for a nonnegative
subadditive length with finite first moment, half the speed. -/
theorem avezEntropy_lazyStep (μ : Measure Γ) [IsProbabilityMeasure μ] :
    avezEntropy (lazyStep μ) = avezEntropy μ / 2 ∧
    ∀ ℓ : Γ → ℝ, (∀ g, 0 ≤ ℓ g) → (∀ g h, ℓ (g * h) ≤ ℓ g + ℓ h) → Integrable ℓ μ →
      walkSpeed (lazyStep μ) ℓ = walkSpeed μ ℓ / 2 := by
  sorry

/-- 5.2: **Kaimanovich–Vershik–Derriennic.** For an irreducible walk with `H(μ) < ∞` and every
start `x`, the invariant σ-algebra is trivial, the Liouville property holds, `h = 0`, and the
tail σ-algebra is trivial, all four or none. -/
theorem tfae_hasLiouvilleProperty_mulWalk (μ : Measure Γ) [IsProbabilityMeasure μ]
    [Kernel.IsIrreducible Measure.count (mulWalk μ)]
    (hH : countablePartitionEntropy μ id ≠ ∞) (x : Γ) :
    List.TFAE
      [∀ A : Set (ℕ → Γ), MeasurableSet[MeasurableSpace.invariants (shift Γ)] A →
          markovChainLaw (Measure.dirac x) (mulWalk μ) A = 0 ∨
            markovChainLaw (Measure.dirac x) (mulWalk μ) A = 1,
        HasLiouvilleProperty (mulWalk μ),
        avezEntropy μ = 0,
        ∀ A : Set (ℕ → Γ), MeasurableSet[pathTail Γ] A →
          markovChainLaw (Measure.dirac x) (mulWalk μ) A = 0 ∨
            markovChainLaw (Measure.dirac x) (mulWalk μ) A = 1] := by
  sorry

/-- 5.2: **zero speed gives the Liouville property.** For a finite generating family and an
irreducible walk with finite first moment, speed `0` implies the Liouville property. -/
theorem hasLiouvilleProperty_of_walkSpeed_eq_zero {ι : Type*} [Finite ι]
    (P : Group.Generators Γ ι) (μ : Measure Γ) [IsProbabilityMeasure μ]
    [Kernel.IsIrreducible Measure.count (mulWalk μ)]
    (hint : Integrable (fun g => (P.wordLength g : ℝ)) μ)
    (hl : walkSpeed μ (fun g => (P.wordLength g : ℝ)) = 0) :
    HasLiouvilleProperty (mulWalk μ) := by
  sorry

/-- 5.3: **Karlsson–Ledrappier.** If the walk has finite first moment and the Liouville property,
there is a homomorphism `φ : Γ → ℝ` with `|φ| ≤ |·|` and `∫ φ dμ = l`; for symmetric `μ`,
`l = 0`. -/
theorem exists_hom_integral_eq_walkSpeed {ι : Type*} (P : Group.Generators Γ ι)
    (μ : Measure Γ) [IsProbabilityMeasure μ]
    (hint : Integrable (fun g => (P.wordLength g : ℝ)) μ)
    (hL : HasLiouvilleProperty (mulWalk μ)) :
    (∃ φ : Γ → ℝ, (∀ a b, φ (a * b) = φ a + φ b) ∧ (∀ g, |φ g| ≤ P.wordLength g) ∧
      ∫ g, φ g ∂μ = walkSpeed μ (fun g => (P.wordLength g : ℝ))) ∧
    ((∀ g : Γ, μ {g⁻¹} = μ {g}) → walkSpeed μ (fun g => (P.wordLength g : ℝ)) = 0) := by
  sorry

/-- 5.3: **speed, entropy, tail and Liouville.** For a finite generating family and a symmetric,
irreducible step law with finite first moment: positive speed, positive Avez entropy, a nontrivial
tail from `1`, and the failure of the Liouville property are equivalent. -/
theorem tfae_walkSpeed_pos_of_symmetric {ι : Type*} [Finite ι] (P : Group.Generators Γ ι)
    (μ : Measure Γ) [IsProbabilityMeasure μ] [Kernel.IsIrreducible Measure.count (mulWalk μ)]
    (hsymm : ∀ g : Γ, μ {g⁻¹} = μ {g})
    (hint : Integrable (fun g => (P.wordLength g : ℝ)) μ) :
    List.TFAE
      [0 < walkSpeed μ (fun g => (P.wordLength g : ℝ)),
        0 < avezEntropy μ,
        ∃ A : Set (ℕ → Γ), MeasurableSet[pathTail Γ] A ∧
          markovChainLaw (Measure.dirac 1) (mulWalk μ) A ≠ 0 ∧
            markovChainLaw (Measure.dirac 1) (mulWalk μ) A ≠ 1,
        ¬ HasLiouvilleProperty (mulWalk μ)] := by
  sorry

end Liouville

/-! ## Layer 6: Free groups -/

section FreeGroup

/-- 6.1: the simple random walk step on the free group of rank `k`: mass `1/(2k)` on each
generator and on each inverse of a generator. -/
def freeWalkStep (k : ℕ) [MeasurableSpace (FreeGroup (Fin k))] : Measure (FreeGroup (Fin k)) :=
  (2 * k : ℝ≥0∞)⁻¹ • ∑ i : Fin k,
    (Measure.dirac (FreeGroup.of i) + Measure.dirac (FreeGroup.of i)⁻¹)

/-- 6.1: **the free group.** For rank `k ≥ 2` the simple random walk has speed `(k − 1)/k` for the
reduced word length, Avez entropy at least `2 log (k / √(2k − 1)) > 0`, and not the Liouville
property. -/
theorem walkSpeed_freeWalkStep (k : ℕ) (hk : 2 ≤ k) [MeasurableSpace (FreeGroup (Fin k))]
    [DiscreteMeasurableSpace (FreeGroup (Fin k))] :
    walkSpeed (freeWalkStep k) (fun g => (g.norm : ℝ)) = (k - 1) / k ∧
    ENNReal.ofReal (2 * Real.log (k / √(2 * k - 1))) ≤ avezEntropy (freeWalkStep k) ∧
    ¬ HasLiouvilleProperty (mulWalk (freeWalkStep k)) := by
  sorry

end FreeGroup

end TauCetiRoadmap.EntropySpeedAndLiouvillePropertyOfRandomWalks
