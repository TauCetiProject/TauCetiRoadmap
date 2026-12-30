# Roadmap: standard Turing machines, universal machines, and Busy Beaver theory

**Summary.** Standard 5-tuple one-tape Turing machines—in which every atomic transition reads the
symbol under the head, writes a symbol, shifts left or right, and enters a next state or the
dedicated halt state `Z`—form the canonical operational foundation for computability, universal
machines, and Radó's Busy Beaver game. Because Mathlib's Post–Turing machine splits writes and head
moves into separate steps and existing multi-stack models target register/stack complexity, neither
provides the textbook `n`-state, `m`-symbol machine space `TM(n, m)`. Built directly on Mathlib's
state-transition and tape libraries, this roadmap specifies the standard 5-tuple Turing machine
model: exact bisimulation between zipper tapes and `ℤ`-indexed tapes, halting metrics, symmetry
invariance, delayed-halting macro-bisimulation extending Mathlib's refinement theorem, bidirectional
simulation with Post–Turing machines and multi-tape machines (with quadratic time overhead), Turing
completeness and a fixed 2-symbol Universal Turing Machine with halting undecidability, and the
conceptual core of Busy Beaver theory—Radó's domination and uncomputability theorem and formal
theory independence for `BB(n)`.

The headline theorems are these.

- **Standard `TM(n, m)` semantics, tape bisimulation, and macro-bisimulation.**
  Standard 5-tuple 1-tape Turing machines over arbitrary state and symbol types are step-for-step
  bisimilar between zipper tapes and textbook `ℤ`-indexed tapes, preserving halting step count,
  final non-blank mark count, and distinct read-cell count; as supporting lemmas for Layer 2, runs
  from the blank tape satisfy `marks ≤ space ≤ steps` and all three metrics are invariant under
  start-preserving state permutations, blank-preserving symbol permutations, and left–right
  reflections. Stuttering macro-bisimulation (extending Mathlib's step-refinement theorem with
  delayed halting) transfers halting across multi-step encodings.
- **Model equivalences, multi-tape simulation, Turing completeness, and Universal Turing Machine.**
  Standard 5-tuple Turing machines are step-for-step inter-simulable with Post–Turing machines
  (constant factor `2` overhead in either direction), simulate arbitrary `k`-tape Turing machines
  with quadratic time overhead `O((t + |w| + 1)²)` (Hartmanis–Stearns 1965, Theorem 6;
  Hopcroft–Ullman 1979, Chapters 7 and 12), and compute every partial recursive function (leaving
  exact unary output upon halting). There exists a single fixed 2-symbol Universal Turing Machine
  simulating arbitrary encoded partial recursive functions (Turing 1936, §§6–7; Shannon 1956),
  making standard Turing machine halting undecidable.
- **Busy Beaver functions, Radó's uncomputability theorem, and theory independence.** For all
  `n ≥ 1` and `m ≥ 1`, the maximum halting runtime `BB(n, m)`, non-blank tape score `Σ(n, m)`, and
  visited tape span `BB_space(n, m)` are well-defined and attained, satisfy
  `Σ(n, m) ≤ BB_space(n, m) ≤ BB(n, m)`, grow strictly in `n` (`BB(n, m) < BB(n + 1, m)`), and are
  monotone in `m` (`BB(n, m) ≤ BB(n, m + 1)`). Radó's theorem (1962, §3) proves that `Σ(n, 2)` and
  `BB(n, 2)` eventually dominate every total computable function and are uncomputable (with
  domination and uncomputability of `BB_space(n, 2)` following immediately from
  `Σ(n, 2) ≤ BB_space(n, 2) ≤ BB(n, 2)`). Consequently, every `Π⁰₁`-sound recursively enumerable
  arithmetical theory (including every consistent r.e. extension of `PA` or `ZFC`) hits a state
  threshold `N_T` beyond which it can prove no upper bound `BB(n) ≤ B` (generalizing the `ZFC`
  instance of Yedidia–Aaronson 2016, §1.3).

This roadmap rests solely on Mathlib's state-transition, Turing tape, Post–Turing / stack Turing
machine, and partial recursive function APIs. It stands independently of
CounterMachinesAndTagSystems (the only shared transition layer between them is Mathlib's own
state-transition API) and ComputabilityTheory, and supplies the standard 5-tuple Turing machine
model for planned downstream roadmaps such as generalized Collatz / Turing-machine reductions.

