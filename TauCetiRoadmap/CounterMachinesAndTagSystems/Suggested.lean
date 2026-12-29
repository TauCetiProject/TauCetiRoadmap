module

public import Mathlib

/-!
# Counter machines, Post tag systems, and FRACTRAN: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
principal definitions and headline theorems directly over Mathlib's `StateTransition` API, each
with `sorry`. Every definition has a real body.

Headlines left to `README.md` only:
- Uniform halting undecidability over flat `Primcodable` encodings of `2`-tag production tables
  (§1.1) and blank-counter 2-counter Minsky programs (§0.2), as well as the computable decider for
  1-counter Minsky machines (§0.3), await the flat program encodings specified in those sections
  (while fixed-system halting undecidability for 2-counter machines, `2`-tag systems, and cyclic
  tag systems, and uniform halting undecidability for cyclic tag systems and FRACTRAN, are all
  stated below).
- The direct `2`-tag-to-cyclic-tag simulation in §1.2 is specified in `README.md` (with its
  composition `exists_cyclicTag_simulating_minsky2` stated below).
-/

@[expose] public section

namespace TauCetiRoadmap.CounterMachinesAndTagSystems

/-! ## Layer 0: Minsky `k`-counter, 2-counter, and 1-counter machines -/

/-- Instruction set of an `S`-state 2-counter Minsky machine (README 0.1). -/
inductive Minsky2Instr (S : ℕ) : Type
  | inc1 (next : Fin S) : Minsky2Instr S
  | inc2 (next : Fin S) : Minsky2Instr S
  | decJump1 (nextZero nextPos : Fin S) : Minsky2Instr S
  | decJump2 (nextZero nextPos : Fin S) : Minsky2Instr S
  | halt : Minsky2Instr S
  deriving DecidableEq

/-- A 2-counter Minsky program with `S` states (README 0.1). -/
abbrev Minsky2Prog (S : ℕ) := Fin S → Minsky2Instr S

/-- Configuration `(state, c₁, c₂)` of a 2-counter Minsky machine (README 0.1). -/
abbrev Minsky2Config (S : ℕ) := Fin S × ℕ × ℕ

/-- Single step of a 2-counter Minsky machine; `none` denotes halting (README 0.1). -/
def Minsky2Prog.step {S : ℕ} (M : Minsky2Prog S) (cfg : Minsky2Config S) :
    Option (Minsky2Config S) :=
  let (q, c₁, c₂) := cfg
  match M q with
  | .inc1 q' => some (q', c₁ + 1, c₂)
  | .inc2 q' => some (q', c₁, c₂ + 1)
  | .decJump1 q0 qp => if c₁ = 0 then some (q0, 0, c₂) else some (qp, c₁ - 1, c₂)
  | .decJump2 q0 qp => if c₂ = 0 then some (q0, c₁, 0) else some (qp, c₁, c₂ - 1)
  | .halt => none

/-- Instruction set of an `S`-state `k`-counter Minsky machine (README 0.1). -/
inductive MinskyKInstr (k S : ℕ) : Type
  | inc (reg : Fin k) (next : Fin S) : MinskyKInstr k S
  | decJump (reg : Fin k) (nextZero nextPos : Fin S) : MinskyKInstr k S
  | halt : MinskyKInstr k S
  deriving DecidableEq

/-- A `k`-counter Minsky program with `S` states (README 0.1). -/
abbrev MinskyKProg (k S : ℕ) := Fin S → MinskyKInstr k S

/-- Configuration `(state, counters)` of a `k`-counter Minsky machine (README 0.1). -/
abbrev MinskyKConfig (k S : ℕ) := Fin S × (Fin k → ℕ)

/-- Single step of a `k`-counter Minsky machine; `none` denotes halting (README 0.1). -/
def MinskyKProg.step {k S : ℕ} (M : MinskyKProg k S) (cfg : MinskyKConfig k S) :
    Option (MinskyKConfig k S) :=
  let (q, c) := cfg
  match M q with
  | .inc i q' => some (q', Function.update c i (c i + 1))
  | .decJump i q0 qp =>
    if c i = 0 then some (q0, c) else some (qp, Function.update c i (c i - 1))
  | .halt => none

