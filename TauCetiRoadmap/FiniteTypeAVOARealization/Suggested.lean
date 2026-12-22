import Mathlib

/-!
# Finite type-A VOA realization: target signatures

`README.md` is the specification; this file is not an exhaustive checklist.
`exists_prime_signedRankSequence` is the arithmetic statement of §6.1. The two residue identities
after it are sanity checks of the sign convention of §6.1, not acceptance tests.

The realization theorem of §6.2 (an actual moderately rational VOA whose ordinary-module category
is braided equivalent to `O_(u,v)(sl_N)`) is not statable at the pins: Tau Ceti has formal vertex
algebras and weak modules, but no ordinary-module category with a braided tensor structure and no
affine or lattice VOA carrier.
-/

namespace TauCetiRoadmap.FiniteTypeAVOARealization

/-- README §6.1: a prime `p` in the progression of `v` (modulo `u N`, or `2 u N` for even `N`) and
a signed rank sequence `n` with representatives in `1, …, p - 1`, ending in `N` and `u - N`. -/
theorem exists_prime_signedRankSequence (N u v : ℕ) (hN : 2 ≤ N) (hu : N < u)
    (hv : Nat.Coprime v (u * N)) :
    ∃ p t : ℕ, p.Prime ∧ u + N < p ∧
      Int.ModEq (if Even N then 2 * u * N else u * N) p v ∧
      1 ≤ t ∧ t + 2 ≤ p ∧
      ∃ n : ℕ → ℕ,
        (∀ i, 1 ≤ i → i ≤ t + 1 →
          1 ≤ n i ∧ n i ≤ p - 1 ∧
            Int.ModEq p (n i) ((-1) ^ (t + i + 1) * ((i * u : ℕ) : ℤ))) ∧
        n t = N ∧ n (t + 1) = u - N := by
  sorry

/-- Sanity check of the sign convention of README §6.1: the signed sequence includes both
endpoint ranks.
The prime-progression construction separately supplies positivity and representatives. -/
theorem signed_endpoint_residues (p t u N : ℕ)
    (ht : (t : ZMod p) * (u : ZMod p) = -(N : ZMod p)) :
    (-1 : ZMod p) ^ (t + t + 1) * ((t : ZMod p) * (u : ZMod p)) =
        (N : ZMod p) ∧
    (-1 : ZMod p) ^ (t + (t + 1) + 1) *
        (((t + 1 : ℕ) : ZMod p) * (u : ZMod p)) =
        (u : ZMod p) - (N : ZMod p) := by
  sorry

/-- Sanity check of the sign convention of README §6.1: adjacent signed pair sums satisfy the
two-W congruence.
This identity is in the actual residue ring, including composite moduli. -/
theorem signed_adjacent_pair_sums (p t i u : ℕ) :
    ((-1 : ZMod p) ^ (t + i + 1) * ((i : ZMod p) * (u : ZMod p)) +
      (-1 : ZMod p) ^ (t + (i + 1) + 1) *
        (((i + 1 : ℕ) : ZMod p) * (u : ZMod p))) +
    ((-1 : ZMod p) ^ (t + (i + 1) + 1) *
        (((i + 1 : ℕ) : ZMod p) * (u : ZMod p)) +
      (-1 : ZMod p) ^ (t + (i + 2) + 1) *
        (((i + 2 : ℕ) : ZMod p) * (u : ZMod p))) = 0 := by
  sorry

end TauCetiRoadmap.FiniteTypeAVOARealization