Layer 0 defines standard 5-tuple Turing machines `TM(n, m)` over Mathlib's state-transition
semantics, proves zipper-tape vs. `ℤ`-tape bisimulation and halting metric bounds, proves symmetry
invariance, and establishes delayed-halting macro-bisimulation. Layer 1 proves bidirectional
equivalence with Post–Turing machines, quadratic-time `k`-tape-to-1-tape simulation, Turing
completeness, existence of a fixed 2-symbol Universal Turing Machine, and halting undecidability.
Layer 2 defines the Busy Beaver functions `BB(n, m)`, `Σ(n, m)`, and `BB_space(n, m)` and proves
finiteness, monotonicity, Radó's domination and uncomputability theorem, and formal theory
independence.

## Conventions

- **Standard 5-tuple Turing machines `TM(n, m)`, NOT Mathlib `Turing.TM0` or `FinTM2`.** Mathlib's
  `Turing.TM0` (`Mathlib/Computability/TuringMachine/PostTuringMachine.lean`) is a Post–Turing
  machine whose transitions execute *either* a symbol write *or* a head move per step, and Tau
  Ceti's `TauCeti/Computability/TuringMachine/` targets Mathlib's multi-stack `FinTM2` model for
  polynomial-time complexity. We therefore define the textbook 5-tuple model
  `StdTM Q Γ := Q → Γ → Γ × Turing.Dir × Option Q` directly, reusing Mathlib's `Turing.Tape Γ` and
  `Turing.Dir`: in a single atomic step from state `q : Q` reading `a : Γ`, the machine writes
  `sym : Γ`, moves `dir : Turing.Dir` (`left` or `right`, no stay-in-place), and enters either
  `some q'` or the dedicated halt state `Z` (`none`). Layer 1 proves exact bidirectional simulation
  between `StdTM` and `Turing.TM0`.
- **Halting and step-transition semantics.** All operational transitions `step : σ → Option σ`
  (`none` denotes halting) use Mathlib's `StateTransition` API (`Mathlib/Computability/StateTransition.lean`):
  halting is `(StateTransition.eval step x).Dom`, bounded halting within `k` steps is
  `Nonempty (StateTransition.EvalsToInTime step x none k)` (equivalently
  `(flip Option.bind step)^[k] (some x) = none`), multi-step reachability is
  `StateTransition.Reaches` / `StateTransition.Reaches₁`, and divergence is
  `¬ (StateTransition.eval step x).Dom`. No separate generic step-system layer is introduced.
- **Halting and metric conventions.** Blank-tape execution starts in state `0` (`A`) on the
  all-blank tape (`0` / `default : Γ`). A halting transition `(_, _, none)` counts as **1 step**
  (the final halting step), executes its write onto the final tape (counted by `Σ(n, m)`), and
  counts only distinct tape cells *read* at steps `0, …, t - 1` prior to halting for
  `BB_space(n, m)` (the `bbchallenge` project's read-cell convention; compare the
  tape-squares-scanned space function `space(n)` of Ben-Amram–Petersen 2002, §2, pp. 2–3, which
  satisfies `space(n) ≤ time(n)` and differs by at most `1` under any post-halt landing-cell
  convention). For compact prose
  examples, states `0, 1, …` are written `A, B, …`, halt `none` as `Z`, symbols as `0, 1, …`,
  directions as `L, R`, and transitions grouped by symbol and separated across states by `_` (e.g.,
  `1RZ---` for a 1-state binary machine with `0, 0 ↦ (1, R, none)`).
- **Homes.** `TauCeti/Computability/StandardTM/` (`Basic.lean`, `Macro.lean`, `EquivTM0.lean`,
  `MultiTape.lean`, `Universal.lean`, `BusyBeaver.lean`, `Rado.lean`), cleanly distinct from
  `TauCeti/Computability/TuringMachine/` (which owns structured `FinTM2` polynomial-time programs).

---

## Layer 0: Standard 5-tuple Turing machines `TM(n, m)`, tape bisimulation, and macro-bisimulation

### 0.1 `StdTM Q Γ`, zipper-tape vs. `ℤ`-tape bisimulation, and halting metrics

Define the standard 5-tuple machine type `StdTM` (`StdTM Q Γ := Q → Γ → Γ × Turing.Dir × Option Q`)
and both operational semantics over Mathlib's `StateTransition`:

- **zipper-tape semantics** over Mathlib's `Turing.Tape Γ` (`[Inhabited Γ]`):
  `ZipTapeCfg` (`ZipTapeCfg Q Γ := Q × Turing.Tape Γ`), `StdTM.zipStep`
  (`: ZipTapeCfg Q Γ → Option (ZipTapeCfg Q Γ)`), and `StdTM.zipStepWithTape`
  (`: Option Q × Turing.Tape Γ → Option Q × Turing.Tape Γ`, retaining the final tape written on the
  halting transition);
