# Roadmap: counter machines, Post tag systems, and FRACTRAN

**Summary.** Small register and queue-rewriting systems sit right on the boundary between
decidability and Turing completeness. Minsky (1961, 1967) proved that finite-state machines with
just two non-negative integer counters are universal under exponential input encoding (a threshold
that is sharp: one-counter machines have a constructive halting horizon and are decidable, while
unencoded two-counter machines fail to compute total functions with `f(n) / n → ∞` such as `2^n`
by Barzdin–Yao–Schroeppel). Cocke and Minsky (1964) compiled two-counter machines into Post `2`-tag
systems, Cook (2004) compiled `2`-tag systems further into binary cyclic tag systems, and Conway
(1972, 1987) compiled two-counter machines into FRACTRAN—ordered lists of rational multipliers
acting on positive integers, exemplified by his 14-fraction prime-generating program `PRIMEGAME`.
This roadmap builds this complete constructive chain of register, queue, and arithmetic models of
computation.

The headline theorems are these.

- **Minsky universality and the one-counter decidability boundary.** Every `k`-counter machine
  compresses into a two-counter machine via prime-power encoding `(c₁, …, c_k) ↦ ∏ p_i^{c_i}`.
  Every partial recursive function is simulated by a two-counter machine started at `(q₀, 2^n, 0)`
  and halting with `2^{f(n)}` in counter 1 (Minsky 1961, 1967), making two-counter halting
  undecidable. By contrast, every `S`-state one-counter machine started at `(q₀, c₀)` halts if and
  only if it halts within an explicit polynomial horizon `c₀ S + S³ + 3 S² + 2 S + 1`, making
  one-counter halting decidable and proving that two counters are strictly minimal for universality.
- **Post `2`-tag systems and cyclic tag systems.** Every two-counter Minsky machine compiles to a
  finite-alphabet Post `2`-tag system with a computable configuration encoding preserving halting
  (Cocke–Minsky 1964), and thence via one-hot binary phase encoding to a binary cyclic tag system
  preserving halting (Cook 2004), establishing halting undecidability for both `2`-tag systems and
  cyclic tag systems.
- **Conway's FRACTRAN and `PRIMEGAME`.** Every two-counter Minsky machine compiles via prime-power
  state-counter encoding `(q, c₁, c₂) ↦ p_q · 2^{c₁} · 3^{c₂}` into a FRACTRAN program simulating
  the machine in lockstep, proving undecidability of FRACTRAN halting (Conway 1972, 1987). As a
  concrete arithmetic verification benchmark, Conway's 14-fraction program `PRIMEGAME` diverges from
  `2` and visits precisely the powers `2^p` for prime numbers `p` among all positive-step powers of
  `2`.

This roadmap rests solely on Mathlib's partial recursive functions, computability predicates,
lists, and prime factorization. It supplies the Minsky-machine and FRACTRAN compilers consumed by
GeneralizedCollatzMaps, and sits independently alongside TuringMachines, ComputabilityTheory
(oracle programs, arithmetical hierarchy, Turing degrees), and LogicAndDefinabilityInNumberTheory
(Diophantine sets and MRDP).

Layer 0 defines `k`-counter, 2-counter, and 1-counter Minsky machines, proves `k`-to-2 compression,
`2^n`-encoded universality, and undecidability of 2-counter halting, and establishes the explicit
decidable halting horizon for 1-counter machines. Layer 1 develops Post `d`-tag systems,
Cocke–Minsky `2`-tag universality, and Cook's binary cyclic tag universality. Layer 2 builds
Conway's FRACTRAN, exact lockstep compilation from 2-counter machines, halting undecidability, and
Conway's `PRIMEGAME`.

## Conventions

- **Total fuel-indexed execution.** Every operational model (`MinskyKProg`, `Minsky2Prog`,
  `Minsky1Prog`, `TagSystem`, `CyclicTagSystem`, `FractranProg`) carries a deterministic single-step
  transition `step : Cfg → Option Cfg` (`none` denotes halting) and total fuel-indexed execution
  `evalN step : ℕ → Cfg → Option Cfg` with `evalN step 0 cfg = some cfg` and
  `evalN step (k + 1) cfg = (evalN step k cfg).bind step`. Define
  `HaltsIn step k cfg := evalN step k cfg = none`, `Halts step cfg := ∃ k, HaltsIn step k cfg`,
  and `Diverges step cfg := ∀ k, (evalN step k cfg).isSome`. Because every step function is
  computable and deterministic, `Diverges step cfg ↔ ¬ Halts step cfg` and `Halts step cfg` is
  `Σ⁰₁` (`∃ k, haltsStepBool step k cfg = true`).
