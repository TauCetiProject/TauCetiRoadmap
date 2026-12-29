module

public import Mathlib

/-!
# Standard Turing machines, universal machines, and Busy Beaver theory: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
principal definitions and headline theorems against the pinned Mathlib, each with `sorry`. Every
definition has a real body. Every other target, with its API and its Checks, is specified in
`README.md` only.
-/

@[expose] public section

namespace TauCetiRoadmap.TuringMachines

/-! ## Layer 0: standard 5-tuple Turing machines `TM(n, m)`, bisimulation, and macro-bisimulation -/

/-- Total fuel-indexed execution of a deterministic single-step transition `step : α → Option α`;
`none` denotes halting (README Conventions, 0.1). -/
def evalN {α : Type*} (step : α → Option α) : ℕ → α → Option α
  | 0, x => some x
  | k + 1, x => (evalN step k x).bind step

/-- The transition system `step` halts from `x` within `k` steps (README Conventions, 0.1). -/
def HaltsIn {α : Type*} (step : α → Option α) (k : ℕ) (x : α) : Prop :=
  evalN step k x = none

/-- The transition system `step` halts from `x` (README Conventions, 0.1). -/
def Halts {α : Type*} (step : α → Option α) (x : α) : Prop :=
  ∃ k : ℕ, HaltsIn step k x

/-- The transition system `step` runs forever from `x` (README Conventions, 0.1). -/
def Diverges {α : Type*} (step : α → Option α) (x : α) : Prop :=
  ∀ k : ℕ, (evalN step k x).isSome

/-- A standard 5-tuple 1-tape Turing machine over state type `Q` and symbol alphabet `Γ` in Radó /
`bbchallenge` convention: one atomic step writes a symbol, moves `left` or `right`, and enters
either `some q'` or the dedicated halt state `Z` (`none`). Does NOT use Mathlib's Post–Turing
`Turing.TM0` (README Conventions, 0.1). -/
abbrev StdTM (Q Γ : Type*) := Q → Γ → Γ × Turing.Dir × Option Q

/-- Zipper-tape configuration built on Mathlib's `Turing.Tape Γ` (README 0.1). -/
abbrev ZipTapeCfg (Q Γ : Type*) [Inhabited Γ] := Q × Turing.Tape Γ

/-- Single step of a standard Turing machine on Mathlib's `Turing.Tape Γ`; `none` denotes halting
(README 0.1). -/
def StdTM.zipStep {Q Γ : Type*} [Inhabited Γ] (M : StdTM Q Γ) (cfg : ZipTapeCfg Q Γ) :
    Option (ZipTapeCfg Q Γ) :=
  match M cfg.1 cfg.2.head with
  | (_, _, none) => none
  | (sym, dir, some q') => some (q', (cfg.2.write sym).move dir)

