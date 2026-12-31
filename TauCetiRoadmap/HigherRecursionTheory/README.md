# Roadmap: higher recursion theory and effective descriptive set theory

**Summary.** Higher recursion theory studies definability over the natural numbers by formulas
with quantifiers over reals. Its lightface classes are `Σ¹₁`, `Π¹₁` and `Δ¹₁`: a set of numbers
is `Σ¹₁` when it is the projection, along Baire space `ℕ → ℕ`, of a set given by a single
oracle program. Kleene's system `O` of notations names exactly the computable ordinals, whose
supremum is `ω₁ᶜᵏ`, and iterating the Turing jump along a notation gives the hyperarithmetic
sets.

The roadmap proves the classical structure theory of these classes. The headline theorems are:

- **Kleene normal form and completeness**: `Σ¹₁` sets are projections of bodies of computable
  trees; well-foundedness of computable trees, Kleene's `O` and the computable well-orders are
  `Π¹₁`-complete.
- **Effective boundedness** (Spector): the ranks of a `Σ¹₁` family of well-founded computable
  trees are bounded below `ω₁ᶜᵏ`.
- **Kleene's theorem**: a set of numbers is hyperarithmetic exactly when it is `Δ¹₁`, uniformly:
  from a pair of `Σ¹₁` programs for a set and its complement one computes a notation and a
  reduction to the corresponding hyperarithmetic set. Relativized, `X ≤_h Y` iff `X` is
  `Δ¹₁(Y)`.
- **Spector–Gandy**: every `Π¹₁` set is `∃`-hyperarithmetic over an arithmetical matrix.
- **Basis theorems**: every nonempty `Σ¹₁` set of reals has a member computable from `O`, and
  one that is low for `ω₁ᶜᵏ` (Gandy).
- **Harrison orders**: there is a computable linear order of type `ω₁ᶜᵏ·(1 + η)` with no
  hyperarithmetic descending sequence.
- **The effective perfect set theorem**, the **Gandy–Harrington topology** and **Silver's theorem
  for coanalytic equivalence relations**.
- **Computable infinitary logic**: hyperarithmetic sets are the sets definable by computable
  infinitary formulas, and Barwise–Kreisel compactness holds for `Π¹₁` theories.
- **The effective Nadel bound**: every computable relational structure has Scott rank at most
  `ω₁ᶜᵏ + 1`, and a Harrison order attains it.

Mathlib supplies partial recursive codes, the recursion theorem, computable and primitive
recursive functions, descriptive trees, analytic sets and Polish spaces. Tau Ceti supplies oracle
programs with bounded evaluation and the use principle, the Turing jump and the relativized
arithmetical hierarchy with Post's theorem, tree ranks with the boldface boundedness theorem and
the Kleene–Brouwer order, the infinitary syntax with back-and-forth equivalence and internal Scott
rank, and Silver's theorem for Borel equivalence relations with its vocabulary of Cantor
antichains.

Three roadmaps sit next to this one:

- ComputabilityTheory owns the finite jump hierarchy and oracle computability below the
  arithmetical level; this roadmap continues it through the transfinite.