- **Input/output encoding for 2-counter universality.** Following Minsky (1961, 1967), two-counter
  simulation of a partial recursive code `c : Nat.Partrec.Code` starts at `(q₀, 2 ^ n, 0)` and
  halts with `2 ^ ((c.eval n).get _)` in counter 1. This exponential encoding is mathematically
  necessary: by Barzdin (1963), Yao (1971), and Schroeppel (1972), no 2-counter machine started on
  unencoded `(q₀, n, 0)` can compute `2 ^ n` or recognize `{n ^ 2}`.
- **Constructive core.** Every construction and theorem in Layers 0–2 admits a purely constructive
  proof.
- **Homes.** `TauCeti/Computability/CounterMachine/` (Layer 0),
  `TauCeti/Computability/TagSystem/` (Layer 1), and `TauCeti/Computability/Fractran/` (Layer 2).

---

## Layer 0: Minsky `k`-counter, 2-counter, and 1-counter machines

### 0.1 Operational semantics of `k`-counter, 2-counter, and 1-counter machines

Define, for `S : ℕ` states and `k : ℕ` counters:

- **two-counter machines:** `Minsky2Instr` (`Minsky2Instr S`) with constructors `inc1 (next : Fin S)`,
  `inc2 (next : Fin S)`, `decJump1 (nextZero nextPos : Fin S)`,
  `decJump2 (nextZero nextPos : Fin S)`, and `halt`; `Minsky2Prog` (`Minsky2Prog S := Fin S → Minsky2Instr S`);
  `Minsky2Config` (`Minsky2Config S := Fin S × ℕ × ℕ`); and `Minsky2Prog.step`;
- **`k`-counter machines:** `MinskyKInstr` (`MinskyKInstr k S`) with constructors `inc (reg : Fin k) (next : Fin S)`,
  `decJump (reg : Fin k) (nextZero nextPos : Fin S)`, and `halt`;
  `MinskyKProg` (`MinskyKProg k S := Fin S → MinskyKInstr k S`); `MinskyKConfig` (`MinskyKConfig k S := Fin S × (Fin k → ℕ)`); and
  `MinskyKProg.step`;
- **one-counter machines:** `Minsky1Instr` (`Minsky1Instr S`) with constructors `inc (next : Fin S)`,
  `decJump (nextZero nextPos : Fin S)`, and `halt`; `Minsky1Prog` (`Minsky1Prog S := Fin S → Minsky1Instr S`);
  `Minsky1Config` (`Minsky1Config S := Fin S × ℕ`); and `Minsky1Prog.step`;
- shared total fuel-indexed combinators `evalN`, `HaltsIn`, `Halts`, `Diverges`, and computable
  step-indicator `haltsStepBool`.

Prove the basic operational API: `evalN_add`, `haltsIn_le_mono`, `halts_iff_exists_bool`,
`diverges_iff_not_halts`, exact embeddings `Minsky1Prog S → Minsky2Prog S → MinskyKProg 2 S`, and
preservation of halting under step-preserving program embeddings and state reindexing.

*Needs:* Mathlib `Fin`, `Option`.

**Checks.**

- A 1-state 2-counter program with instruction `halt` satisfies `HaltsIn M.step 1 (0, c₁, c₂)` for
  all `c₁, c₂`.
- A 1-state 2-counter program with instruction `inc1 0` satisfies `Diverges M.step (0, c₁, c₂)`
  for all `c₁, c₂`.

### 0.2 Minsky universality (`k`-to-2 compression, `2^n`-encoded universality, and undecidability)

Prove Minsky's universality theorem (Minsky 1961, 1967):

