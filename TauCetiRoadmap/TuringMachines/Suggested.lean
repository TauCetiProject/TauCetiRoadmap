module

public import Mathlib

/-!
# Standard Turing machines, universal machines, and Busy Beaver theory: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
principal definitions and headline theorems directly over Mathlib's `StateTransition` API, each
with `sorry`. Every definition has a real body.

Headlines and supporting lemmas left to `README.md` only:
- Undecidability of standard Turing machine halting (§1.2) awaits the `Primcodable` encoding of
  finite `StdTM` tables defined in §1.2.
- Symmetry invariance (§0.2), the per-machine blank-tape metric bound `marks ≤ space ≤ steps`, and
  the arbitrary-configuration tape bisimulation (§0.1) are supporting lemmas for Layer 2 (whose
  resulting ordering `busyBeaverMarks ≤ busyBeaverSpace ≤ busyBeaverSteps` is stated in
  `busyBeaver_ordering_and_mono`, and whose blank-tape `EvalsToInTime` specialization is stated in
  `zipHalts_iff_intHalts`) rather than separate headline theorems.
-/

@[expose] public section

namespace TauCetiRoadmap.TuringMachines

/-! ## Layer 0: standard 5-tuple Turing machines `TM(n, m)`, bisimulation, and macro-bisimulation -/

/-- A standard 5-tuple 1-tape Turing machine over state type `Q` and symbol alphabet `Γ`: one atomic
step writes a symbol, moves `left` or `right`, and enters either `some q'` or the dedicated halt
state `Z` (`none`). Distinct from Mathlib's Post–Turing `Turing.TM0` (README Conventions, 0.1). -/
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

