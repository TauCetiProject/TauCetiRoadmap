module

public import Mathlib

/-!
# Axiomatic characterizations of entropy: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states the README's targets against the pinned Mathlib, each with `sorry`, together
with the definitions their statements need.

Headlines: Faddeev's theorem in its chain-rule form without symmetry
(`entropy_characterization`), the Baez–Fritz–Leinster characterization of information
loss (`exists_eq_mul_infoLoss`), the characterization of relative entropy
(`exists_eq_mul_relEntropy`), the characterizations of the q-logarithmic entropies
(`qLogEntropy_characterization`, `qLogRelEntropy_characterization`) and of the Hill number of a
given positive order (`hillNumber_characterization`).

A probability distribution on a finite type `ι` is a function `p : ι → ℝ` with `IsDistribution p`.
A sequence of functions on the simplices is a function `I : (n : ℕ) → (Fin n → ℝ) → ℝ`; only its
values at distributions enter a hypothesis or a conclusion. The composite `w ∘ (p¹, …, pⁿ)` lives
on `Fin (∑ i, k i)` and the tensor product `w ⊗ p` on `Fin (n * k)`, both in lexicographic order.
Logarithms are natural.
-/

@[expose] public section

noncomputable section

open Filter Topology Set Finset

namespace TauCetiRoadmap.AxiomaticCharacterizationsOfEntropy

section CopiedFromMeansMajorization

variable {ι : Type*} [Fintype ι]

/-- Conventions: the weighted power mean `M_r(x; w)` (copied verbatim from
MeansMajorizationAndDiscreteInequalities §1.1). -/
def powerMean (w x : ι → ℝ) (r : ℝ) : ℝ :=
  if r = 0 then ∏ i, x i ^ w i else (∑ i, w i * x i ^ r) ^ r⁻¹

/-- Conventions: the Shannon entropy `∑ -pᵢ log pᵢ` with `0 log 0 = 0` (copied verbatim from
MeansMajorizationAndDiscreteInequalities §5.4). -/
def entropy (p : ι → ℝ) : ℝ := ∑ i, Real.negMulLog (p i)

end CopiedFromMeansMajorization

section Distributions

variable {ι : Type*}

/-- Conventions: `p` is a probability distribution, the weight vector of a point of Mathlib's
standard simplex `Convexity.StdSimplex ℝ ι`; for finite `ι` this says that the entries are
nonnegative and sum to `1` (`Convexity.StdSimplex.range_toFun_comp_weights`). -/
def IsDistribution (p : ι → ℝ) : Prop :=
  p ∈ Set.range fun s : Convexity.StdSimplex ℝ ι ↦ ⇑s.weights

/-- Conventions: `(p, r)` is a dominated pair: both are distributions and `rᵢ = 0` forces
`pᵢ = 0`. -/
def IsDominatedPair (p r : ι → ℝ) : Prop :=
  IsDistribution p ∧ IsDistribution r ∧ ∀ i, r i = 0 → p i = 0

end Distributions

/-- Conventions: the composite distribution `w ∘ (p¹, …, pⁿ)`, whose entry at the position of
`(i, j)` in lexicographic order is `wᵢ pⁱⱼ`. -/
def composite {n : ℕ} {k : Fin n → ℕ} (w : Fin n → ℝ) (p : (i : Fin n) → Fin (k i) → ℝ) :
    Fin (∑ i, k i) → ℝ :=
  fun m ↦ w (finSigmaFinEquiv.symm m).1 *
    p (finSigmaFinEquiv.symm m).1 (finSigmaFinEquiv.symm m).2

/-- Conventions: the tensor product `w ⊗ p`, whose entry at the position of `(i, j)` in
lexicographic order is `wᵢ pⱼ`. -/
def tensorDist {n k : ℕ} (w : Fin n → ℝ) (p : Fin k → ℝ) : Fin (n * k) → ℝ :=
  fun m ↦ w (finProdFinEquiv.symm m).1 * p (finProdFinEquiv.symm m).2

/-- Conventions: the q-logarithm, `log x` at `q = 1` and `(x ^ (1 - q) - 1) / (1 - q)` otherwise;
it is used for `x > 0`. -/
def qLog (q x : ℝ) : ℝ := if q = 1 then Real.log x else (x ^ (1 - q) - 1) / (1 - q)

section Entropies

variable {ι : Type*} [Fintype ι]

/-- Conventions: the power sum `∑_{i ∈ supp p} pᵢ ^ q` over the support of `p`. -/
def supportPowerSum (q : ℝ) (p : ι → ℝ) : ℝ := ∑ i, if p i = 0 then 0 else p i ^ q

