module

public import Mathlib

/-!
# Prime-detecting sieves: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`, which numbers the milestones as Layer `n.m`. The declarations below state the headline
definitions and theorems against the pinned APIs, so that contributors and reviewers converge on
names and signatures. Discharging all of them finishes neither a layer nor the roadmap. `sorry`
marks goals, not results.

Design choices made explicit here:

* a weight is a `ℕ →₀ ℂ`; the index `0` is excluded from every sum by the definition of
  roughness, so no hypothesis `w 0 = 0` is carried;
* `IsRough z n` means `n ≠ 0` and every prime factor of `n` is at least `z`; it is not Mathlib's
  `Nat.roughNumbersUpTo`, which collects the numbers that are not smooth;
* primes `p < z` for a real `z` are indexed by `Finset.range ⌈z⌉₊`, and integers `n < X` by
  `Finset.range ⌈X⌉₊`;
* uniform bounds quantify their constants before the uniform parameters;
* the hypotheses of Layer 3 are propositions with real bodies about a `ComparisonFamily`, and
  `o(M/log X)` is `Asymptotics.IsLittleO` along the filter of the family;
* the sifted sums of Layer 3 are those of the family's weight `w = a − ρ b`, taken as the
  finitely supported complex weight `weightFinsupp`.
-/

@[expose] public section

noncomputable section

open Filter Topology Asymptotics
open scoped Classical

namespace TauCetiRoadmap.PrimeDetectingSieves

/-! ## Layer 0: sifted sums and combinatorial identities -/

section Layer0

/-- `n` is `z`-rough: `n ≥ 1` and every prime factor of `n` is at least `z` (0.1). -/
def IsRough (z : ℝ) (n : ℕ) : Prop :=
  n ≠ 0 ∧ ∀ p : ℕ, p.Prime → p ∣ n → z ≤ (p : ℝ)

/-- The sifted sum `S(w; d, z)`: the sum of `w m` over the `m` divisible by `d` with `m / d`
`z`-rough (0.1). -/
def siftedSum (w : ℕ →₀ ℂ) (d : ℕ) (z : ℝ) : ℂ :=
  ∑ m ∈ w.support with d ∣ m ∧ IsRough z (m / d), w m

/-- Legendre's identity (0.1): `S(w; d, z) = ∑_{e ∣ P(z)} μ(e) ∑_n w(den)`. -/
theorem siftedSum_eq_sum_moebius (w : ℕ →₀ ℂ) (d : ℕ) (hd : 1 ≤ d) (z : ℝ) :
    siftedSum w d z =
      ∑ e ∈ (∏ p ∈ Finset.range ⌈z⌉₊ with p.Prime, p).divisors,
        (ArithmeticFunction.moebius e : ℂ) * ∑ m ∈ w.support with m ≠ 0 ∧ d * e ∣ m, w m := by
  sorry

/-- Buchstab's identity (0.2): `S(w; d, z₂) = S(w; d, z₁) − ∑_{z₁ ≤ p < z₂} S(w; dp, p)`. -/
theorem siftedSum_buchstab (w : ℕ →₀ ℂ) (d : ℕ) {z₁ z₂ : ℝ} (h : z₁ ≤ z₂) :
    siftedSum w d z₂ = siftedSum w d z₁ -
      ∑ p ∈ (Finset.range ⌈z₂⌉₊).filter (fun p : ℕ => p.Prime ∧ z₁ ≤ (p : ℝ)),
        siftedSum w (d * p) p := by
  sorry

/-- The Möbius function truncated at `z`: `μ_z(n) = μ(n)` for `n ≤ z` and `0` otherwise (0.3). -/
def truncMoebius (z : ℕ) : ArithmeticFunction ℝ :=
  ⟨fun n => if n ≤ z then (ArithmeticFunction.moebius n : ℝ) else 0, by simp⟩

/-- Heath-Brown's identity (0.3). Products and powers are Dirichlet convolutions. -/
theorem heathBrown_identity (K z n : ℕ) (hK : 1 ≤ K) (hn : 1 ≤ n) (hnz : n ≤ z ^ K) :
    ArithmeticFunction.vonMangoldt n =
      ∑ j ∈ Finset.Icc 1 K, (-1 : ℝ) ^ (j - 1) * (K.choose j : ℝ) *
        (truncMoebius z ^ j *
          ((ArithmeticFunction.zeta : ArithmeticFunction ℕ) : ArithmeticFunction ℝ) ^ (j - 1) *
          ArithmeticFunction.log) n := by
  sorry