- **textbook `ℤ`-indexed tape semantics**:
  `IntTapeCfg` (`IntTapeCfg Q Γ`, fields `state : Q`, `head : ℤ`, `tape : ℤ → Γ`), `StdTM.intStep`,
  and the analogous total `ℤ`-tape transition retaining the final tape and head upon halting.

Prove:

- **exact step-for-step bisimulation (with blank-tape `EvalsToInTime` specialization
  `zipHalts_iff_intHalts`):** relating `(q, T)` to `⟨q, h, fun i ↦ T.nth (i - h)⟩` establishes a
  step-for-step bisimulation between `ZipTapeCfg` and finitely supported `IntTapeCfg` modulo
  `ℤ`-translation of `head` (bijective at fixed `head = 0`, in particular matching `(q₀, default)`
  with `⟨q₀, 0, fun _ ↦ default⟩` and `(q₀, Turing.Tape.mk₁ w)` with
  `⟨q₀, 0, fun i ↦ (Turing.Tape.mk₁ w).nth i⟩`), preserving `(StateTransition.eval · ·).Dom`,
  `Nonempty (StateTransition.EvalsToInTime · · none k)`, exact halting step count `t`, final
  non-blank cell count `Set.ncard {i : ℤ | finalTape i ≠ default}`, and visited (read) cell count
  `Set.ncard {i : ℤ | ∃ s < t, ∃ cfg, (flip Option.bind M.intStep)^[s] (some init) = some cfg ∧ cfg.head = i}`;
- **per-machine metric bounds:** for every machine `M` started on the **blank tape** that halts at
  exact step `t ≥ 1`, every non-blank cell on the final tape was read at some step `s < t`, so
  `marks ≤ space ≤ t`.

*Needs:* Mathlib `StateTransition.eval`, `StateTransition.EvalsTo`, `StateTransition.EvalsToInTime`,
`Turing.Tape`, `Turing.Dir`, `Turing.Tape.nth`, `Turing.Tape.move`, `Turing.Tape.write`,
`Turing.Tape.mk₁`, `Set.ncard`.

**Checks.**

- Shifting `head` by `k : ℤ` and translating `tape` by `i ↦ tape (i - k)` commutes with
  `StdTM.intStep`, matching the shift-invariance of `Turing.Tape`.
- For `1RZ---` (`StdTM (Fin 1) (Fin 2)` with `0, 0 ↦ (1, R, none)`), `t = 1`, `marks = 1`, and
  `space = 1` (only cell `0` is read at `s = 0 < 1`; the post-halt landing cell `1` is not read).

### 0.2 Symmetry invariance and delayed-halting macro-bisimulation

Define the three canonical symmetries of `TM(n, m)`:

- **state relabeling** by `σ : Equiv.Perm (Fin n)` with `σ 0 = 0`;
- **non-blank symbol relabeling** by `τ : Equiv.Perm (Fin m)` with `τ 0 = 0`;
- **left–right reflection** swapping `Turing.Dir.left ↔ Turing.Dir.right`.

Prove:

- **symmetry invariance:** all three symmetries preserve halting (`(StateTransition.eval · ·).Dom`),
  exact halting step count, final non-blank mark count, and visited read-cell count;
- **delayed-halting stuttering macro-bisimulation (`halts_iff_of_macroBisim`):** extending
  Mathlib's `StateTransition.tr_eval_dom` (whose `StateTransition.Respects` requires immediate
  halting `step₁ (enc y) = none` whenever `step₂ y = none`), prove that for deterministic step
  systems `(α, step₁)` and `(β, step₂)` and an encoding `enc : β → α` such that:
  1. whenever `step₂ y = none`, `(StateTransition.eval step₁ (enc y)).Dom` (delayed halting in
     finitely many steps);
  2. whenever `step₂ y = some y'`, `StateTransition.Reaches₁ step₁ (enc y) (enc y')` (one or more
     non-halting micro-steps);
  we have `(StateTransition.eval step₁ (enc y)).Dom ↔ (StateTransition.eval step₂ y).Dom`;
- **run-length shift lemmas:** reusable lemmas advancing a `StdTM` across `r` consecutive identical
  symbols `a^r` when `M q a = (b, dir, some q)` in exactly `r` steps.

*Needs:* Mathlib `StateTransition.eval`, `StateTransition.Reaches₁`, `StateTransition.Respects`,
`StateTransition.tr_eval_dom`, `Equiv.Perm`, `Fin`; §0.1.

