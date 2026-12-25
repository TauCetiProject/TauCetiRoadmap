module

import Mathlib.Analysis.Complex.Exponential
import Mathlib.NumberTheory.NumberField.Basic

/-!
# Pressure laws and tagged packets, part X: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need.

Stated here: *the digit supply* (README 3.9(e), (f) and (f′)). For every chip system, every number
field `K` and every `H > 0`, every focus mode digitizes at `(H, charge H (4·#𝒞))` and the wide
mode at `(H, charge H (4·(#𝒞)^[K : ℚ]))` (`digitizes_focus`, `digitizes_wide`); hence DigitSupply
holds for every number field (`digitSupply`). To state them, the file defines chip systems
(`IsChipSystem`, README 3.9(a)), the cost of digits (`charge`, README 3.9(e)), and the modes,
admissible elements, active embeddings and digit expansions of a number field
(`Mode`, `Mode.Admissible`, `Mode.active`, `Digitizes`). The last four transcribe, clause by
clause, the definitions of PressureLawsAndTaggedPacketsPartV §4.8(b), whose `Suggested.lean`
declares none of them; a roadmap's file imports no other roadmap's file.

Not statable at the pins:

* *The layout supply* (README 3.10(f)): for every `A ≥ 1`, Layouts holds with `C = 10⁶A²`. It lacks
  the designs of a setup with their messages, sensors, centres, goals and target, the condition
  `Good` and the Hartley cubes `Cube` (PressureLawsAndTaggedPackets §§1.10, 2.9 and 2.10), on which
  layouts and their thirteen clauses of validity are built (PressureLawsAndTaggedPacketsPartV
  §4.8(c)); stating them would be a long encoding of those READMEs, not a carrier of the pinned
  libraries.
* *The gate step* (README 4.11(a)–(c′)): the prism statement, Local, DigitSupply and Layouts give a
  constant `C ≥ 1` with `Engines(P, C)` for every number field `F`, every scene with tripods and
  every setup `P` over it with the pressure laws, and all four premises hold, with
  `C = 10⁶·e^(2·10⁶)` for the grid chip system. It lacks setups, desks, the pressure laws `Laws`
  and engines (PressureLawsAndTaggedPackets §§1.9, 2.5 and 2.10), the prism statement
  (PressureLawsAndTaggedPacketsPartIII §3.7), the layer structures of Local
  (PressureLawsAndTaggedPacketsPartIII §4.10), scenes
  with tripods (PressureLawsAndTaggedPacketsPartV §2.3) and the premises named above.
* *Tests read the world* (README 1.3(d) and 1.4(d)): a signal is paid at depth `d` exactly when
  every coordinate of it hits at depth `d` on every label of the world, and a map is frozen for the
  hue of a decoder exactly when it is quiet. They lack worlds with `Hit` and `Quiet`
  (PressureLawsAndTaggedPackets §1.5), the ring of two-sided ghost sequences
  (PressureLawsAndTaggedPackets §1.4), radios and
  their germ stages with ports, points and hues (PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and
  3.6), and the layer structures of PressureLawsAndTaggedPacketsPartIII §4.10.
* The theorems of Layer 2 (the console supply 2.7(g), the seed gate 2.8(a) and the perturbation
  gate 2.8(b)) lack, besides these carriers, desks, stations, steps and consoles
  (PressureLawsAndTaggedPacketsPartV §§3.6–3.7).

No weakened or bounded substitute is stated in their place. The arithmetic lemmas of README 3.9
and 3.10(a)–(e) (chip systems exist, the grid, the geometric bound, units, mixing weights, signed
binary cells, parcels, approximation in Hartley coordinates) are targets of the README, not
headline theorems.
-/

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartX

/-! ## Layer 3: the digit supply and the layout supply -/

/-- The cost of digits (README 3.9(e)): `charge H N = 1 + (H + 1)·N·(H + 2)`. -/
def charge (H : ℝ) (N : ℕ) : ℝ := 1 + (H + 1) * N * (H + 2)

/-- A chip system (README 3.9(a)): a map `bucket : ℝ → ℂ → 𝒞` into a finite set `𝒞` such that
two complex numbers of absolute value at most `e^w` in one bucket at `w` lie within `e^(w − 1)` of
each other. -/
def IsChipSystem {𝒞 : Type*} (bucket : ℝ → ℂ → 𝒞) : Prop :=
  ∀ (w : ℝ) (x y : ℂ), ‖x‖ ≤ Real.exp w → ‖y‖ ≤ Real.exp w → bucket w x = bucket w y →
    ‖x - y‖ ≤ Real.exp (w - 1)

/-- The readout modes of a number field `K` (PressureLawsAndTaggedPacketsPartV §4.8(b)): the wide
mode, and the focus mode at each ring map `σ : K →+* ℂ`. -/
inductive Mode (K : Type*) [Field K] where
  /-- The wide mode: integral elements, every embedding active. -/
  | wide : Mode K
  /-- The focus mode at `σ`: elements of `O_K[1/2]`, only `σ` active. -/
  | focus (σ : K →+* ℂ) : Mode K