end Layer0

/-! ## Layer 1: the Buchstab function and rough numbers -/

section Layer1

/-- The Buchstab function `ω` (1.1), built by the method of steps from its delay equation: with
`ω₀ = 0` and `ω_{k+1}(v) = (1 + ∫₁^{v−1} ω_k(t) dt)/v` for `v ≥ 1`, `0` for `v < 1`, the iterate
`ω_k` is `ω` on `(−∞, k + 1)`, and `ω(u) = ω_{⌈u⌉₊}(u)`. -/
def buchstab (u : ℝ) : ℝ :=
  (fun (f : ℝ → ℝ) (v : ℝ) => if v < 1 then 0 else (1 + ∫ t in (1 : ℝ)..(v - 1), f t) / v)^[⌈u⌉₊]
    0 u

/-- The Buchstab function is the unique function `ω : ℝ → ℝ` that vanishes on `(−∞, 1)`, is
continuous on `[1, ∞)` and satisfies `u ω(u) = 1 + ∫₁^{u−1} ω(t) dt` for every `u ≥ 1` (1.1). For
`1 ≤ u ≤ 2` the integral runs backwards over a set where `ω` vanishes almost everywhere. -/
theorem eq_buchstab_iff (ω : ℝ → ℝ) :
    ω = buchstab ↔ (∀ u < 1, ω u = 0) ∧ ContinuousOn ω (Set.Ici 1) ∧
      ∀ u, 1 ≤ u → u * ω u = 1 + ∫ t in (1 : ℝ)..(u - 1), ω t := by
  sorry

/-- `ω(u) ≤ ω(3) = (1 + log 2)/3` for `u ≥ 3` (1.1). -/
theorem buchstab_le_of_three_le {u : ℝ} (hu : 3 ≤ u) : buchstab u ≤ (1 + Real.log 2) / 3 := by
  sorry

/-- `Φ(x, y)`: the number of `1 ≤ n ≤ x` with no prime factor `p ≤ y` (1.2). This is `roughCount`
of ExplicitCharacterSumsAndSieves §6.4, with the same body; that roadmap's `Suggested.lean` does
not export its declarations, so the definition is repeated here. It sifts by `p > y`, unlike
`IsRough`. -/
def roughCount (x z : ℝ) : ℕ :=
  ((Finset.Icc 1 ⌊x⌋₊).filter fun n : ℕ => ∀ p : ℕ, p ∈ n.primeFactors → z < (p : ℝ)).card

/-- `μ_y(u) = ∫₁^u y^{t−u} ω(t) dt` (1.2). -/
def buchstabMu (y u : ℝ) : ℝ :=
  ∫ t in (1 : ℝ)..u, y ^ (t - u) * buchstab t

/-- De Bruijn's estimate (1.2). -/
theorem roughCount_sub_mu_le :
    ∃ C : ℝ, ∀ x y : ℝ, 2 ≤ y → y ≤ x →
      |(roughCount x y : ℝ) - buchstabMu y (Real.log x / Real.log y) * x|
        ≤ C * x / Real.log y ^ 3 := by
  sorry

/-- De Bruijn's asymptotic for rough numbers (1.2). -/
theorem roughCount_asymptotic :
    ∃ C : ℝ, ∀ x y : ℝ, 2 ≤ y → y ≤ x →
      |(roughCount x y : ℝ) - buchstab (Real.log x / Real.log y) * x / Real.log y
          + y / Real.log y| ≤ C * x / Real.log y ^ 2 := by
  sorry

end Layer1

/-! ## Layer 2: Harman's fundamental theorem -/

section Layer2