- CountableStructureSpaces and BorelEquivalenceRelations own the boldface theory (tree ranks,
  boundedness below `ω₁`, Silver's theorem for Borel relations); this roadmap proves their
  lightface strengthenings and the coanalytic form of Silver's theorem.

Admissible set theory, which identifies `ω₁ᶜᵏ` as the least admissible ordinal above `ω`, is
outside this roadmap and builds on its notation system and Kleene's theorem.

Layer 0 fixes carriers, tree codes and the rank convention. Layer 1 defines the lightface
pointclasses. Layer 2 builds Kleene's `O`, effective transfinite recursion, and a compiler from
well-founded trees to notations. Layer 3 builds the hyperarithmetic hierarchy and the bounded tree
decision. Layer 4 proves effective boundedness, and Layer 5 Kleene's theorem with Borel codes,
separation and number uniformization. Layer 6 proves Spector–Gandy, the basis theorems,
reflection and the effective perfect set theorem. Layer 7 constructs Harrison orders. Layer 8 is
the Gandy–Harrington topology, with the Baire property of analytic sets. Layer 9 is computable
infinitary logic, Barwise–Kreisel compactness, and the effective Nadel bound with its sharpness.

## Conventions

- **Carriers.** Baire space is `ℕ → ℕ` and Cantor space `ℕ → Bool`, with the product
  topologies. Pointsets are subsets of `ℕ^k × (ℕ → ℕ)^m`, with tuples of numbers coded by
  `Nat.pair` and tuples of reals joined by TypeTwoComputability's `join` (§0.1 there), iterated.
- **Programs.** `φ_e` is Mathlib's `Nat.Partrec.Code.eval (ofNat Nat.Partrec.Code e)`. Oracle
  programs are Tau Ceti's `TauCeti.Oracle.Single.Code`, evaluated by
  `TauCeti.Oracle.Single.Code.eval (O : ℕ →. ℕ)`. A set `Z ⊆ ℕ` is the oracle `Set.oracle Z` (Tau
  Ceti), and a real `x : ℕ → ℕ` is the oracle `(x : ℕ →. ℕ)`, Mathlib's coercion `PFun.lift`.
  Relative to an oracle `Y ⊆ ℕ`, `φ^Y_e` is the oracle program with index `e` run against
  `Set.oracle Y`; on the empty oracle these programs include Mathlib's codes
  (`Nat.Partrec.Code.toSingleOracleCode`, `TauCeti.Oracle.Single.Code.eval_toSingleOracleCode`).
- **Ordinals.** Ordinals are `Ordinal.{0}`. `ω₁ᶜᵏ` is `omega1CK` of §2.4.
- **Notations.** Codes are positive: `1` names zero, `2^a` with `a ≥ 1` names a successor, and
  `3·5^e` names a limit. Kleene's `O^Y` relative to an oracle `Y` uses `φ^Y_e` in the limit
  clause, and `O = O^∅`; likewise `H^Y_a` and `ω₁^Y`, with `H_a = H^∅_a` and `ω₁ᶜᵏ = ω₁^∅`.
  `|a|` is the ordinal named by `a ∈ O^Y`.
- **Tree ranks.** Trees are Mathlib's `Descriptive.tree ℕ`, ranked by Tau Ceti's
  `Descriptive.Tree.rank`, which gives the one-node tree rank `1` and ill-founded trees rank `0`.
  Sources rank the one-node tree `0`; on nonempty well-founded trees
  `Descriptive.Tree.rank T = rank_src T + 1`. Statements carry well-foundedness as a separate
  hypothesis.
- **HYP.** `HYP` is the set of hyperarithmetic subsets of `ℕ` (`Set (Set ℕ)`), extended to reals
  through their graphs. It never names an admissible set.
- **Uniformity.** "Uniformly" means that the witnessing indices are given by one computable
  function of the input indices, with correctness assumed only on valid inputs. When a statement
  quantifies over oracles, the program comes first: `∃ c, ∀ Z, …`, never `∀ Z, ∃ c, …`.
- **Locators.** Montalbán is cited by the numbering of *Computable Structure Theory: Beyond the
  Arithmetic* (draft of 2025-04-22); Marks by his *Effective descriptive set theory* notes
  (2024-08-21); Marker by his 2013 notes; Moschovakis's survey by its numbering.

## Layer 0: carriers, tree codes and ranks

### 0.1 Oracles of reals

A real `x : ℕ → ℕ` is the oracle `(x : ℕ →. ℕ)`. The join of two reals is TypeTwoComputability's
`join` (its §0.1: `join x y (2k) = x k` and `join x y (2k + 1) = y k`), and the join of finitely
many reals iterates it, `join x₀ (join x₁ (⋯ (join x_{m-2} x_{m-1})))`. As a sanity check on
the two conventions, prove that a set `Z ⊆ ℕ` and its indicator function `Z.indicator 1 : ℕ → ℕ`
give the same oracle computations (`Set.oracle Z` against the coerced
indicator), so set oracles are a special case of real oracles. It holds by definition: Tau Ceti
defines `Set.oracle Z` as `fun n => Part.some (Z.indicator 1 n)`, which is the coerced indicator by
`PFun.coe_val`.

*Needs:* Mathlib `PFun.lift`, `PFun.coe_val`; Tau Ceti `Set.oracle`,
`TauCeti.Oracle.Single.Code.eval`, `TauCeti.Oracle.Single.Code.eval_oracle`;
TypeTwoComputability §0.1.

**Checks.**

- `(x : ℕ →. ℕ)` is total, and `Code.eval (x : ℕ →. ℕ) oracle k = Part.some (x k)`.

### 0.2 Tree codes

A *tree code* is an `e` such that `φ_e` is total and `{0,1}`-valued, and
`treeSet e = {s : List ℕ | φ_e (encode s) = 1}` is a nonempty tree. Define `IsTreeCode e` and
`treeOf e : Descriptive.tree ℕ`, the coded tree when `e` is a tree code and `⊥` otherwise.

Prove:

- `IsTreeCode` is `Π⁰₂` (Tau Ceti `TauCeti.ArithmeticalHierarchy.IsPi ∅ 2`);
- from `(e, s)` one computes a code of the subtree `Descriptive.Tree.subAt (treeOf e) s`; for a
  tree code `e` it is a tree code exactly when `s ∈ treeOf e`;
- trees on `ℕ × ℕ` are trees on `ℕ` through `Nat.pair` on letters, and codes of products,
  synchronous products (pairs of nodes of equal length, zipped) and sums of countably many trees
  (`{[]} ∪ {n :: s | s ∈ T_n}`) are computable from codes of the factors, uniformly.

*Needs:* Mathlib `Descriptive.tree`, `Descriptive.Tree.subAt`, `Nat.Partrec.Code.eval`,
`Nat.Partrec.Code.exists_code`, `Nat.pair`; Tau Ceti `TauCeti.ArithmeticalHierarchy.IsPi`.

**Checks.**

- A code of the constant function `1` is a tree code of the full tree, which is ill-founded.
- The sum of the trees `T_n` is well-founded iff every `T_n` is.

### 0.3 The rank convention

Prove, for a nonempty tree `T`:

- `T` is well-founded iff `0 < Descriptive.Tree.rank T`;
- `Descriptive.Tree.rank T = Order.succ (⨆ n with [n] ∈ T, rank (subAt T [n]))` when `T` is
  well-founded;
- for well-founded `T` and a limit `λ = ⨆ m, α m` with `α` strictly increasing,
  `rank T ≤ Order.succ λ` iff every child `[n] ∈ T` has `rank (subAt T [n]) ≤ Order.succ (α m)`
  for some `m`; and `rank T ≤ Order.succ (Order.succ α)` iff every child has
  `rank (subAt T [n]) ≤ Order.succ α`.

The guard `[n] ∈ T` is harmless here: an absent child gives the empty subtree, which is
well-founded of rank `0` (`Descriptive.Tree.isWellFounded_bot`,
`Descriptive.Tree.rank_subAt_eq_zero_of_notMem`), so both equivalences also hold without it. It
is kept because §3.4 applies the clauses to codes, and a code of the empty tree is not a tree
code.

*Needs:* Mathlib `Descriptive.Tree.subAt`, `Order.succ`; Tau Ceti `Descriptive.Tree.rank`,
`Descriptive.Tree.IsWellFounded`, `Descriptive.Tree.IsWellFounded.rank_eq_succ_iSup`,
`Descriptive.Tree.IsWellFounded.rank_pos`, `Descriptive.Tree.rank_of_not_isWellFounded`,
`Descriptive.Tree.isWellFounded_bot`, `Descriptive.Tree.rank_subAt_eq_zero_of_notMem`.

**Checks.**

- The one-node tree has rank `1`; the tree of sequences of length at most `n` has rank `n + 1`.
- An ill-founded tree has rank `0`, the same as `⊥`.

### Examples

- The tree of strictly decreasing sequences below `n` has rank `n + 1`.

### Dependencies

Layer 0 uses only Mathlib and Tau Ceti.

## Layer 1: lightface pointclasses

### 1.1 Arithmetical pointsets

A pointset `P ⊆ ℕ^k × (ℕ → ℕ)^m` is `Σ⁰₁` when one oracle program `c` halts on `n` against the
join of the reals `xᵢ` exactly when `(n, x̄) ∈ P`. `Π⁰₁` is the complement, and
`Σ⁰_{n+1}`, `Π⁰_{n+1}` add number quantifiers.

Prove:

- a pointset is `Π⁰₁` iff it is `{(n, x) | ∀ k, (n, x ↾ k) ∈ R}` for a computable `R`, iff its
  sections are the bodies of a computable family of trees on `ℕ` (products through `Nat.pair`);
- on `ℕ^k` the classes agree with Tau Ceti's `TauCeti.ArithmeticalHierarchy.IsSigma ∅ n`;
- closure under computable substitution, finite unions and intersections, and bounded and
  unbounded number quantification of the appropriate kind.

The bounded-evaluation characterization is the working tool: the program `c` halts against `x`
iff some run `TauCeti.Oracle.Single.Code.evaln` at a finite fuel against a finite initial segment
of `x` succeeds, and each such run is decidable.

*Needs:* Mathlib `Nat.pair`, `ComputablePred`; Tau Ceti `TauCeti.Oracle.Single.Code.evaln`,
`TauCeti.Oracle.Single.Code.mem_eval_iff_exists_evaln_range_map`,
`TauCeti.Oracle.Single.Code.evaln_mono`, `TauCeti.Oracle.Single.Code.evaln_eq_some_of_eqOn`,
`TauCeti.Oracle.Single.Code.primrec_evaln_list`, `TauCeti.ArithmeticalHierarchy.IsSigma`,
`Descriptive.Tree.body`; §0.1.

**Checks.**

- The halting set `{n | φ_n(n)↓}` is `Σ⁰₁` and not `Π⁰₁`.

### 1.2 `Σ¹₁`, `Π¹₁` and `Δ¹₁`

A predicate `p : ℕ → Prop` is `Σ¹₁` (`IsSigma11`) when one oracle program `c` gives
`p n ↔ ∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c n).Dom`: a quantifier over Baire space in
front of a `Π⁰₁` condition, in Kleene normal form, with the same program for every witness. It is
`Π¹₁` (`IsPi11`) when its negation is `Σ¹₁`, and `Δ¹₁` (`IsDelta11`) when it is both. The same
definitions apply to pointsets, and relativize to an oracle `z` (`Σ¹₁(z)`, `Δ¹₁(z)`) by joining
`z` to the witness.

Prove:

- closure of `Σ¹₁` under computable substitution, `∧`, `∨`, number quantifiers `∃ n` and `∀ n`,
  and `∃` over Baire space; dually for `Π¹₁`;
- a universal `Σ¹₁` set: a `Σ¹₁` pointset `U ⊆ ℕ × ℕ` whose sections are exactly the `Σ¹₁`
  subsets of `ℕ`, and its pointset forms;
- boldface agreement: a subset of `ℕ → ℕ` is `Σ¹₁(z)` for some `z` iff it is Mathlib's
  `MeasureTheory.AnalyticSet`.

The witness must range over `ℕ → ℕ`. Over Cantor space the same normal form collapses: for fixed
`c` and `n`, the set of `Z ⊆ ℕ` on which `Φ_c^Z(n)` halts is effectively open in Cantor space,
and by effective compactness the condition that it is everything is `Σ⁰₁` (some finite level of
the binary tree of oracle prefixes is covered by halting runs, by the use principle). So
`n ↦ ∃ Z ⊆ ℕ, ¬ Φ_c^Z(n)↓` is `Π⁰₁`, and conversely every `Π⁰₁` predicate has this form with a
program that ignores its oracle. Prove this collapse as a target: `IsSigma11Cantor p` (the same
definition with `∃ Z : Set ℕ` and `Set.oracle Z`) iff `TauCeti.ArithmeticalHierarchy.IsPi ∅ 1 p`.

*Needs:* Mathlib `MeasureTheory.AnalyticSet`,
`MeasureTheory.analyticSet_iff_exists_polishSpace_range`; Tau Ceti
`TauCeti.Oracle.Single.Code.eval`,
`TauCeti.Oracle.Single.Code.dom_eval_oracle_iff_exists_evaln_finset`,
`TauCeti.ArithmeticalHierarchy.IsPi`; §1.1.

**Checks.**

- **The compactness obstruction.** Under the Cantor-space definition, "`O` is `Π¹₁`" would say
  that `O` is c.e., and a uniform `Δ¹₁` definition of the iterated jumps would make every one of
  them `Π⁰₁`. The collapse theorem above is the test.
- Every arithmetical predicate is `Δ¹₁`.

### 1.3 Halting trees and Kleene normal form

For an oracle program `c` and an input `n`, the *halting tree* is
`{σ : List ℕ | evaln (fun z => σ[z]?) σ.length c n = none}`: the finite sequences against which
the run of `c` on `n` with fuel `σ.length` does not succeed. Prove:

- it is a tree (a successful run persists at larger fuel against an extension, by
  `evaln_mono` and the use principle), and a tree code for it is computable from `(c, n)`, total
  in `(c, n)`;
- it is ill-founded iff `∃ x : ℕ → ℕ, ¬ (Code.eval (x : ℕ →. ℕ) c n).Dom`: a path is a
  witness, and a witness has all its initial segments in the tree.

So a predicate is `Σ¹₁` iff it is `{n | treeOf (t n) is ill-founded}` for a computable `t`, and
`Π¹₁` iff it is `{n | treeOf (t n) is well-founded}`. Prove the pointset forms (Kleene normal form,
Montalbán IV.5–IV.6): a pointset `P ⊆ ℕ^k × (ℕ → ℕ)` is `Σ¹₁` iff
`P = {(n, x) | ∃ y, (x, y) ∈ body T_n}` for a computable family of trees `T_n` on `ℕ × ℕ`, and `Π¹₁`
iff `(n, x) ∈ P ↔ T_{n, x}` is well-founded for a computable `(n, x) ↦ T_{n, x}`. State the
comparison with Tau Ceti's `MeasureTheory.exists_tree_of_analyticSet_cantor`, its boldface form on
Cantor space.

*Needs:* Mathlib `Descriptive.tree`; Tau Ceti `TauCeti.Oracle.Single.Code.evaln`,
`TauCeti.Oracle.Single.Code.evaln_mono`, `TauCeti.Oracle.Single.Code.evaln_eq_some_of_eqOn`,
`TauCeti.Oracle.Single.Code.evaln_sound`,
`TauCeti.Oracle.Single.Code.mem_eval_iff_exists_evaln_range_map`,
`TauCeti.Oracle.Single.Code.primrec_evaln_list`, `Descriptive.Tree.body`,
`MeasureTheory.exists_tree_of_analyticSet_cantor`; §§0.2, 1.2.

**Checks.**

- For a program that halts on every input regardless of its oracle, every halting tree is
  well-founded; for a program that never halts, every halting tree is the full tree.

### 1.4 Well-founded trees, well-orders and Kleene–Brouwer

Define `WF = {e | IsTreeCode e ∧ (treeOf e).IsWellFounded}` and `Owo`, the indices of computable
well-orders of subsets of `ℕ` (Montalbán I.30). Prove:

- `WF` and `Owo` are `Π¹₁`, and every `Π¹₁` predicate many-one reduces to each, by a computable
  function (Montalbán IV.7–IV.8); in particular neither is `Σ¹₁`;
- the Kleene–Brouwer order of a computable tree is a computable linear order, well-founded iff
  the tree is, which reduces `WF` to `Owo`.

*Needs:* Tau Ceti `Descriptive.KBLT`, `Descriptive.wellFounded_kbLT_iff`; §§1.2–1.3.

**Checks.**

- The Kleene–Brouwer order of the tree of sequences of length at most `1` is `ω + 1`.

### 1.5 Recursive presentations

A *recursive presentation* of a Polish metric space `(X, d)` is a dense sequence `(r_i)` such
that the relations `d(r_i, r_j) ≤ m / (k + 1)` and `d(r_i, r_j) < m / (k + 1)` of `(i, j, m, k)`
are computable (Moschovakis, *Descriptive Set Theory*, 3B). A map `π : (ℕ → ℕ) → X` is
*computable* when one oracle program, run against `x` on input `k`, outputs an `i` with
`d(π x, r_i) < 2^{-k}`. Prove, for a nonempty recursively presented `X`:

- there is a computable surjection `π : (ℕ → ℕ) → X`, and every computable map is continuous
  (Moschovakis, *Descriptive Set Theory*, 3D.14, for his product spaces);
- for computable surjections `π` and `π'` and `P ⊆ X`, `π⁻¹ P` is `Σ¹₁` iff `π'⁻¹ P` is: the
  relation `π x = π' y` is `Π⁰₁` in `(x, y)`, and `π' y ∈ P ↔ ∃ x, π x = π' y ∧ x ∈ π⁻¹ P`.

Define `P ⊆ X` to be `Σ¹₁` when `π⁻¹ P` is `Σ¹₁` for a computable surjection `π`, and `Π¹₁` and
`Δ¹₁` accordingly. Layers 2–9 are stated on `ℕ` and Baire space.

*Needs:* Mathlib `PolishSpace`, `Dense`; §§1.1–1.2.

**Checks.**

- Baire space with its usual metric and the eventually zero sequences is recursively presented,
  and with `π = id` the classes are those of §1.2.

### Examples

- `{e | φ_e is total}` is `Π⁰₂`, hence `Δ¹₁`; `WF` is `Π¹₁` and not `Σ¹₁`.

### Dependencies

Layer 1 uses Layer 0.

## Layer 2: Kleene's `O` and ordinal notations

### 2.1 Notations

Fix an oracle `Y ⊆ ℕ`. Define the generators of the relation `<*` relative to `Y`, each
restricted to positive codes:

- `1 <* x` for `x ≥ 2`;
- `x <* 2^x` for `x ≥ 1`;
- `φ^Y_e(n) <* 3·5^e` when `φ^Y_e(n)↓` and `φ^Y_e(n) ≥ 1`;

and `<*` as their transitive closure (`Relation.TransGen`). Without the restrictions, Lean's `0`
would give `0 <* 2^0 = 1` and `1 <* 0`, hence `1 <* 1`. Define the inductive relation
`Denotes Y a α`: `Denotes Y 1 0`; `Denotes Y (2^a) (Order.succ α)` from `Denotes Y a α`; and
`Denotes Y (3·5^e) (⨆ n, α n)` when `φ^Y_e` is total, `Denotes Y (φ^Y_e n) (α n)` and
`φ^Y_e(n) <* φ^Y_e(n + 1)` for all `n`. Set `O^Y = {a | ∃ α, Denotes Y a α}` and `b <_O a` iff
`a ∈ O^Y` and `b <* a`. We write `O`, `<*` and `Denotes a α` for `Y = ∅`. In `Suggested.lean`,
`φ^Y_e` is `phiRel Y e`, the generators are `StarGen Y`, `<*` is `StarLT Y`, `O^Y` is
`KleeneO Y` and `<_O` is `LtO Y`.

Prove, for every `Y` (Astor–Dzhafarov–Montalbán–Solomon–Westrick, section 2.3; Sacks
I.2.1–I.2.3):

- nothing is `<*`-below `1`, and every notation is positive; the generators with right-hand side
  `x` have left-hand sides `1` and `a` when `x = 2^a`, and `1` and the values `φ^Y_e(n)` when
  `x = 3·5^e`;
- `<*`-predecessors of members of `O` are in `O`;
- each notation denotes exactly one ordinal, written `|a|`, and `b <_O a` implies `|b| < |a|`;
- `<_O` is well-founded, and linear below each notation, with `{b | b <_O a}` of order type `|a|`;
- if `a <_O c` then `2^a = c` or `2^a <_O c`;
- `O^Y` is `Π¹₁(Y)`, and `O` is `Π¹₁`.

*Needs:* Mathlib `Relation.TransGen`, `Nat.Partrec.Code.eval`, `Order.succ`; §§1.2, 1.4.

**Checks.**

- `1`, `2`, `4 = 2^2` and `16 = 2^4` are notations for `0`, `1`, `2` and `3`; `0` is not a
  notation and `¬ 1 <* 1`.
- Every limit ordinal with a notation has infinitely many notations.

### 2.2 The c.e. relation `<*`

Prove that `<*` is c.e. and, uniformly, that there is a computable `p` with
`W_{p(a)} = {b | b <* a}` for every `a`, so `{b | b <_O a}` is c.e. uniformly in `a ∈ O`
(Astor–Dzhafarov–Montalbán–Solomon–Westrick, section 2.3).

*Needs:* Mathlib `REPred`, `Nat.Partrec.Code.smn`; §2.1.

**Checks.**

- `W_{p(1)} = ∅`, and `W_{p(2^a)} = W_{p(a)} ∪ {a}` for `a ∈ O`.

### 2.3 Effective transfinite recursion and `+_O`

Prove effective transfinite recursion along `<_O` (Sacks I.3.1–I.3.2): if a computable `F`
produces, from an index for a partial function on `{b | b <* a}`, an index for its value at `a`,
then the recursion theorem gives a total computable `G` with `G(a) = F(a, G ↾ {b | b <* a})` on
`O`.

Define notation addition `+_O` (Sacks I.3.3) by the recursion theorem: `a +_O 1 = a`,
`a +_O 2^b = 2^(a +_O b)` for `b ≥ 1`, `a +_O 3·5^e = 3·5^{e'}` with
`φ^∅_{e'}(n) = a +_O φ^∅_e(n)`,
and `a +_O b = 7` when `b` has none of these shapes, as in Sacks I.3.3. The fallback `7` is a fixed
positive code of none of the three shapes, so it is not a notation, and no clause can produce the
zero notation `1` from a malformed operand. Prove that `+_O` is total computable and, for `a ∈ O`:

- for `b ∈ O`, `|a +_O b| = |a| + |b|`, and `a <* a +_O b` when `b ≠ 1`;
- *injectivity*: for `x, y ∈ O`, `a +_O x = a +_O y` implies `x = y`;
- *cancellation*: for `x, y ∈ O`, `a +_O x <* a +_O y` implies `x <* y`;
- *inversion*: for every `b` with `a +_O b ∈ O`, `b ∈ O` and `|b| ≤ |a +_O b|`.

Injectivity is proved by induction on `|x|`. Operands of different shapes give values of
different shapes or of different ordinals (`|a +_O 1| = |a| < |a +_O y|` for `y ≠ 1`); two
successor operands reduce to the induction hypothesis; two limit operands `3·5^e`, `3·5^f` give
equal s-m-n indices, so `e = f` (`TauCeti.Oracle.Single.Code.curry_inj`).

Cancellation is proved by induction on `|y|`, using injectivity. The `<*`-predecessors of `2^w`
are `1`, `w` and those of `w`; those of `3·5^e` are `1`, the values `φ^∅_e(n)` and their
predecessors. If `a +_O x = 1` then `x = 1 <* y`. If `a +_O x` equals `a +_O w` or one of the
values `a +_O φ^∅_e(n)`, injectivity identifies `x` with `w` or with `φ^∅_e(n)`; otherwise
`a +_O x` lies below one of them and the induction hypothesis applies.

Inversion is proved by induction on `|a +_O b|`, by cases on the shape of `b`:

- `b = 1` is a notation;
- `b = 2^c` with `c ≥ 1`: `a +_O b = 2^(a +_O c)`, and `2^x ∈ O` with `x ≥ 1` forces `x ∈ O`, so
  `c ∈ O` by induction;
- `b = 3·5^e`: `a +_O b = 3·5^{e'}` is in `O` only if `φ^∅_{e'}` is total, so `φ^∅_e` is total;
  each value `a +_O φ^∅_e(n)` is in `O`, so `φ^∅_e(n) ∈ O` by induction, and cancellation makes
  the values `φ^∅_e(n)` increase. A malformed or partial sequence `φ^∅_e` gives a malformed or
  partial `φ^∅_{e'}`, whose limit code is not a notation;
- `b` of none of the shapes: `a +_O b = 7 ∉ O`.

*Needs:* Tau Ceti `TauCeti.Oracle.Single.Code.fixed_point_param`,
`TauCeti.Oracle.Single.Code.curry`, `TauCeti.Oracle.Single.Code.eval_curry`,
`TauCeti.Oracle.Single.Code.curry_inj`; §§2.1–2.2.

**Checks.**

- `a +_O 2 = 2^a`, and `|1 +_O b| = |b|` for `b ∈ O`.
- `a <* a +_O b` fails for `b = 1`: the strictness hypothesis is needed.
- The fallback must be a fixed malformed code. With the left operand as fallback,
  `1 +_O 7 = 1 ∈ O` although `7 ∉ O`. With the fallback `0`, `1 +_O 7 = 0`, so
  `1 +_O 128 = 2^(1 +_O 7) = 2^0 = 1 ∈ O` although `128 = 2^7 ∉ O`. Both violate inversion.
- With the fallback `7`: `1 +_O 128 = 2^7 = 128 ∉ O`, as inversion requires.

### 2.4 `ω₁ᶜᵏ`

Define `ω₁^Y := sInf {α | ∀ a, ¬ Denotes Y a α}` and `omega1CK := ω₁^∅`. Prove:

- `omega1CK` is a countable limit ordinal, and the ordinals with a notation are exactly those
  below it: by §2.1 they form an initial segment (Moschovakis's survey, §2A, before (17));
- it is the supremum of the order types of computable well-orders (Markwald and Spector;
  Moschovakis's survey, Theorem 2A.1), and of the ranks of computable well-founded trees, with
  the shift of Layer 0, since the ranks of computable trees are exactly the order types of
  computable well-orders (Marks, Exercise 1.31);
- `omega1CK < ω₁`, and `omega1CK ≤ ω₁^Y` for every `Y`.

*Needs:* Mathlib `Ordinal.iSup_lt_omega_one`; §§1.4, 2.1–2.3.

**Checks.**

- `ω`, `ω^ω` and `ε₀` are below `omega1CK`, each with an explicit notation.

### 2.5 From well-founded trees to notations

Prove the padded-sum compiler: there is a total computable `N(e, s)` such that, whenever `e` is a
tree code with `treeOf e` well-founded and `s ∈ treeOf e`, `N(e, s) ∈ O` and
`Descriptive.Tree.rank (subAt (treeOf e) s) ≤ Order.succ |N(e, s)|`. The root case
`h(e) = N(e, [])` bounds the rank of `treeOf e`.

Construction. By the recursion theorem and s-m-n, `N(e, s) = 3·5^{g(e, s)}`, where
`φ^∅_{g(e, s)}` computes the padded partial sums

- `a₀ = 1`;
- `a_{i+1} = a_i +_O 2^{N(e, s ++ [i])}` if `s ++ [i] ∈ treeSet e`;
- `a_{i+1} = a_i +_O 2` otherwise.

`N` returns the limit code immediately: it produces the index of the partial-sum program by
s-m-n and never evaluates the tree first. So `N` is total computable even when `e` is not a tree
code, and only correctness uses that `e` codes a well-founded tree.

Correctness, by induction on the well-founded tree from the leaves. Suppose every child
`s ++ [i] ∈ treeSet e` has `N(e, s ++ [i]) ∈ O` with source rank of its subtree at most
`|N(e, s ++ [i])|`. The test `s ++ [i] ∈ treeSet e` is decidable because `φ_e` is total, so
`φ^∅_{g(e, s)}` is total. By induction on `i`, each `a_i` is in `O` and `a_i <* a_{i+1}`, by §2.3
with the added notation `2^{N(e, s ++ [i])}` or `2`, neither equal to `1`. So `N(e, s) ∈ O`, with
`|N(e, s)| = sup_i |a_i|` and `|a_{i+1}| = |a_i| + |N(e, s ++ [i])| + 1` at each child. Hence
`|N(e, s)| ≥ sup (rank_src (subtree at s ++ [i]) + 1) = rank_src (subtree at s)`. Without the
padding, a node with finitely many children would give an eventually constant sequence, which is
not a limit notation.

Converse. For a tree code `e` and `s ∈ treeOf e`, `N(e, s) ∈ O` implies that the subtree at `s`
is well-founded, by induction on `|N(e, s)|`. Every `a_i` is in `O` with `|a_i| < |N(e, s)|`, and
at a child `s ++ [i] ∈ treeSet e`, inversion (§2.3) applied to
`a_{i+1} = a_i +_O 2^{N(e, s ++ [i])}` gives `N(e, s ++ [i]) ∈ O` with
`|N(e, s ++ [i])| < |N(e, s)|`. So for a tree code `e`, `N(e, []) ∈ O` iff `treeOf e` is
well-founded.

*Needs:* Tau Ceti `TauCeti.Oracle.Single.Code.fixed_point_param`,
`TauCeti.Oracle.Single.Code.curry`; §§0.2–0.3, 2.1, 2.3.

**Checks.**

- For the one-node tree, `|N(e, [])| = ω`, and the bound `rank ≤ |N(e, [])| + 1` holds.
- `N` is defined on every `e`, including codes of ill-founded trees and non-tree codes.
- For a code of the full tree, which is ill-founded, `N(e, []) ∉ O`.

### 2.6 `O` and `Owo`

Prove, uniformly:

- from `a ∈ O`, an index of a computable well-order of type `|a|`, through the c.e. set
  `{b | b <_O a}` of §2.2;
- from an index `e` of a computable linear order `L_e` (Montalbán, Lemma I.29), a notation `b`
  with `type(L_e) ≤ |b|` whenever `L_e` is a well-order: apply §2.5 to the tree of finite
  `L_e`-descending sequences, whose source rank is at least `type(L_e)` (Marks, Exercise 1.31);
- `O` is `Π¹₁`-complete: for a `Π¹₁` predicate `p`, §1.3 gives a computable `t` with `t n` a tree
  code for every `n` and `p n ↔ treeOf (t n)` is well-founded, and then `p n ↔ N(t n, []) ∈ O`
  by §2.5. Hence `O`, `WF` and `Owo` are many-one equivalent (§1.4), and `O` is not `Σ¹₁`.

*Needs:* Mathlib `Nat.Partrec.Code.smn`; §§1.3–1.4, 2.1–2.5.

**Checks.**

- The well-order produced from `2^a` has a greatest element.
- A notation for the exact type, or for the type plus one, cannot be computed from an index of a
  computable well-order: its shape, or the shape of its predecessor, would decide whether the
  order has a greatest element. On the order of type `ω` or `ω + 1`, according as `φ_k(k)`
  diverges or converges (a top element is added when the computation halts), that decides the
  halting problem.

### Examples

- A notation for `ω`: `3·5^e` with `φ^∅_e(0) = 2` and `φ^∅_e(n + 1) = 2^{φ^∅_e(n)}`, so that
  `φ^∅_e(n) <* φ^∅_e(n + 1)` by the successor generator.

### Dependencies

§§2.1–2.2 use Layer 1. §2.5 uses Layer 0 and §§2.1–2.3, and §2.6 uses §§1.3–1.4 and 2.5.

## Layer 3: the hyperarithmetic hierarchy

### 3.1 The valid-notation hierarchy interface

The graph `{(a, Y) | a ∈ O ∧ Y = H_a}` is not `Σ¹₁`: its projection to the first coordinate is
`O`. The interface is a predicate that makes sense, and is arithmetical, for every `a`.

Fix an oracle `Y`. Define columns `col Z b = {n | ⟨b, n⟩ ∈ Z}` and `Hierarchy Y a Z`: `Z` codes
the jump hierarchy relative to `Y` through `a`, that is, with `<*` relative to `Y`,

- (support) `⟨b, n⟩ ∈ Z` implies `b = a ∨ b <* a`;
- for each `b` with `b = a ∨ b <* a`: `col Z 1 = Y`; `col Z (2^c) = (col Z c)′`; and
  `col Z (3·5^d) = {⟨u, n⟩ | u <* 3·5^d ∧ n ∈ col Z u}`.

Define `H^Y_a = {n | ∃ Z, Hierarchy Y a Z ∧ n ∈ col Z a}`, and write `Hierarchy a Z`, `H_a` and
`H a` for `Y = ∅`. Prove, for every `Y`:

- **uniform complexity**: one oracle program `c` with
  `Hierarchy Y a Z ↔ ∀ m, ∃ k, (Code.eval (Set.oracle (Y ⊕ Z)) c ⟨a, ⟨m, k⟩⟩).Dom` for every `Y`,
  `Z` and `a`, with `Y ⊕ Z` Tau Ceti's `Set.join` (Montalbán, Observation V.13, for the shape).
  The per-oracle statement `TauCeti.ArithmeticalHierarchy.IsPi (Y ⊕ Z) 2 (Hierarchy Y · Z)` is a
  corollary and does not suffice below: in a `Σ¹₁` normal form the matrix is one program for
  every witness;
- for `a ∈ O^Y`, exactly one `Z` with `Hierarchy Y a Z` (existence by effective transfinite
  recursion, uniqueness by `<_O`-induction and the support condition), and `H^Y_a = col Z a`;
- for `a ∈ O^Y`, `n ∈ H^Y_a ↔ ∀ Z, Hierarchy Y a Z → n ∈ col Z a`;
- **the uniform `Δ¹₁` definition**: one pair of programs `c₁, c₂` with, for every `a ∈ O`,
  `n ∈ H a ↔ ∃ x, ¬ Φ_{c₁}^x(⟨a, n⟩)↓` and `n ∉ H a ↔ ∃ x, ¬ Φ_{c₂}^x(⟨a, n⟩)↓`; relative to `Y`,
  the same with `Y` joined to the witness, and `H^Y_a` is `Δ¹₁(Y)` uniformly on `O^Y`;
- `{⟨a, n⟩ | a ∈ O ∧ n ∈ H a}` is `Π¹₁`.

The normal form needs the halting stages in the witness. A witness `x` codes `Z`, a Skolem
function `m ↦ k(m)` and a stage function `m ↦ s(m)`, and asserts that for every `m` the run of
`c` on `⟨a, ⟨m, k(m)⟩⟩` against `Z` succeeds at fuel `s(m)`
(`TauCeti.Oracle.Single.Code.evaln`), together with `n ∈ col Z a` (respectively `n ∉ col Z a`).
Each instance is decidable from a finite part of `x`, so the condition is `Π⁰₁` in `x`, which is
the form the definition of §1.2 asks for. Encoding only `m ↦ k(m)` would leave the halting
predicate `Φ_c^Z(⟨a, ⟨m, k(m)⟩⟩)↓`, which is `Σ⁰₁`, under `∀ m`: the matrix would be `Π⁰₂`, not
`Π⁰₁`. The first clause holds for every `a` by the definition of `H`; the second uses existence
and uniqueness, so both are claimed only on `O`.

*Needs:* Mathlib `Nat.pair`; Tau Ceti `Set.jump`, `Set.oracle`, `Set.join`,
`TauCeti.Oracle.Single.Code.evaln`, `TauCeti.Oracle.Single.Code.evaln_sound`,
`TauCeti.Oracle.Single.Code.mem_eval_iff_exists_evaln`,
`TauCeti.ArithmeticalHierarchy.isSigma_two_iff_isSigma_one_jump`; §§1.1–1.2, 2.1–2.3.

**Checks.**

- `H 1 = ∅`, with no appeal to existence.
- `Hierarchy 1 Z` iff `Z = ∅`, so the hierarchy through the zero notation is unique; relative to
  `Y`, `Hierarchy Y 1 Z` iff `Z = {⟨1, n⟩ | n ∈ Y}`, so `H^Y_1 = Y`.

### 3.2 H-sets

The H-sets of §3.1 satisfy `H^Y_1 = Y`, `H^Y_{2^a} = (H^Y_a)′` with Tau Ceti's `Set.jump`, and
`H^Y_{3·5^e} = {⟨u, n⟩ | u <_O 3·5^e ∧ n ∈ H^Y_u}`. Prove the three clauses on valid notations.
These clauses are this roadmap's: Moschovakis's survey, 2B, gives the same recursion for his
notation system `S₁`, with `H_1 = ℕ` and a limit clause through the values `φ_e(n)`, and
Montalbán, Definition V.12, defines the jump hierarchy along a computable well-order. Write
`∅^(ω) = {⟨n, m⟩ | m ∈ Set.jump^[n] ∅}` for the `ω`-th jump.

*Needs:* Mathlib `Nat.iterate`; Tau Ceti `Set.jump`; §3.1.

**Checks.**

- `H_2 = ∅′` and `H_4 = ∅″`; for `a ∈ O` with `|a| = n < ω`, `H_a` is Turing equivalent to the
  `n`-th jump of `∅`.

### 3.3 Spector uniqueness

Prove, uniformly and for every `Y`: for `a, b ∈ O^Y` with `|a| ≤ |b|`, `H^Y_a ≤_T H^Y_b`, with
a reduction index computable from `(a, b)` and the same for every `Y`. Moschovakis's survey
states this for `S₁` (Theorem 2B.1, and the uniform form (22)); the proof, by effective
transfinite recursion, applies to the clauses of §3.2. Marks, Theorem 1.41, is the case
`|a| = |b|` in his coding by computable ordinal codes. Define `X ≤_h Y` iff `X ≤_T H^Y_a` for some
`a ∈ O^Y` (`HypReducible X Y`), and `HYP = {X | X ≤_h ∅}` (`IsHyp` on predicates). Prove that
`HYP` is closed under `≤_T` and the jump, and that `X ∈ HYP` iff `X ≤_T H_a` for some,
equivalently every sufficiently large, `a ∈ O`.

*Needs:* Mathlib `TuringReducible`; §§2.3, 3.1–3.2.

**Checks.**

- Two notations for `ω` give Turing equivalent H-sets, both equivalent to `∅^(ω)`.

### 3.4 The bounded tree decision

For an ordinal `α` define `WFLe α = {e | IsTreeCode e ∧ (treeOf e).IsWellFounded ∧
Descriptive.Tree.rank (treeOf e) ≤ Order.succ α}`. Prove, uniformly: there is a computable `g`
such that for every `b ∈ O`, `Φ_{g(b)}^{H_{2^{2^b}}}` is the characteristic function of
`WFLe |b|`.

Proof by effective transfinite recursion along `<_O`, with tree validity carried through every
case (`IsTreeCode` is `Π⁰₂`):

- `b = 1`: `e ∈ WFLe 0` iff `e` is a tree code and no `[n]` is in `treeOf e`; this is `Π⁰₂`, so
  decided by `∅″ = H_4`.
- `b = 2^c`: `e ∈ WFLe |b|` iff `e` is a tree code and every child `[n] ∈ treeOf e` has
  subtree code in `WFLe |c|`. Given the code, the matrix is `Π⁰₁` in `H_{2^{2^c}}`, which
  computes `∅″`; so the condition is decided by `(H_{2^{2^c}})′ = H_{2^{2^b}}`.
- `b = 3·5^d`: `e ∈ WFLe |b|` iff `e` is a tree code and every child `[n] ∈ treeOf e` has
  subtree code in `WFLe |φ^∅_d(m)|` for some `m`. Each `WFLe |φ^∅_d(m)|` is decided, uniformly
  in `m`, by the column `2^{2^{φ^∅_d(m)}}` of `H_b`, which is a column because
  `2^{2^{φ^∅_d(m)}} ≤_O φ^∅_d(m + 2) <_O b` (§2.1). So the condition is `Π⁰₂` in `H_b` and
  decided by `H_{2^{2^b}}`.

The guard `[n] ∈ treeOf e` is needed in both recursive cases: an absent child is not a tree code.
Membership implies the rank bound by induction on `|b|`, which forces well-foundedness. The form
for computable ordinal codes is Marks, Lemma 1.38.

*Needs:* §§0.2–0.3, 2.1–2.3, 3.1–3.3.

**Checks.**

- `WFLe 0` consists of the codes of the one-node tree.
- A code of an ill-founded tree is in no `WFLe α`, although Tau Ceti gives it rank `0`.

### 3.5 Jump hierarchies along computable linear orders

For an oracle `Y` and a `Y`-computable linear order `L` on a subset of `ℕ`, given by an index as
in Montalbán, Lemma I.29, a *jump hierarchy on `L` relative to `Y`* is a set `J ⊆ L × ℕ` with
`J[a] = (Y ⊕ J[<a])′` for every `a ∈ L`, where `J[a] = {n | ⟨a, n⟩ ∈ J}` and
`J[<a] = {⟨b, n⟩ ∈ J | b <_L a}` (Montalbán, Definition V.12). Joining `Y` at every level is this
roadmap's choice. Montalbán's relativization, Observation V.14, changes only the first level to
`Y′`; the two hierarchies are Turing equivalent level by level but are different sets. Prove:

- one oracle program puts "`J` is a jump hierarchy on `L` relative to `Y`" in `Π⁰₂` normal form
  against `Y ⊕ J`, uniformly in the index of `L`;
- along a well-order there is exactly one jump hierarchy, by transfinite recursion and induction.

*Needs:* Tau Ceti `Set.jump`, `Set.join`; §§1.1, 1.4, 3.1.

**Checks.**

- On a one-element order `{a}`, the jump hierarchy relative to `∅` is `{⟨a, n⟩ | n ∈ ∅′}`.

### Examples

- `H_{3·5^e}` for a notation `3·5^e` of `ω` is Turing equivalent to `∅^(ω)`.

### Dependencies

Layer 3 uses Layers 0–2.

## Layer 4: effective boundedness

### 4.1 Spector's boundedness lemma

Prove (Marks, Lemma 1.20): if `y ↦ T_y` is a uniformly computable assignment of well-founded
trees to reals, there is a computable well-founded tree `T` with
`Descriptive.Tree.rank T_y ≤ Descriptive.Tree.rank T` for every `y`. The tree `T` consists of the
pairs `(s, t)` of equal length such that the program for `T_y` does not reject an initial segment
of `t` within `|s|` steps on oracle `s`, and `t ↦ (y ↾ |t|, t)` is a homomorphism of strict
extension from `T_y` to `T`.

*Needs:* Tau Ceti `Descriptive.Tree.IsWellFounded.rank_le_of_relHom`; §§0.2, 1.1, 1.3.

**Checks.**

- Well-foundedness of every `T_y` is needed: a path of one `T_y` gives the path `(y, ·)` of `T`.

### 4.2 `Σ¹₁` bounding

Prove (Montalbán IV.12–IV.13; Marker 9.42): if `A ⊆ ℕ` is `Σ¹₁` and every `e ∈ A` is a code of a
well-founded tree, there is `α < ω₁ᶜᵏ` with `Descriptive.Tree.rank (treeOf e) < α` for all
`e ∈ A`; and the set form for `Σ¹₁` sets of reals coding well-founded trees. Corollaries: a `Σ¹₁`
subset of `O` is bounded below `ω₁ᶜᵏ`; a `Σ¹₁` well-order is isomorphic to a computable one
(Spector; Montalbán IV.19); a `Σ¹₁` well-founded tree has computable rank (Montalbán IV.20).

The boldface theorem is Tau Ceti's `MeasureTheory.AnalyticSet.exists_treeRank_lt_omega_one`; this
section proves the lightface strengthening and does not reprove it.

*Needs:* Tau Ceti `MeasureTheory.AnalyticSet.exists_treeRank_lt_omega_one`; §§1.4, 2.4, 4.1.

**Checks.**

- `WF` is not `Σ¹₁`, since its ranks are unbounded below `ω₁ᶜᵏ`.

### 4.3 The `Δ¹₁` normal form

Prove (Marks, Lemma 1.22 and Theorem 1.23):

- for nonempty well-founded trees `T` and `S`, the synchronous product `T ⊗ S` has rank
  `min (rank T) (rank S)`;
- for any tree `T`, if `S` has an infinite path `y` then `rank T ≤ rank (T ⊗ S)`: pairing each
  node `σ` of `T` with `y ↾ σ.length` is a homomorphism of strict extension, and when `T` is
  ill-founded both ranks are `0`;
- `A ⊆ ℕ` is `Δ¹₁` iff there are a computable `α` and a computable `n ↦ e_n` of tree codes with
  `n ∈ A ↔ e_n ∈ WFLe α`.

*Needs:* Tau Ceti `Descriptive.Tree.IsWellFounded.rank_le_of_relHom`; §§0.2–0.3, 1.3, 3.4,
4.1–4.2.

**Checks.**

- In Tau Ceti's rank the minimum formula fails without well-foundedness: the product of a
  well-founded tree with an ill-founded one has the rank of the well-founded factor, while Marks,
  whose ill-founded trees have rank `∞`, states it for all trees.

- Every computable set has this form with `α = 0`: take the one-node tree for members and the
  full tree for non-members.
- The bound must be tested with `WFLe`, which includes well-foundedness, and not on
  `Descriptive.Tree.rank` alone. Given a computable tree `T`, put a copy of `T` and a fixed
  computable well-founded tree of rank greater than `ω` below two children of a fresh root. The
  new tree has `Descriptive.Tree.rank` at most `ω` exactly when `T` is ill-founded, since an
  ill-founded tree has rank `0`. So even on tree codes the test `rank (treeOf e) ≤ ω` is
  `Σ¹₁`-hard.

### Examples

- `WFLe ω` is `Δ¹₁`.

### Dependencies

Layer 4 uses Layers 0–3.

## Layer 5: hyperarithmetic sets are the `Δ¹₁` sets

### 5.1 `HYP ⊆ Δ¹₁`, uniformly

Prove: for `a ∈ O` and `X = Φ_r^{H_a}` total, `X` is `Δ¹₁`, with the two programs computable from
`(a, r)`. The definitions are
`x ∈ X ↔ ∃ Z (Hierarchy a Z ∧ Φ_r^{col Z a}(x) = 1) ↔ ∀ Z (Hierarchy a Z → Φ_r^{col Z a}(x) = 1)`,
in normal form as in §3.1, with the halting stages of `Φ_r` in the witness (Marks, Theorem 1.43;
Montalbán, Observation V.13). Nothing is claimed off `O`.

*Needs:* §§1.2, 3.1–3.3.

**Checks.**

- `∅^(ω)` is `Δ¹₁` and not arithmetical.

### 5.2 `Δ¹₁ ⊆ HYP`, uniformly

Prove (Moschovakis's survey, Theorem 3E.1, "`Δ¹₁ ⊆ HYP`, uniformly"): there is a computable `u`
such that, for programs `c₁, c₂` with
`n ∈ A ↔ ∃ x, ¬ Φ_{c₁}^x(n)↓` and `n ∉ A ↔ ∃ x, ¬ Φ_{c₂}^x(n)↓`, `u(c₁, c₂)` is a pair `(b, r)`
with `b ∈ O` and `A = Φ_r^{H_b}`.

Route, with each constructor returning an index immediately and correctness conditional on the
hypotheses:

1. By §1.3, `n ∉ A` iff the halting tree of `c₂` at `n` is ill-founded. Let `T_n` be that tree:
   **`T_n` comes from the program `c₂` of the complement**, and `n ∈ A` iff `T_n` is well-founded.
   Symmetrically let `S_n` be the halting tree of `c₁` at `n`, so `n ∉ A` iff `S_n` is
   well-founded. Codes of both are computable from `(c₁, c₂, n)`, and are tree codes for every
   input.
2. Let `P_n` be the synchronous product of `T_n` and `S_n`. An infinite path of `P_n` would give
   paths of both, and exactly one of them is well-founded, so every `P_n` is well-founded.
3. Let `P` be the sum of the `P_n` (§0.2): the tree with the `P_n` as its immediate subtrees. `P`
   is well-founded, with a code computable from `(c₁, c₂)`.
4. Apply §2.5 to `P`: `b₀ = h(code of P) ∈ O` with `Descriptive.Tree.rank P ≤ Order.succ |b₀|`,
   so `Descriptive.Tree.rank P_n ≤ |b₀|` for every `n`.
5. If `n ∈ A`, then `T_n` is well-founded and `S_n` has an infinite path, so by §4.3
   `Descriptive.Tree.rank T_n ≤ Descriptive.Tree.rank P_n ≤ |b₀|`, and the code of `T_n` is in
   `WFLe |b₀|`. If `n ∉ A`, `T_n` is ill-founded and its code is in no `WFLe α`.
6. So `n ∈ A` iff the code of `T_n` is in `WFLe |b₀|`, which §3.4 decides from `H_{2^{2^{b₀}}}`.
   Set `b = 2^{2^{b₀}}` and let `r` compose `g(b₀)` with the computable map `n ↦` code of `T_n`.

Kleene's theorem follows: `X ⊆ ℕ` is hyperarithmetic iff it is `Δ¹₁` (Marks, Theorem 1.43;
Montalbán V.9; Marker 10.8). The route uses §4.3 only for the product inequality, and no
separate computation of a bounding ordinal: the compiler bounds all the `P_n` at once.

*Needs:* §§0.2–0.3, 1.3, 2.5, 3.4, 4.3, 5.1.

**Checks.**

- The polarity is a test: taking `T_n` from `c₁` instead gives a tree that is well-founded iff
  `n ∉ A`, and the reduction computes the complement.

### 5.3 Relativization and `HYP` as a pointclass

Relativize §§5.1–5.2: `X ≤_h Y` iff `X` is `Δ¹₁(Y)`. Prove that `{(x, y) | x ≤_h y}` is `Π¹₁`, and
`HYP` (as a set of reals) is `Π¹₁` (Marker 10.15; Montalbán IV.21).

*Needs:* §§1.2, 3.3, 5.1–5.2.

**Checks.**

- `HYP` is countable and closed under `≤_h`.

### 5.4 Borel codes and Suslin–Kleene

Define Borel codes on well-founded trees with labelled leaves (Marker 10.1; Marks, Definition
1.24), the coded set `B(x)`, and computable and hyperarithmetic codes. Prove Suslin–Kleene: a
pointset is `Δ¹₁` iff it has a computable Borel code (Marks, Theorem 1.27; Marker 10.8), with the
boldface form through relativization. Prove also, uniformly in indices `e` of pairs of programs
(a tree and a labelling, Marks, Definition 1.24):

- *validity*: the set of `e` coding an effective Borel code is `Π¹₁`, since the coded tree must
  be well-founded (§1.4) and the conditions on the labelling are arithmetical;
- *the two evaluation forms*: a `Σ¹₁` relation `x ∈_Σ B(e)` and a `Π¹₁` relation `x ∈_Π B(e)`,
  both equal to `x ∈ B(e)` whenever `e` is valid. The first says that some `f : T → {0, 1}`
  obeying the clauses of the proof of Marks, Theorem 1.27 has `f(∅) = 1`; the second, that none
  has `f(∅) = 0`. On a valid code such an `f` exists and is unique, by well-founded recursion.

*Needs:* Mathlib `MeasurableSet`, `borel`; §§1.2–1.4, 4.1–4.3, 5.2.

**Checks.**

- The basic open set of reals extending a finite sequence `s` has a computable Borel code with a
  single node.

### 5.5 `Σ¹₁` separation

Prove (Montalbán IV.16–IV.17): disjoint `Σ¹₁` subsets of `ℕ`, or of Baire space, are separated by
a `Δ¹₁` set.

*Needs:* §§1.3, 4.2, 5.2, 5.4.

**Checks.**

- Separation fails for `Π¹₁`: diagonalizing through the universal set of §1.2 gives disjoint `Π¹₁`
  sets with no `Δ¹₁` separator.

### 5.6 `Π¹₁` ranks and number uniformization

Prove (Marks, Lemma 2.13 and Theorem 2.15): every `Π¹₁` set admits a `Π¹₁` rank, and a `Π¹₁`
`A ⊆ (ℕ → ℕ) × ℕ` has a `Π¹₁` uniformization on its projection. Hence Kreisel uniformization
(Marker 9.29(v)): if the projection is everything, the uniformization is `Δ¹₁`.

*Needs:* §§0.3, 1.3–1.4, 4.2.

**Checks.**

- When every section of `A` is a singleton, the uniformization is `A` itself.

### Examples

- `{x | x ≤_T ∅^(ω)}` is a `Δ¹₁` set of reals.

### Dependencies

Layer 5 uses Layers 0–4.

## Layer 6: Spector–Gandy, basis theorems, reflection and perfect sets

### 6.1 Spector–Gandy

Prove, for an oracle `Y`:

- the jump hierarchy relative to `Y` on a `Y`-computable well-order (§3.5) is `Δ¹₁(Y)`: `n` is in
  it iff some, equivalently every, jump hierarchy on the order contains `n` (Montalbán,
  Observation V.13), so it is `HYP(Y)` by §5.3;
- (Montalbán, Lemma VI.2, relativized) if reals `X_i` satisfy `Y ≤_T X_i` and
  `X_{i+1}′ ≤_T X_i` for every `i`, then every `X_i` computes `H^Y_a` for every `a ∈ O^Y`. By
  induction on `|a|`, every `X_i` computes the hierarchy through `a`; at a limit notation,
  `X_{i+2}″ ≤_T X_i` decides which programs relative to `X_{i+2}` compute hierarchies through
  the notations `u <_O a`, by the uniform `Π⁰₂` form of §3.1, so `X_i` computes their join.

Then prove (Montalbán, Theorem VI.3): for every `Π¹₁` pointset `P` there is an arithmetical `R`
with `P(n, x) ↔ ∃ y ∈ Δ¹₁(x), R(n, x, y)`; conversely every set of this form with `R` `Π¹₁` is
`Π¹₁`. Route:

- §§1.3–1.4 give, uniformly in `(n, x)`, an `x`-computable linear order `L_{n,x}` (a
  Kleene–Brouwer order) that is a well-order iff `P(n, x)`. Let `R(n, x, y)` say that `y` is a
  jump hierarchy on `L_{n,x}` relative to `x`, which is `Π⁰₂` by §3.5.
- If `P(n, x)`, the jump hierarchy exists and is `Δ¹₁(x)` by the first bullet. If `L_{n,x}` is
  ill-founded and `y` is a jump hierarchy on it, a descending sequence `a₀ > a₁ > ⋯` gives
  `X_i = y[a_i]` with `x ≤_T X_i` and `X_{i+1}′ ≤_T X_i`; by Lemma VI.2 `X₀` computes every
  `HYP(x)` set. If `y` were `Δ¹₁(x)`, then `y′` would be `HYP(x)` too, so `y′ ≤_T X₀ ≤_T y`,
  which is impossible. So `y` is not `Δ¹₁(x)`.
- For the converse, `∃ y ∈ Δ¹₁(x), R(n, x, y)` says that some `a ∈ O^x` and some program `c`
  give a total `y = Φ_c^{H^x_a}` with `R(n, x, y)`, which is `Π¹₁` by §§2.1 and 3.1, relativized.

*Needs:* §§1.2–1.4, 2.1, 3.1, 3.5, 5.2–5.3.

**Checks.**

- For arithmetical `P`, the matrix `R(n, x, y) = P(n, x)`, which ignores `y`, works.
- The descending sequence in the second bullet need not be hyperarithmetic: Lemma VI.2 asks for
  no uniformity in `i`.

### 6.2 The Kleene basis theorem

Prove (Marker 9.32; Montalbán IV.22): every nonempty `Σ¹₁` set of reals has a member computable
from `O` (equivalently from `Owo`).

*Needs:* §§1.3, 2.5.

**Checks.**

- A nonempty `Π⁰₁` subset of Cantor space has a member computable from `∅′` (König's lemma):
  compactness gives the sharper bound.

### 6.3 The Gandy basis theorem

In the *Choquet game on nonempty `Σ¹₁` sets*, players I and II alternately play nonempty `Σ¹₁`
sets of reals, by indices in the universal set of §1.2, each contained in the previous move, and
II wins when the intersection of all the moves is nonempty. Prove:

- II has a winning strategy (Marks, Lemma 3.4), and one computable from `O`: given the indices
  of the moves so far, `O` computes an index of II's reply (Marks, Lemma 3.5);
- (Montalbán IV.25–IV.26; Marker 10.18–10.19; Marks, Theorem 3.1) `ω₁ˣ > ω₁ᶜᵏ` iff `O` is
  `Δ¹₁(x)`; and every nonempty `Σ¹₁` set of reals has a member `x` with `x ≤_T O` and
  `ω₁ˣ = ω₁ᶜᵏ`, hence `O ≰_h x`. The proof plays II's strategy against moves that decide one
  bit of `O^x` at each step.

*Needs:* §§1.2–1.3, 2.4, 4.2, 5.3, 6.2.

**Checks.**

- `{x | ω₁ˣ = ω₁ᶜᵏ}` is `Σ¹₁` and not `Δ¹₁` (Marks, Exercise 3.11).

### 6.4 The first reflection theorem

A family `Φ` of `Σ¹₁` sets is `Π¹₁` on `Σ¹₁` when `{n | U_n ∈ Φ}` is `Π¹₁` for the universal set
of §1.2. Prove (Marks, Theorem 2.27): if `Φ` is `Π¹₁` on `Σ¹₁` and `A ∈ Φ`, some `Δ¹₁` `B ⊇ A` is in
`Φ`.

*Needs:* §§1.2–1.4, 2.1, 4.1–4.2, 5.2.

**Checks.**

- Every `Σ¹₁` singleton is `Δ¹₁` (Marks, Exercise 2.28).

### 6.5 The effective perfect set theorem

Prove (Marks, Theorem 2.4; Marker 10.21): a `Σ¹₁` set of reals with a member not in `HYP` contains
a nonempty perfect set. Hence a countable `Σ¹₁` set consists of hyperarithmetic reals.

*Needs:* Mathlib `Perfect`; §§1.3, 5.3, 6.1.

**Checks.**

- The singleton of a real outside `HYP` is never `Σ¹₁`.

### Examples

- The `Σ¹₁` set of reals outside `HYP` is nonempty, so §6.3 gives a non-hyperarithmetic real
  computable from `O` that does not hyperarithmetically compute `O`.

### Dependencies

Layer 6 uses Layers 1–5.

## Layer 7: Harrison orders

### 7.1 A computable tree with no hyperarithmetic path

Prove (Marks, Lemma 2.9; Marker 10.17): there is a computable ill-founded tree with no path in
`HYP`. The non-hyperarithmetic reals form a nonempty `Σ¹₁` set (§5.3); a tree for it by §1.3
projects every path to a non-hyperarithmetic real.

*Needs:* §§1.3, 5.3.

**Checks.**

- Its Kleene–Brouwer order is a computable linear order that is not a well-order, so its index
  lies outside `Owo`.

### 7.2 Kleene–Brouwer orders without hyperarithmetic descending sequences

Prove (Montalbán VI.6; Marks, Theorem 2.10): the Kleene–Brouwer order of the tree of §7.1 is a
computable ill-founded linear order with no hyperarithmetic descending sequence. A descending
sequence computes a path from its jump, and `HYP` is closed under the jump.

*Needs:* Tau Ceti `Descriptive.KBLT`, `Descriptive.wellFounded_kbLT_iff`; §§3.3, 7.1.

**Checks.**

- A computable well-order has no descending sequence at all, so it is a degenerate instance.

### 7.3 Classification

Prove (Montalbán VI.7): every computable linear order with no hyperarithmetic descending sequence
is isomorphic to an initial segment of `ω₁ᶜᵏ·(1 + η)` (with `η` the order type of `ℚ`). Route:
`a ∼ b` iff `[a, b]` is well-ordered; each class is well-ordered, since a hyperarithmetic set with
no least element yields a hyperarithmetic descending sequence; for a nonempty order the quotient
is `1`, `1 + η` or `1 + η + 1`; and non-final classes have type `ω₁ᶜᵏ` by §4.2.

*Needs:* §§2.4, 4.2, 5.3, 7.2.

**Checks.**

- A computable well-order is an initial segment of the first block, of type below `ω₁ᶜᵏ`.

### 7.4 The Harrison order

A *Harrison order* `Har` is a computable relation `R` on `ℕ` whose order is isomorphic to
`Lex (WithBot ℚ × omega1CK.ToType)`, of type `ω₁ᶜᵏ·(1 + η)` with blocks indexed by `{⊥} ∪ ℚ`, and
which has no hyperarithmetic descending sequence. Prove that one exists, uniformly in an oracle:
there is a computable operator `X ↦ Har^X` with `Har^X` of type `ω₁^X·(1 + η)` and no `HYP(X)`
descending sequence (Montalbán VI.11; Marker 11.12). In `Suggested.lean` the order is the
structure `OrderedBy R`, a copy of `ℕ` ordered by `R`, and the definition is
`IsHarrisonOrder R`. Prove that the well-founded part is the initial block, of type `ω₁ᶜᵏ`, and
that the non-initial part has no least element.

*Needs:* Mathlib `Lex`, `Ordinal.ToType`; §§5.3, 7.2–7.3.

**Checks.**

- Translations of `ℚ`, extended by the identity on `⊥` and on the block coordinate, are
  automorphisms, so the least elements of the non-initial blocks lie in one orbit.

### Examples

- In `ω₁ᶜᵏ·(1 + η)` every element outside the first block has infinitely many blocks below it,
  which is why the non-initial part has no least element.

### Dependencies

Layer 7 uses Layers 1–5.

## Layer 8: the Gandy–Harrington topology

### 8.1 The topology and the strong Choquet game

Define the Gandy–Harrington topology on Baire space, generated by the `Σ¹₁` sets, and the strong
Choquet game on a family of sets (Marks, Definition 3.8): I plays a point `x` and a nonempty `Σ¹₁`
set containing it, by an index, and II replies with a nonempty `Σ¹₁` set containing `x` inside
I's set. Prove that the topology refines the usual one, and that player II has a winning strategy
in the strong Choquet game on nonempty `Σ¹₁` sets (Marks, Exercise 3.9): II chooses, for each
point I plays, a witness putting it in I's set, and plays as in the Choquet game of §6.3 while
keeping the point and its witness on the chosen prefixes. No bound on the complexity of this
strategy is claimed; §8.4 uses only the topology and the Choquet game of §6.3.

*Needs:* §§1.2–1.3, 6.2–6.3.

**Checks.**

- With I's point read as a real and II's reply as an index, no strategy computable from a fixed
  oracle wins, `O` included. Let `D = {d₀, d₁, …}` be the eventually-zero sequences. I opens
  with `D` and then plays sets `D ∩ [s]`, which are nonempty `Σ¹₁` sets with no isolated points
  in the usual topology. A strategy computable from an oracle reads finitely much of `x` before
  replying, so it gives the same reply on a relative cylinder about `x` inside I's set, and
  legality puts that whole cylinder inside the reply. At round `n`, I plays a smaller relative
  cylinder inside it that omits `dₙ`. The intersection of the moves lies in `D` and omits every
  `dₙ`, so it is empty. The strategy of §6.3 is unaffected: there I plays only sets.

- The reals outside `HYP` form a nonempty open set containing no `Σ¹₁` singleton (Marks, Exercise
  3.6), so none of its points is isolated.

### 8.2 The Polish space of hyperlow reals

Let `X_low = {x | ω₁ˣ = ω₁ᶜᵏ}`. Prove (Marks, Exercises 3.16 and 3.30):

- `ω₁ˣ = ω₁ᶜᵏ` iff for every `Σ¹₁` set `A`, either `x ∈ A` or `x` lies in a `Σ¹₁` set disjoint from
  `A`;
- `X_low` with the Gandy–Harrington topology embeds into `ℕ → Bool`, indexing coordinates by the
  `Σ¹₁` sets, as a `Gδ` subset, so it is Polish; and it is dense.

*Needs:* Mathlib `IsGδ.polishSpace`, `Topology.IsEmbedding`; §§4.2, 6.3, 8.1.

**Checks.**

- `X_low` is dense in the Gandy–Harrington topology: every nonempty `Σ¹₁` set meets it (§6.3).

### 8.3 The Baire property of analytic sets

Prove (Moschovakis, *Descriptive Set Theory*, 2H.5): an analytic subset of a Polish space has the
Baire property, and hence so does a coanalytic one. Write `A = π[F]` for a closed
`F ⊆ X × (ℕ → ℕ)` and `A_s = π[F ∩ (X × N_s)]`, so that `A_s = ⋃ᵢ A_{s⌢i}`.

First prove the *envelope lemma* (compare Moschovakis, *Descriptive Set Theory*, 2H.4), for an
arbitrary `B ⊆ X` and a countable base of `X`: let `U` be the union of the basic open sets `V`
with `B ∩ V` meagre, and `B^* = (X ∖ U) ∪ (B ∩ U)`. Then:

- `B ∩ U` is meagre, as a countable union of the meagre sets `B ∩ V`; so `B^*` has the Baire
  property, as a closed set together with a meagre one, and `B ⊆ B^*`;
- `B^*` is contained in the closure of `B`: a point outside the closure has a basic
  neighbourhood missing `B`, which lies in `U`;
- `B^*` is minimal modulo meagre sets: if `C ⊇ B` has the Baire property, then `B^* ∖ C` is
  meagre. Indeed `S = (X ∖ U) ∖ C` has the Baire property, so `S = G △ M` with `G` open and
  `M` meagre. For a basic `V ⊆ G`, `B ∩ V ⊆ C ∩ V ⊆ M` is meagre, so `V ⊆ U` and `V ∩ S = ∅`,
  whence `V ⊆ M`. So `G` is meagre, hence so is `S`, and `B^* ∖ C ⊆ S`.

Let `A_s^*` be the envelope of `A_s`. Then `A_∅^* ∖ A` is contained in the union of the sets
`A_s^* ∖ ⋃ᵢ A_{s⌢i}^*`, which are meagre by minimality because `A_s ⊆ ⋃ᵢ A_{s⌢i}^*` and the
union has the Baire property. A point of `A_∅^*` outside that union lies in `A_{y↾n}^*` for some
`y` and every `n`, hence in the closure of every `A_{y↾n}`, hence in `A` because `F` is closed.
So `A_∅^*` and `A` differ by a meagre set.

*Needs:* Mathlib `BaireMeasurableSet`, `MeasureTheory.AnalyticSet`,
`MeasureTheory.analyticSet_iff_exists_polishSpace_range`, `IsMeagre`.

**Checks.**

- The theorem does not need the Gandy–Harrington topology: it is a statement about one Polish
  topology, used below for a refinement of the usual one.

### 8.4 Silver's theorem for coanalytic equivalence relations

Prove (Marks, Theorem 3.24, by a category form of Harrington's proof from Marks's section 3.5): a
coanalytic equivalence relation `E` on a Polish space `Ω` has countably many classes or a Cantor
antichain, `Countable (Quotient E) ∨ E.HasCantorAntichainOn Set.univ` (Tau Ceti's
`Setoid.HasCantorAntichainOn`). The proof has three stages: the lightface theorem for a `Π¹₁`
relation on Baire space, its relativization to a real parameter, and the transfer to `Ω`.

*The lightface theorem.* Let `E` be a `Π¹₁` equivalence relation on Baire space.

1. By §6.4, every `Σ¹₁` set inside one class lies in a `Δ¹₁` set inside one class. Let `C` be the
   union of the `Δ¹₁` sets inside one class. By Suslin–Kleene (§5.4) these are the sets `B(e)` for
   valid codes `e`, so
   `x ∈ C ↔ ∃ e, valid e ∧ x ∈_Π B(e) ∧ ∀ y z, ¬ (y ∈_Σ B(e) ∧ z ∈_Σ B(e)) ∨ y E z`.
   Validity and `∈_Π` are `Π¹₁`, the negated `Σ¹₁` condition and `E` are `Π¹₁`, and `Π¹₁` is
   closed under `∀` over reals and `∃` over numbers (§1.2); so `C` is `Π¹₁`. Countability of the
   family alone would not give this. If `C` is everything, `E` has countably many classes, since
   there are countably many codes.
2. Otherwise `A = Cᶜ` is a nonempty `Σ¹₁` set, and no nonempty `Σ¹₁` set `B ⊆ A` lies inside one
   class, so `(B × B) ∖ E` is a nonempty `Σ¹₁` subset of the plane. Let `X = A ∩ X_low` with the
   Gandy–Harrington topology `τ`. It is nonempty by §6.3, and Polish as an open subset of
   `X_low` (§8.2); its basic open sets are `B ∩ X_low` with `B ⊆ A` a `Σ¹₁` set.
3. Let `R = {(x, y) ∈ X × X | x E y}`, in the product topology `τ × τ`. The inclusion of `X × X`
   into the plane is continuous, since `τ` refines the usual topology, so the complement of `R`
   is analytic (`MeasureTheory.AnalyticSet.preimage`) and `R` has the Baire property by §8.3.
4. `R` is meagre. Otherwise, by the Baire property, `R` contains `W ∩ ⋂ₙ Dₙ` for a basic open
   `W = (B₀ × B₁) ∩ X²` and dense open sets `Dₙ ⊆ X²`. Build nonempty `Σ¹₁` sets `Pₙ ⊆ B₀` and
   `Qₙ ⊆ (B₁ × B₁) ∖ E`, decreasing, with `Q₀ = (B₁ × B₁) ∖ E` and, writing `π₀, π₁` for the
   projections, `(Pₙ₊₁ × π₀ Qₙ₊₁) ∩ X²` and `(Pₙ₊₁ × π₁ Qₙ₊₁) ∩ X²` both contained in `Dₙ`. At
   stage `n`:
   - `(Pₙ × π₀ Qₙ) ∩ X²` is a nonempty open set (§6.3), so it contains a nonempty basic open
     `(P′ × D′) ∩ X² ⊆ Dₙ` with `P′ ⊆ Pₙ` and `D′ ⊆ π₀ Qₙ`; replace `Pₙ` by `P′` and `Qₙ` by
     `Qₙ ∩ (D′ × (ℕ → ℕ))`, which is nonempty;
   - do the same for the second coordinate, with `π₁`;
   - for the `n`-th `Σ¹₁` set `S`, shrink `Pₙ` to `Pₙ ∩ S` if that is nonempty, and likewise each
     coordinate of `Qₙ`, so that the limits satisfy the criterion of §8.2 and are in `X_low`;
   - let `Pₙ₊₁` and `Qₙ₊₁` be player II's replies to these moves in two runs of the Choquet game
     of §6.3, the second on the plane through a computable homeomorphism with Baire space.

   II wins both runs, so there are `x₀ ∈ ⋂ Pₙ` and `(x₁, x₁′) ∈ ⋂ Qₙ`, all three in `X`. Then
   `(x₀, x₁)` and `(x₀, x₁′)` lie in `W ∩ ⋂ₙ Dₙ ⊆ R`, so `x₁ E x₀ E x₁′`, while `¬ x₁ E x₁′`.
5. Tau Ceti's `Setoid.hasCantorAntichainOn_univ_of_isMeagre`, applied to `E` restricted to the
   nonempty Polish space `X`, gives a `τ`-continuous map of Cantor space into `X` with pairwise
   `E`-inequivalent values on distinct points. Composed with the inclusion of `X` into Baire
   space it is continuous for the usual topology, and it is a Cantor antichain for `E`.

*Relativization.* For a real `p`, relativize to `p` the definitions and theorems used above:
`Σ¹₁(p)` and `Δ¹₁(p)` (§1.2), effective Borel codes relative to `p` with validity and the two
evaluation forms (§5.4), first reflection for `Σ¹₁(p)` sets (§6.4), player II's strategy in the
Choquet game on nonempty `Σ¹₁(p)` sets computable from `O^p` and the relativized Gandy basis
theorem (§6.3), the Gandy–Harrington topology `τ_p` generated by the `Σ¹₁(p)` sets (§8.1), and
the space `X_low^p = {x | ω₁^{x ⊕ p} = ω₁^p}` with the criterion of §8.2. State these as targets;
their proofs are the proofs above with `p` added as an oracle. Steps 1–5 then prove the theorem
for every `Π¹₁(p)` equivalence relation on Baire space.

*Transfer to Polish spaces.* For a coanalytic `E` on Baire space, the complement of `E` is
analytic in `(ℕ → ℕ) × (ℕ → ℕ)`, which is computably homeomorphic to Baire space, so by boldface
agreement (§1.2) `E` is `Π¹₁(p)` for some `p`. For a nonempty Polish `Ω`, take a continuous
surjection `f : (ℕ → ℕ) → Ω` (`PolishSpace.exists_nat_nat_continuous_surjective`) and let
`x E' y ↔ f x E f y`. The complement of `E'` is the preimage of the complement of `E` under
`f × f`, hence analytic (`MeasureTheory.AnalyticSet.preimage`). The map `f` induces a surjection
`Quotient E' → Quotient E`, so countably many `E'`-classes give countably many `E`-classes. A
Cantor antichain `g` for `E'` gives the continuous `f ∘ g` with pairwise `E`-inequivalent values,
which are in particular distinct, so `f ∘ g` is injective. An empty `Ω` has no classes.

The theorem for Borel relations is Tau Ceti's `Setoid.silver_dichotomy`; this section proves the
coanalytic form.

*Needs:* Mathlib `BaireMeasurableSet`, `BaireMeasurableSet.residualEq_isOpen`, `IsMeagre`,
`IsOpen.polishSpace`, `MeasureTheory.AnalyticSet.preimage`,
`PolishSpace.exists_nat_nat_continuous_surjective`, `Function.Surjective.countable`; Tau Ceti
`Setoid.HasCantorAntichainOn`, `Setoid.hasCantorAntichainOn_iff`,
`Setoid.hasCantorAntichainOn_univ_of_isMeagre`; §§1.2, 5.3–5.4, 6.3–6.4, 8.1–8.3.

**Checks.**

- Equality of `ω₁`: `x E y ↔ ω₁ˣ = ω₁ʸ` is `Σ¹₁`, has uncountably many classes and no perfect
  antichain (Marks, Exercise 3.27), so the hypothesis `Π¹₁` is needed.
- In step 4 the sets `Qₙ` are `Σ¹₁` subsets of the plane, not open sets of `τ × τ`: the condition
  imposed at each stage is that a rectangle built from a projection be contained in `Dₙ`.

### Examples

- Hyperarithmetic equivalence `x ≡_h y` is `Π¹₁` with uncountably many classes, so it has a
  Cantor antichain.

### Dependencies

Layer 8 uses Layers 1–6.

## Layer 9: computable infinitary logic and Scott rank

### 9.1 Computable infinitary formulas

Code infinitary formulas by labelled trees (Montalbán III.1–III.2) and define the computable
infinitary formulas `Σᶜ_α`, `Πᶜ_α` for `α` given by a notation in `O` (Montalbán III.5, III.7),
with decoding into Tau Ceti's `FirstOrder.Language.BoundedFormulaInf`. The language is
relational with a *computable presentation*: an encoding of the symbols `Σ n, L.Relations n` by
`ℕ` in which the arity of a symbol is computable. A finite relational language has one; for the
order language it comes from `orderSymbolsEquiv`, which identifies the symbols with `Unit`.

*Needs:* Tau Ceti `FirstOrder.Language.BoundedFormulaInf`; §§0.2, 2.1–2.3.

**Checks.**

- Every finitary first-order formula is `Σᶜ_n` or `Πᶜ_n` for some finite `n`.

### 9.2 Satisfaction and definability

For `a ∈ O`, write `Σ⁰_{1+|a|}` for the sets c.e. in `H_a`, which by §3.3 depends only on `|a|`:
`Σ⁰_n` for `1 ≤ n < ω` is c.e. in `H_a` with `|a| = n − 1`, and for `α ≥ ω`, where `1 + α = α`,
`Σ⁰_α` is c.e. in `H_a` with `|a| = α`. This is Montalbán's indexing (Theorem V.16: `0^(α+1)` is
complete for his `Σ⁰_{1+α}`). Prove (Montalbán V.6–V.7): for `α ≥ 1`, truth of a `Σᶜ_α`
sentence on a computable structure is `Σ⁰_α`, uniformly in the indices; and (Montalbán V.1, V.9)
a set of numbers is hyperarithmetic iff it is definable in `(ℕ; +, ×)` by a computable
infinitary formula.

*Needs:* §§3.1–3.3, 5.2, 9.1.

**Checks.**

- Truth of a finitary sentence on a computable structure is arithmetical.

### 9.3 Barwise–Kreisel compactness

Prove (Marker, Lemma 11.8 and Corollary 11.9): if `T` is a `Π¹₁` set of hyperarithmetic
sentences of the infinitary language and every `Δ¹₁` subset of `T` has a model, then `T` has a
model. Models are nonempty, as in Tau Ceti's `FirstOrder.Language.Theoryω.IsSatisfiable`.

Route. Let `Str` be the space of structures whose carrier is `ℕ` or `Fin k` for some `k ≥ 1`: a
countable disjoint union of spaces of relational configurations, embedded computably as a closed
subset of Baire space by recording the carrier size in the first coordinate. Each subset of `T`
is countable, so by downward Löwenheim–Skolem
(`FirstOrder.Language.Theoryω.Model.exists_countable_model`) it has a model iff it has one in
`Str`; the space of structures on `ℕ` alone would miss the finite models. Pass to
hyperarithmetic Borel codes of the model classes in `Str`, uniformly in the sentences, and use
Kreisel uniformization (§5.6) with `Σ¹₁` separation (§5.5), as in Marker's Lemma 11.8.

Prove also the `ω₁ᶜᵏ`-indexed form (Barwise; Montalbán, Theorem VI.22): let `f` be a partial
computable function such that `f(ξ)` is an index of a computable infinitary sentence `φ_ξ` for
every `ξ` in the well-founded part of a Harrison order `Har` (§7.4). If `{φ_ξ | ξ <_Har α}` has a
model for every `α` in the well-founded part, then `{φ_ξ | ξ` in the well-founded part`}` has a
model. Route: "`f` is defined below `α`, and the trees `f(ξ)` for `ξ <_Har α` have a common model
with a valuation" is `Σ¹₁` in `α` (Montalbán, Observation III.4). By hypothesis it holds on the
well-founded part, so by §4.2 it holds at some `α*` outside it. A valuation is the truth relation
on well-founded formula trees, so a model for `α*` satisfies every `φ_ξ` in the well-founded part.

*Needs:* Tau Ceti `TauCeti.RelationalConfiguration`, `FirstOrder.Language.Theoryω.IsSatisfiable`,
`FirstOrder.Language.Theoryω.Model.exists_countable_model`; §§5.4–5.6, 7.4, 9.1–9.2.

**Checks.**

- Finite subsets do not suffice. With unary predicates `Pₙ` and `Q`, the computable theory
  `{∀ x, ⋁ₙ Pₙ x, ∃ x, Q x} ∪ {∀ x, Q x → ¬ Pₙ x | n ∈ ℕ}` has no model, since a witness of `Q`
  satisfies no `Pₙ`. Every finite subset has a model: every `Pₙ` occurs in the infinitary
  disjunction, so choose an index `n` whose exclusion axiom `∀ x, Q x → ¬ Pₙ x` is absent from the
  subset, and take the one-point structure in `Q` and `Pₙ`. The theorem is consistent with this,
  because the whole theory is a `Δ¹₁` subset of itself.

### 9.4 The effective Nadel bound

A *computable structure* is a relational `L`-structure on a `Primcodable` carrier, for a
language with a computable presentation (§9.1), whose relations are uniformly computable: the
predicate on pairs of a symbol and a tuple of the right arity is `ComputablePred`
(`IsComputableStructure L M`). For a finite relational language this says that each relation is
computable.

Prove, for a computable structure `M`:

- **effective input**: for `β < ω₁ᶜᵏ`, Tau Ceti's `BFEquiv β` on `n`-tuples of `M` is
  hyperarithmetic, by effective transfinite recursion along a notation for `β` (a successor
  level is `Π⁰₂` over the previous one, a limit level a uniform conjunction);
- **tuple form**: tuples `a, b : Fin n → M` with `BFEquiv β n a b` for every `β < ω₁ᶜᵏ` are
  automorphic, `∃ σ : M ≃[L] M, σ ∘ a = b`;
- **the bound**: `ω₁ᶜᵏ ∈ orbitStable a` for every tuple, so `orbitRank a ≤ ω₁ᶜᵏ` and
  `internalScottRank M ≤ ω₁ᶜᵏ + 1`.

The tuple form is the overspill argument of Montalbán, Theorem VI.17, applied to the expansions
`(M, a)` and `(M, b)`, from which Montalbán derives Corollary VI.19; it is after Nadel 1974. Here
it runs in Tau Ceti's one-element back-and-forth clauses. Index candidate families by a Harrison
order `Har` (§7.4): a family `(E_ξ)_{ξ ≤_Har α}` of sets of pairs of tuples satisfies the
back-and-forth clauses when `E_ξ(c, d)` iff `c, d` have the same atomic type and, for every
`ζ <_Har ξ`, every one-element extension of `c` is matched by one of `d` in `E_ζ` and conversely.
The set of `α` in `Har` carrying such a family with `E_α(a, b)` is `Σ¹₁`, since the language and the
structure are computable. On the well-founded part the clauses force `E_ξ = BFEquiv |ξ|`, so the
set contains the whole well-founded part, and by §4.2 it contains some `α*` outside it. The
non-initial part of `Har` has no least element, so the union of the levels `E_ξ` at non-initial
`ξ ≤_Har α*`, together with the diagonal, is a tuple back-and-forth system containing `(a, b)`, and
Tau Ceti's `TauCeti.IsTupleBFSystem.exists_equiv_comp_eq` gives the automorphism.

The bound is proved in Tau Ceti's rank directly, with no comparison to Montalbán's Scott rank.

*Needs:* Mathlib `ComputablePred`, `Primcodable`, `FirstOrder.Language.Equiv`; Tau Ceti
`TauCeti.BFEquiv`, `TauCeti.orbitStable`, `TauCeti.orbitRank`, `TauCeti.internalScottRank`,
`TauCeti.mem_orbitStable_iff_of_countable`, `TauCeti.orbitRank_le`,
`TauCeti.internalScottRank_le_iff`, `TauCeti.IsTupleBFSystem`,
`TauCeti.IsTupleBFSystem.exists_equiv_comp_eq`; §§1.2, 2.3, 3.1–3.3, 4.2, 7.4, and the computable
presentation of §9.1.

**Checks.**

- A computable structure of computable Scott rank, such as `(ℚ, <)`, has internal Scott rank
  far below the bound.
- For a finite relational language, uniform computability is equivalent to computability of
  each relation: a finite table of indices gives one program, and fixing the symbol recovers
  each relation.

### 9.5 The Harrison order attains the bound

Prove that a Harrison order `Har` has an element of orbit rank exactly `ω₁ᶜᵏ`, so
`internalScottRank Har = ω₁ᶜᵏ + 1`. The quantifier order is the point: one fixed `x` with
`∀ β < ω₁ᶜᵏ, ∃ y, BFEquiv β 1 ![x] ![y] ∧ y ∉ Aut(Har)·x`. For each `β` separately exhibiting a
non-automorphic `β`-equivalent pair bounds the internal Scott rank from below but gives no
element of rank `ω₁ᶜᵏ`. The argument:

1. Let `x` be the least element of a non-initial block `q₀ ∈ ℚ`. The well-founded part of `Har` is
   the initial block.
2. An automorphism preserves "the initial segment below the point is well-ordered". Below `x` it
   is not; below any `y` in the well-founded part it is. So no such `y` is automorphic to `x`.
3. The least elements of all non-initial blocks are automorphic to `x` (§7.4, Check).
4. Fix `β < ω₁ᶜᵏ` and let `D_β = {z | BFEquiv β 1 ![x] ![z]}`. By §9.4 `D_β` is hyperarithmetic,
   and by 3 it contains the least element of every non-initial block.
5. If `D_β` missed the well-founded part, it would have no least element: any `z ∈ D_β` lies in a
   block `q₁ ∈ ℚ`, and the least element of a block `q < q₁` is in `D_β` and below `z`. Then
   `f(0) = x` and `f(k + 1) =` the numerically least element of `D_β` below `f(k)` is a descending
   sequence computable from `D_β` and `Har`, hence hyperarithmetic, contradicting §7.4.
6. So some `y ∈ D_β` lies in the well-founded part, and by 2 it is not automorphic to `x`.

Then `orbitRank ![x] ≥ ω₁ᶜᵏ`: at a level `β = orbitRank ![x] < ω₁ᶜᵏ`, `BFEquiv β` would be the
orbit (`TauCeti.bfEquiv_orbitRank_iff_exists_equiv_comp_eq`), contradicting 6. With §9.4,
`orbitRank ![x] = ω₁ᶜᵏ` and
`TauCeti.internalScottRank_eq_add_one_of_mem_orbitStable_of_orbitRank_eq` gives the value. The
argument uses only the order type, the absence of hyperarithmetic descending sequences, and the
complexity of `BFEquiv β`; it computes no back-and-forth relations between ordinals and
`ω₁ᶜᵏ·(1 + η)`. Montalbán, Lemma VI.9, states the same lower bound for his Scott rank.

*Needs:* Tau Ceti `TauCeti.bfEquiv_orbitRank_iff_exists_equiv_comp_eq`,
`TauCeti.internalScottRank_eq_add_one_of_mem_orbitStable_of_orbitRank_eq`; §§7.4, 9.4.

**Checks.**

- The least element of the initial block has orbit rank `1`: it is the least element of `Har`,
  fixed by every automorphism.

### 9.6 Comparison with Montalbán's Scott rank

Montalbán (Definition II.16) defines the parameterless Scott rank `SR_{p-less}(M)` as the least
`α > 0` such that every automorphism orbit is `Σ^in_α`-definable without parameters, and the
parametrized Scott rank with parameters. Ash and Knight's `r(M)` is the least `α` at which the
asymmetric back-and-forth relation `≤_α` on tuples coincides with the automorphism relation, and
Montalbán (section II.9) proves `r(M) ≤ SR_{p-less}(M) ≤ r(M) + 1`. Tau Ceti's
`internalScottRank M` is `⨆ (orbitRank a + 1)`, where `orbitRank a` is the least level at which
Karp's symmetric one-element relation `BFEquiv` agrees with every higher level; write
`r_K(M) = ⨆ orbitRank a`.

Prove, for a finite relational language (where Montalbán's finite atomic diagrams compare all
atomic formulas):

- `BFEquiv (ω·β) n a b` implies `a ≤_β b` and `b ≤_β a`: one step of `≤` extends by a finite
  tuple, which `ω` one-element steps cover;
- `a ≤_{γ+1} b` implies `b ≤_γ a` (extend by the empty tuple), and hence, by induction,
  `a ≤_{f(β)} b` implies `BFEquiv β n a b` with `f(0) = 1`, `f(β + 1) = f(β) + 2` and `f` continuous
  at limits. The recurrence gives `f(β) = 1 + 2·β` (ordinal arithmetic): both sides are `1` at
  `0`, add `2` at successors, since `2·(β + 1) = 2·β + 2`, and are continuous at limits. So
  `f(λ) = 1 + 2·λ = λ` at every nonzero limit `λ`, because `2·λ = λ` and `1 + λ = λ`;
- consequently `BFEquiv λ` and two-sided `≤_λ` coincide at every limit `λ` with `ω·β < λ` for all
  `β < λ`, in particular at `λ = ω₁ᶜᵏ`, and for a computable structure `r_K(M) = ω₁ᶜᵏ` iff
  `r(M) = ω₁ᶜᵏ`.

*Needs:* Tau Ceti `TauCeti.internalScottRank`, `TauCeti.BFEquiv`; §§9.1, 9.4–9.5.

**Checks.**

- For a Harrison order, `r_K(Har) = ω₁ᶜᵏ` and `internalScottRank Har = ω₁ᶜᵏ + 1` (§§9.4–9.5),
  and Montalbán's parametrized Scott rank of `Har` is `ω₁ᶜᵏ + 1`: at least by Lemma VI.9, at
  most by Corollary VI.19.

### Examples

- The least element of the initial block of a Harrison order has orbit rank `1`, the least element
  of a non-initial block has orbit rank `ω₁ᶜᵏ`, and the internal Scott rank is `ω₁ᶜᵏ + 1`.

### Dependencies

Layer 9 uses Layers 1–7.

## Scope and ownership

This roadmap owns the lightface pointclasses on `ℕ` and Baire space, Kleene's `O` and its
notation arithmetic, the hyperarithmetic hierarchy and `HYP`, all relative to an oracle, jump
hierarchies along computable linear orders, effective boundedness, Kleene's theorem in its
uniform form, Borel codes and Suslin–Kleene, `Σ¹₁` separation and number uniformization,
Spector–Gandy, the Kleene and Gandy basis theorems, the first reflection theorem, the effective
perfect set theorem, Harrison orders, the Baire property of analytic sets, the Gandy–Harrington
topology with the coanalytic form of Silver's theorem, computable infinitary formulas with
Barwise–Kreisel compactness, and the effective Nadel bound with its sharpness.

Joins of reals are TypeTwoComputability's (§0.1), used here as the oracles of §§1.1, 1.2, 3.1
and 8.4.

Outside this roadmap:

- admissible sets, Kripke–Platek set theory, `L_α`, `ω₁ᶜᵏ` as the least admissible ordinal above
  `ω`, `HYP = 𝒫(ω) ∩ L_{ω₁ᶜᵏ}`, Barwise compactness, Nadel's bound for structures in admissible
  sets and the infinitary proof calculus;
- boldface boundedness and the Kleene–Brouwer order (Tau Ceti, CountableStructureSpaces), the
  finite jump hierarchy (ComputabilityTheory), and Silver's theorem for Borel relations
  (BorelEquivalenceRelations);
- Burgess's dichotomy and the general Glimm–Effros dichotomy of Harrington, Kechris and Louveau;
- metarecursion, `α`-recursion and `E`-recursion; the structure of the hyperdegrees and higher
  randomness;
- `Π¹₁` uniformization of reals, Louveau's theorem, the projective hierarchy and determinacy;
- computable structure theory beyond Layer 9: `Δ⁰_α`-categoricity, the metatheorem of Ash and
  Knight, jump inversion. The computable presentation of a relational language in §9.1 is the
  notion computable model theory uses, and is stated here in that generality.

## Exact supplier contracts

### From Mathlib

- `Nat.Partrec.Code`, `Nat.Partrec.Code.eval`, `Nat.Partrec.Code.exists_code`,
  `Nat.Partrec.Code.smn`, `Nat.iterate`, `PFun.lift`, `PFun.coe_val`;
- `Computable`, `Computable₂`, `ComputablePred`, `REPred`, `Primcodable`, `Encodable`,
  `TuringReducible`, `Nat.pair`;
- `Descriptive.tree`, `Descriptive.Tree.subAt`, `Relation.TransGen`, `Order.succ`,
  `Ordinal.ToType`, `Ordinal.iSup_lt_omega_one`, `Lex`;
- `MeasureTheory.AnalyticSet`, `MeasureTheory.analyticSet_iff_exists_polishSpace_range`,
  `MeasureTheory.AnalyticSet.preimage`, `MeasurableSet`, `borel`, `Perfect`, `PolishSpace`,
  `Dense`, `IsGδ.polishSpace`, `IsOpen.polishSpace`, `Topology.IsEmbedding`, `IsMeagre`,
  `BaireMeasurableSet`, `BaireMeasurableSet.residualEq_isOpen`,
  `PolishSpace.exists_nat_nat_continuous_surjective`, `Function.Surjective.countable`;
- `FirstOrder.Language.Equiv`.

### From Tau Ceti

- oracle programs: `TauCeti.Oracle.Single.Code`, `TauCeti.Oracle.Single.Code.eval`,
  `TauCeti.Oracle.Single.Code.curry`, `TauCeti.Oracle.Single.Code.eval_curry`,
  `TauCeti.Oracle.Single.Code.curry_inj`, `TauCeti.Oracle.Single.Code.fixed_point_param`,
  `TauCeti.Oracle.Single.Code.eval_oracle`, `Set.oracle`, `Set.jump`, `Set.join`,
  `Nat.Partrec.Code.toSingleOracleCode`, `TauCeti.Oracle.Single.Code.eval_toSingleOracleCode`;
- bounded evaluation: `TauCeti.Oracle.Single.Code.evaln`,
  `TauCeti.Oracle.Single.Code.evaln_mono`, `TauCeti.Oracle.Single.Code.evaln_eq_some_of_eqOn`,
  `TauCeti.Oracle.Single.Code.evaln_sound`, `TauCeti.Oracle.Single.Code.mem_eval_iff_exists_evaln`,
  `TauCeti.Oracle.Single.Code.mem_eval_iff_exists_evaln_range_map`,
  `TauCeti.Oracle.Single.Code.dom_eval_oracle_iff_exists_evaln_finset`,
  `TauCeti.Oracle.Single.Code.primrec_evaln_list`;
- the arithmetical hierarchy: `TauCeti.ArithmeticalHierarchy.IsSigma`,
  `TauCeti.ArithmeticalHierarchy.IsPi`,
  `TauCeti.ArithmeticalHierarchy.isSigma_two_iff_isSigma_one_jump`;
- trees: `Descriptive.Tree.IsWellFounded`, `Descriptive.Tree.rank`,
  `Descriptive.Tree.rank_of_not_isWellFounded`, `Descriptive.Tree.IsWellFounded.rank_pos`,
  `Descriptive.Tree.IsWellFounded.rank_eq_succ_iSup`, `Descriptive.Tree.isWellFounded_bot`,
  `Descriptive.Tree.rank_subAt_eq_zero_of_notMem`,
  `Descriptive.Tree.IsWellFounded.rank_le_of_relHom`, `Descriptive.Tree.body`, `Descriptive.KBLT`,
  `Descriptive.wellFounded_kbLT_iff`, `MeasureTheory.exists_tree_of_analyticSet_cantor`,
  `MeasureTheory.AnalyticSet.exists_treeRank_lt_omega_one`;
- antichains: `Setoid.HasCantorAntichainOn`, `Setoid.hasCantorAntichainOn_iff`,
  `Setoid.hasCantorAntichainOn_univ_of_isMeagre`, `Setoid.silver_dichotomy`;
- model theory: `FirstOrder.Language.BoundedFormulaInf`,
  `FirstOrder.Language.Theoryω.IsSatisfiable`,
  `FirstOrder.Language.Theoryω.Model.exists_countable_model`, `TauCeti.RelationalConfiguration`,
  `TauCeti.BFEquiv`, `TauCeti.orbitStable`, `TauCeti.orbitRank`, `TauCeti.orbitRank_le`,
  `TauCeti.internalScottRank`, `TauCeti.mem_orbitStable_iff_of_countable`,
  `TauCeti.internalScottRank_le_iff`, `TauCeti.bfEquiv_orbitRank_iff_exists_equiv_comp_eq`,
  `TauCeti.internalScottRank_eq_add_one_of_mem_orbitStable_of_orbitRank_eq`,
  `TauCeti.IsTupleBFSystem`, `TauCeti.IsTupleBFSystem.exists_equiv_comp_eq`.

### From TypeTwoComputability

- §0.1: the join of two streams, `join p x` with `join p x (2k) = p k` and
  `join p x (2k + 1) = x k`, for the oracles of §§0.1, 1.1, 1.2, 3.1 and 8.4.

## References

| Section | Source |
|---|---|
| §§1.3–1.4 Kleene normal form, completeness | Montalbán IV.5–IV.8, I.30 |
| §§2.1–2.2 notations, `<*` | Astor et al., section 2.3 (p. 4); Sacks I.2.1–I.2.3 |
| §1.5 recursive presentations | Moschovakis DST 3B, 3D.14 |
| §2.3 transfinite recursion, `+_O` | Sacks I.3.1–I.3.3 |
| §2.4 `ω₁ᶜᵏ` | Moschovakis survey §2A, Thm 2A.1; Marks Ex. 1.31 |
| §2.6 `O` and `Owo` | Montalbán Lemma I.29; Marks Ex. 1.31 |
| §3.1 hierarchy interface | Montalbán Obs. V.13 |
| §3.2 the recursion | Moschovakis survey 2B (for `S₁`); Montalbán Def. V.12 |
| §3.3 Spector uniqueness | Moschovakis survey 2B.1, (22) (for `S₁`); Marks Thm 1.41 |
| §3.4 bounded tree decision | Marks Lemma 1.38 (computable ordinal codes) |
| §3.5 jump hierarchies on linear orders | Montalbán Def. V.12, Obs. V.14 |
| §4.1 Spector boundedness | Marks Lemma 1.20 |
| §4.2 `Σ¹₁` bounding | Montalbán IV.12–IV.13, IV.19–IV.20; Marker 9.42 |
| §4.3 `Δ¹₁` normal form | Marks Lemma 1.22, Thm 1.23 |
| §5.2 uniform Kleene theorem | Moschovakis survey Thm 3E.1; Marks Thm 1.43; Montalbán V.9 |
| §5.3 `HYP` is `Π¹₁` | Marker 10.15; Montalbán IV.21 |
| §5.4 Suslin–Kleene | Marker 10.1, 10.8; Marks Def. 1.24, Thm 1.27 |
| §5.5 separation | Montalbán IV.16–IV.17 |
| §5.6 number uniformization | Marks Lemma 2.13, Thm 2.15; Marker 9.29(v) |
| §6.1 Spector–Gandy | Montalbán Obs. V.13, Lemma VI.2, Thm VI.3 |
| §6.2 Kleene basis | Marker 9.32; Montalbán IV.22 |
| §6.3 Gandy basis | Montalbán IV.25–IV.26; Marker 10.18–10.19; Marks Thm 3.1, Lemmas 3.4–3.5 |
| §6.4 reflection | Marks Thm 2.27, Ex. 2.28 |
| §6.5 effective perfect set | Marks Thm 2.4; Marker 10.21 |
| §§7.1–7.2 Harrison orders | Marks Lemma 2.9, Thm 2.10; Marker 10.17; Montalbán VI.6 |
| §§7.3–7.4 classification | Montalbán VI.7, VI.11; Marker 11.12 |
| §§8.1–8.2 Gandy–Harrington | Marks Def. 3.8, Ex. 3.9 (existence), 3.16, 3.30 |
| §8.3 Baire property | Moschovakis DST 2H.4, 2H.5 |
| §8.4 coanalytic Silver | Marks Thm 3.24 and section 3.5 |
| §§9.1–9.2 computable infinitary logic | Montalbán III.1–III.7, V.1, V.5–V.9, V.16 |
| §9.3 Barwise–Kreisel | Marker Lemma 11.8, Cor. 11.9 (p. 137); Montalbán Obs. III.4, VI.22–VI.23 |
| §9.4 effective Nadel bound | Montalbán VI.17, VI.19; Nadel 1974 |
| §9.5 Harrison sharpness | Montalbán Lemma VI.9 (for his Scott rank) |
| §9.6 rank comparison | Montalbán Def. II.16, Lemma VI.9, Cor. VI.19 |

- E. P. Astor, D. D. Dzhafarov, A. Montalbán, R. Solomon and L. B. Westrick, "The determined
  property of Baire in reverse math", arXiv 1809.03940v3, section 2.3.
- D. Marker, *Lectures on Infinitary Model Theory*, Math 512 lecture notes, University of
  Illinois at Chicago, Fall 2013.
- A. Marks, *Effective descriptive set theory* (lecture notes, 2024-08-21).
- A. Montalbán, *Computable Structure Theory: Beyond the Arithmetic* (draft, 2025-04-22).
- Y. N. Moschovakis, *Descriptive Set Theory*, 2nd edition, AMS, 2009: 2H.4, 2H.5, 3B, 3D.14.
- Y. N. Moschovakis, "Hyperarithmetical sets" (survey, author's version of 2016-11-09).
- M. Nadel, "Scott sentences and admissible sets", *Annals of Mathematical Logic* 7 (1974),
  267–294.
- G. E. Sacks, *Higher Recursion Theory*, Springer, 1990 (reissued by Cambridge University
  Press), Chapter I, sections 2–3.