/-- Instruction set of an `S`-state 1-counter Minsky machine (README 0.1). -/
inductive Minsky1Instr (S : ℕ) : Type
  | inc (next : Fin S) : Minsky1Instr S
  | decJump (nextZero nextPos : Fin S) : Minsky1Instr S
  | halt : Minsky1Instr S
  deriving DecidableEq

/-- A 1-counter Minsky program with `S` states (README 0.1). -/
abbrev Minsky1Prog (S : ℕ) := Fin S → Minsky1Instr S

/-- Configuration `(state, counter)` of a 1-counter Minsky machine (README 0.1). -/
abbrev Minsky1Config (S : ℕ) := Fin S × ℕ

/-- Single step of a 1-counter Minsky machine; `none` denotes halting (README 0.1). -/
def Minsky1Prog.step {S : ℕ} (M : Minsky1Prog S) (cfg : Minsky1Config S) :
    Option (Minsky1Config S) :=
  let (q, c) := cfg
  match M q with
  | .inc q' => some (q', c + 1)
  | .decJump q0 qp => if c = 0 then some (q0, 0) else some (qp, c - 1)
  | .halt => none

/-- **Minsky `k`-to-2 counter compression**: every `k`-counter Minsky machine compiles to a
2-counter Minsky machine via prime-power encoding `∏ i, p i ^ c i`, preserving both halting and
the prime-power-encoded final counter values upon halting (README 0.2). -/
theorem exists_minsky2_simulating_minskyK {k S : ℕ} (M : MinskyKProg k S)
    (p : Fin k → ℕ) (hp : ∀ i, Nat.Prime (p i)) (hinj : Function.Injective p) :
    ∃ (S' : ℕ) (M₂ : Minsky2Prog S') (embed : Fin S → Fin S'),
      ∀ (q : Fin S) (c : Fin k → ℕ),
        ((StateTransition.eval M₂.step (embed q, ∏ i : Fin k, p i ^ c i, 0)).Dom ↔
          (StateTransition.eval M.step (q, c)).Dom) ∧
        (∀ (q' : Fin S) (c' : Fin k → ℕ),
          (q', c') ∈ StateTransition.eval M.step (q, c) →
          ∃ q₂' : Fin S',
            (q₂', ∏ i : Fin k, p i ^ c' i, 0) ∈
              StateTransition.eval M₂.step (embed q, ∏ i : Fin k, p i ^ c i, 0)) :=
  sorry

/-- **Minsky 2-counter universality (1961/1967)**: every `Nat.Partrec.Code` is simulated by a
2-counter Minsky machine under `2 ^ n` input encoding, halting with `2 ^ y` in counter 1 and `0`
in counter 2 whenever `y ∈ c.eval n` (README 0.2). -/
theorem exists_minsky2_simulating_partrec (c : Nat.Partrec.Code) :
    ∃ (S : ℕ) (M : Minsky2Prog S) (q0 : Fin S),
      ∀ n : ℕ,
        ((StateTransition.eval M.step (q0, 2 ^ n, 0)).Dom ↔ (c.eval n).Dom) ∧
        (∀ y : ℕ, y ∈ c.eval n →
          ∃ q' : Fin S, (q', 2 ^ y, 0) ∈ StateTransition.eval M.step (q0, 2 ^ n, 0)) :=
  sorry

/-- **Undecidability of 2-counter Minsky halting**: there exists a fixed universal 2-counter
Minsky machine whose halting predicate on `(q0, 2 ^ n, 0)` is uncomputable (README 0.2). -/
theorem exists_minsky2_undecidable :
    ∃ (S : ℕ) (M : Minsky2Prog S) (q0 : Fin S),
      ¬ ComputablePred fun n : ℕ ↦ (StateTransition.eval M.step (q0, 2 ^ n, 0)).Dom :=
  sorry

/-- Explicit polynomial halting horizon for an `S`-state 1-counter Minsky machine started at
counter value `c₀` (README 0.3). -/
def minsky1HaltingBound (S c₀ : ℕ) : ℕ :=
  c₀ * S + S ^ 3 + 3 * S ^ 2 + 2 * S + 1

/-- **Decidability of 1-counter Minsky halting**: halting is equivalent to halting within
`minsky1HaltingBound S c` steps (README 0.3). -/
theorem minsky1_halting_decidable {S : ℕ} (M : Minsky1Prog S) (q : Fin S) (c : ℕ) :
    (StateTransition.eval M.step (q, c)).Dom ↔
      Nonempty (StateTransition.EvalsToInTime M.step (q, c) none (minsky1HaltingBound S c)) :=
  sorry