/-- Conventions: the q-logarithmic entropy `∑_{supp p} pᵢ ln_q (1 / pᵢ)`. -/
def qLogEntropy (q : ℝ) (p : ι → ℝ) : ℝ := ∑ i, p i * qLog q (p i)⁻¹

/-- Conventions: the relative entropy `∑_{supp p} pᵢ log (pᵢ / rᵢ)`, used on dominated pairs. -/
def relEntropy (p r : ι → ℝ) : ℝ := ∑ i, p i * Real.log (p i / r i)

/-- Conventions: the q-logarithmic relative entropy `-∑_{supp p} pᵢ ln_q (rᵢ / pᵢ)`, used on
dominated pairs. -/
def qLogRelEntropy (q : ℝ) (p r : ι → ℝ) : ℝ := -∑ i, p i * qLog q (r i / p i)

/-- Conventions: the Hill number of order `q`: `exp H(p)` at `q = 1` and
`(∑_{supp p} pᵢ ^ q) ^ (1 / (1 - q))` otherwise. -/
def hillNumber (q : ℝ) (p : ι → ℝ) : ℝ :=
  if q = 1 then Real.exp (entropy p) else supportPowerSum q p ^ (1 - q)⁻¹

/-- Conventions: the escort distribution of order `q`: `wᵢ ^ q / ∑_{supp w} wⱼ ^ q` on the
support of `w` and `0` off it. -/
def escort (q : ℝ) (w : ι → ℝ) : ι → ℝ :=
  fun i ↦ if w i = 0 then 0 else w i ^ q / supportPowerSum q w

end Entropies

open Classical in
/-- Conventions: the pushforward `f s` of `s` along `f`, the function `x ↦ ∑_{f y = x} s y`. -/
def pushforward {Y X : Type*} [Fintype Y] (f : Y → X) (s : Y → ℝ) : X → ℝ :=
  fun x ↦ ∑ y with f y = x, s y

/-! ## Layer 1: functional equations -/

/-- 1.1: a measurable `f` on `(0, 1]` with `f (x * y) = f x + f y` is a multiple of `log`. -/
theorem exists_eq_mul_log_of_map_mul_Ioc {f : ℝ → ℝ}
    (hf : Measurable ((Ioc (0 : ℝ) 1).domRestrict f))
    (hmul : ∀ x ∈ Ioc (0 : ℝ) 1, ∀ y ∈ Ioc (0 : ℝ) 1, f (x * y) = f x + f y) :
    ∃ c : ℝ, ∀ x ∈ Ioc (0 : ℝ) 1, f x = c * Real.log x := by
  sorry

/-- 1.2: the Erdős–Kátai–Máté theorem: a logarithmic sequence whose increments have nonnegative
lower limit is `c log n`. -/
theorem exists_eq_mul_log_of_logarithmic {f : ℕ → ℝ}
    (hmul : ∀ m n, 0 < m → 0 < n → f (m * n) = f m + f n)
    (hdiff : ∀ ε > 0, ∀ᶠ n in atTop, -ε ≤ f (n + 1) - f n) :
    ∃ c : ℝ, ∀ n, 0 < n → f n = c * Real.log n := by
  sorry