- **compression from `k` counters to 2 counters (`exists_minsky2_simulating_minskyK`):** for every
  `M : MinskyKProg k S` and any injective family of `k` primes `p : Fin k → ℕ` (canonically the
  first `k` primes `p_0 = 2, p_1 = 3, …`), there exist `S' : ℕ`, `M₂ : Minsky2Prog S'`, and a state
  embedding `embed : Fin S → Fin S'` such that from `(embed q, ∏ i, p i ^ c i, 0)`, `M₂` simulates
  `M` from `(q, c)` (using counter 2 as scratch space to multiply by `p i`, test divisibility by
  `p i`, and divide by `p i`), preserving halting and, upon halting at `(q', c')`, halting with
  `∏ i, p i ^ c' i` in counter 1 and `0` in counter 2;
- **simulation of partial recursive functions (`exists_minsky2_simulating_partrec`):** every
  `c : Nat.Partrec.Code` compiles to a 2-counter Minsky machine `(S, M, q0)` such that for every
  input `n : ℕ`, `Halts M.step (q0, 2 ^ n, 0) ↔ (c.eval n).Dom`, and whenever `(c.eval n).Dom`, `M`
  halts with `(2 ^ ((c.eval n).get _), 0)` in its counters (proved by structural induction on
  `Nat.Partrec.Code` into a `k`-counter machine with `c₀ = n` that clears all scratch registers
  `c₁, …, c_{k-1}` to `0` before halting, followed by `k`-to-2 compression with `p_0 = 2`);
- **undecidability of 2-counter halting (`not_computable_minsky2_halts`):** encoding 2-counter
  programs as flat `Primcodable` instruction lists `Minsky2ProgCode`, there is no computable
  predicate deciding halting of encoded 2-counter Minsky machines on `(q₀, 2 ^ n, 0)`, nor even on
  blank counters `(q₀, 0, 0)` (by reduction from Mathlib's `ComputablePred.halting_problem` via a
  single fixed universal code with input `encode c`, prepending a finite `inc1` initialization
  chain to reach `(q₀, 2 ^ n, 0)`).

*Needs:* Mathlib `Nat.Partrec`, `Nat.Partrec.Code`, `Computable`,
`ComputablePred.halting_problem`, `Nat.Prime`, `Nat.exists_infinite_primes`; §0.1.

**Checks.**

- The identity `Nat.Partrec.Code.id` compiles to a 2-counter machine that halts on every
  `(q₀, 2 ^ n, 0)` with counter 1 equal to `2 ^ n`, while an everywhere-divergent code compiles to
  a machine that diverges on every `(q₀, 2 ^ n, 0)`.
- Exponential input encoding `2 ^ n` is genuinely required: by Barzdin (1963), Yao (1971), and
  Schroeppel (1972), no 2-counter machine started at unencoded `(q₀, n, 0)` can compute `f(n) = 2 ^ n`
  (any halting trajectory staying sufficiently above `S` at all of its axis crossings extends to a
  linear output function along an infinite arithmetic progression `n₀ + M ℕ`, ruling out every
  total function with `f(n) / n → ∞`).

### 0.3 Decidability contrast: 1-counter machines

Define the explicit horizon `minsky1HaltingBound`
(`minsky1HaltingBound (S c₀ : ℕ) : ℕ := c₀ * S + S ^ 3 + 3 * S ^ 2 + 2 * S + 1`).
Prove that 2 counters are strictly minimal for undecidability (Minsky 1967, Ch. 14):

- **positive-segment cycle analysis:** starting from `(q, c)` with `c > 0`, as long as the counter
  remains strictly positive, transitions depend only on the state `q : Fin S`; hence the positive
  trajectory either halts or hits `0` within `≤ S` steps, or repeats a state `s_μ = s_{μ + L}`
  (`μ + L ≤ S`, `L ≥ 1`) with net counter drift `Δ : ℤ`:
  - if `Δ ≥ 0`, the counter remains strictly positive along the first and all subsequent cycles and
    the machine diverges;
  - if `Δ ≤ -1`, the counter drains to `0` within at most `μ + (c + μ) * L ≤ (c + S) * S` steps;
- **constructive 1-counter halting horizon (`minsky1_halting_decidable`):** for every `S : ℕ`,
  `M : Minsky1Prog S`, `q : Fin S`, and `c : ℕ`,
  `Halts M.step (q, c) ↔ HaltsIn M.step (minsky1HaltingBound S c) (q, c)` (a halting run consists
  of at most one initial positive segment of length `≤ (c + S) * S` followed by at most `S`
  pairwise distinct zero-configuration segments `(q_j, 0)`, each taking at most
  `1 + (1 + S) * S` steps before either halting or returning to `0`, plus `1` final halting step);