/-- Removal of a cross-condition (2.1): Type II information `Y` on `𝓜` gives the bound
`3 Y log(2x) + 5 W` for the bilinear sum restricted to `f(m) ≤ g(n)`. -/
theorem bilinear_crossCondition (x Y W : ℝ) (w : ℕ →₀ ℂ) (𝓜 : Finset ℕ) (f g : ℕ → ℕ)
    (hx : 2 ≤ x) (hY : 0 ≤ Y) (hw : ∀ n, w n ≠ 0 → 1 ≤ n ∧ (n : ℝ) ≤ x) (hW : ∀ n, ‖w n‖ ≤ W)
    (h𝓜 : ∀ m ∈ 𝓜, 1 ≤ m)
    (hII : ∀ a b : ℕ → ℂ, (∀ m, ‖a m‖ ≤ 1) → (∀ n, ‖b n‖ ≤ 1) →
      ‖∑ m ∈ 𝓜, ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, a m * b n * w (m * n)‖ ≤ Y)
    (hf : ∀ m, 1 ≤ f m ∧ (f m : ℝ) ≤ 2 * x) (hg : ∀ n, 1 ≤ g n ∧ (g n : ℝ) ≤ 2 * x)
    (a b : ℕ → ℂ) (ha : ∀ m, ‖a m‖ ≤ 1) (hb : ∀ n, ‖b n‖ ≤ 1) :
    ‖∑ m ∈ 𝓜, ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, if f m ≤ g n then a m * b n * w (m * n) else 0‖
      ≤ 3 * Y * Real.log (2 * x) + 5 * W := by
  sorry

/-- Harman's fundamental theorem (2.2). The two long hypotheses are Type I information `Y` on
`{m ≤ U}` and Type II information `Y` on `{m : U < m ≤ V}`. -/
theorem harman_fundamental :
    ∀ (x U V Y W : ℝ) (w : ℕ →₀ ℂ) (K : ℕ) (c : ℕ → ℂ),
      2 ≤ x → 1 ≤ U → U < V → V ≤ x → 0 ≤ Y →
      (∀ n, w n ≠ 0 → 1 ≤ n ∧ (n : ℝ) ≤ x) → (∀ n, ‖w n‖ ≤ W) →
      (∀ a : ℕ → ℂ, (∀ m, ‖a m‖ ≤ 1) →
        ‖∑ m ∈ Finset.Icc 1 ⌊U⌋₊, a m * ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, w (m * n)‖ ≤ Y) →
      (∀ a b : ℕ → ℂ, (∀ m, ‖a m‖ ≤ 1) → (∀ n, ‖b n‖ ≤ 1) →
        ‖∑ m ∈ Finset.Ioc ⌊U⌋₊ ⌊V⌋₊, ∑ n ∈ Finset.Icc 1 ⌊x⌋₊, a m * b n * w (m * n)‖ ≤ Y) →
      1 ≤ K → (∀ r, ‖c r‖ ≤ 1) → (∀ r, c r ≠ 0 → 1 ≤ r ∧ (r : ℝ) ≤ U) →
      (∀ m : ℕ, 1 ≤ m → (m : ℝ) ≤ x → (m.divisors.filter fun r => c r ≠ 0).card ≤ K) →
      ‖∑ r ∈ Finset.Icc 1 ⌊U⌋₊, c r * siftedSum w r (V / U)‖
        ≤ K * (4 * Y * Real.log (2 * x) + 5 * W) := by
  sorry

end Layer2

/-! ## Layer 3: the asymptotic comparison theorem -/

section Layer3

/-- `Λ_ℛ(n)`: the sum of `(log p₁)⋯(log p_ℓ)` over the ordered `ℓ`-tuples of primes with product
`n` and `(log p_j / log X)_j ∈ ℛ` (3.1). -/
def primePatternWeight {ℓ : ℕ} (X : ℝ) (R : Set (Fin ℓ → ℝ)) (n : ℕ) : ℝ :=
  ∑ p ∈ Fintype.piFinset (fun _ : Fin ℓ => n.primeFactors) with
      (∏ j, p j = n) ∧ (fun j => Real.log (p j) / Real.log X) ∈ R,
    ∏ j, Real.log (p j)

/-- The box `ℛ_X(t)` of hypothesis (II), for `ℓ = k + 1`, side `δ` and lower cutoff `η / 4`
(3.1). -/
def patternBox {k : ℕ} (η δ : ℝ) (t : Fin k → ℝ) : Set (Fin (k + 1) → ℝ) :=
  {e | (∀ j : Fin k, t j < e j.castSucc ∧ e j.castSucc ≤ t j + δ) ∧ ∑ j, e j ≤ 1 ∧
    max (η / 4) (1 - ∑ j, t j - (k + 1) * δ) ≤ e (Fin.last k)}

