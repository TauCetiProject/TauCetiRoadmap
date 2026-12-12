# Roadmap: omega-automata and parity games

**Summary.** A parity game is played on a directed graph whose vertices are split between two
players, 0 and 1, and carry natural-number priorities; every vertex has at least one outgoing
move. A token moves forever, the owner of the current vertex choosing the next one, and player 0
wins the resulting infinite play when the largest priority seen infinitely often is even, player 1
when it is odd. A positional strategy chooses the next vertex from the current vertex alone. A
deterministic parity automaton reads an infinite word and accepts it when the largest priority
seen infinitely often along its run is even; deterministic Muller automata, which accept according
to the set of states seen infinitely often, can be turned into deterministic parity automata, and
games whose winning condition is given by a deterministic parity automaton reduce to parity games.
This roadmap proves the basic theorems on both and connects them.

The headline theorems are these.

- *Positional determinacy.* On any arena, finite or infinite, whose priorities are bounded, there
  are two positional strategies, one for each player, such that from every vertex one of them wins.
  This is the theorem of Emerson and Jutla and of Mostowski, given a simpler proof by Zielonka.
- *Automaton states as memory.* If the winning condition of player 0 is the language
  of a deterministic parity automaton with bounded priorities reading the vertices of the play, then
  from every vertex one of the players wins with the automaton's states as memory. In a Muller game
  on a finite arena with `n` vertices, where the winner of a play is decided by the set of vertices
  it visits infinitely often, a memory with at most `n!` elements suffices for both players.
- *From Muller to parity.* The words on which the run of a finite automaton with `n` states visits
  infinitely often a set of states from a prescribed family are the language of a deterministic
  parity automaton with at most `(n + 1)!` states and priorities between `1` and `2n`.
- *Strictness of the parity hierarchy.* No finite deterministic parity automaton with priorities
  between `1` and `k + 1` accepts the words over the letters `0, …, k` whose largest letter seen
  infinitely often is even, while priorities `0, …, k` suffice.

Two finite deterministic parity automata that agree on the ultimately periodic words accept the
same words, so the languages of two such automata differ exactly when they differ on a word of the
form `u v v v …` with finite words `u` and `v`.

The roadmap builds on Mathlib's deterministic finite automata, whose transition function and start
state are used to read infinite words, and on Mathlib's filters, in which "infinitely often" is
`∃ᶠ n in atTop`. Layer 1 defines arenas, plays, positional strategies and the parity condition, and
proves uniform positional strategies for conditions that ignore finite prefixes, positional
determinacy and the description of a winning positional strategy by its cycles. Layer 2 adds
strategies with memory, reads infinite words with Mathlib automata, proves the property of the
latest appearance record and the two determinacy theorems with memory. Layer 3 proves the three
theorems on deterministic parity automata. Layer 2 uses 1.2; Layer 3 uses 2.1 and no game.

## Conventions

- **Players and priorities.** The players are the elements `0` and `1` of `Fin 2`. A sequence
  `c : ℕ → ℕ` satisfies the parity condition of player `i` (`ParityWins i c`) when some `p` with
  `p % 2 = i` is taken by `c` infinitely often and `c n ≤ p` for all large `n`; `p` is then the
  largest value taken infinitely often. A bounded sequence satisfies the condition of exactly one
  player; an unbounded one, for instance `c n = n`, satisfies neither.
- **Arenas and plays.** An `Arena V` has `owner : V → Fin 2`, a relation `Move` and the property
  that every vertex has a move. A play is a sequence `π : ℕ → V` with `Move (π n) (π (n + 1))` for
  all `n`. A winning condition is a set `W` of sequences `ℕ → V`; player `i` wins a play in `W`.
  For priorities `Ω : V → ℕ` the parity condition of `i` is `{π | ParityWins i fun n ↦ Ω (π n)}`.
- **Positional strategies.** A positional strategy of player `i` is a function `σ : V → V`. It
  wins `W` from `v` (`WinsFrom G W i σ v`) when `σ u` is a move of `u` for every vertex `u` of `i`
  and every play from `v` with `π (n + 1) = σ (π n)` whenever `i` owns `π n` lies in `W`. The plays
  quantified over are all plays the opponent can produce, by any rule whatever; so a winning
  positional strategy wins against every strategy of the opponent, with or without memory.
- **Memory.** A strategy of player `i` with memory `M` is an initial memory `m₀`, an update
  `upd : M → V → M` and a choice `nxt : M → V → V`. Along a play `π` the memory is `μ 0 = m₀`,
  `μ (n + 1) = upd (μ n) (π n)`, so `μ n` has read `π 0, …, π (n - 1)`, and at a vertex `π n` of
  `i` the strategy moves to `nxt (μ n) (π n)` (`WinsFromWithMemory`). A positional strategy is
  the case of a one-element memory.
- **Automata on infinite words.** An automaton is a Mathlib `DFA α σ`; its accepting set plays no
  role. Its run on `x : ℕ → α` is `dfaRun A x n`, the state reached after reading
  `x 0, …, x (n - 1)`, so `dfaRun A x 0 = A.start` and
  `dfaRun A x (n + 1) = A.step (dfaRun A x n) (x n)`. With priorities `Ω : σ → ℕ` it accepts `x`
  when `ParityWins 0 fun n ↦ Ω (dfaRun A x n)` (`parityLanguage A Ω`). The Muller language of `A`
  for a family `F : Set (Set σ)` is the set of `x` with `{q | ∃ᶠ n in atTop, dfaRun A x n = q} ∈ F`.
