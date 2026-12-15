import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Set.Function
import Mathlib.Logic.Function.Iterate

/-!
# Finite Collatz parity itineraries and descent certificates

**This file is not the roadmap.** The roadmap is `README.md`. These suggested signatures state
the main targets using Mathlib's finite sets and function iterates. The theorem bodies are left
as `sorry` for implementation in Tau Ceti, and each definition has a body.
-/

namespace TauCetiRoadmap.CollatzFiniteItineraries

/-- The shortcut Collatz map combines the odd step with its following halving. -/
def shortcut (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

/-- The ordinary Collatz map counts each halving as its own step. -/
def ordinary (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else 3 * n + 1

/-- The odd input positions among the first `j` shortcut steps from `x`. -/
def parityPositions (j x : ℕ) : Finset ℕ :=
  (Finset.range j).filter (fun i => (shortcut^[i]) x % 2 = 1)

/-- The number of odd inputs among the first `j` shortcut steps from `x`. -/
def oddCount (j x : ℕ) : ℕ := (parityPositions j x).card

/-- 1.2. Every parity word occurs exactly once in an affine family with odd slope. -/
theorem affine_parity_positions_bijOn (j a b : ℕ) (hb : b % 2 = 1) :
    Set.BijOn (fun q => parityPositions j (a + b * q))
      (↑(Finset.range (2 ^ j)) : Set ℕ)
      (↑(Finset.range j).powerset : Set (Finset ℕ)) := by
  sorry

/-- 2.1. The ordinary time adds one step for each odd input to a shortcut. -/
theorem ordinary_prefix (j x : ℕ) :
    (ordinary^[j + oddCount j x]) x = (shortcut^[j]) x := by
  sorry

/-- 2.2. The integer estimate holds when all shortcut inputs are at least `M`. -/
theorem shortcut_envelope (M j x : ℕ) (h : ∀ i < j, M ≤ (shortcut^[i]) x) :
    (shortcut^[j]) x * (2 ^ j * M ^ oddCount j x) ≤
      x * (3 * M + 1) ^ oddCount j x := by
  sorry

/-- 2.3. The integer ratio and a finite odd-count bound certify a visit below the cutoff. -/
theorem dyadic_cutoff (M p q k x : ℕ)
    (hfactor : 2 * (3 * M + 1) ^ p ≤ 2 ^ q * M ^ p)
    (hsize : x < M * 2 ^ k) (hodd : oddCount (q * k) x ≤ p * k) :
    ∃ i ≤ q * k, (shortcut^[i]) x < M := by
  sorry

/-- 3.1. A nonempty window satisfying the quota certifies strict descent from `x ≥ 500`. -/
theorem positive_window_forces_descent {x k : ℕ} (hx : 500 ≤ x) (hk : 0 < k)
    (hodd : oddCount (1200 * k) x ≤ 756 * k) :
    ∃ i ≤ 1200 * k, (shortcut^[i]) x < x := by
  sorry

/-- 3.2. The finite odd-count certificate gives an ordinary stopping deadline. -/
theorem dyadic_window_hits_one_by {x k : ℕ} (hx : 0 < x)
    (hsize : x < 500 * 2 ^ k) (hodd : oddCount (1200 * k) x ≤ 756 * k) :
    ∃ m ≤ 2400 * k + 258, (ordinary^[m]) x = 1 := by
  sorry

end TauCetiRoadmap.CollatzFiniteItineraries