/-- Admissible elements of a mode (PressureLawsAndTaggedPacketsPartV §4.8(b)): the algebraic
integers of `K` in the wide mode, and the elements of `O_K[1/2]` (some `2^k·x` integral) in a
focus mode. -/
def Mode.Admissible {K : Type*} [Field K] : Mode K → K → Prop
  | .wide, x => IsIntegral ℤ x
  | .focus _, x => ∃ k : ℕ, IsIntegral ℤ ((2 : K) ^ k * x)

/-- The active embeddings of a mode (PressureLawsAndTaggedPacketsPartV §4.8(b)): every ring map
`K →+* ℂ` in the wide mode, and `σ` alone in the focus mode at `σ`. -/
def Mode.active {K : Type*} [Field K] : Mode K → Set (K →+* ℂ)
  | .wide => Set.univ
  | .focus σ => {σ}

/-- A mode `z` digitizes at `(H, D)` (PressureLawsAndTaggedPacketsPartV §4.8(b)): for every real
`w` and finite `S ⊆ K` there are finitely many bits `bit i : K → Bool`, admissible coefficients
`c i` and costs `κ i ≥ 0` such that `Σ_i c_i·bit_i(x) = x` for every admissible `x ∈ S` with
`|σ′ x| ≤ e^w` at the active `σ′`, `Σ_i e^(−κ_i) ≤ 1`, and
`Σ_i |σ′(c_i)|·e^(H κ_i) ≤ e^(D + w)` at every active `σ′`. -/
def Digitizes {K : Type*} [Field K] (z : Mode K) (H D : ℝ) : Prop :=
  ∀ (w : ℝ) (S : Finset K), ∃ (n : ℕ) (bit : Fin n → K → Bool) (c : Fin n → K) (κ : Fin n → ℝ),
    (∀ i, z.Admissible (c i)) ∧ (∀ i, 0 ≤ κ i) ∧
    (∀ x ∈ S, z.Admissible x → (∀ σ ∈ z.active, ‖σ x‖ ≤ Real.exp w) →
      ∑ i, (if bit i x then c i else 0) = x) ∧
    ∑ i, Real.exp (-κ i) ≤ 1 ∧
    ∀ σ ∈ z.active, ∑ i, ‖σ (c i)‖ * Real.exp (H * κ i) ≤ Real.exp (D + w)

/-- **The digit supply in a focus mode** (README 3.9(e) and (f′)). For a chip system with bucket
set `𝒞`, a number field `K`, `H > 0` and a ring map `σ : K →+* ℂ`, the focus mode at `σ` digitizes
at `(H, charge H (4·#𝒞))`: peel successive approximations through the buckets of `σ(x)`, made
exact on the finite set by a zero flag and a target flag. -/
theorem digitizes_focus {𝒞 : Type*} [Fintype 𝒞] {bucket : ℝ → ℂ → 𝒞}
    (hbucket : IsChipSystem bucket) {K : Type*} [Field K] [NumberField K] {H : ℝ} (hH : 0 < H)
    (σ : K →+* ℂ) :
    Digitizes (Mode.focus σ) H (charge H (4 * Fintype.card 𝒞)) := sorry

/-- **The digit supply in the wide mode** (README 3.9(e) and (f′)). For a chip system with bucket
set `𝒞`, a number field `K` and `H > 0`, the wide mode digitizes at
`(H, charge H (4·(#𝒞)^[K : ℚ]))`, the chips being two flags and one bucket for each of the
`[K : ℚ]` embeddings `K →+* ℂ`. -/
theorem digitizes_wide {𝒞 : Type*} [Fintype 𝒞] {bucket : ℝ → ℂ → 𝒞}
    (hbucket : IsChipSystem bucket) (K : Type*) [Field K] [NumberField K] {H : ℝ} (hH : 0 < H) :
    Digitizes (Mode.wide : Mode K) H (charge H (4 * Fintype.card 𝒞 ^ Module.finrank ℚ K)) :=
  sorry

/-- **DigitSupply, for every number field** (README 3.9(f)). For every `H ≥ 1` there is `D ≥ 1`
such that every number field `K` digitizes at `(H, D)` in every focus mode and at some `(H, D′)`
with `D′ ≥ 1` in the wide mode. This is DigitSupply of PressureLawsAndTaggedPacketsPartV §4.8(b),
which asks it only of the fields Galois over `ℚ` and totally complex; one may take
`D = charge H (4·#𝒞)` for any chip system. As in DigitSupply, the number fields range over
`K : Type`; every number field has a model there. -/
theorem digitSupply :
    ∀ H : ℝ, 1 ≤ H → ∃ D : ℝ, 1 ≤ D ∧ ∀ (K : Type) [Field K] [NumberField K],
      (∀ σ : K →+* ℂ, Digitizes (Mode.focus σ) H D) ∧
        ∃ D' : ℝ, 1 ≤ D' ∧ Digitizes (Mode.wide : Mode K) H D' := sorry

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartX
