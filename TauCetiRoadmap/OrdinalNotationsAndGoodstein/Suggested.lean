import Mathlib

/-!
# Ordinal notations and Goodstein sequences: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's targets
against the pinned Mathlib, with the five definitions they need, every theorem with `sorry`
and every definition with a real body. Every headline theorem of the README is statable at
the pins and is stated here.

Ordinals below `ε₀` are Mathlib's Cantor normal form notations `ONote` (normal form `ONote.NF`,
order through `ONote.repr`), with Mathlib's `ONote.fundamentalSequence`, whose convention is
`ω ^ (β + 1) [n] = ω ^ β * (n + 1)` and `ω ^ λ [n] = ω ^ (λ[n])`, and Mathlib's fast-growing
hierarchy `ONote.fastGrowing`. The Hardy functions below use the same fundamental sequences.
-/

open Ordinal ONote

namespace TauCetiRoadmap.OrdinalNotationsAndGoodstein

/-! ## Layer 1: Hereditary base notation -/

/-- 1.1 The hereditary base-`b` notation of `n`, as an ordinal notation. For `b ≤ 1` it is the
finite notation `n`. For `b ≥ 2` it is `0` at `n = 0` and otherwise `ω ^ e * q + t`, where
`b ^ k` is the largest power of `b` not exceeding `n`, `q = n / b ^ k`, and `e`, `t` are the
notations of `k` and `n % b ^ k`. -/
def hereditaryNote (b : ℕ) : ℕ → ONote
  | 0 => 0
  | n + 1 =>
    if hb : b ≤ 1 then ONote.ofNat (n + 1)
    else
      let k := Nat.log b (n + 1)
      ONote.oadd (hereditaryNote b k) ((n + 1) / b ^ k).toPNat'
        (hereditaryNote b ((n + 1) % b ^ k))
decreasing_by
  · exact Nat.log_lt_self b (Nat.succ_ne_zero n)
  · exact lt_of_lt_of_le (Nat.mod_lt _ (pow_pos (by omega) _))
      (Nat.pow_log_le_self b (Nat.succ_ne_zero n))

/-- 1.1 Evaluation of a notation at the natural number `b`: every `ω` is replaced by `b`, so
`ω ^ e * q + t` evaluates to `b ^ (value of e) * q + (value of t)`. -/
def noteEval (b : ℕ) : ONote → ℕ
  | ONote.zero => 0
  | ONote.oadd e q t => b ^ noteEval b e * (q : ℕ) + noteEval b t

/-- 1.1 The hereditary notation of `n` is in Cantor normal form, for every `b`. -/
theorem nf_hereditaryNote (b n : ℕ) : (hereditaryNote b n).NF := by
  sorry

/-- 1.1 Evaluating the hereditary base-`b` notation of `n` at `b` gives back `n`, for every
`b`. -/
theorem noteEval_hereditaryNote (b n : ℕ) : noteEval b (hereditaryNote b n) = n := by
  sorry

/-- 1.2 For `2 ≤ b ≤ c`, the hereditary base-`c` notation of the base change of `n` from `b` to
`c` is the hereditary base-`b` notation of `n`: the notation does not see the base. -/
theorem hereditaryNote_noteEval_of_le {b c : ℕ} (hb : 2 ≤ b) (hbc : b ≤ c) (n : ℕ) :
    hereditaryNote c (noteEval c (hereditaryNote b n)) = hereditaryNote b n := by
  sorry

/-- 1.3 For every `b`, `n ↦ hereditaryNote b n` is strictly increasing for the order of the
ordinals denoted. -/
theorem hereditaryNote_lt_hereditaryNote_iff (b : ℕ) {m n : ℕ} :
    hereditaryNote b m < hereditaryNote b n ↔ m < n := by
  sorry

/-! ## Layer 2: The Hardy hierarchy along Mathlib's fundamental sequences -/

/-- 2.1 The Hardy hierarchy along Mathlib's fundamental sequences:
`H_0 n = n`, `H_(α + 1) n = H_α (n + 1)`, and `H_λ n = H_(λ[n]) n` for a limit `λ`, where
`λ[n]` is `ONote.fundamentalSequence`. The recursion follows that of `ONote.fastGrowing`. -/
def hardy : ONote → ℕ → ℕ
  | o =>
    match fundamentalSequence o, fundamentalSequence_has_prop o with
    | Sum.inl none, _ => fun n => n
    | Sum.inl (some a), h =>
      have : a < o := by rw [lt_def, h.1]; apply Order.lt_succ
      fun n => hardy a (n + 1)
    | Sum.inr g, h => fun n =>
      have : g n < o := (h.2.1 n).2.1
      hardy (g n) n
  termination_by o => o