- **computable decider (`computable_minsky1_halts`):** halting of encoded 1-counter Minsky
  machines (over flat `Primcodable` instruction lists `Minsky1ProgCode`) is computable.

*Needs:* Mathlib `Fin`, `Fintype`, `Computable`; §0.1.

**Checks.**

- For `S = 1`, `M 0 = .decJump 0 0` drains any `c` to `0` in `c` steps and then loops at `(0, 0)`
  forever (`Diverges`), correctly detected as non-halting at horizon `c + 7`.
- For `S = 2`, `M 0 = .decJump 1 0`, `M 1 = .halt` halts from `(0, c)` in `c + 2` steps, within
  `minsky1HaltingBound 2 c = 2 * c + 25`.

---

## Layer 1: Post `2`-tag systems and cyclic tag systems

### 1.1 Post `d`-tag systems and Cocke–Minsky `2`-tag universality (1964)

Define a **Post `d`-tag system** `TagSystem` (`TagSystem Γ`) over an alphabet `Γ`: deletion number `del : ℕ`
(`0 < del`) and production map `prod : Γ → Option (List Γ)`, with single-step transition
`TagSystem.step` (`TagSystem.step (w : List Γ) : Option (List Γ)`) halting (`none`) whenever `w.length < del` or
`w.head? = some a` with `prod a = none`, and otherwise returning `some (w.drop del ++ p)` where
`prod a = some p`. Prove the **Cocke–Minsky universality theorem (1964)**
(`exists_twoTag_simulating_minsky2`):

- every `S`-state 2-counter Minsky machine `M : Minsky2Prog S` compiles to a nonempty
  finite-alphabet **`2`-tag system** (`0 < A`, `T.del = 2`) `T : TagSystem (Fin A)` with **total
  productions** (`∀ a, (T.prod a).isSome`, halting solely by erasing to length `< 2`) together
  with a computable configuration encoding `enc : Minsky2Config S → List (Fin A)` (`Computable enc`)
  such that:
  1. `Halts T.step (enc cfg) ↔ Halts M.step cfg`;
  2. every word reachable from `enc cfg` of length `1` consists of an erasing symbol
     (`T.prod a = some []`, ensuring clean composition with cyclic tag systems in §1.2);
- hence halting of encoded `2`-tag systems (over flat `Primcodable` production tables) is
  undecidable (`not_computable_twoTag_halts`); by contrast, halting for finite-alphabet `1`-tag
  systems (`TagSystem (Fin A)`, `del = 1`) is decidable (a word halts iff some letter reaches a
  `none` production in the finite letter-transition graph, or every letter lies in the finite
  erasing closure—with linear letter-count dynamics in the total-production case).