/-- A comparison family (3.1). -/
structure ComparisonFamily (ι : Type*) where
  /-- The filter along which all asymptotic statements are taken. -/
  l : Filter ι
  /-- The scale. -/
  X : ι → ℝ
  /-- The modulus whose prime factors are removed from both sequences. -/
  P : ℕ
  /-- The sequence whose primes are counted. -/
  a : ι → ℕ → ℝ
  /-- The density of `a` relative to the integers below `X` coprime to `P`. -/
  ρ : ι → ℝ
  three_le_X : ∀ i, 3 ≤ X i
  tendsto_X : Tendsto X l atTop
  one_le_P : 1 ≤ P
  a_nonneg : ∀ i n, 0 ≤ a i n
  a_le_one : ∀ i n, a i n ≤ 1
  a_support : ∀ i n, a i n ≠ 0 → 1 ≤ n ∧ (n : ℝ) < X i ∧ n.Coprime P
  ρ_pos : ∀ i, 0 < ρ i
  tendsto_mass : Tendsto (fun i => ρ i * X i / Real.log (X i)) l atTop

namespace ComparisonFamily

variable {ι : Type*} (F : ComparisonFamily ι)

/-- `M = ρ X`. -/
def mass (i : ι) : ℝ := F.ρ i * F.X i

/-- `w = a − ρ b`, with `b` the indicator of the `1 ≤ n < X` coprime to `P`. -/
def weight (i : ι) (n : ℕ) : ℝ :=
  F.a i n - if 1 ≤ n ∧ (n : ℝ) < F.X i ∧ n.Coprime F.P then F.ρ i else 0