/-! ## Layer 1: Post `2`-tag systems and cyclic tag systems -/

/-- A Post `d`-tag system over alphabet `Γ` with deletion number `del > 0` (README 1.1). -/
structure TagSystem (Γ : Type*) where
  del : ℕ
  del_pos : 0 < del
  prod : Γ → Option (List Γ)

/-- Single step of a Post tag system: halts (`none`) when `w.length < del` or `prod w[0] = none`
(README 1.1). -/
def TagSystem.step {Γ : Type*} (T : TagSystem Γ) (w : List Γ) : Option (List Γ) :=
  if w.length < T.del then none
  else match w with
    | [] => none
    | a :: _ => (T.prod a).map fun p ↦ w.drop T.del ++ p

/-- **Two-counter `2`-tag universality** (direct two-counter variant of Cocke–Minsky 1964):
every 2-counter Minsky machine compiles to a nonempty finite-alphabet total-production `2`-tag
system with a computable configuration encoding preserving halting and ensuring all reachable
length-1 words consist of erasing symbols (README 1.1). -/
theorem exists_twoTag_simulating_minsky2 {S : ℕ} (M : Minsky2Prog S) :
    ∃ (A : ℕ) (_ : 0 < A) (T : TagSystem (Fin A)) (enc : Minsky2Config S → List (Fin A)),
      T.del = 2 ∧ (∀ a, (T.prod a).isSome) ∧ Computable enc ∧
      (∀ cfg, (StateTransition.eval T.step (enc cfg)).Dom ↔
        (StateTransition.eval M.step cfg).Dom) ∧
      (∀ cfg a, StateTransition.Reaches T.step (enc cfg) [a] → T.prod a = some []) :=
  sorry

/-- **Undecidability of `2`-tag halting**: there exists a fixed nonempty finite-alphabet
total-production `2`-tag system whose halting predicate on initial words is not computable
(README 1.1). -/
theorem exists_twoTag_undecidable :
    ∃ (A : ℕ) (_ : 0 < A) (T : TagSystem (Fin A)),
      T.del = 2 ∧ (∀ a, (T.prod a).isSome) ∧
      ¬ ComputablePred fun w : List (Fin A) ↦ (StateTransition.eval T.step w).Dom :=
  sorry

/-- A binary cyclic tag system with a nonempty list of binary appendants (README 1.2). -/
structure CyclicTagSystem where
  prods : List (List Bool)
  prods_ne : prods ≠ []

/-- Configuration `(phase, word)` of a cyclic tag system (README 1.2). -/
abbrev CyclicTagConfig (C : CyclicTagSystem) := Fin C.prods.length × List Bool

/-- Single step of a binary cyclic tag system; halts on the empty word `[]` (README 1.2). -/
def CyclicTagSystem.step (C : CyclicTagSystem) (cfg : CyclicTagConfig C) :
    Option (CyclicTagConfig C) :=
  let (phase, w) := cfg
  let hlen : 0 < C.prods.length := List.length_pos_of_ne_nil C.prods_ne
  let nextPhase : Fin C.prods.length := ⟨(phase.1 + 1) % C.prods.length, Nat.mod_lt _ hlen⟩
  match w with
  | [] => none
  | false :: rest => some (nextPhase, rest)
  | true :: rest => some (nextPhase, rest ++ C.prods[phase])

/-- **Cyclic tag universality from 2-counter machines** (using Cook's one-hot cyclic tag
construction, 2004, §2.2, with this roadmap's empty-word halting convention and two-counter
composition): every 2-counter Minsky machine compiles to a binary cyclic tag system with a
computable configuration encoding preserving halting (README 1.2). -/
theorem exists_cyclicTag_simulating_minsky2 {S : ℕ} (M : Minsky2Prog S) :
    ∃ (C : CyclicTagSystem) (enc : Minsky2Config S → List Bool),
      Computable enc ∧
      ∀ cfg,
        (StateTransition.eval C.step (⟨0, List.length_pos_of_ne_nil C.prods_ne⟩, enc cfg)).Dom ↔
          (StateTransition.eval M.step cfg).Dom :=
  sorry

