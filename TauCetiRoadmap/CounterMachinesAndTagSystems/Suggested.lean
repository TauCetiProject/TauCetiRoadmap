module

public import Mathlib

/-!
# Counter machines, Post tag systems, and FRACTRAN: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
principal definitions and headline theorems against the pinned Mathlib, each with `sorry`. Every
definition has a real body. Every other target, with its API and its Checks, is specified in
`README.md` only.
-/

@[expose] public section

namespace TauCetiRoadmap.CounterMachinesAndTagSystems

/-! ## Shared fuel-indexed execution semantics -/

/-- Fuel-indexed execution of a deterministic step function (README Conventions). -/
def evalN {α : Type*} (step : α → Option α) : ℕ → α → Option α
  | 0, x => some x
  | k + 1, x => (evalN step k x).bind step

/-- Halting within `k` steps (README Conventions). -/
def HaltsIn {α : Type*} (step : α → Option α) (k : ℕ) (x : α) : Prop :=
  evalN step k x = none

/-- Halting in finitely many steps (README Conventions). -/
def Halts {α : Type*} (step : α → Option α) (x : α) : Prop :=
  ∃ k : ℕ, HaltsIn step k x

/-- Eternal divergence (README Conventions). -/
def Diverges {α : Type*} (step : α → Option α) (x : α) : Prop :=
  ∀ k : ℕ, (evalN step k x).isSome

/-! ## Layer 0: Minsky `k`-counter, 2-counter, and 1-counter machines -/

/-- Instructions of an `S`-state `k`-counter Minsky machine (README 0.1). -/
inductive MinskyKInstr (k S : ℕ) : Type
  | inc (reg : Fin k) (next : Fin S) : MinskyKInstr k S
  | decJump (reg : Fin k) (nextZero nextPos : Fin S) : MinskyKInstr k S
  | halt : MinskyKInstr k S

/-- A `k`-counter Minsky machine program on `Fin S` (README 0.1). -/
abbrev MinskyKProg (k S : ℕ) := Fin S → MinskyKInstr k S

/-- Configuration `(state, counters)` of a `k`-counter Minsky machine (README 0.1). -/
abbrev MinskyKConfig (k S : ℕ) := Fin S × (Fin k → ℕ)

/-- Single step of a `k`-counter Minsky machine; `none` denotes halting (README 0.1). -/
def MinskyKProg.step {k S : ℕ} (M : MinskyKProg k S) (cfg : MinskyKConfig k S) :
    Option (MinskyKConfig k S) :=
  match M cfg.1 with
  | .inc i q' => some (q', Function.update cfg.2 i (cfg.2 i + 1))
  | .decJump i q0 qp =>
    match cfg.2 i with
    | 0 => some (q0, cfg.2)
    | c + 1 => some (qp, Function.update cfg.2 i c)
  | .halt => none

/-- Instructions of an `S`-state 2-counter Minsky machine (README 0.1). -/
inductive Minsky2Instr (S : ℕ) : Type
  | inc1 (next : Fin S) : Minsky2Instr S
  | inc2 (next : Fin S) : Minsky2Instr S
  | decJump1 (nextZero nextPos : Fin S) : Minsky2Instr S
  | decJump2 (nextZero nextPos : Fin S) : Minsky2Instr S
  | halt : Minsky2Instr S

/-- A 2-counter Minsky machine program on `Fin S` (README 0.1). -/
abbrev Minsky2Prog (S : ℕ) := Fin S → Minsky2Instr S

/-- Configuration `(state, c₁, c₂)` of a 2-counter Minsky machine (README 0.1). -/
abbrev Minsky2Config (S : ℕ) := Fin S × ℕ × ℕ

/-- Single step of a 2-counter Minsky machine; `none` denotes halting (README 0.1). -/
def Minsky2Prog.step {S : ℕ} (M : Minsky2Prog S) (cfg : Minsky2Config S) :
    Option (Minsky2Config S) :=
  match M cfg.1 with
  | .inc1 q' => some (q', cfg.2.1 + 1, cfg.2.2)
  | .inc2 q' => some (q', cfg.2.1, cfg.2.2 + 1)
  | .decJump1 q0 qp =>
    match cfg.2.1 with
    | 0 => some (q0, 0, cfg.2.2)
    | c1 + 1 => some (qp, c1, cfg.2.2)
  | .decJump2 q0 qp =>
    match cfg.2.2 with
    | 0 => some (q0, cfg.2.1, 0)
    | c2 + 1 => some (qp, cfg.2.1, c2)
  | .halt => none

/-- Instructions of an `S`-state 1-counter Minsky machine (README 0.1). -/
inductive Minsky1Instr (S : ℕ) : Type
  | inc (next : Fin S) : Minsky1Instr S
  | decJump (nextZero nextPos : Fin S) : Minsky1Instr S
  | halt : Minsky1Instr S