**Checks.**

- Requiring `σ 0 = 0` and `τ 0 = 0` is essential for symmetry invariance: permuting the start
  state or swapping blank `0` with `1` alters blank-tape execution.
- Requiring `StateTransition.Reaches₁` (at least one step) rather than `StateTransition.Reaches`
  (zero or more steps) in `halts_iff_of_macroBisim` is essential: otherwise an infinite loop of
  macro-steps could map to zero micro-steps at a single halting configuration.

---

## Layer 1: Model equivalences, multi-tape simulation, and Universal Turing Machines

### 1.1 Bidirectional simulation with Mathlib's `Turing.TM0`, `k`-tape machines, and `Nat.Partrec`

Prove that `StdTM` has the exact same computability power as Mathlib's Post–Turing `Turing.TM0`,
multi-tape Turing machines, and `Nat.Partrec.Code`:

- **equivalence with Mathlib's `Turing.TM0` (`exists_tm0_simulating_stdTM`,
  `exists_stdTM_simulating_tm0`):**
  1. every `M : StdTM Q Γ` (`[Inhabited Q] [Inhabited Γ]`) compiles to a Post–Turing machine
     `M₀ : Turing.TM0.Machine Γ (Q ⊕ (Turing.Dir × Q))` simulating each non-halting `StdTM` step in
     2 `TM0` steps (write, then move), satisfying
     `(StateTransition.eval (Turing.TM0.step M₀) ⟨Sum.inl q, T⟩).Dom ↔ (StateTransition.eval M.zipStep (q, T)).Dom`;
  2. every Post–Turing machine `M₀ : Turing.TM0.Machine Γ Λ` (`[Inhabited Λ] [Inhabited Γ]`)
     compiles to a standard 5-tuple machine `M : StdTM (Λ ⊕ Λ) Γ` simulating each `TM0.Stmt.move`
     in 1 step (writing back the read symbol) and each `TM0.Stmt.write b` in 2 steps (write `b` +
     move `right`, then rewrite unchanged + move `left`), satisfying
     `(StateTransition.eval M.zipStep (Sum.inl q, T)).Dom ↔ (StateTransition.eval (Turing.TM0.step M₀) ⟨q, T⟩).Dom`;