/-- **Fixed-system undecidability of cyclic tag halting**: there exists a fixed binary cyclic tag
system whose halting predicate on initial binary words is not computable (README 1.2). -/
theorem exists_cyclicTag_undecidable :
    ∃ C : CyclicTagSystem,
      ¬ ComputablePred fun w : List Bool ↦
        (StateTransition.eval C.step (⟨0, List.length_pos_of_ne_nil C.prods_ne⟩, w)).Dom :=
  sorry

/-- **Uniform undecidability of cyclic tag halting** over nonempty appendant lists and initial
binary words (README 1.2). -/
theorem not_computable_cyclicTag_halts :
    ¬ ComputablePred fun x : List (List Bool) × List Bool ↦
      ∃ h : x.1 ≠ [],
        (StateTransition.eval (CyclicTagSystem.step ⟨x.1, h⟩)
          (⟨0, List.length_pos_of_ne_nil h⟩, x.2)).Dom :=
  sorry

/-! ## Layer 2: Conway's FRACTRAN -/

/-- A FRACTRAN program as an ordered list of `(numerator, denominator)` pairs (README 2.1). -/
abbrev FractranProg := List (ℕ × ℕ)

/-- Every denominator in a FRACTRAN program is positive (README 2.1). -/
def FractranProg.Valid (P : FractranProg) : Prop :=
  ∀ fr ∈ P, 0 < fr.2

/-- Single step of FRACTRAN: apply the first fraction `(p, q)` with `q ∣ n` (README 2.1). -/
def fractranStep (P : FractranProg) (n : ℕ) : Option ℕ :=
  match P.find? fun fr ↦ fr.2 ∣ n with
  | none => none
  | some (p, q) => some (p * (n / q))

/-- Prime assignment for Minsky machine states, distinct from `2` and `3` (README 2.1). -/
structure StatePrimeTable (S : ℕ) where
  prime : Fin S → ℕ
  isPrime : ∀ q, Nat.Prime (prime q)
  injective : Function.Injective prime
  ge_five : ∀ q, 5 ≤ prime q

/-- Conway's prime-power configuration encoding `p_q * 2 ^ c₁ * 3 ^ c₂` (README 2.1). -/
def minskyEnc {S : ℕ} (T : StatePrimeTable S) (cfg : Minsky2Config S) : ℕ :=
  T.prime cfg.1 * 2 ^ cfg.2.1 * 3 ^ cfg.2.2

/-- **Conway's FRACTRAN compilation (1987)**: exact lockstep simulation of any 2-counter Minsky
machine (README 2.1). -/
theorem exists_fractran_simulating_minsky2 {S : ℕ} (M : Minsky2Prog S) (T : StatePrimeTable S) :
    ∃ P : FractranProg, P.Valid ∧
      (∀ cfg, fractranStep P (minskyEnc T cfg) = (M.step cfg).map (minskyEnc T)) ∧
      (∀ cfg, (StateTransition.eval (fractranStep P) (minskyEnc T cfg)).Dom ↔
        (StateTransition.eval M.step cfg).Dom) :=
  sorry

/-- **Undecidability of FRACTRAN halting** (README 2.1). -/
theorem not_computable_fractran_halts :
    ¬ ComputablePred fun x : FractranProg × ℕ ↦ (StateTransition.eval (fractranStep x.1) x.2).Dom :=
  sorry

/-- Conway's 14-fraction prime generator `PRIMEGAME` (1987) (README 2.1). -/
def primegame : FractranProg :=
  [(17, 91), (78, 85), (19, 51), (23, 38), (29, 33), (77, 29), (95, 23),
   (77, 19), (1, 17), (11, 13), (13, 11), (15, 14), (15, 2), (55, 1)]

/-- **Conway's `PRIMEGAME` theorem (1987)**: started from `2`, the positive-step powers of `2`
visited by `primegame` are precisely `2 ^ p` for prime `p` (README 2.1). -/
theorem primegame_generates_primes :
    ∀ n : ℕ,
      (∃ k : ℕ, 0 < k ∧
        (flip Option.bind (fractranStep primegame))^[k] (some 2) = some (2 ^ n)) ↔
      Nat.Prime n :=
  sorry

end TauCetiRoadmap.CounterMachinesAndTagSystems