/-- 2.1 Additivity: for notations `α`, `β` in normal form such that `ω ^ e` divides `α` when
`β = ω ^ e * k + t` (no term of `α` is absorbed by `β`), `H_(α + β) = H_α ∘ H_β`. -/
theorem hardy_add (α β : ONote) [α.NF] [β.NF]
    (hαβ : ∀ e k t, β = ONote.oadd e k t → ω ^ e.repr ∣ α.repr) :
    hardy (α + β) = hardy α ∘ hardy β := by
  sorry

/-- 2.2 Every Hardy function along a notation in normal form is strictly increasing. -/
theorem hardy_strictMono (α : ONote) [α.NF] : StrictMono (hardy α) := by
  sorry

/-- 2.3 At finite exponents the Hardy function of `ω ^ k` is Mathlib's fast-growing function
shifted by one: `H_(ω ^ k) n + 1 = F_k (n + 1)`. -/
theorem hardy_omega_opow_natCast (k n : ℕ) :
    hardy (ONote.oadd (ONote.ofNat k) 1 0) n + 1 = fastGrowing (ONote.ofNat k) (n + 1) := by
  sorry

/-- 2.3 Mathlib's fast-growing function at `α` is bounded by the Hardy function at `ω ^ α`. -/
theorem fastGrowing_le_hardy (α : ONote) [α.NF] (n : ℕ) :
    fastGrowing α n ≤ hardy (ONote.oadd α 1 0) n := by
  sorry

/-! ## Layer 3: Goodstein sequences -/

/-- 3.1 The Goodstein sequence with base schedule `f` started at `m`: term `0` is `m`, and term
`i + 1` is obtained from term `i` by writing it in hereditary base `f i`, replacing the base by
`f (i + 1)`, and subtracting one (in `ℕ`, so that `0` stays `0`). The classical sequence has
`f i = i + 2`. -/
def goodstein (f : ℕ → ℕ) (m : ℕ) : ℕ → ℕ
  | 0 => m
  | i + 1 => noteEval (f (i + 1)) (hereditaryNote (f i) (goodstein f m i)) - 1

/-- 3.1 Goodstein's theorem for every non-decreasing base schedule: the sequence is `0` from
some term on. -/
theorem goodstein_eventually_zero (f : ℕ → ℕ) (hf : Monotone f) (m : ℕ) :
    ∃ k, ∀ i, k ≤ i → goodstein f m i = 0 := by
  sorry

/-- 3.2 One Goodstein step leaves the Hardy value unchanged: for `b ≥ 2` and `n ≥ 1`, with
`n'` the base change of `n` from `b` to `b + 1` minus one,
`H_(note_b n) b = H_(note_(b+1) n') (b + 1)`. -/
theorem hardy_goodstein_step {b n : ℕ} (hb : 2 ≤ b) (hn : 1 ≤ n) :
    hardy (hereditaryNote b n) b =
      hardy (hereditaryNote (b + 1) (noteEval (b + 1) (hereditaryNote b n) - 1)) (b + 1) := by
  sorry

/-- 3.3 Cichoń's length formula: started in base `k ≥ 2`, the Goodstein sequence of `m`
is `0` exactly from term `H_(note_k m) k - k` on. -/
theorem goodstein_eq_zero_iff {k : ℕ} (hk : 2 ≤ k) (m i : ℕ) :
    goodstein (fun j => j + k) m i = 0 ↔ hardy (hereditaryNote k m) k - k ≤ i := by
  sorry

/-- 3.4 The weak Goodstein sequence with base schedule `f` started at `m`: term `i + 1` is
obtained from term `i` by writing its digits in base `f i` (`Nat.digits`, no hereditary
rewriting of exponents), reading them in base `f (i + 1)` (`Nat.ofDigits`), and subtracting one
in `ℕ`. -/
def weakGoodstein (f : ℕ → ℕ) (m : ℕ) : ℕ → ℕ
  | 0 => m
  | i + 1 => Nat.ofDigits (f (i + 1)) (Nat.digits (f i) (weakGoodstein f m i)) - 1

/-- 3.4 The weak Goodstein theorem for every non-decreasing base schedule: the sequence is `0`
from some term on. -/
theorem weakGoodstein_eventually_zero (f : ℕ → ℕ) (hf : Monotone f) (m : ℕ) :
    ∃ k, ∀ i, k ≤ i → weakGoodstein f m i = 0 := by
  sorry

end TauCetiRoadmap.OrdinalNotationsAndGoodstein