/-- Single step of a standard Turing machine on `IntTapeCfg`; `none` denotes halting
(README 0.1). -/
def StdTM.intStep {Q Γ : Type*} (M : StdTM Q Γ) (cfg : IntTapeCfg Q Γ) :
    Option (IntTapeCfg Q Γ) :=
  match M cfg.state (cfg.tape cfg.head) with
  | (_, _, none) => none
  | (sym, dir, some q') =>
    let head' := match dir with | .left => cfg.head - 1 | .right => cfg.head + 1
    some ⟨q', head', Function.update cfg.tape cfg.head sym⟩

/-- Blank-tape `EvalsToInTime` specialization of the step-for-step bisimulation between zipper
tapes and `ℤ`-indexed tapes (README 0.1). -/
theorem zipHalts_iff_intHalts {Q Γ : Type*} [Inhabited Γ] (M : StdTM Q Γ) (q₀ : Q) (k : ℕ) :
    Nonempty (StateTransition.EvalsToInTime M.zipStep (q₀, default) none k) ↔
      Nonempty (StateTransition.EvalsToInTime M.intStep ⟨q₀, 0, fun _ ↦ default⟩ none k) :=
  sorry

/-- **Delayed-halting stuttering macro-bisimulation**, extending Mathlib's
`StateTransition.tr_eval_dom` to allow finitely many micro-steps when `step₂ y = none`
(README 0.2). -/
theorem halts_iff_of_macroBisim {α β : Type*}
    (step₁ : α → Option α) (step₂ : β → Option β) (enc : β → α)
    (hhalt : ∀ y, step₂ y = none → (StateTransition.eval step₁ (enc y)).Dom)
    (hstep : ∀ y y', step₂ y = some y' → StateTransition.Reaches₁ step₁ (enc y) (enc y'))
    (y : β) :
    (StateTransition.eval step₁ (enc y)).Dom ↔ (StateTransition.eval step₂ y).Dom :=
  sorry

/-! ## Layer 1: model equivalences, multi-tape simulation, and Universal Turing Machine -/

/-- Compilation from standard 5-tuple `StdTM` to Mathlib's Post–Turing `Turing.TM0` (README 1.1). -/
theorem exists_tm0_simulating_stdTM {Q Γ : Type*} [Inhabited Q] [Inhabited Γ] (M : StdTM Q Γ) :
    ∃ M₀ : Turing.TM0.Machine Γ (Q ⊕ (Turing.Dir × Q)),
      ∀ (q : Q) (T : Turing.Tape Γ),
        (StateTransition.eval (Turing.TM0.step M₀) ⟨Sum.inl q, T⟩).Dom ↔
          (StateTransition.eval M.zipStep (q, T)).Dom :=
  sorry

/-- Compilation from Mathlib's Post–Turing `Turing.TM0` to standard 5-tuple `StdTM` (README 1.1). -/
theorem exists_stdTM_simulating_tm0 {Γ Λ : Type*} [Inhabited Γ] [Inhabited Λ]
    (M₀ : Turing.TM0.Machine Γ Λ) :
    ∃ M : StdTM (Λ ⊕ Λ) Γ,
      ∀ (q : Λ) (T : Turing.Tape Γ),
        (StateTransition.eval M.zipStep (Sum.inl q, T)).Dom ↔
          (StateTransition.eval (Turing.TM0.step M₀) ⟨q, T⟩).Dom :=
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
theorem exists_stdTM_simulating_multiTape {k n m : ℕ} [NeZero k] [NeZero n] [NeZero m]
    (M : MultiTapeTM k (Fin n) (Fin m)) :
    ∃ (n' m' : ℕ) (_ : NeZero n') (_ : NeZero m')
      (M₁ : StdTM (Fin n') (Fin m')) (embed : Fin m → Fin m') (proj₀ : Fin m' → Fin m) (C : ℕ),
      Function.Injective embed ∧ embed 0 = 0 ∧ proj₀ 0 = 0 ∧
      (∀ a : Fin m, proj₀ (embed a) = a) ∧
      ∀ (w : List (Fin m)),
        let initTapes : Fin k → Turing.Tape (Fin m) :=
          fun i ↦ if i.1 = 0 then Turing.Tape.mk₁ w else default
        let initK : MultiTapeCfg k (Fin n) (Fin m) := (0, initTapes)
        let init₁ : ZipTapeCfg (Fin n') (Fin m') := (0, Turing.Tape.mk₁ (w.map embed))
        ((StateTransition.eval M₁.zipStep init₁).Dom ↔
          (StateTransition.eval M.step initK).Dom) ∧
        (∀ t : ℕ, (M.stepWithTape^[t] (some (0 : Fin n), initTapes)).1 = none →
          ∃ t' ≤ C * (t + w.length + 1) ^ 2,
            (M₁.zipStepWithTape^[t'] (some (0 : Fin n'), init₁.2)).1 = none ∧
            ∀ i : ℤ,
              proj₀ ((M₁.zipStepWithTape^[t'] (some (0 : Fin n'), init₁.2)).2.nth i) =
                ((M.stepWithTape^[t] (some (0 : Fin n), initTapes)).2 0).nth i) :=
  sorry

/-- **Turing completeness of `StdTM`**: every `Nat.Partrec.Code` is simulated by a 2-symbol
standard Turing machine on unary input, leaving unary output upon halting (README 1.1). -/
theorem exists_stdTM_simulating_partrec (c : Nat.Partrec.Code) :
    ∃ (n : ℕ) (hn : 0 < n) (M : StdTM (Fin n) Bool),
      ∀ x : ℕ,
        ((StateTransition.eval M.zipStep (⟨0, hn⟩, Turing.Tape.mk₁ (List.replicate x true))).Dom ↔
          (c.eval x).Dom) ∧
        (∀ y : ℕ, y ∈ c.eval x →
          ∃ t : ℕ,
            (M.zipStepWithTape^[t]
              (some ⟨0, hn⟩, Turing.Tape.mk₁ (List.replicate x true))).1 = none ∧
            Set.ncard {i : ℤ |
              (M.zipStepWithTape^[t]
                (some ⟨0, hn⟩, Turing.Tape.mk₁ (List.replicate x true))).2.nth i = true} = y) :=
  sorry

/-- **Universal 2-symbol standard Turing machine (Turing 1936; Shannon 1956)**: a single fixed
2-symbol `StdTM` (started in state `0`) simulates every `Nat.Partrec.Code` and input via a
computable binary tape encoding (README 1.2). -/
theorem exists_universal_stdTM :
    ∃ (n_U : ℕ) (hn : 0 < n_U) (U : StdTM (Fin n_U) Bool)
      (enc : Nat.Partrec.Code → ℕ → List Bool),
      Computable₂ enc ∧
      ∀ (c : Nat.Partrec.Code) (x : ℕ),
        (StateTransition.eval U.zipStep (⟨0, hn⟩, Turing.Tape.mk₁ (enc c x))).Dom ↔
          (c.eval x).Dom :=
  sorry

/-! ## Layer 2: Busy Beaver theory, Radó's uncomputability theorem, and theory independence -/

/-- **Maximum steps function `BB(n, m)`** (Radó's `S(n, m)`): maximum exact halting step count
over all `n`-state, `m`-symbol standard Turing machines started on the blank tape, with the halting
transition counted as 1 step (README 2.1). -/
noncomputable def busyBeaverSteps (n m : ℕ) : ℕ :=
  if h : 0 < n ∧ 0 < m then
    haveI : NeZero m := ⟨Nat.ne_of_gt h.2⟩
    sSup {t : ℕ | ∃ M : StdTM (Fin n) (Fin m),
      Nonempty (StateTransition.EvalsToInTime M.zipStep (⟨0, h.1⟩, default) none t) ∧
      ∀ s < t, ¬ Nonempty (StateTransition.EvalsToInTime M.zipStep (⟨0, h.1⟩, default) none s)}
  else 0

/-- **Maximum non-blank score function `Σ(n, m)`**: maximum number of non-zero symbols left on the
tape upon halting over all `n`-state, `m`-symbol standard Turing machines (README 2.1). -/
noncomputable def busyBeaverMarks (n m : ℕ) : ℕ :=
  if h : 0 < n ∧ 0 < m then
    haveI : NeZero m := ⟨Nat.ne_of_gt h.2⟩
    sSup {c : ℕ | ∃ (M : StdTM (Fin n) (Fin m)) (t : ℕ),
      (M.zipStepWithTape^[t] (some ⟨0, h.1⟩, default)).1 = none ∧
      Set.ncard {i : ℤ |
        (M.zipStepWithTape^[t] (some ⟨0, h.1⟩, default)).2.nth i ≠ (⟨0, h.2⟩ : Fin m)} = c}
  else 0

/-- **Maximum space function `BB_space(n, m)`** (read-cell convention): maximum number of distinct
tape cells read at steps `0, …, t - 1` prior to halting (excluding the cell stepped onto during
the final halting transition) (README Conventions, 2.1). -/
noncomputable def busyBeaverSpace (n m : ℕ) : ℕ :=
  if h : 0 < n ∧ 0 < m then
    let blank : Fin m := ⟨0, h.2⟩
    let init : IntTapeCfg (Fin n) (Fin m) := ⟨⟨0, h.1⟩, 0, fun _ ↦ blank⟩
    sSup {c : ℕ | ∃ (M : StdTM (Fin n) (Fin m)) (t : ℕ),
      Nonempty (StateTransition.EvalsToInTime M.intStep init none t) ∧
      (∀ s < t, ¬ Nonempty (StateTransition.EvalsToInTime M.intStep init none s)) ∧
      Set.ncard {i : ℤ | ∃ s < t, ∃ cfg,
        (flip Option.bind M.intStep)^[s] (some init) = some cfg ∧ cfg.head = i} = c}
  else 0

/-- Ordering and monotonicity of the Busy Beaver functions in `n` and `m` (README 2.1). -/
theorem busyBeaver_ordering_and_mono {n m : ℕ} (hn : 0 < n) (hm : 0 < m) :
    busyBeaverMarks n m ≤ busyBeaverSpace n m ∧
    busyBeaverSpace n m ≤ busyBeaverSteps n m ∧
    busyBeaverMarks n m ≤ busyBeaverMarks (n + 1) m ∧
    busyBeaverSpace n m ≤ busyBeaverSpace (n + 1) m ∧
    busyBeaverSteps n m < busyBeaverSteps (n + 1) m ∧
    busyBeaverSteps n m ≤ busyBeaverSteps n (m + 1) :=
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