Route (Cocke–Minsky 1964). Encode a 2-counter configuration `(q, c₁, c₂)` using the doubled
even-length representation `[H_q, H_q] ++ [A_q, A_q]^{2^{c₁}} ++ [B_q, B_q]^{2^{c₂}}` (total length
`2 + 2 · 2^{c₁} + 2 · 2^{c₂}`, always even including at `c_i = 0`). With deletion stride `del = 2`:
`inc1`/`inc2` doubles the target block `2 · 2^{c_i} → 2 · 2^{c_i + 1}` in one pass (emitting four
symbols per read pair) for all `c_i ≥ 0`; `decJump` runs uniformly in three passes for both
counters—Pass 1 halves the target block (`A_q ↦ [C]` for `decJump1`, `B_q ↦ [C]` for `decJump2`)
while copying the header (`H_q ↦ [E, E]`) and the other block (`↦ [D, D]`), yielding length
`2 + 2^{c_i} + 2 · 2^{c_{3 - i}}` (odd iff `c_i = 0`, even iff `c_i > 0`); Pass 2 emits the header
and both blocks in alternating pairs (`E ↦ [P⁰, P¹]`, counter-1 block `↦ [X⁰, X¹]`, counter-2 block
`↦ [Y⁰, Y¹]`), restoring the target block to length `2 · 2^{c_i - 1}` when `c_i > 0` and `2` when
`c_i = 0`, and shifting Pass 3 by stride parity `1` onto `(P¹, X¹, Y¹)` if and only if `c_i = 0`
(since the odd length makes Pass 2's last step consume `P⁰`); Pass 3 re-tags `(P⁰, X⁰, Y⁰)` to
`([H_{q₊}, H_{q₊}], [A_{q₊}, A_{q₊}], [B_{q₊}, B_{q₊}])` and `(P¹, X¹, Y¹)` to
`([Z, H_{q₀}, H_{q₀}], [A_{q₀}, A_{q₀}], [B_{q₀}, B_{q₀}])` with erasing dummy `Z ↦ []`, whose
consumption restores even alignment. When `M` reaches `halt`, the system enters a dedicated halting
phase whose every symbol produces `[]`, draining the even-length word directly to `[]` (and
ensuring any length-1 residual symbol produces `[]`).

*Needs:* Mathlib `List`, `Computable`, `Primcodable`; §§0.1–0.2.

**Checks.**

- A `2`-tag system on `Fin 2` with `prod 0 = some [1]`, `prod 1 = some [0]` shortens every word of
  length `L ≥ 2` by `1` at each step, halting from any word of length `L ≥ 1` in `L` steps
  (`HaltsIn T.step L w`), and from the empty word `[]` (`L = 0`) in `1` step.
- With `del = 2`, a word of length `0` or `1` halts immediately (`HaltsIn T.step 1`).

### 1.2 Cyclic tag systems (Cook 2004)

Define a **binary cyclic tag system** `CyclicTagSystem`: a nonempty list of binary appendants
`prods : List (List Bool)` (`prods_ne : prods ≠ []`), configuration `CyclicTagConfig`
(`CyclicTagConfig C := Fin C.prods.length × List Bool`), and single-step transition
`CyclicTagSystem.step`:

- on `(phase, [])`, return `none` (halt on the empty word);
- on `(phase, false :: rest)`, return `some (nextPhase phase, rest)`;
- on `(phase, true :: rest)`, return `some (nextPhase phase, rest ++ C.prods[phase])`,
  where `nextPhase phase := ⟨(phase.1 + 1) % C.prods.length, ...⟩`.

Prove **Cook's cyclic tag universality theorem (2004)**:

- **simulation of Post `2`-tag systems (`exists_cyclicTag_simulating_twoTag`):** for every
  finite-alphabet `2`-tag system `T : TagSystem (Fin A)` (`T.del = 2`, `0 < A`) with total
  productions `∀ a, (T.prod a).isSome`, construct the `2 A`-phase cyclic tag system `C` whose
  first `A` appendants are the one-hot binary encodings `(p_a).flatMap oneHot` of `T.prod a` and
  whose last `A` appendants are `[]`, with encoding `enc w := w.flatMap oneHot`. Prove that for
  every initial word `w₀` whose reachable length-1 words (if any) consist solely of erasing symbols
  (`T.prod a = some []`), `Halts C.step (⟨0, _⟩, enc w₀) ↔ Halts T.step w₀` (each `2`-tag step on a
  word of length `≥ 2` is simulated in exactly `2 A` cyclic-tag steps, and a length-1 erasing word
  reaches `[]` in `A` steps and halts in `A + 1` steps (`HaltsIn C.step (A + 1)`));
- **Minsky-to-cyclic-tag universality (`exists_cyclicTag_simulating_minsky2`):** composing §1.1
  with `exists_cyclicTag_simulating_twoTag`, every 2-counter Minsky machine `M : Minsky2Prog S`
  compiles to a `CyclicTagSystem` `C` with a computable encoding `enc : Minsky2Config S → List Bool`
  such that `Halts C.step (⟨0, _⟩, enc cfg) ↔ Halts M.step cfg`;
- **undecidability (`not_computable_cyclicTag_halts`):** halting of encoded cyclic tag systems is
  undecidable.

*Needs:* Mathlib `List`, `Computable`, `Primcodable`; §§0.2, 1.1.

**Checks.**

- The length-1 erasing-symbol hypothesis in `exists_cyclicTag_simulating_twoTag` is necessary: if
  `T` on `Fin 1` has `T.del = 2` and `T.prod 0 = some [0, 0]`, then `[0]` halts immediately in `T`
  (length `1 < 2`), whereas `C` with `prods = [[true, true], []]` started at `(0, [true])` appends
  `[true, true]` at phase `0` and diverges forever.
- On any word `w = a :: b :: rest` of length `≥ 2`, `2 A` steps of `C` from `(0, enc w)` land
  exactly at `(0, enc (rest ++ p_a))` without hitting `[]` along the way.

---

## Layer 2: Conway's FRACTRAN

### 2.1 FRACTRAN compilation, undecidability, and Conway's `PRIMEGAME`

Define `FractranProg` (`:= List (ℕ × ℕ)`), validity `FractranProg.Valid`
(`FractranProg.Valid P := ∀ fr ∈ P, 0 < fr.2`), `fractranStep` (`fractranStep P n`, selecting the
first `(p, q)` in `P` with `q ∣ n` and returning `some (p * (n / q))`, or `none` if none divides
`n`), and halting/divergence via `evalN`, `HaltsIn`, `Halts`, `Diverges`.

Construct a `StatePrimeTable` (`StatePrimeTable S`) assigning `S` pairwise distinct primes `p_q ≥ 5` to states
`q : Fin S` (with `2` and `3` reserved for the two counters), define the prime-power configuration
encoding `minskyEnc` (`minskyEnc T (q, c₁, c₂) = T.prime q * 2 ^ c₁ * 3 ^ c₂`), and compile
`minsky2ToFractran M T` (Conway 1972, 1987):

- `inc1 q'` emits `(2 * p_{q'}, p_q)`;
- `inc2 q'` emits `(3 * p_{q'}, p_q)`;
- `decJump1 q₀ q₊` emits `(p_{q₊}, 2 * p_q)` followed by `(p_{q₀}, p_q)`;
- `decJump2 q₀ q₊` emits `(p_{q₊}, 3 * p_q)` followed by `(p_{q₀}, p_q)`;
- `halt` emits no fractions.

Prove:

- **exact lockstep simulation (`minsky2ToFractran_step`, `exists_fractran_simulating_minsky2`):**
  `fractranStep (minsky2ToFractran M T) (minskyEnc T cfg) = (M.step cfg).map (minskyEnc T)` and
  `Halts (fractranStep (minsky2ToFractran M T)) (minskyEnc T cfg) ↔ Halts M.step cfg`;
- **undecidability of FRACTRAN halting (`not_computable_fractran_halts`)** via §0.2;
- **Conway's `PRIMEGAME` (`primegame_generates_primes`):** defining Conway's 14-fraction program
  `primegame : FractranProg := [(17, 91), (78, 85), (19, 51), (23, 38), (29, 33), (77, 29), (95, 23), (77, 19), (1, 17), (11, 13), (13, 11), (15, 14), (15, 2), (55, 1)]`,
  prove that `primegame` diverges from `2` and that for every `n : ℕ`,
  `(∃ k : ℕ, 0 < k ∧ evalN (fractranStep primegame) k 2 = some (2 ^ n)) ↔ Nat.Prime n`
  (Conway 1987, §2).

Route for `PRIMEGAME`. Prove the exact macro-step invariant on outer states `2^m · 7^{g_m - 1}`
(`m ≥ 1`, where `g_m` is the largest proper divisor of `m`, with `g_1 = 1` giving the initial state
`2^1 = 2`). Because `g_m - 1 < m`, fractions `(15, 14)` and `(15, 2)` convert `2^m · 7^{g_m - 1}`
in `m` steps into `3^m · 5^m`, and `(55, 1)` enters the inner loop at `3^m · 5^{m + 1} · 11`. The
inner loop tests `n = m + 1` (held in register `5`) against decreasing trial divisors
`b = m, m - 1, …, 1` (transferred from register `3` into register `7`, entering each trial at
`5^n · 7^b · 11` and splitting `b` across registers `3` and `7` during repeated subtraction),
halting the inner search at the largest proper divisor `g_n` of `n` and exiting via `(1, 17)` to `2^n · 7^{g_n - 1}` (without visiting any intermediate
power of `2`). Thus `2^n · 7^{g_n - 1}` is a pure power of `2` if and only if `g_n = 1`, i.e.,
`Nat.Prime n`.

*Needs:* Mathlib `Nat.Prime`, `Nat.exists_infinite_primes`, `Nat.Coprime`; §§0.1–0.2.

**Checks.**

- Conway's addition FRACTRAN program `[(3, 2)]` maps `2 ^ a · 3 ^ b` in `a` steps to `3 ^ (a + b)`
  and halts there (`HaltsIn (fractranStep [(3, 2)]) (a + 1)`).
- Ordering in `decJump1` matters: swapping `(p_{q₊}, 2 * p_q)` and `(p_{q₀}, p_q)` would always
  fire the `p_q` branch even when `c₁ > 0`, breaking simulation.
- Starting `primegame` at `2` (`k = 0`) visits `2^2 = 4` at `k = 19`, `2^3 = 8` at `k = 69`, and
  its first eight positive-step powers of `2` are `2^2, 2^3, 2^5, 2^7, 2^11, 2^13, 2^17, 2^19`.

---

## Scope and ownership

This roadmap owns:

- `k`-counter, 2-counter, and 1-counter Minsky machines, `k`-to-2 compression, `2^n`-encoded
  simulation of `Nat.Partrec.Code`, halting undecidability of 2-counter machines, and the
  constructive halting horizon and decidability of 1-counter machines (Layer 0);
- Post `d`-tag systems, Cocke–Minsky `2`-tag universality (1964), and Cook's binary cyclic tag
  universality (2004) (Layer 1);
- Conway's FRACTRAN, exact lockstep compilation from 2-counter Minsky machines, halting
  undecidability, and Conway's `PRIMEGAME` prime generator (Layer 2).

The following belong elsewhere:

- Generalized Collatz maps, FRACTRAN-to-Collatz compilation, Conway's Collatz undecidability,
  Kurtz–Simon `Π⁰₂`-completeness, small-modulus classification, coupled counter Collatz maps, and
  classical `3x + 1` dynamics belong to GeneralizedCollatzMaps (which consumes Layer 2 here).
- Standard 5-tuple `TM(n, m)` Turing machines, Universal Turing Machines, and Radó's Busy Beaver
  theory belong to TuringMachines (an independent foundational roadmap).
- Oracle programs, c.e. degrees, the arithmetical hierarchy `Σ⁰_n`/`Π⁰_n`, `totality`, and
  finite-injury priority constructions belong to ComputabilityTheory.
- Diophantine sets, MRDP, and Hilbert's tenth problem belong to
  LogicAndDefinabilityInNumberTheory Layer 4.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Computability/PartrecCode.lean`, `Partrec.lean`, `Halting.lean`, `RE.lean`,
  `Primrec/Basic.lean`, `Primrec/List.lean`: `Nat.Partrec`, `Nat.Partrec.Code`, `Computable`,
  `ComputablePred.halting_problem`, `Primcodable`.
- `Mathlib/Data/Nat/Prime/Defs.lean`, `Basic.lean`, `Infinite.lean`,
  `Mathlib/Data/Nat/GCD/Basic.lean`: `Nat.Prime`, `Nat.exists_infinite_primes`, `Nat.Coprime`.
- `Mathlib/Data/Fintype/Defs.lean`, `Basic.lean`: `Fintype`.

## References

- M. L. Minsky, "Recursive unsolvability of Post's problem of 'Tag' and other topics in theory of
  Turing machines", *Ann. of Math.* **74** (1961), 437–455; *Computation: Finite and Infinite
  Machines*, Prentice-Hall (1967), Chapter 14.
- J. M. Barzdin, "On a class of Turing machines (Minsky machines)", *Algebra i Logika* **1** (1963),
  42–51; R. Schroeppel, "A two counter machine cannot calculate `2^N`" (also crediting F. Yao,
  1971), MIT AI Memo 257 (1972).
- J. Cocke and M. Minsky, "Universality of tag systems with `P = 2`", *J. ACM* **11** (1964),
  15–20.
- M. Cook, "Universality in elementary cellular automata", *Complex Systems* **15** (2004), 1–40
  (§2, cyclic tag systems).
- J. H. Conway, "Unpredictable iterations", in *Proc. 1972 Number Theory Conference*, University of
  Colorado, Boulder (1972), pp. 49–52.
- J. H. Conway, "FRACTRAN: a simple universal programming language for arithmetic", in *Open
  Problems in Communication and Computation*, Springer (1987), pp. 4–26.