- **Ultimately periodic.** A word `x` is ultimately periodic when there are `N` and `p > 0` with
  `x (n + p) = x n` for all `n ≥ N`.
- **Cardinalities.** `Nat.card` counts the elements of a finite type.

## Layer 1: parity games and positional strategies

### 1.0 Definitions

`ParityWins`, `Arena`, `Arena.IsPlay` and `Arena.WinsFrom`, as in the Conventions.

### 1.1 Uniform positional strategies for prefix-independent conditions

Let `G` be an arena and `W` a winning condition with `(fun n ↦ π (n + 1)) ∈ W ↔ π ∈ W` for every
sequence `π`. Then each player `i` has one positional strategy `σ` that wins `W` from every vertex
from which some positional strategy of `i` wins `W`
(`exists_uniform_winsFrom_of_shift_invariant`).

Check. The hypothesis on `W` cannot be dropped. Take vertices `p, q, x, y, z`, all owned by player
`0`, with moves `p → x`, `q → x`, `x → y`, `x → z`, `y → y`, `z → z`, and `W` the plays that start
at `p` and have `y` as third vertex, or start at `q` and have `z` as third vertex. From `p` the
strategy choosing `y` at `x` wins and from `q` the one choosing `z` wins, but no strategy wins
from both. This `W` is not invariant under deleting the first vertex.

*Needs:* nothing beyond the definitions and the existence of a well-order on every type
(`WellOrderingRel`, `WellOrderingRel.isWellOrder`).