/-- 1.3: the product formula of the q-logarithm, `ln_q (x y) = ln_q x + x ^ (1 - q) ln_q y`. -/
theorem qLog_mul (q : ℝ) {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    qLog q (x * y) = qLog q x + x ^ (1 - q) * qLog q y := by
  sorry

/-- 1.4: the measurable solutions of `f (x y) = f x + g x f y` on `(0, ∞)` are the multiples of
the q-logarithms and the constants. -/
theorem qLog_functional_equation_iff {f : ℝ → ℝ}
    (hf : Measurable ((Ioi (0 : ℝ)).domRestrict f)) :
    (∃ g : ℝ → ℝ, ∀ x > 0, ∀ y > 0, f (x * y) = f x + g x * f y) ↔
      (∃ c q : ℝ, ∀ x > 0, f x = c * qLog q x) ∨ ∃ a : ℝ, ∀ x > 0, f x = a := by
  sorry

/-! ## Layer 2: Shannon entropy and information loss -/

/-- 2.1: the chain rule of Shannon entropy, for any real weights `w` and blocks summing to `1`. -/
theorem entropy_composite {n : ℕ} {k : Fin n → ℕ} (w : Fin n → ℝ)
    (p : (i : Fin n) → Fin (k i) → ℝ) (hp : ∀ i, ∑ j, p i j = 1) :
    entropy (composite w p) = entropy w + ∑ i, w i * entropy (p i) := by
  sorry

/-- 2.2: every distribution on a finite type is a limit, in the topology of `ι → ℝ`, of
distributions with positive rational entries. -/
theorem setOf_isDistribution_subset_closure_rat (ι : Type*) [Fintype ι] :
    {p : ι → ℝ | IsDistribution p} ⊆
      closure {p : ι → ℝ | IsDistribution p ∧ ∀ i, ∃ r : ℚ, 0 < r ∧ p i = r} := by
  sorry

/-- 2.3: Faddeev's theorem, chain-rule form: functions on the simplices are continuous and
satisfy the chain rule exactly when they are a constant multiple of Shannon entropy. -/
theorem entropy_characterization (I : (n : ℕ) → (Fin n → ℝ) → ℝ) :
    ((∀ n, ContinuousOn (I n) {p | IsDistribution p}) ∧
      ∀ n (k : Fin n → ℕ) (w : Fin n → ℝ) (p : (i : Fin n) → Fin (k i) → ℝ),
        IsDistribution w → (∀ i, IsDistribution (p i)) →
          I _ (composite w p) = I n w + ∑ i, w i * I (k i) (p i)) ↔
      ∃ c : ℝ, ∀ n (p : Fin n → ℝ), IsDistribution p → I n p = c * entropy p := by
  sorry

/-- 2.4: the Baez–Fritz–Leinster theorem: a functional on measure-preserving maps of finite
probability spaces that vanishes on isomorphisms, is additive under composition, convex-linear
and continuous is a constant multiple of the information loss `H(s) - H(f s)`. -/
theorem exists_eq_mul_infoLoss
    {K : ∀ (Y X : Type) [Fintype Y] [Fintype X], (Y → X) → (Y → ℝ) → ℝ}
    (hiso : ∀ (Y X : Type) [Fintype Y] [Fintype X] (f : Y → X) (s : Y → ℝ),
      f.Bijective → IsDistribution s → K Y X f s = 0)
    (hcomp : ∀ (Y X W : Type) [Fintype Y] [Fintype X] [Fintype W] (f : Y → X) (g : X → W)
      (s : Y → ℝ), IsDistribution s →
        K Y W (g ∘ f) s = K X W g (pushforward f s) + K Y X f s)
    (hconv : ∀ (Y X Y' X' : Type) [Fintype Y] [Fintype X] [Fintype Y'] [Fintype X']
      (f : Y → X) (f' : Y' → X') (s : Y → ℝ) (s' : Y' → ℝ) (t : ℝ),
      IsDistribution s → IsDistribution s' → t ∈ Icc (0 : ℝ) 1 →
        K (Y ⊕ Y') (X ⊕ X') (Sum.map f f') (Sum.elim (t • s) ((1 - t) • s')) =
          t * K Y X f s + (1 - t) * K Y' X' f' s')
    (hcont : ∀ (Y X : Type) [Fintype Y] [Fintype X] (f : Y → X),
      ContinuousOn (fun s ↦ K Y X f s) {s | IsDistribution s}) :
    ∃ c : ℝ, ∀ (Y X : Type) [Fintype Y] [Fintype X] (f : Y → X) (s : Y → ℝ),
      IsDistribution s → K Y X f s = c * (entropy s - entropy (pushforward f s)) := by
  sorry

/-! ## Layer 3: relative entropy -/

/-- 3.1: relative entropy is, up to a constant factor, the only function on dominated pairs that
is measurable in the second argument, permutation-invariant, vanishes on the diagonal and
satisfies the chain rule. -/
theorem exists_eq_mul_relEntropy {I : (n : ℕ) → (Fin n → ℝ) → (Fin n → ℝ) → ℝ}
    (hmeas : ∀ n (p : Fin n → ℝ), IsDistribution p →
      Measurable ({r | IsDominatedPair p r}.domRestrict (I n p)))
    (hperm : ∀ n (σ : Equiv.Perm (Fin n)) (p r : Fin n → ℝ), IsDominatedPair p r →
      I n (p ∘ σ) (r ∘ σ) = I n p r)
    (hvan : ∀ n (p : Fin n → ℝ), IsDistribution p → I n p p = 0)
    (hchain : ∀ n (k : Fin n → ℕ) (w w' : Fin n → ℝ) (p p' : (i : Fin n) → Fin (k i) → ℝ),
      IsDominatedPair w w' → (∀ i, IsDominatedPair (p i) (p' i)) →
        I _ (composite w p) (composite w' p') = I n w w' + ∑ i, w i * I (k i) (p i) (p' i)) :
    ∃ c : ℝ, ∀ n (p r : Fin n → ℝ), IsDominatedPair p r → I n p r = c * relEntropy p r := by
  sorry