- **multi-tape-to-1-tape simulation (`exists_stdTM_simulating_multiTape`, Hartmanis–Stearns 1965,
  Theorem 6; Hopcroft–Ullman 1979, Chapters 7 and 12):** define `k`-tape
  standard Turing machines `MultiTapeTM`
  (`MultiTapeTM k Q Γ := Q → (Fin k → Γ) → (Fin k → Γ × Turing.Dir) × Option Q`) with
  configurations `MultiTapeCfg` (`MultiTapeCfg k Q Γ := Q × (Fin k → Turing.Tape Γ)`) and step
  functions `MultiTapeTM.step` and `MultiTapeTM.stepWithTape`. Prove that every finite `k`-tape
  machine `M : MultiTapeTM k (Fin n) (Fin m)` (`[NeZero k] [NeZero n] [NeZero m]`) compiles to a
  1-tape `M₁ : StdTM (Fin n') (Fin m')` (`[NeZero n'] [NeZero m']`) equipped with a
  blank-preserving injective symbol embedding `embed : Fin m → Fin m'` (`embed 0 = 0`), a tape-0
  projection `proj₀ : Fin m' → Fin m` retracting `embed` (`∀ a, proj₀ (embed a) = a`, hence
  `proj₀ 0 = 0`), and a constant `C : ℕ` such that on every input `w : List (Fin m)` (placed on
  tape `0` with tapes `1, …, k - 1` blank, and fed directly as `Turing.Tape.mk₁ (w.map embed)` to
  `M₁`):
  1. `(StateTransition.eval M₁.zipStep (0, Turing.Tape.mk₁ (w.map embed))).Dom ↔ (StateTransition.eval M.step initK).Dom`;
  2. if `M` halts at step `t` with final tape-0 contents `T₀`, then `M₁` halts within
     `t' ≤ C * (t + w.length + 1) ^ 2` steps with final tape `T₁` projecting cell-for-cell onto
     `T₀` (`∀ i : ℤ, proj₀ (T₁.nth i) = T₀.nth i`)
  (track-interleaving with virtual head markers initialized on the fly at cell `0`, left–right
  sweep per simulated step, and final head alignment onto tape-0's virtual head);
- **binary alphabet reduction and Turing completeness (`exists_stdTM_simulating_partrec`,
  Hopcroft–Ullman 1979, Chapter 7; Shannon 1956):** every `c : Nat.Partrec.Code` compiles to a 2-symbol
  standard Turing machine `M : StdTM (Fin n) Bool` (`[NeZero n]`) preserving halting on unary input
  `Turing.Tape.mk₁ (List.replicate x true)` and leaving exactly `y` `true` symbols on the final
  tape (via `M.zipStepWithTape`) whenever `y ∈ c.eval x`.

Route for Turing completeness. Compose Mathlib's built-in compilation chain from
`Nat.Partrec.Code` to `Turing.ToPartrec.Code` (via `Nat.Partrec'.of_part` in
`Mathlib/Computability/PartrecBasis.lean` and `Turing.ToPartrec.Code.exists_code` in
`Mathlib/Computability/TuringMachine/Config.lean`), followed by
`Turing.ToPartrec.Code → Turing.TM2` (via `Turing.PartrecToTM2.tr_eval`) `→ Turing.TM1` (via
`Turing.TM2to1`) `→ Turing.TM1` (over `Bool` via `Turing.TM1to1`, using
`Turing.TM1to1.exists_enc_dec` and `Turing.TM1to1.tr_respects` for binary symbol coding)
`→ Turing.TM0` (via `Turing.TM1to0`, whose finite-support theorems restrict the reachable state
set to `Fin n₀`), and then `exists_stdTM_simulating_tm0`, wrapped by finite unary-to-binary input
conversion and binary-to-unary output conversion (note that `Turing.TM1to1` already handles the
reduction from an arbitrary finite alphabet to `Bool` via fixed-width binary blocks).

*Needs:* Mathlib `StateTransition.eval`, `StateTransition.Respects`, `StateTransition.tr_eval_dom`,
`Turing.TM0.Machine`, `Turing.TM0.step`, `Turing.Tape.mk₁`, `Nat.Partrec.Code`, `Nat.Partrec'`,
`Nat.Partrec'.of_part`, `Turing.ToPartrec.Code`, `Turing.ToPartrec.Code.exists_code`,
`Turing.PartrecToTM2`, `Turing.PartrecToTM2.tr_eval`, `Turing.TM2to1`, `Turing.TM1to1`,
`Turing.TM1to1.exists_enc_dec`, `Turing.TM1to1.tr_respects`, `Turing.TM1to0`; §§0.1–0.2.

**Checks.**

- In `exists_stdTM_simulating_tm0`, splitting `TM0.Stmt.write b` into `(b, R)` followed by
  `(unchanged, L)` is necessary because `StdTM` has no stay-in-place transition.
- For a 1-tape machine `M : MultiTapeTM 1 (Fin n) (Fin m)`, direct projection gives a 1-to-1
  simulation without quadratic overhead.

### 1.2 Universal 2-symbol Turing machine and halting undecidability

Define a `Primcodable` finite encoding for finite standard Turing machines `StdTM (Fin n) (Fin m)`
(storing `(n, m)` and the flat transition table). Prove (Turing 1936, §§6–7, pp. 241–246, for the
universal Turing machine; Shannon 1956, pp. 157–165, and Hopcroft–Ullman 1979, Chapter 8, for the
2-symbol reduction and halting undecidability):

- **Universal 2-symbol standard Turing machine (`exists_universal_stdTM`):** there exist a single
  fixed 2-symbol machine `U : StdTM (Fin n_U) Bool` (`0 < n_U`, started in state `0`) and a
  computable encoder `enc : Nat.Partrec.Code → ℕ → List Bool` (`Computable₂ enc`) such that for
  every `c : Nat.Partrec.Code` and every `x : ℕ`,
  `(StateTransition.eval U.zipStep (⟨0, hn⟩, Turing.Tape.mk₁ (enc c x))).Dom ↔ (c.eval x).Dom`;
- **undecidability of standard Turing machine halting:** halting of encoded 2-symbol standard
  Turing machines—both on binary/unary inputs and on the blank tape (prepending a finite
  `(|enc c x| + 1)`-state initialization chain with turnaround state to `U`)—is undecidable (by
  reduction from Mathlib's `ComputablePred.halting_problem`).

Route. Apply `exists_stdTM_simulating_partrec` (§1.1) to a universal `Nat.Partrec.Code` evaluator
(or construct a 3-tape `MultiTapeTM` interpreter and compress to a 1-tape 2-symbol `StdTM` via
`exists_stdTM_simulating_multiTape` and binary symbol recoding from `Turing.TM1to1` in §1.1).

*Needs:* Mathlib `StateTransition.eval`, `Turing.Tape.mk₁`, `Computable`, `Computable₂`,
`ComputablePred.halting_problem`, `Primcodable`; §§0.1, 1.1.

**Checks.**

- Evaluating `U` on the encoding of `Nat.Partrec.Code.id` and `x` halts for every `x : ℕ`, whereas
  evaluating `U` on an everywhere-divergent code diverges for every `x : ℕ`.

---

## Layer 2: Busy Beaver theory, Radó's uncomputability theorem, and theory independence

### 2.1 `BB(n, m)`, `Σ(n, m)`, `BB_space(n, m)`: finiteness, ordering, and monotonicity

For `n, m : ℕ` (`0 < n`, `0 < m`), define over `StdTM (Fin n) (Fin m)` started at state `0` on the
all-`0` blank tape:

- **`busyBeaverSteps`** `(n m : ℕ) : ℕ` (`BB(n, m)` / Radó's `S(n, m)`): `sSup` of exact halting
  step counts `t` over all halting `M : StdTM (Fin n) (Fin m)` (`0` if `n = 0 ∨ m = 0`);
- **`busyBeaverMarks`** `(n m : ℕ) : ℕ` (`Σ(n, m)`): `sSup` of final non-blank tape cell counts
  `Set.ncard {i : ℤ | finalTape i ≠ 0}` over all halting `M : StdTM (Fin n) (Fin m)`;
- **`busyBeaverSpace`** `(n m : ℕ) : ℕ` (`BB_space(n, m)`): `sSup` of visited (read) cell counts
  `Set.ncard {i : ℤ | ∃ s < t, head(s) = i}` over all halting `M : StdTM (Fin n) (Fin m)`.

Prove (Radó 1962, §3, pp. 879–882, for `Σ` and `BB`; Ben-Amram–Petersen 2002, §2, pp. 2–3, for
space-related busy beaver functions):

- **finiteness and achievability:** since `StdTM (Fin n) (Fin m)` is finite (`Fintype`), for all
  `0 < n` and `0 < m` the sets of halting steps, marks, and visited cells are finite and nonempty
  (witnessed by the 1-step halting machine), so each `sSup` is attained by a halting champion;
- **fundamental ordering and monotonicity (`busyBeaver_ordering_and_mono`):** for all `0 < n` and
  `0 < m`, `busyBeaverMarks n m ≤ busyBeaverSpace n m`, `busyBeaverSpace n m ≤ busyBeaverSteps n m`,
  `busyBeaverMarks n m ≤ busyBeaverMarks (n + 1) m`,
  `busyBeaverSpace n m ≤ busyBeaverSpace (n + 1) m`,
  `busyBeaverSteps n m < busyBeaverSteps (n + 1) m` (strict in `n`, witnessed by redirecting
  halting transitions to a fresh `(n + 1)`-st state that halts immediately), and weak monotonicity
  in `m` (`busyBeaverSteps n m ≤ busyBeaverSteps n (m + 1)`).

*Needs:* Mathlib `StateTransition.EvalsToInTime`, `Fintype`, `Set.ncard`, `sSup`; §0.1.

**Checks.**

- For `m = 1` (1-symbol alphabet, only blank `0`), `busyBeaverMarks n 1 = 0` for all `n`, whereas
  `busyBeaverSteps n 1 = n` and `busyBeaverSpace n 1 = n` (achieved by a chain `A → B → … → Z`
  moving right every step).
- At `n = 1, m = 2`, every halting 1-state binary machine halts on step `1` (`A0 = _ _ Z`), giving
  `busyBeaverSteps 1 2 = 1`, `busyBeaverMarks 1 2 = 1`, and `busyBeaverSpace 1 2 = 1` (witnessed
  by `1RZ---`).

### 2.2 Radó's domination and uncomputability theorem and theory independence

Prove (Radó 1962, §3, pp. 879–882, for domination and uncomputability of `Σ` and `BB`, with
`BB_space` following immediately from `Σ ≤ BB_space ≤ BB`; Yedidia–Aaronson 2016,
§1.3, pp. 301–304, for the `ZFC` unprovability instance, with the general threshold form below
derived directly from Radó domination by dovetailing):

- **Radó's domination theorem (`rado_busyBeaver_dominates_computable`):** for every total
  computable function `f : ℕ → ℕ`, there exists `N : ℕ` such that for all `n ≥ N`,
  `f n < busyBeaverMarks n 2`, `f n < busyBeaverSpace n 2`, and `f n < busyBeaverSteps n 2`;
- **uncomputability (`not_computable_busyBeaver`):** none of `fun n ↦ busyBeaverSteps n 2`,
  `fun n ↦ busyBeaverSpace n 2`, or `fun n ↦ busyBeaverMarks n 2` is `Computable`;
- **formal theory independence (`exists_bb_unprovable_upper_bound`):** for every `Π⁰₁`-sound
  recursively enumerable arithmetical theory `T` (modeled by a c.e. predicate
  `provesBound : ℕ → ℕ → Prop` with `REPred (fun p : ℕ × ℕ ↦ provesBound p.1 p.2)` and
  `Π⁰₁`-soundness `∀ n B, provesBound n B → busyBeaverSteps n 2 ≤ B`, satisfied automatically by
  every consistent r.e. extension of `Q` or `PA`), there exists a threshold `N_T : ℕ` such that
  for all `n ≥ N_T` and all `B : ℕ`, `¬ provesBound n B` (in particular, `PA` and `ZFC` can prove
  neither the exact value nor any upper bound on `BB(n)` once `n ≥ N_T`).

Route for Radó's theorem and theory independence. Given a total computable `f : ℕ → ℕ`, set
`g(n) = max_{m ≤ 2 n + 1} f(m) + 1`, which is total computable and simulated on unary input
`Turing.Tape.mk₁ (List.replicate n true)` by a fixed `c`-state 2-symbol `StdTM` `M_g` leaving
exactly `g(n)` `true` cells on the final tape (§1.1). Because `StdTM` has no stay-in-place move,
an `n`-state left-writing prefix writes `n` consecutive `1`s on cells `-(n - 1), …, 0` with the
head on the blank cell `-n`; appending `1` turnaround state (`0 ↦ (0, R, q₀)`) positions the head
on cell `-(n - 1)` before entering `M_g`, giving an `(n + c + 1)`-state machine leaving `g(n)`
marks. For all `n ≥ c + 1`, `n + c + 1 ≤ 2 n`, so monotonicity of `Σ(·, 2)` yields
`f(2 n), f(2 n + 1) < g(n) ≤ Σ(n + c + 1, 2) ≤ Σ(2 n, 2) ≤ Σ(2 n + 1, 2)`, covering all even and
odd `m ≥ 2 (c + 1)`, and `Σ ≤ BB_space ≤ BB` extends domination to `BB_space` and `BB`. For theory
independence, if infinitely many `n` admitted some `B` with `provesBound n B`, dovetailing over
`(m, B)` with `m ≥ n` and `provesBound m B` would yield a total computable `h : ℕ → ℕ` with
`busyBeaverSteps n 2 ≤ busyBeaverSteps m 2 ≤ h(n)` for all `n`, contradicting Radó domination.

*Needs:* Mathlib `Computable`, `REPred`, `Nat.Partrec.Code`; §§1.1, 2.1.

**Checks.**

- In `exists_bb_unprovable_upper_bound`, the `Π⁰₁`-soundness hypothesis is essential: an inconsistent
  theory (or the c.e. predicate `provesBound n B := B = 0`) proves `BB(n) ≤ 0` for all `n`. Note
  that `BB(n) ≤ B` is `Π⁰₁`, so over `PA` mere consistency suffices for the soundness hypothesis
  (even the `Σ⁰₁`-unsound consistent theory `PA + ¬ Con(PA)` cannot prove any false upper bound
  `BB(n) ≤ B`, since every true `BB(n) > B` is a `Σ⁰₁` witness provable in `PA`; `Σ⁰₁`-soundness is
  needed only to rule out false halting claims or false lower bounds).

---

## Scope and ownership

This roadmap owns:

- standard 5-tuple 1-tape Turing machines `StdTM Q Γ` (`TM(n, m)`), zipper-tape vs. `ℤ`-tape
  bisimulation, halting metrics, symmetry invariance, and delayed-halting stuttering
  macro-bisimulation extending Mathlib's `StateTransition.tr_eval_dom` (Layer 0);
- bidirectional equivalence with Mathlib's Post–Turing `Turing.TM0`, multi-tape-to-1-tape
  quadratic-time simulation, Turing completeness with respect to `Nat.Partrec.Code`, a fixed
  2-symbol Universal Turing Machine, and halting undecidability (Layer 1);
- the conceptual Busy Beaver theory: `BB(n, m)`, `Σ(n, m)`, `BB_space(n, m)`, finiteness,
  ordering, monotonicity, Radó's domination and uncomputability theorem (1962), and `Π⁰₁`-sound
  formal theory independence (Layer 2).

The following belong elsewhere:

- Generic state-transition execution (`StateTransition.eval`, `Reaches`, `Reaches₁`, `EvalsTo`,
  `EvalsToInTime`, `Respects`, `tr_eval_dom`) belongs to Mathlib; neither this roadmap nor
  CounterMachinesAndTagSystems owns a separate generic step-system layer.
- Multi-stack `FinTM2` machines and polynomial-time complexity belong to
  `TauCeti/Computability/TuringMachine/`.
- Minsky counter machines, Post `2`-tag systems, cyclic tag systems, and FRACTRAN belong to
  CounterMachinesAndTagSystems (an independent roadmap).
- Generalized Collatz maps, coupled counter maps, and concrete Turing-machine-to-Collatz
  reductions are outside this roadmap and belong to a planned roadmap on generalized Collatz maps.
- Exhaustive numerical determinations of Busy Beaver values (such as `BB(3) = 21`, `BB(2, 3) = 38`,
  `BB(4) = 107`, and `BB(5) = 47,176,870`) and large-scale non-halting search/decider suites
  (Tree Normal Form enumeration, Cyclers, Translated Cyclers, Backward Reasoning, Closed Tape
  Languages, and `Coq-BB5` certificates) are large computational projects outside this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Computability/StateTransition.lean`: `StateTransition.eval`, `StateTransition.Reaches`,
  `StateTransition.Reaches₁`, `StateTransition.EvalsTo`, `StateTransition.EvalsToInTime`,
  `StateTransition.Respects`, `StateTransition.tr_eval_dom`.
- `Mathlib/Computability/TuringMachine/Tape.lean`, `PostTuringMachine.lean`,
  `StackTuringMachine.lean`, `Config.lean`, `ToPartrec.lean`: `Turing.Tape`, `Turing.Dir`,
  `Turing.Tape.nth`, `Turing.Tape.move`, `Turing.Tape.write`, `Turing.Tape.mk₁`,
  `Turing.TM0.Machine`, `Turing.TM0.step`, `Turing.ToPartrec.Code`,
  `Turing.ToPartrec.Code.exists_code`, `Turing.PartrecToTM2`, `Turing.PartrecToTM2.tr_eval`,
  `Turing.TM2to1`, `Turing.TM1to1`, `Turing.TM1to1.exists_enc_dec`, `Turing.TM1to1.tr_respects`,
  `Turing.TM1to0`.
- `Mathlib/Computability/PartrecCode.lean`, `PartrecBasis.lean`, `Partrec.lean`, `Halting.lean`,
  `RE.lean`, `Primrec/Basic.lean`, `Primrec/List.lean`: `Nat.Partrec.Code`, `Nat.Partrec'`,
  `Nat.Partrec'.of_part`, `Computable`, `Computable₂`, `ComputablePred.halting_problem`, `REPred`,
  `Primcodable`.
- `Mathlib/Data/Fintype/Defs.lean`, `Mathlib/Data/Set/Card.lean`, `Mathlib/Logic/Equiv/Defs.lean`,
  `Mathlib/Order/ConditionallyCompleteLattice/Basic.lean`, `Mathlib/Order/Lattice/Nat.lean`:
  `Fintype`, `Set.ncard`, `Equiv.Perm`, `sSup`.

## References

- A. M. Turing, "On computable numbers, with an application to the Entscheidungsproblem", *Proc.
  London Math. Soc.* (2) **42** (1936), 230–265 (§§6–7, pp. 241–246).
- C. E. Shannon, "A universal Turing machine with two internal states", in *Automata Studies*,
  Annals of Mathematics Studies **34**, Princeton University Press (1956), pp. 157–165.
- T. Radó, "On non-computable functions", *Bell System Tech. J.* **41** (1962), 877–884 (§3,
  pp. 879–882).
- J. Hartmanis and R. E. Stearns, "On the computational complexity of algorithms", *Trans. Amer.
  Math. Soc.* **117** (1965), 285–306 (Theorem 6).
- J. E. Hopcroft and J. D. Ullman, *Introduction to Automata Theory, Languages, and Computation*,
  Addison–Wesley (1979), Chapters 7, 8, and 12.
- A. M. Ben-Amram and H. Petersen, "Improved bounds for functions related to busy beavers", *Theory
  Comput. Syst.* **35** (2002), 1–11 (§2, pp. 2–3).
- A. Yedidia and S. Aaronson, "A relatively small Turing machine whose behavior is independent of
  set theory", *Complex Systems* **25** (2016), 297–328 (§1.3, pp. 301–304).