Source: S. Le Roux, Lemma 1. Route (Le Roux's proof). Let `R` be the set of vertices from which
some positional strategy of `i` wins `W`, choose for each `u ∈ R` such a strategy `σ_u`, and fix a
well-order `≺` of `V`. For `v ∈ R` let `f v` be the `≺`-least `u ∈ R` such that `σ_u` wins from
`v`. Put `σ v = σ_{f v} v` for `v ∈ R` and let `σ v` be a move of `v` otherwise; `σ` chooses moves.

(a) *Strategies win along their plays.* If `τ` wins from `v` and `π` is a play from `v` that
follows `τ`, then `τ` wins from `π n`: a play `ρ` from `π n` following `τ`, prefixed by
`π 0, …, π (n - 1)`, is a play from `v` following `τ`, since following a positional strategy is a
condition on consecutive vertices; so it lies in `W`, and deleting its first `n` vertices
(`n` uses of the hypothesis on `W`) gives `ρ ∈ W`. The same argument applies to a finite path from
`v` following `τ`, which extends to a play following `τ` because every vertex has a move.

(b) Let `π` be a play from `v ∈ R` following `σ`. Put `t₀ = 0`, and while defined let `t_{j+1}`
be the least `n ≥ t_j` such that `i` owns `π n` and `π (n + 1) ≠ σ_{u_j} (π n)`, where
`u_j = f (π t_j)`. By induction `π t_j ∈ R`: the path `π t_j, …, π t_{j+1}` follows `σ_{u_j}`, so
by (a) `σ_{u_j}` wins from `π t_{j+1}`, whence `π t_{j+1} ∈ R` and `f (π t_{j+1}) ⪯ u_j`; and
`σ_{f (π t_{j+1})} (π t_{j+1}) = σ (π t_{j+1}) = π (t_{j+1} + 1) ≠ σ_{u_j} (π t_{j+1})`, so
`u_{j+1} ≺ u_j`. A `≺`-decreasing sequence is finite, so there is a last `t = t_j`; the play
`n ↦ π (t + n)` follows `σ_{u_j}` from `π t`, at which `σ_{u_j}` wins, so it lies in `W`, and `t`
uses of the hypothesis give `π ∈ W`.

### 1.2 Positional determinacy of parity games

Let `G` be an arena and `Ω : V → ℕ` priorities with `Ω v ≤ d` for all `v`. Then there are
positional strategies `σ₀` and `σ₁` such that for every vertex `v`, `σ₀` wins the parity condition
of player `0` from `v` or `σ₁` wins the parity condition of player `1` from `v`
(`exists_positional_determinacy`). No finiteness of `V` is assumed. The two cases exclude each
other, since a play following both strategies satisfies the condition of only one player.

Check. The bound cannot be dropped. On `V = ℕ` with the moves `n → n + 1`, any owners and
`Ω n = n`, the only play from `0` is `n ↦ n`, whose priorities have no largest value taken
infinitely often, so neither player wins from `0`.

*Needs:* 1.1; nothing from the libraries beyond the definitions.

Source: S. Le Roux, Theorem 3, which credits the theorem to Emerson and Jutla, to Mostowski and to
Zielonka. Route (Le Roux's shorter proof). The parity condition of each player is invariant under
deleting the first vertex, so 1.1 applies to it. Call a vertex *absorbing* if its only move is to
itself, *vanishing* if no move enters it, and *relevant* otherwise. A play visits a vanishing vertex
at most at time `0`, and once it reaches an absorbing vertex it stays there; so from time `1` on it
visits only relevant vertices or is eventually constant at an absorbing vertex. A *relevant
priority* is the priority of a relevant vertex. Since `Ω ≤ d`, every play satisfies the condition
of exactly one player, and there are at most `d + 1` relevant priorities. The claim, for all arenas
on types of the universe of `V` with bounded priorities, is proved by induction on the number `r`
of relevant priorities.

*Base, `r = 0`.* Every vertex is absorbing or vanishing, and a move out of a vanishing vertex ends
at an absorbing one. Let each player, at a vanishing vertex of its own, move to an absorbing vertex
whose priority has its parity if there is one, and anywhere otherwise. From an absorbing vertex `w`
the player of the parity of `Ω w` wins; from a vanishing vertex of player `j` with a move to an
absorbing vertex of parity `j`, player `j` wins; otherwise every move leads to an absorbing vertex
of the other parity and the other player wins.

*First step.* For an arena `G` with `r ≥ 1` relevant priorities, let `k` be the largest, `i` its
parity, and `D` the set of relevant vertices of priority `k`, and assume the claim for fewer than
`r` relevant priorities. Form `G⁺` on `V ⊕ D`: a vertex of `V` keeps its owner, priority and moves,
except that a move into `v ∈ D` is redirected to the copy `ṽ`; each copy `ṽ` has the single move
`ṽ → ṽ` and priority `k`. In `G⁺` the vertices of `D` are vanishing, the copies are absorbing, and
every relevant vertex of `G⁺` is a relevant vertex of `G` not in `D`, so `G⁺` has fewer than `r`
relevant priorities. Let `σ⁺` (for `i`) and `τ⁺` (for the other player) be given by the induction
hypothesis, and let `σ` and `τ` be their compositions with the map sending `ṽ` to `v`. A sequence
of vertices of `V` that enters `D` at most at time `0` is a play of `G` following `σ` exactly when
it is a play of `G⁺` following `σ⁺`, and likewise for `τ`. If `σ⁺` wins from every vertex of `G⁺`, then
`σ` wins in `G` from every vertex: a play that visits `D` infinitely often has largest priority
seen infinitely often `k`, since from time `1` on it never reaches an absorbing vertex (it would
stay there, outside `D`) and so visits only relevant vertices, whose priorities are at most `k`;
one that visits `D` finitely often is, after its last visit, a play of `G⁺` following `σ⁺`, and
wins by the invariance of the condition. Otherwise `τ⁺` wins from some vertex `x`; `x` is not a
copy, whose only play has priority `k` forever. Then `τ` wins in `G` from `x`: if a play from `x`
following `τ` first entered `D` at time `n + 1`, the path `π 0, …, π n` followed by the copy of
`π (n + 1)` forever would be a play of `G⁺` from `x` following `τ⁺` won by `i`; so the play does not
enter `D` after time `0` and is a play of `G⁺` following `τ⁺`. So if `V` is nonempty, some vertex is
won by a positional strategy of one of the players.

*Second step.* Let `G` have `r` relevant priorities, let `σ` and `τ` be given by 1.1 for the two
players, with winning sets `R₀` and `R₁`, and suppose `U = V \ (R₀ ∪ R₁)` is nonempty. A vertex
`u ∈ U` of player `j` has no move into `R_j` (moving there and then following the strategy of `j`
would win, by (a) of 1.1 and the invariance of the condition), and has a move into `U` (otherwise
all its moves enter `R_{1-j}` and player `1 - j` wins from `u`). So the moves inside `U` form an
arena `G⁻` on the subtype `U`, and its relevant vertices are relevant in `G`, so the first step,
or the base case if `G⁻` has no relevant priority, applies: some `u ∈ U` is won in `G⁻` by a positional strategy `ρ` of some player `j`. In `G` the strategy that follows `ρ`
on `U` and the strategy of `j` from 1.1 on `R_j` wins from `u`: a play following it stays in `U`,
where it is a play of `G⁻` following `ρ`, or enters `R_j`, since no move from `U` enters `R_{1-j}`
at a vertex of `1 - j` and `ρ` stays in `U`; after entering `R_j` it follows the strategy of `j`,
which wins from there, and the invariance of the condition concludes. This contradicts `u ∉ R_j`.
So `R₀ ∪ R₁ = V`, and `σ`, `τ` are the required strategies.

### 1.3 Cycles of a winning positional strategy

Let `V` be finite and let `σ` be a positional strategy of player `i` such that `σ u` is a move of
`u` for every vertex `u` of `i`. Then `σ` wins the parity condition of `i` from `v` if and only if,
for every play `π` from `v` following `σ` and all `m < n` with `π m = π n`, the largest of
`Ω (π m), …, Ω (π (n - 1))` has remainder `i` modulo `2` (`winsFrom_parity_iff`).

Checks. Finiteness cannot be dropped: on `V = ℕ` with the moves `n → n + 1` and `Ω = 1`, no play
repeats a vertex, so the right side holds for player `0`, while the only play from `0` is won by
player `1`. The hypothesis that `σ` chooses moves cannot be dropped: on two vertices `a`, `b` of
player `0` with the moves `a → a` and `b → b`, `Ω = 0` and `σ a = b`, no play from `a` follows
`σ`, so the right side holds, while `σ` does not choose a move at `a`.

*Needs:* `Finite.exists_infinite_fiber`, `Filter.frequently_atTop` (Mathlib).

(Proved here.) If the right side fails for a play `π` and `m < n` with `π m = π n`, the sequence
equal to `π` before `m` and then repeating `π m, …, π (n - 1)` forever is a play from `v` following
`σ` (each of its consecutive pairs is a consecutive pair of `π`), and the largest priority it takes
infinitely often is the largest of `Ω (π m), …, Ω (π (n - 1))`, which has the wrong parity; so `σ`
does not win. Conversely let `π` be a play from `v` following `σ`. As `V` is finite, the set `I` of
vertices visited infinitely often is nonempty and there is `T` with `π n ∈ I` for `n ≥ T`; let
`p` be the largest priority on `I`, taken at `u ∈ I`. Then `Ω (π n) = p` infinitely often and
`Ω (π n) ≤ p` for `n ≥ T`; choosing visits `T ≤ m < n` of `u`, the largest priority on
`π m, …, π (n - 1)` is `p`, so `p % 2 = i` and `π` satisfies the condition of `i`.

### Examples

- On three vertices `a`, `b`, `c` with the moves `a → b`, `b → a`, `b → c`, `c → b`, the vertex `b`
  of player `0` and priorities `Ω a = 1`, `Ω b = 0`, `Ω c = 2`, the strategy choosing `c` at `b`
  wins for player `0` from every vertex, and the strategy choosing `a` wins from no vertex: its
  cycle `a, b` has largest priority `1`.
- On every arena with at most three vertices and priorities at most `3`, the vertices from which
  some positional strategy of a player wins form the winning set of a single positional strategy of that player, and these two sets
  partition the vertices.

### Dependencies

1.1 uses only the definitions. 1.2 uses 1.1. 1.3 uses the definitions and Mathlib.

## Layer 2: games with memory

### 2.0 Definitions

`Arena.WinsFromWithMemory`, `dfaRun` and `parityLanguage`, as in the Conventions. Only the start
state and the transition function of a Mathlib `DFA` are used; its accepting set plays no role in
this roadmap.

### 2.1 The latest appearance record

Let `β` be finite, `s : ℕ → β`, and `r : ℕ → List β` with `r 0` listing every element of `β`
exactly once and `r (k + 1) = s k :: (r k).erase (s k)`; so `r k` lists the elements that occur among
`s 0, …, s (k - 1)` in the order of their latest appearances, the most recent first, followed by
the others in their order in `r 0`. Let `h k` be the position
of `s k` in `r k` (counted from `0`) and `S k` the set of the first `h k + 1` entries of `r k`. For a
family `F` of subsets of `β`, give time `k` the priority `2 * h k + 2` if `S k ∈ F` and
`2 * h k + 1` otherwise. Then these priorities satisfy the parity condition of player `0` if and
only if the set of elements occurring infinitely often in `s` belongs to `F`
(`parityWins_latestAppearance_iff`).

Check. More precisely, the largest priority occurring infinitely often is `2 |I|` if the set `I`
of elements occurring infinitely often is in `F`, and `2 |I| - 1` otherwise. For `β = {a, b}`,
`r 0 = [a, b]` and `s = a, b, a, b, …`, the positions are `h 0 = 0` and `h k = 1` for `k ≥ 1`, with
`S k = {a, b}` for `k ≥ 1`, so the priorities from time `1` on are `4` if `{a, b} ∈ F` and `3`
otherwise.

*Needs:* `Finite.exists_infinite_fiber`, `Filter.frequently_atTop` (Mathlib).

Source: the latest appearance record is due to Gurevich and Harrington, as stated by Casares,
Colcombet, Fijalkow and Lehtinen (Section 1); the property used is T. Wilke, Remark 3. (Proved
here.) Let `I` be the set of elements occurring infinitely often, nonempty since `β` is finite, and
choose `T` such that `s k ∈ I` for `k ≥ T`, and `T' ≥ T` such that every element of `I` occurs among
`s T, …, s (T' - 1)`. For `k ≥ T'` the first `|I|` entries of `r k` are the elements of `I`, since the
front entries of `r k` are the most recently seen distinct elements and from `T` on only elements
of `I` are seen. So for `k ≥ T'`: `h k < |I|`, `S k ⊆ I`, and the priority is at most `2 |I|`; if
`h k < |I| - 1` it is at most `2 |I| - 2`; and if `h k = |I| - 1` then `S k = I` and the priority is
`2 |I|` or `2 |I| - 1` according as `I ∈ F`. The entry at position `|I| - 1` of `r k` keeps its
position until it is seen again, because seeing an element at position `h` moves only the entries
at positions below `h`; as it is seen infinitely often, `h k = |I| - 1` holds for infinitely many
`k`. Hence the largest priority occurring infinitely often is `2 |I|` if `I ∈ F` and `2 |I| - 1`
otherwise, which is even exactly when `I ∈ F`.

### 2.2 Games with a deterministic parity condition

Let `G` be an arena on `V`, `A : DFA V σ` an automaton reading vertices, and `Ω : σ → ℕ` with
`Ω q ≤ d` for all `q`. Player `0` wins the plays in `parityLanguage A Ω` and player `1` the others.
Then there are choices `nxt₀` and `nxt₁ : σ → V → V` such that from every vertex `v`, player `0`
wins with memory `σ`, initial memory `A.start`, update `A.step` and choice `nxt₀`, or player `1`
wins with the same memory and update and choice `nxt₁` (`exists_determinacy_parityLanguage`).
Neither `V` nor `σ` need be finite.

*Needs:* 1.2; `DFA.evalFrom_append_singleton`, `List.ofFn_succ'` (Mathlib).

(Proved here.) Form the arena `G × A` on `V × σ`: the vertex `(u, q)` has the owner of `u`, the
priority `Ω q ≤ d`, and the moves `(u, q) → (u', A.step q u)` for the moves `u → u'` of `G`; every
vertex has a move. By 1.2 there are positional strategies `σ₀*` and `σ₁*` of `G × A` such that from
every vertex one of them wins its player's parity condition. Put `nxt_j q u` equal to the first
component of `σ_j* (u, q)`; at a vertex of `j` it is a move of `u`. If `π` is a play of `G` from
`v` following `nxt_j` with memory `μ`, `μ 0 = A.start`, `μ (n + 1) = A.step (μ n) (π n)`, then
`n ↦ (π n, μ n)` is a play of `G × A` from `(v, A.start)` following `σ_j*`, and
`μ n = dfaRun A π n` by induction (Mathlib's `DFA.evalFrom_append_singleton` with
`List.ofFn_succ'`). If `σ₀*` wins from `(v, A.start)` the priorities `Ω (dfaRun A π n)` satisfy the
condition of `0`, so `π ∈ parityLanguage A Ω`; if `σ₁*` wins, they satisfy the condition of `1`,
hence not that of `0`, so `π` is not in the language. Every vertex `(v, A.start)` is won by one of
the two strategies.

### 2.3 Muller games

Let `V` be finite and `F` a family of subsets of `V`; player `0` wins a play when the set of
vertices it visits infinitely often belongs to `F`, and player `1` wins the other plays. Then there
are a finite type `M` with at most `(Nat.card V)!` elements, an initial memory `m₀`, an update
`upd` and choices `nxt₀`, `nxt₁` such that from every vertex one of the players wins with memory
`(m₀, upd)` and its choice (`exists_determinacy_muller`).

Check. Memory is needed. On vertices `a`, `b`, `c` with the moves `a → b`, `b → a`, `b → c`,
`c → b`, `b` owned by player `0` and `a`, `c` by player `1`, and `F = {{a, b, c}}`, player `0`
wins from every vertex by alternating between `a` and `c`, while each of its two positional
strategies produces, from every vertex, a play visiting infinitely often only `{a, b}` or only
`{b, c}`; the positional strategy of player `1` wins from no vertex.

*Needs:* 1.2, 2.1; `Fintype.card_equiv` (Mathlib).

(Proved here.) Let `n = Nat.card V` and `M = Fin n ≃ V`, which has `n!` elements
(`Fintype.card_equiv`); read `m ∈ M` as the list `m 0, …, m (n - 1)` of all vertices, take any
`m₀`, and let `upd m u` be `m` with `u` moved to the front. Form the arena on `V × M` with the
vertex `(u, m)` owned by the owner of `u`, the moves `(u, m) → (u', upd m u)` for the moves `u → u'` of
`G`, and the priority of 2.1: `2 h + 2` or `2 h + 1`, where `h` is the position of `u` in `m`,
according as the first `h + 1` entries of `m` form a set in `F`; it is at most `2n`. By 1.2 there
are positional strategies `σ₀*` and `σ₁*` of this arena such that from every vertex one of them
wins. Put `nxt_j m u` equal to the first component of `σ_j* (u, m)`. A play `π` from `v` following
`nxt_j` with memory `μ` gives the play `n ↦ (π n, μ n)` from `(v, m₀)` following `σ_j*`, and the
lists of the `μ n` satisfy the hypotheses of 2.1 for `s = π`. By 2.1, the priorities along it
satisfy the condition of `0` exactly when the set of vertices `π` visits infinitely often is in
`F`; so the strategy winning from `(v, m₀)` wins the Muller condition of its player from `v`.

### Examples

- With the automaton of 2.2 that remembers the last vertex (states `V`, `A.step q u = u`), the run
  at time `n + 1` is `π n`, so a parity condition on the run is a parity condition on the play
  delayed by one step, and 2.2 gives strategies whose memory is the previously visited vertex.
- In the example of the Check of 2.3, the memory of 2.3 has `3! = 6` elements; a memory of two
  elements, recording whether `a` or `c` was visited last, already suffices for player `0`.

### Dependencies

2.1 uses the definitions and Mathlib. 2.2 uses 1.2. 2.3 uses 1.2 and 2.1.

## Layer 3: deterministic parity automata

### 3.1 From Muller to parity

Let `A : DFA α σ` with `σ` finite and `n = Nat.card σ`, and let `F` be a family of sets of states.
Then there are a finite type `σ'` with at most `(n + 1)!` elements, an automaton `A' : DFA α σ'` and
priorities `Ω'` with values between `1` and `2n` such that `parityLanguage A' Ω'` is the Muller
language of `A` for `F` (`exists_parityLanguage_eq_muller`).

*Needs:* 2.1; `Fintype.card_equiv`, `Nat.factorial_succ` (Mathlib).

Source: T. Wilke, Theorem 5, with `(n + 1)!` states and at most `2n` priorities. Route (a variant
of the construction before Wilke's Theorem 5: the record of latest appearances of the states of `A`
is kept as a permutation with the current state at the front, together with the position at
which the current state was found). Since `A.start` exists, `n ≥ 1`.
Let `σ' = (Fin n ≃ σ) × Fin n`, which has `n! · n ≤ (n + 1)!` elements (`Fintype.card_equiv`,
`Nat.factorial_succ`); read `ℓ : Fin n ≃ σ` as a list of all states. The start state is `(ℓ₀, 0)`
for some `ℓ₀` with `ℓ₀ 0 = A.start`. On the letter `a` the state `(ℓ, h)` goes to `(ℓ', h')`, where
`q' = A.step (ℓ 0) a`, `h'` is the position of `q'` in `ℓ`, and `ℓ'` is `ℓ` with `q'` moved to the
front. The priority of `(ℓ, h)` is `2h + 2` if `{ℓ 0, …, ℓ h} ∈ F` and `2h + 1` otherwise, between
`1` and `2n`. Write `dfaRun A' x k = (ℓ_k, h_k)`; by induction `ℓ_k 0 = dfaRun A x k`. Put
`r j = ℓ_j` and `s j = dfaRun A x (j + 1)`: `r 0 = ℓ₀` lists every state once and `r (j + 1)` is
`r j` with `s j` moved to the front, as in 2.1; `h_{j+1}` is the position of `s j` in `r j`, and
the first `h_{j+1} + 1` entries of `r j` form the same set as `ℓ_{j+1} 0, …, ℓ_{j+1} h_{j+1}`. So
the priorities of `dfaRun A' x (j + 1)` are those of 2.1 for `s` and `r`, and 2.1, together with the
fact that a shift by one step changes neither the parity condition nor the set of states occurring
infinitely often, gives the equality of the two languages.

### 3.2 Ultimately periodic words

Let `σ` and `σ'` be finite, `A : DFA α σ`, `A' : DFA α σ'` and `Ω`, `Ω'` priorities. If
`parityLanguage A Ω` and `parityLanguage A' Ω'` contain the same ultimately periodic words, they are
equal (`parityLanguage_eq_of_ultimately_periodic`).

Check. Finiteness cannot be dropped. Over `{0, 1}` let `w` be the word `1 0 1 0 0 1 0 0 0 1 …`
(blocks of `0` of lengths `1, 2, 3, …` separated by `1`), which is not ultimately periodic. The
automaton with states the finite words, start the empty word and `step q a = q ++ [a]`, with
priority `2` on the prefixes of `w` and `1` elsewhere, accepts exactly `w`; the one with all
priorities `1` accepts nothing. They agree on all ultimately periodic words.

*Needs:* `Finite.exists_infinite_fiber`, `Filter.frequently_atTop` (Mathlib).

(Proved here.) Suppose `x` is accepted by the first automaton and not by the second (the other
case is symmetric). Consider the pairs `z k = (dfaRun A x k, dfaRun A' x k)`, in the finite type
`σ × σ'`, and the set `J` of pairs occurring infinitely often. The largest priority occurring
infinitely often along the first run is the largest `Ω` of a first component in `J`, and similarly
for the second; so the first is even and the second is not even or does not exist, which for a
finite set of states means it is odd. Choose `T` with `z k ∈ J` for `k ≥ T`, a pair `z₀ ∈ J`,
times `T ≤ k₀ < k₁` with `z k₀ = z k₁ = z₀` such that every element of `J` occurs among
`z k₀, …, z (k₁ - 1)`. Let `y` be `x` before `k₀` followed by the block `x k₀, …, x (k₁ - 1)`
repeated forever. Both automata are deterministic, so on `y` the pairs are `z 0, …, z (k₁ - 1)` and
then the block `z k₀, …, z (k₁ - 1)` repeated, whose set is `J`. So `y` is ultimately periodic, with
`N = k₀` and `p = k₁ - k₀`, and is accepted by the first automaton and not by the second.

### 3.3 Strictness of the parity hierarchy

Let `k ∈ ℕ`, `σ` finite, `A : DFA (Fin (k + 1)) σ` and `Ω` with `1 ≤ Ω q ≤ k + 1` for all `q`.
Then `parityLanguage A Ω` is not the set of words `x` over `{0, …, k}` whose largest letter
occurring infinitely often is even (`parityLanguage_ne_parityWins`).

Checks. Both bounds on `Ω` are needed. With states `Fin (k + 1)`, start `0`, `step q a = a` and
priorities `Ω q = q` (from `0` to `k`), the run at time `n + 1` is the letter `x n`, so the
automaton accepts exactly that set; with `Ω q = q + 2` (from `2` to `k + 2`) it accepts the same
words. For `k = 1` every automaton with at most four states and priorities in `{1, 2}` disagrees
with the set of 3.3 on an ultimately periodic word `u v v v …` with `|u| ≤ 4` and `|v| ≤ 4`, and
for `k = 2` every automaton with at most three states and priorities in `{1, 2, 3}` does so on one
with `|u| ≤ 3` and `|v| ≤ 3`. Periods of length at most `3` do not suffice for four states: the
automaton over `{0, 1}` with states `0, 1, 2, 3`, start `0`, the letter `1` leading to `1` from
every state, the letter `0` leading from `0` to `0`, from `1` to `2`, from `2` to `3` and from `3`
to `0`, and priority `2` only at `0`, agrees with the set on every word `u v v v …` with
`|v| ≤ 3` but accepts `1 0 0 0 1 0 0 0 …`.

*Needs:* `Finite.exists_infinite_fiber` (Mathlib).

Context: the strictness of the hierarchy of deterministic parity automata goes back to Wagner,
Kaminski and Mostowski (Casares, Colcombet, Fijalkow and Lehtinen, Section 2.2). (Proved here.) Write
`L` for the set of words in question and suppose `parityLanguage A Ω = L`. A *loop* at a state `q`
is a nonempty finite word `y` with `A.evalFrom q y = q`; its priority `P (q, y)` is the largest `Ω`
of the states visited while reading `y` from `q`. If `q` is reachable from `A.start`, by a word
`u`, then on the word `u y y y …` the run is eventually periodic and the states it visits infinitely
often are those visited while reading `y` from `q`; so `P (q, y)` is even exactly when the largest
letter of `y` is even, as `L` requires.

Claim: for every `j ≤ k` and every reachable state `q` there are a state `q'` reachable from `q` by
a word with letters at most `j` and a loop `y` at `q'` with letters at most `j`, containing `j`, and
with `P (q', y) ≥ j + 2`. For `j = 0`: reading `0` repeatedly from `q` eventually cycles; at a state
`q'` of the cycle, the loop `0ᶜ` (`c` the cycle length) has an even priority, which is at least `2`
since `Ω ≥ 1`. From `j` to `j + 1`: starting from `q₀ = q`, read the letter `j + 1` to reach `p₁`,
apply the claim for `j` at `p₁` to get `q₁` and a loop `y₁`, read `j + 1` from `q₁` to reach `p₂`,
and so on. As `σ` is finite, `q_a = q_b` for some `1 ≤ a < b`. The word `Y` consisting of `y_a`,
then the letter `j + 1` and the path to `q_{a+1}`, then `y_{a+1}`, and so on up to the path to
`q_b`, is a loop at `q_a` with letters at most `j + 1` and containing `j + 1`, so `P (q_a, Y)` is
odd if `j + 1` is odd and even otherwise; since `Y` begins with `y_a`, `P (q_a, Y) ≥ j + 2`. So
`P (q_a, Y) ≥ j + 3`. The claim for `j = k` gives a state of priority at least `k + 2`,
contradicting `Ω ≤ k + 1`.

### Examples

- Over the alphabet `{0, 1}` (`k = 1`), `L` is the set of words with finitely many `1`, and 3.3
  says that no finite automaton with priorities `1` and `2` accepts it. Priorities `1` and `2` are
  the Büchi condition (accept when priority `2` is seen infinitely often), so this is the classical
  fact that the words with finitely many `1` are not accepted by a deterministic Büchi automaton.
  That fact, for automata with any set of states, is proved in cslib and in atlas-lean (*Prior
  formalization* below); the cases `k ≥ 2` are not.
- For every finite automaton with at most three states over two letters and every family of sets
  of states, the automaton of 3.1 accepts the same ultimately periodic words with a prefix of length
  at most `2` and a period of length at most `3` as the Muller condition, and has at most `n · n!`
  reachable states and priorities between `1` and `2n`.

### Dependencies

3.1 uses 2.1. 3.2 and 3.3 use the definitions and Mathlib.

## Scope and ownership

This roadmap owns arenas with owners in `Fin 2`, winning conditions as sets of plays, positional
strategies and strategies with memory, the parity condition on sequences, and parity acceptance of
infinite words by Mathlib automata, together with the nine theorems above. Neither Mathlib nor Tau
Ceti has languages of infinite words, Büchi, Muller or parity automata, or games on graphs with
infinite plays. No roadmap on main treats automata on infinite words or parity games. Games with an arbitrary payoff
set on the space of sequences, in which the players choose letters (Gale–Stewart games), and Borel
determinacy are not treated; the games here are played on a graph, with winning conditions that are
sets of plays: conditions unchanged by deleting the first vertex in 1.1, parity conditions in 1.2
and 1.3, languages of deterministic parity automata reading the play in 2.2, and Muller
conditions in 2.3.

Not treated: nondeterministic Büchi automata and the closure properties of ω-regular languages,
McNaughton's theorem (every ω-regular language is the language of a deterministic Muller
automaton), Safra's construction and lower bounds for determinization and complementation,
Landweber's topological characterization, monadic second-order logic on infinite words, the
algorithmic complexity of solving parity games, and tree automata.

**Prior formalization.** The public Lean developments below treat automata on infinite words, and
one of them parity games. Two of them prove the case `k = 1` of 3.3; none proves 1.1, positional
determinacy, the cycle description 1.3, the latest appearance record, determinacy with memory,
the translation from Muller to parity automata, or 3.2. They cannot be imported here,
as this repository depends only on Mathlib and Tau Ceti, so the definitions are stated afresh in the
shape above: players in `Fin 2`, a winning condition as a set of plays, the legality of a strategy
as part of winning, and Mathlib's `DFA` for automata.

- [cslib](https://github.com/leanprover/cslib) (Apache-2.0; read at commit `474b002`), on infinite
  sequences `ωSequence` and languages `ωLanguage`, with nondeterministic Büchi automata (`NA.Buchi`)
  and deterministic Büchi and Muller automata (`DA.Buchi`, `DA.Muller`,
  `Cslib/Computability/Automata/DA/Basic.lean`). In
  `Cslib/Computability/Languages/OmegaRegularLanguage.lean`: Büchi's description of ω-regular
  languages as finite unions of languages `L · M^ω` (`IsRegular.eq_fin_iSup_hmul_omegaPow`), closure
  under union, intersection, concatenation with a regular language and complement
  (`IsRegular.compl`), that the `ω`-power of a regular language is ω-regular, and the existence of an ω-regular language accepted by no deterministic
  Büchi automaton, finite or not (`IsRegular.not_da_buchi`); McNaughton's theorem is stated there
  without proof (`IsRegular.iff_da_muller`). The language used is that of the words over `Fin 2`
  that are eventually `0` (`Cslib/Computability/Languages/ExampleEventuallyZero.lean`), which is
  the case `k = 1` of 3.3 for automata with any set of states.
- [AutomataTheory](https://github.com/ctchou/AutomataTheory) of Ching-Tsun Chou (Apache-2.0; read at
  commit `f196548`), on sequences `Stream'`: McNaughton's theorem in
  `AutomataTheory/Languages/DetMullerLang.lean` (`omega_reg_lang_iff_det_muller_lang`, by Choueka's
  method), with closure of deterministic Muller languages under complement, intersection and union;
  Rabin and Streett acceptance are defined (`NA.RabinAccept`, `NA.StreettAccept`); nothing on
  parity automata or games.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (read at commit `f99a5a5dc`), over
  cslib: parity games with positional strategies and the disjointness of the two winning regions
  (`CSLibExt/Computability/Games/Parity.lean`, `ParityGame.disjoint_winningRegion`); attractors,
  the positional attractor strategy and traps (`CSLibExt/Computability/Games/Attractor.lean`,
  for instance `mem_attractor_iff`, `isTrap_compl_attractor`); nondeterministic parity automata
  with the translation of Büchi automata into them
  (`CSLibExt/Computability/Automata/NA/Parity.lean`, `Buchi.language_toParity`), and Rabin and
  Streett automata with translations of parity automata into Rabin, Streett and Muller automata
  (`CSLibExt/Computability/Automata/NA/RabinStreett.lean`); emptiness of Büchi automata through
  lassos (`CSLibExt/Computability/Automata/NA/BuchiEmptiness.lean`); the case `k = 1` of 3.3 for
  the eventually-`0` words (`CSLibExt/Computability/Languages/BuchiDeterminism.lean`,
  `not_exists_da_buchi_eventuallyZero`); and, as statements without proof, positional determinacy
  of finite parity games (`parity_positional_determinacy_wanted`), the correctness of Zielonka's
  recursive solver (`zielonka_solver_wanted`), McNaughton's theorem (`mcNaughton_wanted`) and
  Church's synthesis problem for deterministic parity specifications (`church_synthesis_wanted`),
  in `WantedExt/TheoryOfComputation/`.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit `c948577d`), in
  `LeanPool/LeanModelChecking/`: alternating Büchi automata turned into nondeterministic Büchi
  automata (`ABW.toNBW.lang_eq`) and an equivalent nondeterministic Büchi automaton for every
  formula of linear temporal logic (`for_any_LTL_formula_exists_an_equivalent_NBW`); nothing on
  parity automata or games.

In the Isabelle Archive of Formal Proofs, Dittmann's entry Parity_Game proves positional
determinacy of parity games, for finite and infinite games. An implementer may reuse ideas from
these developments, respecting their licences.

## Exact supplier contracts

### From Mathlib

- `DFA α σ` (`Mathlib/Computability/DFA.lean`): `step : σ → α → σ`, `start : σ`, `accept : Set σ`;
  `DFA.eval`, `DFA.evalFrom`, and `DFA.evalFrom_append_singleton`:
  `M.evalFrom s (x ++ [a]) = M.step (M.evalFrom s x) a`.
- `List.ofFn_succ'` (`Mathlib/Data/List/OfFn.lean`): `List.ofFn f` over `Fin (n + 1)` is the list
  over `Fin n` followed by `f (Fin.last n)`.
- `Filter.frequently_atTop` (`Mathlib/Order/Filter/AtTopBot/Basic.lean`):
  `(∃ᶠ x in atTop, p x) ↔ ∀ a, ∃ b ≥ a, p b`, in a nonempty directed preorder.
- `Finite.exists_infinite_fiber` (`Mathlib/Data/Fintype/Pigeonhole.lean`): a map from an infinite
  type to a finite type has an infinite fiber.
- `Fintype.card_equiv` (`Mathlib/Data/Fintype/Perm.lean`): for `α ≃ β` with decidable equality and
  finitely many elements, `Fintype.card (α ≃ β) = (Fintype.card α)!`.
- `Nat.factorial_succ` (`Mathlib/Data/Nat/Factorial/Basic.lean`): `(n + 1)! = (n + 1) * n!`.
- `WellOrderingRel` with `WellOrderingRel.isWellOrder` (`Mathlib/SetTheory/Cardinal/Order.lean`):
  a well-order on every type.

### From Tau Ceti

Nothing is used: a search of the pinned Tau Ceti library for infinite words, automata on infinite
words and games on graphs found none.

## References

- T. Wilke, *ω-Automata*, in J.-É. Pin (ed.), Handbook of Automata Theory; arXiv:1609.03062.
  Section 4.5 (latest appearance records), Remark 3 and Theorem 5 (Muller to parity).
- S. Le Roux, *Memoryless determinacy of infinite parity games: another simple proof*,
  arXiv:1803.00655. Lemma 1 and Theorem 3.
- A. Casares, T. Colcombet, N. Fijalkow, K. Lehtinen, *From Muller to parity and Rabin automata:
  optimal transformations preserving (history-)determinism*, arXiv:2305.04323. Section 1 (the
  latest appearance record of Gurevich and Harrington) and Section 2.2 (the deterministic parity
  hierarchy).
- C. Dittmann, *Positional determinacy of parity games*, Archive of Formal Proofs, entry
  Parity_Game, 2015.