/-! ## Layer 4: q-logarithmic entropies and Hill numbers -/

/-- 4.1: for `q ≠ 1`, the symmetric functions with
`I (w ⊗ p) = I w + (∑_{supp w} wᵢ ^ q) I p` are exactly the multiples of the q-logarithmic
entropy. -/
theorem qLogEntropy_characterization {q : ℝ} (hq : q ≠ 1) (I : (n : ℕ) → (Fin n → ℝ) → ℝ) :
    ((∀ n (σ : Equiv.Perm (Fin n)) (p : Fin n → ℝ), IsDistribution p → I n (p ∘ σ) = I n p) ∧
      ∀ n k (w : Fin n → ℝ) (p : Fin k → ℝ), IsDistribution w → IsDistribution p →
        I (n * k) (tensorDist w p) = I n w + supportPowerSum q w * I k p) ↔
      ∃ c : ℝ, ∀ n (p : Fin n → ℝ), IsDistribution p → I n p = c * qLogEntropy q p := by
  sorry

/-- 4.2: for `q ≠ 1`, the permutation-invariant functions on dominated pairs with the
multiplication rule are exactly the multiples of the q-logarithmic relative entropy. -/
theorem qLogRelEntropy_characterization {q : ℝ} (hq : q ≠ 1)
    (I : (n : ℕ) → (Fin n → ℝ) → (Fin n → ℝ) → ℝ) :
    ((∀ n (σ : Equiv.Perm (Fin n)) (p r : Fin n → ℝ), IsDominatedPair p r →
        I n (p ∘ σ) (r ∘ σ) = I n p r) ∧
      ∀ n k (w w' : Fin n → ℝ) (p p' : Fin k → ℝ), IsDominatedPair w w' → IsDominatedPair p p' →
        I (n * k) (tensorDist w p) (tensorDist w' p') =
          I n w w' + (∑ i, if w i = 0 then 0 else w i ^ q * w' i ^ (1 - q)) * I k p p') ↔
      ∃ c : ℝ, ∀ n (p r : Fin n → ℝ), IsDominatedPair p r →
        I n p r = c * qLogRelEntropy q p r := by
  sorry

/-- 4.3: the chain rule for Hill numbers: `D_q (w ∘ (p¹, …, pⁿ))` is `D_q w` times the power
mean of order `1 - q` of the `D_q pⁱ`, weighted by the escort distribution of `w`. -/
theorem hillNumber_composite (q : ℝ) {n : ℕ} {k : Fin n → ℕ} {w : Fin n → ℝ}
    (hw : IsDistribution w) {p : (i : Fin n) → Fin (k i) → ℝ}
    (hp : ∀ i, IsDistribution (p i)) :
    hillNumber q (composite w p) =
      hillNumber q w * powerMean (escort q w) (fun i ↦ hillNumber q (p i)) (1 - q) := by
  sorry

/-- 4.4: for `q > 0`, the Hill number of order `q` is the only positive, continuous, symmetric
effective number that obeys a power-mean chain rule of order `1 - q` for some weighting. -/
theorem hillNumber_characterization {q : ℝ} (hq : 0 < q) (D : (n : ℕ) → (Fin n → ℝ) → ℝ) :
    ((∀ n (p : Fin n → ℝ), IsDistribution p → 0 < D n p) ∧
      (∀ n, ContinuousOn (D n) {p | IsDistribution p}) ∧
      (∀ n (σ : Equiv.Perm (Fin n)) (p : Fin n → ℝ), IsDistribution p → D n (p ∘ σ) = D n p) ∧
      (∀ n, 0 < n → D n (fun _ ↦ (n : ℝ)⁻¹) = n) ∧
      ∀ n, ∃ θ : (Fin n → ℝ) → Fin n → ℝ,
        (∀ w : Fin n → ℝ, IsDistribution w → IsDistribution (θ w)) ∧
        ∀ (w : Fin n → ℝ) (k : Fin n → ℕ) (p : (i : Fin n) → Fin (k i) → ℝ),
          IsDistribution w → (∀ i, IsDistribution (p i)) →
            D _ (composite w p) = D n w * powerMean (θ w) (fun i ↦ D (k i) (p i)) (1 - q)) ↔
      ∀ n (p : Fin n → ℝ), IsDistribution p → D n p = hillNumber q p := by
  sorry

end TauCetiRoadmap.AxiomaticCharacterizationsOfEntropy
