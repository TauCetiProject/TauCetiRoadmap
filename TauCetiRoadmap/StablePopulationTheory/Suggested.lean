import Mathlib

/-!
# Stable population theory: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states its headline
results against the pinned Mathlib and Tau Ceti, each with `sorry`, and the definitions they
need, each with a real body.

The headlines are the discrete Euler–Lotka equation and the location of its complex roots
(`existsUnique_eulerLotka_root`, `eulerLotka_root_compare`, `eulerLotka_complex_roots`), the
renewal theorem for renewal sequences (`tendsto_renewalSeq`), the discrete Lotka theorem in every
period (`tendsto_lotka`), and, for Leslie matrices, the characteristic polynomial
(`charpoly_leslie`), the peripheral spectrum (`leslie_peripheral_spectrum`), the reproductive
value (`reproductiveValue_vecMul_leslie`), the period criterion (`period_leslie`), the renewal
equation of the births (`leslie_births_renewal`) and the asymptotics of every Leslie population
(`tendsto_leslie_pow_mulVec`).

Ages are natural numbers. A net maternity is a sequence `k : ℕ → ℝ` with `k 0 = 0`; `k s` is the
expected number of daughters produced at age `s ≥ 1`. The Leslie matrix with fertilities `f` and
survival probabilities `s`, both indexed by the age class `0, 1, …`, has `f j` in its first row and
`s j` at the position `(j + 1, j)`.
-/

noncomputable section

open Filter Topology Matrix Polynomial
open scoped ENNReal NNReal

namespace TauCetiRoadmap.StablePopulationTheory

/-! ## Layer 1: The discrete Euler–Lotka equation -/

/-- 1.1 The **discrete Euler–Lotka equation** has at most one positive root, and it has one as
soon as the transform `∑ k s z⁻ˢ` converges at some `z > 0` to a value at least one. -/
theorem existsUnique_eulerLotka_root {k : ℕ → ℝ} (hk : ∀ s, 0 ≤ k s) (hk0 : k 0 = 0)
    (hz : ∃ z > 0, ∃ c ≥ 1, HasSum (fun s => k s * (z ^ s)⁻¹) c) :
    ∃! ρ : ℝ, 0 < ρ ∧ HasSum (fun s => k s * (ρ ^ s)⁻¹) 1 := by
  sorry

/-- 1.2 For a summable net maternity, the Euler–Lotka root and the net reproductive number
`R₀ = ∑ k s` lie on the same side of one, and when some age `s ≥ 2` is fertile and `R₀ ≠ 1` the
root lies strictly between one and `R₀`. -/
theorem eulerLotka_root_compare {k : ℕ → ℝ} (hk : ∀ s, 0 ≤ k s) (hk0 : k 0 = 0)
    (hR : Summable k) {ρ : ℝ} (hρ : 0 < ρ) (hEL : HasSum (fun s => k s * (ρ ^ s)⁻¹) 1) :
    (1 < ρ ↔ 1 < ∑' s, k s) ∧ (ρ = 1 ↔ ∑' s, k s = 1) ∧
      ((∃ s, 2 ≤ s ∧ 0 < k s) →
        (1 < ∑' s, k s → ρ < ∑' s, k s) ∧ (∑' s, k s < 1 → ∑' s, k s < ρ)) := by
  sorry

/-- 1.3 The complex roots of the Euler–Lotka equation lie in the closed disc of radius `ρ`; those
on its boundary circle are exactly the `z` with `z ^ d = ρ ^ d`, where `d` is the gcd of the
fertile ages; and each such `z` is a root. -/
theorem eulerLotka_complex_roots {k : ℕ → ℝ} (hk : ∀ s, 0 ≤ k s) (hk0 : k 0 = 0) {ρ : ℝ}
    (hρ : 0 < ρ) (hEL : HasSum (fun s => k s * (ρ ^ s)⁻¹) 1) :
    (∀ z : ℂ, HasSum (fun s => (k s : ℂ) * (z ^ s)⁻¹) 1 →
        ‖z‖ ≤ ρ ∧ (‖z‖ = ρ ↔ z ^ Nat.setGcd {s | 0 < k s} = (ρ : ℂ) ^ Nat.setGcd {s | 0 < k s})) ∧
      ∀ z : ℂ, z ^ Nat.setGcd {s | 0 < k s} = (ρ : ℂ) ^ Nat.setGcd {s | 0 < k s} →
        HasSum (fun s => (k s : ℂ) * (z ^ s)⁻¹) 1 := by
  sorry