/-- The weight `w = a − ρ b` as a finitely supported complex weight, the form in which sifted sums
take it (3.4): it vanishes off `[1, X)`. -/
def weightFinsupp (i : ι) : ℕ →₀ ℂ :=
  Finsupp.onFinset (Finset.range ⌈F.X i⌉₊) (fun n => (F.weight i n : ℂ)) (by
    intro n hn
    by_contra h
    simp only [Finset.mem_range, not_lt, Nat.ceil_le] at h
    apply hn
    have ha : F.a i n = 0 := by
      by_contra ha'
      have := (F.a_support i n ha').2.1
      linarith
    simp only [weight, ha, zero_sub, Complex.ofReal_neg, neg_eq_zero, Complex.ofReal_eq_zero,
      ite_eq_right_iff, and_imp]
    intro _ h2
    linarith)

/-- Hypothesis (S), sparsity at small scales (3.1). -/
def Sparse : Prop :=
  ∃ c > 0, ∃ C : ℝ, ∀ᶠ i in F.l, ∀ Y : ℝ, 1 ≤ Y → Y ≤ F.X i →
    ∑ n ∈ Finset.range ⌈Y⌉₊, F.a i n ≤ C * F.mass i * (Y / F.X i) ^ (c : ℝ)

/-- Hypothesis (I_γ), Type I information of level `γ` (3.1). -/
def TypeI (γ : ℝ) : Prop :=
  ∀ γ' < γ, ∀ A > 0, ∃ C : ℝ, ∀ᶠ i in F.l,
    ∑ q ∈ Finset.Ico 1 ⌈F.X i ^ (γ' : ℝ)⌉₊ with q.Coprime F.P,
      |∑ n ∈ Finset.range ⌈F.X i⌉₊ with q ∣ n, F.a i n
        - F.ρ i * F.P.totient * F.X i / (F.P * q)|
      ≤ C * F.mass i * Real.log (F.X i) ^ (-A : ℝ)

/-- Hypothesis `(II_{α₁,α₂})`, Type II information for prime-factorisation patterns (3.1). Here
`ℓ = k + 1`. -/
def TypeII (α₁ α₂ : ℝ) : Prop :=
  ∀ η > 0, ∀ k : ℕ, 1 ≤ k → (k + 1 : ℝ) ≤ 2 / η → ∀ A > 0, ∃ C : ℝ, ∀ᶠ i in F.l,
    ∀ t : Fin k → ℝ, (∀ j, η / 2 ≤ t j) → ∑ j, t j < 1 - η / 2 →
      (∃ I : Finset (Fin k),
        ∑ j ∈ I, t j ∈ Set.Icc α₁ α₂ ∪ Set.Icc (1 - α₂) (1 - α₁)) →
      |∑ n ∈ Finset.range ⌈F.X i⌉₊, F.weight i n *
          primePatternWeight (F.X i)
            (patternBox η (1 / Real.log (Real.log (F.X i))) t) n|
        ≤ C * F.mass i * Real.log (F.X i) ^ (-A : ℝ)

/-- Type II terms (3.4): for `ℓ ≥ 1` (forced by `j : Fin ℓ`), `η > 0`, `I ⊆ {1, …, ℓ}` and
`j ∈ {1, …, ℓ}`, the sum of `S(w; p₁⋯p_ℓ, p_j)` over the primes `X^η ≤ p₁ ≤ ⋯ ≤ p_ℓ` with
`p₁⋯p_ℓ p_j ≤ X`, `∏_{i∈I} p_i ∈ [X^{β₁}, X^{β₂}]` and `L(log p₁/log X, …) ≥ 0` for every `L ∈ ℒ`
is `o(M/log X)`, where `[β₁, β₂]` is `[θ₁, θ₂]` or `[1 − θ₂, 1 − θ₁]` (Maynard 2019, Lemma 7.3). -/
theorem sum_siftedSum_typeII_isLittleO {γ α₁ α₂ θ₁ θ₂ β₁ β₂ η : ℝ} (h₁ : α₁ < θ₁)
    (h₁₂ : θ₁ < θ₂) (h₂ : θ₂ < α₂) (hγ : 0 < γ) (hη : 0 < η)
    (hβ : (β₁ = θ₁ ∧ β₂ = θ₂) ∨ (β₁ = 1 - θ₂ ∧ β₂ = 1 - θ₁)) (hS : F.Sparse) (hI : F.TypeI γ)
    (hII : F.TypeII α₁ α₂) (ℓ : ℕ) (L : Finset ((Fin ℓ → ℝ) →ᵃ[ℝ] ℝ)) (I : Finset (Fin ℓ))
    (j : Fin ℓ) :
    (fun i => ∑ p ∈ (Fintype.piFinset fun _ : Fin ℓ => Finset.range ⌈F.X i⌉₊).filter
        (fun p : Fin ℓ → ℕ => (∀ k, (p k).Prime ∧ F.X i ^ η ≤ (p k : ℝ)) ∧ Monotone p ∧
          (∏ k, (p k : ℝ)) * p j ≤ F.X i ∧
          (∏ k ∈ I, (p k : ℝ)) ∈ Set.Icc (F.X i ^ β₁) (F.X i ^ β₂) ∧
          ∀ f ∈ L, 0 ≤ f (fun k => Real.log (p k) / Real.log (F.X i))),
        siftedSum (F.weightFinsupp i) (∏ k, p k) (p j))
      =o[F.l] fun i => F.mass i / Real.log (F.X i) := by
  sorry

/-- Sieve asymptotic terms (3.4): if moreover `θ₂ ≤ 1/2`, `2θ₂ ≤ 3θ₁` and `γ > 1 − θ₁`, then with
`θ = θ₂ − θ₁` the sum of `S(w; p₁⋯p_ℓ, X^θ)` over the primes `X^θ ≤ p₁ ≤ ⋯ ≤ p_ℓ` with
`p₁⋯p_ℓ ≤ X^{1−θ₁}` and `L(log p₁/log X, …) ≥ 0` for every `L ∈ ℒ` is `o(M/log X)`; for `ℓ = 0`
it is `S(w; 1, X^θ)` (Maynard 2019, Proposition 6.1). -/
theorem sum_siftedSum_isLittleO {γ α₁ α₂ θ₁ θ₂ : ℝ} (h₁ : α₁ < θ₁) (h₁₂ : θ₁ < θ₂)
    (h₂ : θ₂ < α₂) (hθ₂ : θ₂ ≤ 1 / 2) (hθ : 2 * θ₂ ≤ 3 * θ₁) (hγ : 1 - θ₁ < γ)
    (hS : F.Sparse) (hI : F.TypeI γ) (hII : F.TypeII α₁ α₂) (ℓ : ℕ)
    (L : Finset ((Fin ℓ → ℝ) →ᵃ[ℝ] ℝ)) :
    (fun i => ∑ p ∈ (Fintype.piFinset fun _ : Fin ℓ => Finset.range ⌈F.X i⌉₊).filter
        (fun p : Fin ℓ → ℕ => (∀ k, (p k).Prime ∧ F.X i ^ (θ₂ - θ₁) ≤ (p k : ℝ)) ∧
          Monotone p ∧ (∏ k, (p k : ℝ)) ≤ F.X i ^ (1 - θ₁) ∧
          ∀ f ∈ L, 0 ≤ f (fun k => Real.log (p k) / Real.log (F.X i))),
        siftedSum (F.weightFinsupp i) (∏ k, p k) (F.X i ^ (θ₂ - θ₁)))
      =o[F.l] fun i => F.mass i / Real.log (F.X i) := by
  sorry

/-- The asymptotic comparison theorem for primes (3.5): with Type I level beyond `2/3` and Type II
information on an interval containing `[1/3, 1/2]` in its interior, the primes weighted by `a`
number `(1 + o(1)) M / log X`. -/
theorem sum_primes_asymptotic {γ α₁ α₂ : ℝ} (hγ : 2 / 3 < γ) (hα₁ : α₁ < 1 / 3)
    (hα₂ : 1 / 2 < α₂) (hS : F.Sparse) (hI : F.TypeI γ)
    (hII : F.TypeII α₁ α₂) :
    (fun i => ∑ p ∈ Finset.range ⌈F.X i⌉₊ with p.Prime, F.a i p
        - F.mass i / Real.log (F.X i))
      =o[F.l] fun i => F.mass i / Real.log (F.X i) := by
  sorry

/-- The upper bound of the right order for primes (3.5). -/
theorem sum_primes_le {γ α₁ α₂ θ₁ θ₂ : ℝ} (h₁ : α₁ < θ₁) (h₁₂ : θ₁ < θ₂) (h₂ : θ₂ < α₂)
    (hθ₂ : θ₂ ≤ 1 / 2) (hθ : 2 * θ₂ ≤ 3 * θ₁) (hγ : 1 - θ₁ < γ) (hS : F.Sparse)
    (hI : F.TypeI γ) (hII : F.TypeII α₁ α₂) :
    ∃ C : ℝ, ∀ᶠ i in F.l,
      ∑ p ∈ Finset.range ⌈F.X i⌉₊ with p.Prime, F.a i p
        ≤ C * F.mass i / Real.log (F.X i) := by
  sorry

/-- The lower bound for discarded terms (3.5), for every comparison family. Let `ℓ ≥ 1` and
`η > 0`, let `D ⊆ {u : u_j ≥ η, u₁ + ⋯ + u_ℓ ≤ 1 − η}` be a finite union of closed convex
polytopes, each the solution set of finitely many inequalities `L ≥ 0` with `L` affine, and let
`g` be continuous on `D` with `η ≤ g(u) ≤ 1 − (u₁ + ⋯ + u_ℓ)`, with equality on the right only on
a null set. Then for every `ε > 0`, eventually, every sum of `S(w; p₁⋯p_ℓ, X^{g(u)})` over a set
of prime tuples with `u = (log p_j/log X)_j ∈ D` is at least
`−(∫_D ω((1 − u₁ − ⋯ − u_ℓ)/g(u)) du/(u₁⋯u_ℓ g(u)) + ε) M/log X`. -/
theorem sum_siftedSum_ge_neg_integral {ℓ : ℕ} (hℓ : 1 ≤ ℓ) {η : ℝ} (hη : 0 < η)
    (𝓛 : Finset (Finset ((Fin ℓ → ℝ) →ᵃ[ℝ] ℝ))) (D : Set (Fin ℓ → ℝ))
    (hD : D = ⋃ L ∈ 𝓛, {u | ∀ f ∈ L, 0 ≤ f u})
    (hDη : ∀ u ∈ D, (∀ j, η ≤ u j) ∧ ∑ j, u j ≤ 1 - η) (g : (Fin ℓ → ℝ) → ℝ)
    (hg : ContinuousOn g D) (hgη : ∀ u ∈ D, η ≤ g u) (hg₁ : ∀ u ∈ D, g u ≤ 1 - ∑ j, u j)
    (hg₀ : MeasureTheory.volume {u | u ∈ D ∧ g u = 1 - ∑ j, u j} = 0) :
    ∀ ε > 0, ∀ᶠ i in F.l,
      ∀ T ⊆ (Fintype.piFinset fun _ : Fin ℓ => Finset.range ⌈F.X i⌉₊).filter
          (fun p : Fin ℓ → ℕ =>
            (∀ j, (p j).Prime) ∧ (fun j => Real.log (p j) / Real.log (F.X i)) ∈ D),
        -((∫ u in D, buchstab ((1 - ∑ j, u j) / g u) / ((∏ j, u j) * g u)) + ε) *
            (F.mass i / Real.log (F.X i))
          ≤ ∑ p ∈ T, (siftedSum (F.weightFinsupp i) (∏ j, p j)
              (F.X i ^ g (fun j => Real.log (p j) / Real.log (F.X i)))).re := by
  sorry

end ComparisonFamily

end Layer3

end TauCetiRoadmap.PrimeDetectingSieves