/-- Total transition on `Option Q × Turing.Tape Γ` retaining the final tape written on the halting
transition (README 0.1). -/
def StdTM.zipStepWithTape {Q Γ : Type*} [Inhabited Γ] (M : StdTM Q Γ) :
    Option Q × Turing.Tape Γ → Option Q × Turing.Tape Γ
  | (none, tape) => (none, tape)
  | (some q, tape) =>
    let (sym, dir, q') := M q tape.head
    (q', (tape.write sym).move dir)

/-- Textbook `ℤ`-indexed tape configuration `(state, head, tape)` (README 0.1). -/
structure IntTapeCfg (Q Γ : Type*) where
  state : Q
  head : ℤ
  tape : ℤ → Γ

/-- Single step of a standard Turing machine on `IntTapeCfg`; `none` denotes halting (README 0.1). -/
def StdTM.intStep {Q Γ : Type*} (M : StdTM Q Γ) (cfg : IntTapeCfg Q Γ) :
    Option (IntTapeCfg Q Γ) :=
  match M cfg.state (cfg.tape cfg.head) with
  | (_, _, none) => none
  | (sym, dir, some q') =>
    let head' := match dir with | .left => cfg.head - 1 | .right => cfg.head + 1
    some ⟨q', head', Function.update cfg.tape cfg.head sym⟩

/-- Exact step-for-step halting bisimulation between zipper tapes and `ℤ`-indexed tapes on the
blank tape (README 0.1). -/
theorem zipHalts_iff_intHalts {Q Γ : Type*} [Inhabited Γ] (M : StdTM Q Γ) (q₀ : Q) (k : ℕ) :
    HaltsIn M.zipStep k (q₀, default) ↔ HaltsIn M.intStep k ⟨q₀, 0, fun _ ↦ default⟩ :=
  sorry

/-- **General stuttering macro-bisimulation theorem** for deterministic step systems
(README 0.2). -/
theorem halts_iff_of_macroBisim {α β : Type*}
    (step₁ : α → Option α) (step₂ : β → Option β) (enc : β → α)
    (hhalt : ∀ y, step₂ y = none → Halts step₁ (enc y))
    (hstep : ∀ y y', step₂ y = some y' →
      ∃ k : ℕ, 0 < k ∧ evalN step₁ k (enc y) = some (enc y'))
    (y : β) :
    Halts step₁ (enc y) ↔ Halts step₂ y :=
  sorry

/-! ## Layer 1: model equivalences, multi-tape simulation, and Universal Turing Machine -/

/-- Compilation from standard 5-tuple `StdTM` to Mathlib's Post–Turing `Turing.TM0` (README 1.1). -/
theorem exists_tm0_simulating_stdTM {Q Γ : Type*} [Inhabited Q] [Inhabited Γ] (M : StdTM Q Γ) :
    letI : Inhabited (Q ⊕ (Turing.Dir × Q)) := ⟨Sum.inl default⟩
    ∃ M₀ : Turing.TM0.Machine Γ (Q ⊕ (Turing.Dir × Q)),
      ∀ (q : Q) (T : Turing.Tape Γ),
        Halts (Turing.TM0.step M₀) ⟨Sum.inl q, T⟩ ↔ Halts M.zipStep (q, T) :=
  sorry

/-- Compilation from Mathlib's Post–Turing `Turing.TM0` to standard 5-tuple `StdTM` (README 1.1). -/
theorem exists_stdTM_simulating_tm0 {Γ Λ : Type*} [Inhabited Γ] [Inhabited Λ]
    (M₀ : Turing.TM0.Machine Γ Λ) :
    ∃ M : StdTM (Λ ⊕ Λ) Γ,
      ∀ (q : Λ) (T : Turing.Tape Γ),
        Halts M.zipStep (Sum.inl q, T) ↔ Halts (Turing.TM0.step M₀) ⟨q, T⟩ :=
  sorry

/-- A deterministic `k`-tape Turing machine over state type `Q` and alphabet `Γ` (README 1.1). -/
abbrev MultiTapeTM (k : ℕ) (Q Γ : Type*) :=
  Q → (Fin k → Γ) → (Fin k → Γ × Turing.Dir) × Option Q

/-- Configuration of a `k`-tape Turing machine (README 1.1). -/
abbrev MultiTapeCfg (k : ℕ) (Q Γ : Type*) [Inhabited Γ] :=
  Q × (Fin k → Turing.Tape Γ)

/-- Single step of a `k`-tape Turing machine; `none` denotes halting (README 1.1). -/
def MultiTapeTM.step {k : ℕ} {Q Γ : Type*} [Inhabited Γ] (M : MultiTapeTM k Q Γ)
    (cfg : MultiTapeCfg k Q Γ) : Option (MultiTapeCfg k Q Γ) :=
  match M cfg.1 (fun i ↦ (cfg.2 i).head) with
  | (_, none) => none
  | (acts, some q') =>
    some (q', fun i ↦ ((cfg.2 i).write (acts i).1).move (acts i).2)

/-- Total transition of a `k`-tape Turing machine retaining final tapes upon halting
(README 1.1). -/
def MultiTapeTM.stepWithTape {k : ℕ} {Q Γ : Type*} [Inhabited Γ] (M : MultiTapeTM k Q Γ) :
    Option Q × (Fin k → Turing.Tape Γ) → Option Q × (Fin k → Turing.Tape Γ)
  | (none, tapes) => (none, tapes)
  | (some q, tapes) =>
    let (acts, q') := M q (fun i ↦ (tapes i).head)
    (q', fun i ↦ ((tapes i).write (acts i).1).move (acts i).2)

/-- **Multi-tape-to-1-tape simulation (Hartmanis–Stearns 1965)**: every finite `k`-tape Turing
machine compiles to a 1-tape `StdTM` with blank-preserving injective symbol embedding `embed` and
tape-0 projection `proj₀`, preserving halting and final tape-0 contents with quadratic time
overhead (README 1.1). -/
theorem exists_stdTM_simulating_multiTape {k n m : ℕ} (hk : 0 < k) (hn : 0 < n) (hm : 0 < m)
    (M : MultiTapeTM k (Fin n) (Fin m)) :
    letI : Inhabited (Fin m) := ⟨⟨0, hm⟩⟩
    ∃ (n' m' : ℕ) (hn' : 0 < n') (hm' : 0 < m'),
      letI : Inhabited (Fin m') := ⟨⟨0, hm'⟩⟩
      ∃ (M₁ : StdTM (Fin n') (Fin m')) (embed : Fin m → Fin m') (proj₀ : Fin m' → Fin m) (C : ℕ),
        Function.Injective embed ∧ embed ⟨0, hm⟩ = ⟨0, hm'⟩ ∧ proj₀ ⟨0, hm'⟩ = ⟨0, hm⟩ ∧
        (∀ a : Fin m, proj₀ (embed a) = a) ∧
        ∀ (w : List (Fin m)),
          let initTapes : Fin k → Turing.Tape (Fin m) :=
            fun i ↦ if i.1 = 0 then Turing.Tape.mk₁ w else default
          let initK : MultiTapeCfg k (Fin n) (Fin m) := (⟨0, hn⟩, initTapes)
          let init₁ : ZipTapeCfg (Fin n') (Fin m') := (⟨0, hn'⟩, Turing.Tape.mk₁ (w.map embed))
          (Halts M₁.zipStep init₁ ↔ Halts M.step initK) ∧
          (∀ t : ℕ, (M.stepWithTape^[t] (some ⟨0, hn⟩, initTapes)).1 = none →
            ∃ t' ≤ C * (t + w.length + 1) ^ 2,
              (M₁.zipStepWithTape^[t'] (some ⟨0, hn'⟩, init₁.2)).1 = none ∧
              ∀ i : ℤ,
                proj₀ ((M₁.zipStepWithTape^[t'] (some ⟨0, hn'⟩, init₁.2)).2.nth i) =
                  ((M.stepWithTape^[t] (some ⟨0, hn⟩, initTapes)).2 ⟨0, hk⟩).nth i) :=
  sorry

/-- **Turing completeness of `StdTM`**: every `Nat.Partrec.Code` is simulated by a 2-symbol
standard Turing machine on unary input, leaving unary output upon halting (README 1.1). -/
theorem exists_stdTM_simulating_partrec (c : Nat.Partrec.Code) :
    ∃ (n : ℕ) (hn : 0 < n) (M : StdTM (Fin n) Bool),
      ∀ x : ℕ,
        (Halts M.zipStep (⟨0, hn⟩, Turing.Tape.mk₁ (List.replicate x true)) ↔ (c.eval x).Dom) ∧
        (∀ y : ℕ, y ∈ c.eval x →
          ∃ t : ℕ,
            (M.zipStepWithTape^[t] (some ⟨0, hn⟩, Turing.Tape.mk₁ (List.replicate x true))).1 = none ∧
            Set.ncard {i : ℤ |
              (M.zipStepWithTape^[t] (some ⟨0, hn⟩, Turing.Tape.mk₁ (List.replicate x true))).2.nth i =
                true} = y) :=
  sorry

/-- **Universal 2-symbol standard Turing machine (Turing 1936)**: a single fixed 2-symbol `StdTM`
simulates every `Nat.Partrec.Code` and input via a computable binary tape encoding (README 1.2). -/
theorem exists_universal_stdTM :
    ∃ (n_U : ℕ) (hn : 0 < n_U) (U : StdTM (Fin n_U) Bool)
      (enc : Nat.Partrec.Code → ℕ → List Bool),
      Computable₂ enc ∧
      ∀ (c : Nat.Partrec.Code) (x : ℕ),
        Halts U.zipStep (⟨0, hn⟩, Turing.Tape.mk₁ (enc c x)) ↔ (c.eval x).Dom :=
  sorry

/-! ## Layer 2: Busy Beaver theory, Radó's uncomputability theorem, and theory independence -/

/-- **Maximum steps function `BB(n, m)`** (Radó's `S(n, m)`): maximum exact halting step count
over all `n`-state, `m`-symbol standard Turing machines started on the blank tape, with the halting
transition counted as 1 step (README 2.1). -/
noncomputable def busyBeaverSteps (n m : ℕ) : ℕ :=
  if h : 0 < n ∧ 0 < m then
    letI : Inhabited (Fin m) := ⟨⟨0, h.2⟩⟩
    sSup {t : ℕ | ∃ M : StdTM (Fin n) (Fin m),
      HaltsIn M.zipStep t (⟨0, h.1⟩, default) ∧
      ∀ s < t, ¬ HaltsIn M.zipStep s (⟨0, h.1⟩, default)}
  else 0

/-- **Maximum non-blank score function `Σ(n, m)`**: maximum number of non-zero symbols left on the
tape upon halting over all `n`-state, `m`-symbol standard Turing machines (README 2.1). -/
noncomputable def busyBeaverMarks (n m : ℕ) : ℕ :=
  if h : 0 < n ∧ 0 < m then
    letI : Inhabited (Fin m) := ⟨⟨0, h.2⟩⟩
    sSup {c : ℕ | ∃ (M : StdTM (Fin n) (Fin m)) (t : ℕ),
      (M.zipStepWithTape^[t] (some ⟨0, h.1⟩, default)).1 = none ∧
      Set.ncard {i : ℤ |
        (M.zipStepWithTape^[t] (some ⟨0, h.1⟩, default)).2.nth i ≠ (⟨0, h.2⟩ : Fin m)} = c}
  else 0

/-- **Maximum space function `BB_space(n, m)`** (`bbchallenge` / Ben-Amram convention): maximum
number of distinct tape cells read at steps `0, …, t - 1` prior to halting (excluding the cell
stepped onto during the final halting transition) (README Conventions, 2.1). -/
noncomputable def busyBeaverSpace (n m : ℕ) : ℕ :=
  if h : 0 < n ∧ 0 < m then
    let blank : Fin m := ⟨0, h.2⟩
    let init : IntTapeCfg (Fin n) (Fin m) := ⟨⟨0, h.1⟩, 0, fun _ ↦ blank⟩
    sSup {c : ℕ | ∃ (M : StdTM (Fin n) (Fin m)) (t : ℕ),
      HaltsIn M.intStep t init ∧
      (∀ s < t, ¬ HaltsIn M.intStep s init) ∧
      Set.ncard {i : ℤ | ∃ s < t, ∃ cfg, evalN M.intStep s init = some cfg ∧ cfg.head = i} = c}
  else 0

/-- Ordering and strict growth of the Busy Beaver functions (README 2.1). -/
theorem busyBeaver_ordering_and_mono {n m : ℕ} (hn : 0 < n) (hm : 0 < m) :
    busyBeaverMarks n m ≤ busyBeaverSpace n m ∧
    busyBeaverSpace n m ≤ busyBeaverSteps n m ∧
    busyBeaverMarks n m ≤ busyBeaverMarks (n + 1) m ∧
    busyBeaverSpace n m ≤ busyBeaverSpace (n + 1) m ∧
    busyBeaverSteps n m < busyBeaverSteps (n + 1) m :=
  sorry

/-- **Radó's Busy Beaver domination theorem (1962)**: `Σ(n, 2)`, `BB_space(n, 2)`, and `BB(n, 2)`
eventually dominate every total computable function `f : ℕ → ℕ` (README 2.2). -/
theorem rado_busyBeaver_dominates_computable {f : ℕ → ℕ} (hf : Computable f) :
    ∃ N : ℕ, ∀ n ≥ N,
      f n < busyBeaverMarks n 2 ∧ f n < busyBeaverSpace n 2 ∧ f n < busyBeaverSteps n 2 :=
  sorry

/-- **Radó's uncomputability theorem (1962)**: `BB(n, 2)`, `BB_space(n, 2)`, and `Σ(n, 2)` are
uncomputable (README 2.2). -/
theorem not_computable_busyBeaver :
    ¬ Computable (fun n : ℕ ↦ busyBeaverSteps n 2) ∧
    ¬ Computable (fun n : ℕ ↦ busyBeaverSpace n 2) ∧
    ¬ Computable (fun n : ℕ ↦ busyBeaverMarks n 2) :=
  sorry

/-- **Formal theory independence of `BB(n)`**: every `Π⁰₁`-sound recursively enumerable theory
(in particular every consistent r.e. extension of `PA`) hits a threshold `N_T` beyond which it can
prove no upper bound `BB(n) ≤ B` (README 2.2). -/
theorem exists_bb_unprovable_upper_bound (provesBound : ℕ → ℕ → Prop)
    (hre : REPred fun p : ℕ × ℕ ↦ provesBound p.1 p.2)
    (hsound : ∀ n B, provesBound n B → busyBeaverSteps n 2 ≤ B) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ B : ℕ, ¬ provesBound n B :=
  sorry

end TauCetiRoadmap.TuringMachines