/-! ## Layer 2: Renewal sequences and the discrete Lotka theorem -/

/-- 2.1 The **renewal sequence** of `p : ℕ → ℝ`: `u 0 = 1` and
`u (n + 1) = ∑_{1 ≤ s ≤ n + 1} p s * u (n + 1 - s)`. -/
def renewalSeq (p : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => ∑ s : Fin (n + 1), p (s + 1) * renewalSeq p (n - s)
decreasing_by omega

/-- 2.1 The **renewal theorem for renewal sequences**. For a probability
law `p` on the positive integers with gcd of support `d` and mean `μ ∈ (0, ∞]`, the renewal
sequence lies in `[0, 1]`, vanishes off the multiples of `d`, and `u (d n) → d / μ`, read as
zero for infinite mean. -/
theorem tendsto_renewalSeq {p : ℕ → ℝ} (hp : ∀ s, 0 ≤ p s) (hp0 : p 0 = 0)
    (hsum : HasSum p 1) :
    (∀ n, 0 ≤ renewalSeq p n ∧ renewalSeq p n ≤ 1) ∧
      (∀ n, ¬ Nat.setGcd {s | 0 < p s} ∣ n → renewalSeq p n = 0) ∧
      Tendsto (fun n => renewalSeq p (Nat.setGcd {s | 0 < p s} * n)) atTop
        (𝓝 (Nat.setGcd {s | 0 < p s} *
          (∑' s : ℕ, (s : ℝ≥0∞) * ENNReal.ofReal (p s))⁻¹.toReal)) := by
  sorry

/-- 2.2 The **discrete Lotka theorem**. Let `b` solve the renewal equation
`b t = g t + ∑_{1 ≤ s ≤ t} k s * b (t - s)`, let `ρ > 0` be an Euler–Lotka root, `d` the gcd of
the fertile ages, `μ = ∑ s k s ρ⁻ˢ ∈ (0, ∞]` and `r = 1 / μ` (zero for `μ = ∞`). If
`∑ g j ρ⁻ʲ` converges absolutely (in `ℝ`, the same as `Summable`), then `ρ⁻ᵗ b t` is
asymptotic to `d r ∑_{j ≤ t, d ∣ t - j} g j ρ⁻ʲ`, and for `d = 1` it converges to
`r ∑ g j ρ⁻ʲ`. -/
theorem tendsto_lotka {k g b : ℕ → ℝ} (hk : ∀ s, 0 ≤ k s) (hk0 : k 0 = 0) {ρ : ℝ}
    (hρ : 0 < ρ) (hEL : HasSum (fun s => k s * (ρ ^ s)⁻¹) 1)
    (hg : Summable (fun j => g j * (ρ ^ j)⁻¹))
    (hb : ∀ t, b t = g t + ∑ s ∈ Finset.Icc 1 t, k s * b (t - s)) :
    Tendsto (fun t : ℕ => (ρ ^ t)⁻¹ * b t -
        Nat.setGcd {s | 0 < k s} *
          (∑' s : ℕ, (s : ℝ≥0∞) * ENNReal.ofReal (k s * (ρ ^ s)⁻¹))⁻¹.toReal *
          ∑ j ∈ (Finset.range (t + 1)).filter (fun j => Nat.setGcd {s | 0 < k s} ∣ t - j),
            g j * (ρ ^ j)⁻¹) atTop (𝓝 0) ∧
      (Nat.setGcd {s | 0 < k s} = 1 →
        Tendsto (fun t : ℕ => (ρ ^ t)⁻¹ * b t) atTop
          (𝓝 ((∑' s : ℕ, (s : ℝ≥0∞) * ENNReal.ofReal (k s * (ρ ^ s)⁻¹))⁻¹.toReal *
            ∑' j, g j * (ρ ^ j)⁻¹))) := by
  sorry

/-! ## Layer 3: Leslie matrices -/

/-- 3.1 The **Leslie matrix** of size `n` with fertilities `f` and survival probabilities `s`:
`f j` in the first row, `s j` at the position `(j + 1, j)`, zero elsewhere. -/
def leslie (n : ℕ) (f s : ℕ → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j =>
    (if (i : ℕ) = 0 then f j else 0) + (if (i : ℕ) = (j : ℕ) + 1 then s j else 0)

/-- 3.1 The **survivorship** to age `a`: `ℓ a = s 0 * s 1 * ⋯ * s (a - 1)`, with `ℓ 0 = 1`. -/
def survivorship (s : ℕ → ℝ) (a : ℕ) : ℝ :=
  ∏ m ∈ Finset.range a, s m

/-- 3.1 The **net maternity** of the Leslie matrix of size `n`: at age `a` with `1 ≤ a ≤ n` it is
`f (a - 1) * ℓ (a - 1)`, the daughters produced in the step out of age class `a - 1`; it is zero
at age `0` and beyond `n`. -/
def leslieMaternity (n : ℕ) (f s : ℕ → ℝ) (a : ℕ) : ℝ :=
  if 0 < a ∧ a ≤ n then f (a - 1) * survivorship s (a - 1) else 0

/-- 3.1 The **characteristic polynomial of a Leslie matrix**:
`det (X - L) = Xⁿ - ∑_{a < n} f a ℓ a X^(n - 1 - a)`. -/
theorem charpoly_leslie (n : ℕ) (f s : ℕ → ℝ) :
    (leslie n f s).charpoly =
      X ^ n - ∑ a ∈ Finset.range n, C (f a * survivorship s a) * X ^ (n - 1 - a) := by
  sorry

/-- 3.2 The **peripheral spectrum of a Leslie matrix**. With nonnegative rates and `ρ > 0` a root of
the Euler–Lotka equation, `ρ` is an eigenvalue
with eigenvector `ℓ i ρ⁻ⁱ`; every complex eigenvalue has modulus at most `ρ`; the eigenvalues of
modulus `ρ` are exactly the `μ` with `μ ^ d = ρ ^ d`, `d` the gcd of the support of the net
maternity; and each of them is a simple root of the characteristic polynomial. No irreducibility
is assumed. -/
theorem leslie_peripheral_spectrum {n : ℕ} {f s : ℕ → ℝ} (hf : ∀ a < n, 0 ≤ f a)
    (hs : ∀ a, a + 1 < n → 0 ≤ s a) {ρ : ℝ} (hρ : 0 < ρ)
    (hEL : ∑ a ∈ Finset.range n, f a * survivorship s a * (ρ ^ (a + 1))⁻¹ = 1) :
    leslie n f s *ᵥ (fun i : Fin n => survivorship s i * (ρ ^ (i : ℕ))⁻¹) =
        ρ • (fun i : Fin n => survivorship s i * (ρ ^ (i : ℕ))⁻¹) ∧
      (∀ μ ∈ spectrum ℂ ((leslie n f s).map ((↑) : ℝ → ℂ)), ‖μ‖ ≤ ρ) ∧
      (∀ μ : ℂ, (μ ∈ spectrum ℂ ((leslie n f s).map ((↑) : ℝ → ℂ)) ∧ ‖μ‖ = ρ) ↔
        μ ^ Nat.setGcd {a | 0 < leslieMaternity n f s a} =
          (ρ : ℂ) ^ Nat.setGcd {a | 0 < leslieMaternity n f s a}) ∧
      ∀ μ : ℂ, μ ^ Nat.setGcd {a | 0 < leslieMaternity n f s a} =
          (ρ : ℂ) ^ Nat.setGcd {a | 0 < leslieMaternity n f s a} →
        ((leslie n f s).map ((↑) : ℝ → ℂ)).charpoly.rootMultiplicity μ = 1 := by
  sorry

/-- 3.3 **Fisher's reproductive value** of age class `i` at the rate `ρ`: the discounted expected
future daughters of an individual now in class `i`,
`v i = ∑_{i ≤ j < n} f j (s i ⋯ s (j - 1)) ρ^(-(j - i + 1))`. -/
def reproductiveValue (n : ℕ) (f s : ℕ → ℝ) (ρ : ℝ) (i : ℕ) : ℝ :=
  ∑ j ∈ Finset.Ico i n, f j * (∏ m ∈ Finset.Ico i j, s m) * (ρ ^ (j - i + 1))⁻¹

/-- 3.3 At a real root `ρ` of the Euler–Lotka equation the reproductive value is a left
eigenvector of the Leslie matrix for `ρ` with `v 0 = 1`; its pairing with the stable vector
`ℓ i ρ⁻ⁱ` is `∑ (a + 1) f a ℓ a ρ^(-(a + 1))`, the mean age of childbearing discounted at the rate
`ρ` when the rates are nonnegative and `ρ > 0`; and the total reproductive value of every
population grows exactly by the factor `ρ` per step. -/
theorem reproductiveValue_vecMul_leslie {n : ℕ} (f s : ℕ → ℝ) {ρ : ℝ}
    (hEL : ∑ a ∈ Finset.range n, f a * survivorship s a * (ρ ^ (a + 1))⁻¹ = 1) :
    (fun i : Fin n => reproductiveValue n f s ρ i) ᵥ* leslie n f s =
        ρ • (fun i : Fin n => reproductiveValue n f s ρ i) ∧
      reproductiveValue n f s ρ 0 = 1 ∧
      (fun i : Fin n => reproductiveValue n f s ρ i) ⬝ᵥ
          (fun i : Fin n => survivorship s i * (ρ ^ (i : ℕ))⁻¹) =
        ∑ a ∈ Finset.range n, ((a : ℝ) + 1) * f a * survivorship s a * (ρ ^ (a + 1))⁻¹ ∧
      ∀ (x : Fin n → ℝ) (t : ℕ),
        (fun i : Fin n => reproductiveValue n f s ρ i) ⬝ᵥ (leslie n f s ^ t *ᵥ x) =
          ρ ^ t * ((fun i : Fin n => reproductiveValue n f s ρ i) ⬝ᵥ x) := by
  sorry

section PeriodCopy

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- 3.4 The period of the index `i` of a real square matrix: the gcd of the `k ≥ 1` with
`0 < (A ^ k) i i`, and `0` when there is no such `k` (copied verbatim from
PeriodicNonnegativeMatrices §1.1). -/
def period (A : Matrix n n ℝ) (i : n) : ℕ :=
  Nat.setGcd {k : ℕ | 0 < k ∧ 0 < (A ^ k) i i}

end PeriodCopy

/-- 3.4 The **period of a Leslie matrix**. With positive survival probabilities, nonnegative
fertilities and a fertile last class, the Leslie matrix is irreducible, every index has period
`gcd {a ∈ [1, n] | f (a - 1) > 0}`, and the matrix is primitive exactly when this gcd is one. -/
theorem period_leslie {n : ℕ} (hn : 0 < n) {f s : ℕ → ℝ} (hf : ∀ a < n, 0 ≤ f a)
    (hs : ∀ a, a + 1 < n → 0 < s a) (hlast : 0 < f (n - 1)) :
    (leslie n f s).IsIrreducible ∧
      (∀ i, period (leslie n f s) i = Nat.setGcd {a | 0 < a ∧ a ≤ n ∧ 0 < f (a - 1)}) ∧
      ((leslie n f s).IsPrimitive ↔ Nat.setGcd {a | 0 < a ∧ a ≤ n ∧ 0 < f (a - 1)} = 1) := by
  sorry

/-- 3.5 The **forcing of a Leslie population**: the births at time `t ≥ 1` to the individuals
present at time `0` in the classes `a ≥ 1`, and the newborns `x 0` at time `0`. -/
def leslieForcing (n : ℕ) (f s : ℕ → ℝ) (x : Fin n → ℝ) (t : ℕ) : ℝ :=
  if t = 0 then ∑ a : Fin n, if (a : ℕ) = 0 then x a else 0
  else ∑ a : Fin n, if (a : ℕ) ≠ 0 ∧ (a : ℕ) + t ≤ n then
    x a * (∏ m ∈ Finset.Ico (a : ℕ) (a + t - 1), s m) * f (a + t - 1) else 0

/-- 3.5 The **births of a Leslie population solve a renewal equation**: the newborns
`b t = (Lᵗ x) 0` satisfy `b t = g t + ∑_{1 ≤ a ≤ t} k a b (t - a)` with the net maternity `k` and
the forcing `g`; the class-`i` population at time `t ≥ i` is `ℓ i b (t - i)`; and the transform of
the forcing at an Euler–Lotka root is the total reproductive value of `x`. -/
theorem leslie_births_renewal {n : ℕ} (hn : 0 < n) (f s : ℕ → ℝ) (x : Fin n → ℝ) :
    (∀ t, (leslie n f s ^ t *ᵥ x) ⟨0, hn⟩ = leslieForcing n f s x t +
        ∑ a ∈ Finset.Icc 1 t, leslieMaternity n f s a * (leslie n f s ^ (t - a) *ᵥ x) ⟨0, hn⟩) ∧
      (∀ (i : Fin n) (t : ℕ), (i : ℕ) ≤ t →
        (leslie n f s ^ t *ᵥ x) i = survivorship s i * (leslie n f s ^ (t - i) *ᵥ x) ⟨0, hn⟩) ∧
      ∀ ρ : ℝ, ∑ a ∈ Finset.range n, f a * survivorship s a * (ρ ^ (a + 1))⁻¹ = 1 →
        HasSum (fun t => leslieForcing n f s x t * (ρ ^ t)⁻¹)
          ((fun i : Fin n => reproductiveValue n f s ρ i) ⬝ᵥ x) := by
  sorry

/-- 3.6 **Asymptotics of every Leslie population.** With nonnegative rates, `ρ > 0` a root of the
Euler–Lotka equation, `d` the gcd of the support of
the net maternity, `g` the forcing of 3.5 and `μ = ∑ (a + 1) f a ℓ a ρ^(-(a + 1))`, the
class-`i` population satisfies
`ρ⁻ᵗ (Lᵗ x) i - ℓ i ρ⁻ⁱ (d / μ) ∑_{j < n, j ≡ t - i (mod d)} g j ρ⁻ʲ → 0`. For `d = 1`,
`ρ⁻ᵗ Lᵗ x → ((v ⬝ x) / μ) w` with `w i = ℓ i ρ⁻ⁱ` and `v` the reproductive value. No
irreducibility is assumed. -/
theorem tendsto_leslie_pow_mulVec {n : ℕ} {f s : ℕ → ℝ} (hf : ∀ a < n, 0 ≤ f a)
    (hs : ∀ a, a + 1 < n → 0 ≤ s a) {ρ : ℝ} (hρ : 0 < ρ)
    (hEL : ∑ a ∈ Finset.range n, f a * survivorship s a * (ρ ^ (a + 1))⁻¹ = 1)
    (x : Fin n → ℝ) :
    (∀ i : Fin n, Tendsto (fun t : ℕ => (ρ ^ t)⁻¹ * (leslie n f s ^ t *ᵥ x) i -
        survivorship s i * (ρ ^ (i : ℕ))⁻¹ *
          (Nat.setGcd {a | 0 < leslieMaternity n f s a} /
            ∑ a ∈ Finset.range n, ((a : ℝ) + 1) * f a * survivorship s a * (ρ ^ (a + 1))⁻¹) *
          ∑ j ∈ (Finset.range n).filter (fun j : ℕ => ((j : ℤ) ≡ (t : ℤ) - ((i : ℕ) : ℤ)
              [ZMOD (Nat.setGcd {a | 0 < leslieMaternity n f s a} : ℤ)])),
            leslieForcing n f s x j * (ρ ^ j)⁻¹) atTop (𝓝 0)) ∧
      (Nat.setGcd {a | 0 < leslieMaternity n f s a} = 1 →
        Tendsto (fun t : ℕ => (ρ ^ t)⁻¹ • (leslie n f s ^ t *ᵥ x)) atTop
          (𝓝 ((((fun i : Fin n => reproductiveValue n f s ρ i) ⬝ᵥ x) /
              ∑ a ∈ Finset.range n, ((a : ℝ) + 1) * f a * survivorship s a * (ρ ^ (a + 1))⁻¹) •
            fun i : Fin n => survivorship s i * (ρ ^ (i : ℕ))⁻¹))) := by
  sorry

end TauCetiRoadmap.StablePopulationTheory