/-- A 1-counter Minsky machine program on `Fin S` (README 0.1). -/
abbrev Minsky1Prog (S : ℕ) := Fin S → Minsky1Instr S

/-- Configuration `(state, c)` of a 1-counter Minsky machine (README 0.1). -/
abbrev Minsky1Config (S : ℕ) := Fin S × ℕ

/-- Single step of a 1-counter Minsky machine; `none` denotes halting (README 0.1). -/
def Minsky1Prog.step {S : ℕ} (M : Minsky1Prog S) (cfg : Minsky1Config S) :
    Option (Minsky1Config S) :=
  match M cfg.1 with
  | .inc q' => some (q', cfg.2 + 1)
  | .decJump q0 qp =>
    match cfg.2 with
    | 0 => some (q0, 0)
    | c + 1 => some (qp, c)
  | .halt => none

/-- **Minsky `k`-to-2 compression**: every `k`-counter machine compiles to a 2-counter machine
using prime-power encoding `∏ i, p i ^ c i`, preserving halting and final counter values
(README 0.2). -/
theorem exists_minsky2_simulating_minskyK {k S : ℕ} (M : MinskyKProg k S)
    (p : Fin k → ℕ) (hp : ∀ i, Nat.Prime (p i)) (hinj : Function.Injective p) :
    ∃ (S' : ℕ) (M₂ : Minsky2Prog S') (embed : Fin S → Fin S'),
      ∀ (q : Fin S) (c : Fin k → ℕ),
        (Halts M₂.step (embed q, ∏ i : Fin k, p i ^ c i, 0) ↔ Halts M.step (q, c)) ∧
        ∀ (t : ℕ) (q' : Fin S) (c' : Fin k → ℕ),
          evalN M.step t (q, c) = some (q', c') → M.step (q', c') = none →
          ∃ t' : ℕ,
            evalN M₂.step t' (embed q, ∏ i : Fin k, p i ^ c i, 0) =
              some (embed q', ∏ i : Fin k, p i ^ c' i, 0) ∧
            M₂.step (embed q', ∏ i : Fin k, p i ^ c' i, 0) = none :=
  sorry

/-- **Minsky universality (1961, 1967)**: every `Nat.Partrec.Code` is simulated by a 2-counter
Minsky machine under `2 ^ n` input/output encoding (README 0.2). -/
theorem exists_minsky2_simulating_partrec (c : Nat.Partrec.Code) :
    ∃ (S : ℕ) (M : Minsky2Prog S) (q0 : Fin S),
      ∀ n : ℕ,
        (Halts M.step (q0, 2 ^ n, 0) ↔ (c.eval n).Dom) ∧
        ∀ y : ℕ, y ∈ c.eval n →
          ∃ (t : ℕ) (qf : Fin S),
            evalN M.step t (q0, 2 ^ n, 0) = some (qf, 2 ^ y, 0) ∧
            M.step (qf, 2 ^ y, 0) = none :=
  sorry

/-- Explicit polynomial halting horizon for `S`-state 1-counter Minsky machines (README 0.3). -/
def minsky1HaltingBound (S c₀ : ℕ) : ℕ :=
  c₀ * S + S ^ 3 + 3 * S ^ 2 + 2 * S + 1

/-- **1-counter decidability contrast**: every `S`-state 1-counter Minsky machine halts from
`(q, c)` iff it halts within `minsky1HaltingBound S c` steps (README 0.3). -/
theorem minsky1_halting_decidable {S : ℕ} (M : Minsky1Prog S) (q : Fin S) (c : ℕ) :
    Halts M.step (q, c) ↔ HaltsIn M.step (minsky1HaltingBound S c) (q, c) :=
  sorry

/-! ## Layer 1: Post `2`-tag systems and cyclic tag systems -/

/-- A Post `d`-tag system over alphabet `Γ` (README 1.1). -/
structure TagSystem (Γ : Type*) where
  del : ℕ
  del_pos : 0 < del
  prod : Γ → Option (List Γ)

/-- Single step of a Post tag system; halts when `w.length < del` or `prod` returns `none`
(README 1.1). -/
def TagSystem.step {Γ : Type*} (T : TagSystem Γ) (w : List Γ) : Option (List Γ) :=
  if w.length < T.del then none
  else
    match w with
    | [] => none
    | a :: _ => (T.prod a).map fun p ↦ w.drop T.del ++ p

/-- **Cocke–Minsky theorem (1964)**: every 2-counter Minsky machine compiles to a finite-alphabet
total-production Post `2`-tag system with a computable configuration encoding preserving halting
(README 1.1). -/
theorem exists_twoTag_simulating_minsky2 {S : ℕ} (M : Minsky2Prog S) :
    ∃ (A : ℕ) (T : TagSystem (Fin A)) (enc : Minsky2Config S → List (Fin A)),
      0 < A ∧ T.del = 2 ∧ (∀ a, (T.prod a).isSome) ∧ Computable enc ∧
      (∀ cfg : Minsky2Config S, Halts T.step (enc cfg) ↔ Halts M.step cfg) ∧
      (∀ cfg k a, evalN T.step k (enc cfg) = some [a] → T.prod a = some []) :=
  sorry

/-- A binary cyclic tag system (Cook 2004) (README 1.2). -/
structure CyclicTagSystem where
  prods : List (List Bool)
  prods_ne : prods ≠ []

/-- Configuration `(phase, word)` of a binary cyclic tag system (README 1.2). -/
abbrev CyclicTagConfig (C : CyclicTagSystem) := Fin C.prods.length × List Bool

/-- Single step of a binary cyclic tag system; halts on the empty word (README 1.2). -/
def CyclicTagSystem.step (C : CyclicTagSystem) (cfg : CyclicTagConfig C) :
    Option (CyclicTagConfig C) :=
  have hpos : 0 < C.prods.length := List.length_pos_of_ne_nil C.prods_ne
  let nextPhase : Fin C.prods.length := ⟨(cfg.1.1 + 1) % C.prods.length, Nat.mod_lt _ hpos⟩
  match cfg.2 with
  | [] => none
  | false :: rest => some (nextPhase, rest)
  | true :: rest => some (nextPhase, rest ++ C.prods[cfg.1])

/-- **Cook's cyclic tag universality theorem (2004)**: every 2-counter Minsky machine compiles to
a binary cyclic tag system with a computable encoding preserving halting (README 1.2). -/
theorem exists_cyclicTag_simulating_minsky2 {S : ℕ} (M : Minsky2Prog S) :
    ∃ (C : CyclicTagSystem) (enc : Minsky2Config S → List Bool),
      Computable enc ∧
      ∀ cfg : Minsky2Config S,
        Halts C.step (⟨0, List.length_pos_of_ne_nil C.prods_ne⟩, enc cfg) ↔ Halts M.step cfg :=
  sorry

/-! ## Layer 2: Conway's FRACTRAN -/

/-- A FRACTRAN program: an ordered list of integer fractions `(p, q)` with `q > 0` (README 2.1). -/
abbrev FractranProg := List (ℕ × ℕ)

/-- Validity of a FRACTRAN program: every denominator is positive (README 2.1). -/
def FractranProg.Valid (P : FractranProg) : Prop :=
  ∀ fr ∈ P, 0 < fr.2

/-- Single step of a FRACTRAN program (README 2.1). -/
def fractranStep : FractranProg → ℕ → Option ℕ
  | [], _ => none
  | (p, q) :: rest, n =>
    if n % q = 0 then some (p * (n / q)) else fractranStep rest n

/-- Assignment of pairwise distinct primes `≥ 5` to `S` Minsky states (README 2.1). -/
structure StatePrimeTable (S : ℕ) where
  prime : Fin S → ℕ
  isPrime : ∀ q, Nat.Prime (prime q)
  geFive : ∀ q, 5 ≤ prime q
  injective : Function.Injective prime

/-- Prime-power encoding `(q, c₁, c₂) ↦ p_q · 2^{c₁} · 3^{c₂}` (README 2.1). -/
def minskyEnc {S : ℕ} (T : StatePrimeTable S) (cfg : Minsky2Config S) : ℕ :=
  T.prime cfg.1 * 2 ^ cfg.2.1 * 3 ^ cfg.2.2

/-- **Minsky-to-FRACTRAN compilation**: exact lockstep simulation (Conway 1972, 1987)
(README 2.1). -/
theorem exists_fractran_simulating_minsky2 {S : ℕ} (M : Minsky2Prog S) (T : StatePrimeTable S) :
    ∃ P : FractranProg, P.Valid ∧
      (∀ cfg : Minsky2Config S,
        fractranStep P (minskyEnc T cfg) = (M.step cfg).map (minskyEnc T)) ∧
      (∀ cfg : Minsky2Config S, Halts (fractranStep P) (minskyEnc T cfg) ↔ Halts M.step cfg) :=
  sorry

/-- Conway's 14-fraction prime-generating FRACTRAN program `PRIMEGAME` (README 2.1). -/
def primegame : FractranProg :=
  [(17, 91), (78, 85), (19, 51), (23, 38), (29, 33), (77, 29), (95, 23),
   (77, 19), (1, 17), (11, 13), (13, 11), (15, 14), (15, 2), (55, 1)]

/-- **Conway's `PRIMEGAME` theorem (1987)**: started at `2`, `primegame` diverges and visits
precisely `2 ^ p` for prime `p` among all positive-step powers of `2` (README 2.1). -/
theorem primegame_generates_primes :
    Diverges (fractranStep primegame) 2 ∧
    ∀ n : ℕ, (∃ k : ℕ, 0 < k ∧ evalN (fractranStep primegame) k 2 = some (2 ^ n)) ↔ Nat.Prime n :=
  sorry

end TauCetiRoadmap.CounterMachinesAndTagSystems
