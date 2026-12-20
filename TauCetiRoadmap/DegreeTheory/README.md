# Roadmap: the Turing degrees, minimal degrees and infinite injury

**Summary.** The Turing degrees of sets of natural numbers form an upper semilattice `D` with least
element `0`, the degree of the computable sets, and a jump operator. Inside it sit the degrees
below `0′`, the degree of the halting problem, and among them the degrees of computably enumerable
sets, `R`. This roadmap builds the theory of these three structures: the global structure of `D`
by finite-extension arguments, minimal degrees by perfect trees, and the structure of `R` by
infinite-injury priority arguments.

The headline theorems are:

- **Spector's exact pairs**: every ascending sequence of degrees has an exact pair, so a strictly
  increasing sequence of degrees has no least upper bound and `D` is not a lattice.
- **Minimal degrees**: there is a degree with nothing strictly between it and `0` (Spector), and
  there is one below `0′` (Sacks). A minimal degree is not the degree of a c.e. set, so `R` is a
  proper subset of the degrees below `0′`.
- **The Sacks jump theorem**: for every set `J` that is `Σ⁰₂` and computes `∅′`, and every
  noncomputable `C` computable from `∅′`, there is a c.e. set `A` with `A′ ≡_T J` and `C ≰_T A`. In
  particular the jumps of the c.e. degrees are exactly the degrees of the `Σ⁰₂` sets that compute
  `∅′`, and there is a c.e. degree below `0′` whose jump is `0″`.
- **Sacks density**: between two c.e. degrees `d < c` lies a third.
- **The Lachlan–Yates minimal pair**: there are noncomputable c.e. sets such that every set
  computable from both is computable.
- Along the way: cone avoidance and minimal pairs in `D`, the embedding of every countable
  partial order into the degrees below `0′`, and the Friedberg and Shoenfield jump inversion
  theorems.

The carrier is chosen with care. Mathlib's Turing degrees are degrees of *partial* functions, and
among them no nonzero degree of a set is minimal (§0.2), so the minimal-degree theorems are false
there. All degree-structure statements are therefore made for the degrees of sets, for that reason
and for uniformity.

ComputabilityTheory supplies oracle computation with its use principle, the jump, the arithmetical
hierarchy and Post's theorem, the Limit Lemma, the finite-injury calculus, the Friedberg–Muchnik
theorem and Sacks splitting; this roadmap starts where that one stops, with the degree structures
themselves and with infinite injury. Mathlib supplies partial recursive functions, relative
computability and the degrees of partial functions.

Layer 0 defines the degrees of sets, `0′` and the c.e. degrees. Layer 1 proves the theorems of
`D` that finite extensions give: genericity, cone avoidance, embeddings, exact pairs and jump
inversion. Layer 2 builds perfect trees and minimal degrees. Layer 3 is the infrastructure of
infinite injury: trees of strategies and their true paths, preservation along expansionary
stages, true stages of an enumeration, iterated trees of strategies, and normalized uses. Layer 4
proves the theorems on `R`: the jump theorem, density and the minimal pair.

## Conventions

- **Degrees.** `TuringReducible` and `TuringDegree` are Mathlib's, on partial functions
  `ℕ →. ℕ`. A set `A : Set ℕ` is read through Tau Ceti's oracle `Set.oracle A`, its characteristic
  function. The **set degrees** `SetDegree` (§0.2) are the elements of `TuringDegree` represented
  by sets, with the inherited order; `D` is `SetDegree`, `deg A` is `SetDegree.of A`, and
  `A ≤_T B` is `TuringReducible A.oracle B.oracle`. Every degree-structure statement is made in
  `SetDegree`. For minimal degrees this is necessary: in `TuringDegree` no set degree covers `⊥`
  (§0.2). For the other statements it keeps one carrier throughout.
- **Jumps and hierarchies.** The jump is Tau Ceti's `Set.jump`, and `0′` is the degree of
  `(∅ : Set ℕ).jump`. A set is `Σ⁰ₙ` when Tau Ceti's `TauCeti.ArithmeticalHierarchy.IsSigma ∅ n`
  holds of its membership predicate; by Post's theorem (ComputabilityTheory §3.2) the `Σ⁰₂` sets
  are the sets c.e. in `∅′`. A set is `Δ⁰₂` when it is computable from `∅′`.
- **C.e. sets.** A set is c.e. when its membership predicate is Mathlib's `REPred`. An
  enumeration of a c.e. set `A` is a monotone sequence of finite sets `A_s` with union `A`. `A_s`
  is the set at the start of stage `s`, and the numbers that **enter at stage `s`** are
  `A_{s+1} ∖ A_s`, the fresh entries of ComputabilityTheory §1.2; this is the reading of
  `TrueStages.IsTrueStage`. Stage computations
  `Φ^{A_s}_{e,s}(x)` and their uses are those of ComputabilityTheory §0.2.
- **Trees of strategies.** Nodes are lists `List O` over a linear order `O` of outcomes; `β ⌢ o` is
  `β ++ [o]` and `β ⊆ γ` is the prefix relation `β <+: γ`. A construction on a tree is abstracted
  by its stage guesses `δ : ℕ → List O`. The words *initialization*, *restraint change* and
  *injury* have the separate meanings fixed in §3.1; ComputabilityTheory §§6.1 and 6.3 treat
  injury and initialization in finite-injury arguments, where there is no tree.
- **Locators.** Shore is cited by theorem number of the 2015 draft of *The Turing Degrees: Global
  and Local Structure*, with printed pages where the draft has stable ones. Miller's lecture notes,
  Lempp–Lerman's preprint and Soare's 1976 paper are cited by printed page.

## Layer 0: the degree structures

### 0.1 Oracle extension

For partial values, `x` is **extended** by `y` when every value of `x` is a value of `y`. Prove:

- **oracle extension**: if `h` extends `f` pointwise, every `g` with `Nat.RecursiveIn {f} g` is
  extended pointwise by some `g'` with `Nat.RecursiveIn {h} g'`; the same program run with oracle
  `h` agrees with the run with oracle `f` wherever the latter converges (induction on
  `Nat.RecursiveIn`; the `rfind` case uses that the extension agrees wherever `f` is defined);
- **constant simulation**: a *total* function Turing reducible to an oracle that is extended by a
  constant function is partial computable.

Mathlib's `RecursiveIn.mono` is monotonicity in the *set* of oracles and does not give these.

*Needs:* Mathlib `Nat.RecursiveIn`, `RecursiveIn.iff_nat`, `RecursiveIn.partrec_of_const`,
`Nat.mem_rfind`.

**Checks.**

- Oracle extension does not give reducibility: for a set `X` that is not c.e., the constant
  function `0` extends `zeroOn X` (`0` on `X`, undefined off `X`), but `zeroOn X` is not partial
  computable, since its domain `X` is not c.e., so it is not reducible to the constant `0`. The
  extension lemma transfers only the computations that converge against the smaller oracle.

### 0.2 Set degrees

Define `SetDegree`, the subtype of `TuringDegree` of the degrees `toAntisymmetrization
TuringReducible (Set.oracle A)` with `A : Set ℕ`, with the inherited partial order, and
`SetDegree.of A`. Prove:

- `SetDegree` is closed under `⊔` (the degree of `A ⊕ B` is the join of the degrees of `A` and `B`)
  and contains `⊥` (the degree of `∅`), so it is a `SemilatticeSup` with `OrderBot` by restriction;
  `of A ≤ of B ↔ A ≤_T B`, and `of A = ⊥` iff `A` is computable;
- the jump `SetDegree.jump`, the degree of the diagonal halting set `{e | Φ_e^f(e)↓}` relative to
  any partial function `f` of the degree, with `jump (of A) = of A′`, `d < jump d`, and `jump`
  monotone; it does not depend on `f`, since for `f ≤_T g` substituting a program that computes `f`
  from `g` for the oracle instruction reduces the set for `f` one-one to the set for `g`;
- `D` has the cardinality of the continuum, and every degree has only countably many degrees below
  it (Shore, Thm 3.0.15, p. 8).

*Needs:* §0.1; ComputabilityTheory §§0.2, 2.2, 3.1; Mathlib `TuringDegree`,
`Subtype.semilatticeSup`, `Subtype.orderBot`; Tau Ceti `Set.oracle`, `Set.partrec_oracle_iff`,
`TauCeti.turingDegree_le_iff`, `TauCeti.toAntisymmetrization_eq_bot_iff`,
`TauCeti.toAntisymmetrization_oracle_empty`,
`TuringDegree.toAntisymmetrization_oracle_turingJoin`, `Set.turingReducible_jump`,
`Set.not_jump_turingReducible`, `Set.turingReducible_jump_jump`,
`TauCeti.Oracle.Single.Code.eval_subst`, `TauCeti.Oracle.Single.Code.primrec₂_subst`,
`TauCeti.Oracle.Single.Code.haltingIndex`.

**Checks.**

- *No nonzero set degree is minimal in `TuringDegree`.* Let `A` be noncomputable. `A` and `Aᶜ` are
  not both c.e., so choose `X ∈ {A, Aᶜ}` that is not c.e., and let `f_X` be `0` on `X` and
  undefined off `X`. Then `f_X ≤_T A` (search for a witness that `n ∈ X`); `f_X` is not partial
  computable, since its domain is not c.e.; and `A ≰_T f_X`, since the constant function `0`
  extends `f_X`, so by constant simulation every total function computable from `f_X` is
  computable. So `⊥ < deg f_X < deg A` in `TuringDegree`, and no set degree covers `⊥` there.
- *A partial degree that bounds no nonzero set degree.* With `X` the complement of the halting set,
  `deg f_X > ⊥`, and every set computable from `f_X` is computable; so `deg f_X ∉ SetDegree`.

### 0.3 `0′` and the c.e. degrees

Define `zeroJump`, the degree of `(∅ : Set ℕ).jump`, and `IsCE d`: `d` is the degree of a c.e. set.
The degrees below `0′` are `D(≤0′) = Set.Iic zeroJump` and `R = {d | IsCE d}`. Prove:

- every c.e. degree lies below `0′`; `⊥` and `0′` are c.e. degrees; the join of two c.e. degrees is
  c.e. (the parity join of c.e. sets is c.e.).

*Needs:* §0.2; ComputabilityTheory §§1.1, 3.1, 8.3; Tau Ceti
`Set.turingReducible_jump_of_rePred`, `Set.rePred_mem_jump_empty`, `TauCeti.friedberg_muchnik`.

**Checks.**

- `R` is not linearly ordered: the Friedberg–Muchnik sets give incomparable c.e. degrees.

### 0.4 Exact pairs, minimal degrees and minimal pairs

Define, in `SetDegree`:

- `IsExactPair a b c` for a sequence `a : ℕ → SetDegree`: `x ≤ b ∧ x ≤ c ↔ ∃ n, x ≤ a n` for all
  `x`, that is, the degrees below both `b` and `c` form the ideal generated by the sequence;
- `IsMinimal d`: `⊥ ⋖ d`;
- `IsMinimalPair a b`: `⊥ < a`, `⊥ < b`, and every common lower bound of `a` and `b` is `⊥`.

*Needs:* §0.2.

**Checks.**

- `⊥` is not minimal, since `CovBy` is strict, and two comparable nonzero degrees never form a
  minimal pair: the smaller one is a nonzero common lower bound.

### Examples

- `of ∅ = ⊥`, `of (∅ : Set ℕ).jump = zeroJump = jump ⊥`, and the iterated jumps of `∅` form a
  strictly increasing sequence of set degrees.

### Dependencies

Layer 0 uses ComputabilityTheory §§0.2, 1.1, 2.2, 3.1 and 8.3, Mathlib and Tau Ceti.

## Layer 1: finite-extension constructions in `D`

### 1.1 Finite extensions and `1`-generic sets

Strings are `List Bool`; `initSeg G n` is the initial segment of length `n` of the characteristic
function of `G`. A set `G` is **`1`-generic** when for every c.e. set `W` of strings some initial
segment of `G` lies in `W` or has no extension in `W` (`IsOneGeneric`). Prove:

- a finite-extension construction computable from `∅′` meets or avoids each c.e. set of strings in
  turn, so there is a `1`-generic `G ≤_T ∅′` (Shore, Prop. 6.2.13); more generally, for every
  `C ≥_T ∅′`, the construction can be carried out computably in `C`;
- no `1`-generic set is c.e., and no `1`-generic set is computable;
- if `G` is `1`-generic then `G′ ≡_T G ⊕ ∅′` (Shore, Cor. 6.2.19), so a `1`-generic below `0′` is
  low;
- the columns `G^[i] = {x | ⟨i, x⟩ ∈ G}` of a `1`-generic `G` are **very independent** (Shore,
  Def. 5.1.25): no column is computable from the join `⊕_{j ≠ i} G^[j]` of all the others (Shore,
  Prop. 6.2.23).

*Needs:* §0.3; ComputabilityTheory §§1.1, 2.2, 3.1.

**Checks.**

- The set of even numbers is not `1`-generic: no initial segment of it lies in the c.e. set of
  strings with a `1` at some odd position, and every initial segment has an extension there.

### 1.2 Cone avoidance and a minimal pair in `D`

Prove:

- **cone avoidance** (Shore, Thm 5.2.2, p. 37): for every noncomputable `A` there is `B ≤_T A′`
  with `A |_T B`. The construction is a finite extension computable from `A′`, alternating the
  requirements `Φ_e^B ≠ A` (by the noncomputability of `A`: either extensions `e`-split, and one
  half disagrees with `A`, or `Φ_e^B` is computable on a cone of extensions) and `Φ_e^A ≠ B`;
- the same construction meets the `1`-genericity requirements, since `A′` computes `∅′`, so `B`
  may be taken `1`-generic, and hence not c.e. (§1.1);
- a **minimal pair of low degrees**: degrees `a, b` with `a′ = b′ = 0′` forming a minimal pair,
  so in particular below `0′` (Shore, Thm 5.2.9, p. 39, for the pair; Exercise 5.2.11 for its
  lowness).

*Needs:* §§0.4, 1.1; ComputabilityTheory §3.1.

**Checks.**

- The bound `B ≤_T A′` cannot be lowered to `B ≤_T A`: every set computable from `A` is comparable
  with `A`.

### 1.3 Independent sets and embeddings

Prove:

- there is a computable partial order on ℕ into which every countable partial order embeds
  (Shore, Thm 5.1.15, p. 32);
- there is a very independent sequence of sets, uniformly computable from `∅′`: no member is
  computable from the join of all the others (the columns of a `1`-generic below `0′`, §1.1;
  Shore, Prop. 6.2.23). Independence in Shore's weaker sense (Def. 5.1.25: not computable from
  the join of finitely many others) does not suffice, because the embedding below joins
  infinitely many columns;
- **every countable partial order embeds into `D(≤0′)`** (Shore, Cor. 5.1.23, p. 35; Exercise
  5.1.32): send `p` to the degree of `⊕_{q ≤ p} G^[q]`, the join of the columns indexed by the
  elements below `p` in the universal order. Since the universal order is computable, `p ≤ p'`
  gives a reduction of the join for `p` to the join for `p'`; if `p ≰ p'`, the join for `p'` is
  computable from `⊕_{j ≠ p} G^[j]`, which does not compute `G^[p]`, a summand of the join for
  `p`.

*Needs:* §1.1; ComputabilityTheory §5.3.

**Checks.**

- The two-element antichain is the Kleene–Post theorem (ComputabilityTheory §5.3).
- Some elements of the universal order have infinitely many elements below them, since `ω + 1`
  embeds into it; for such `p` the join for `p` has infinitely many summands, and independence
  for finite joins says nothing about it.

### 1.4 Exact pairs

Prove **Spector's exact pair theorem** (Shore, Thm 5.2.15, p. 40): for every ascending sequence of
set degrees `a₀ ≤ a₁ ≤ ⋯` there are `b, c` with `IsExactPair a b c`. The two sets `B, C` are built
by approximations that are defined on finitely many full columns and finitely many further
positions. A coding step for `a_n` fills the least fresh column of both with a set of degree
`a_n`. A step for `e` searches for `x` and finite extensions of the two approximations, one for
each set, on which `Φ_e(x)` converges to *different* values, and takes the first pair found.
If `Φ_e^B = Φ_e^C = X`, then at that step no such pair existed, so `X(x)` is the value of
`Φ_e(x)` on any finite extension of the approximation to `B` that makes it converge, a search
computable from the codes `a_m` already placed, hence from some `a_n`. A set computable from both
`B` and `C` is of this form for a single `e`: if `B ≠ C`, the functional that reads a position at
which they differ and then runs the reduction of the side it finds computes the set from both; if
`B = C`, either reduction does. Define an **ideal** of
`SetDegree` as a nonempty set of degrees closed downward and under joins, and derive the theorem
for every countable ideal `I`: there are `b, c` such that `I` is exactly the set of degrees below
both (Shore, Thm 5.2.14, via Prop. 5.2.16, applied to the joins of the first `n` members of an
enumeration of `I`). Prove the corollaries:

- **a strictly increasing sequence of set degrees has no least upper bound**: a least upper bound
  `u` lies below both halves of an exact pair, hence below some `a_n < a_{n+1} ≤ u`;
- **`D` is not a lattice** (Shore, Cor. 5.2.18, p. 41): an exact pair for the iterated jumps of
  `∅` has no greatest lower bound.

*Needs:* §§0.4, 1.1; ComputabilityTheory §3.1; Tau Ceti `Set.strictMono_degree_iterate_jump`.

**Checks.**

- For a sequence that is eventually constant at `d`, the exact pair is a pair whose meet is `d`:
  the ideal is principal, and the theorem says nothing new.

### 1.5 Jump inversion

Prove:

- **Friedberg jump inversion** (Shore, Thm 5.3.1, p. 44): for every degree `d ≥ 0′` there is `b`
  with `b′ = d = b ⊔ 0′`. A finite-extension construction computable from `d` decides `Φ_e^B(e)`
  at stage `e` (asking `∅′` whether some extension makes it converge) and codes `d` into `B` along
  the way;
- **Shoenfield jump inversion** (Shore, Thm 5.3.5, pp. 45–46): for every set `J` that is c.e. in
  `∅′` (that is, `Σ⁰₂`) with `∅′ ≤_T J` there is `B ≤_T ∅′` with `B′ ≡_T J`. The construction is
  computable from `∅′` and follows a `∅′`-computable *enumeration* `J_s` of `J` (Post's theorem,
  ComputabilityTheory §3.2): column `e` of `B` is filled with `1`s while `e ∈ J_s` and with `0`s
  otherwise, and `Φ_e^B(e)` is made to converge when a finite extension respecting these columns
  allows it. `J ≤_T B′`, since column `e` of `B` is cofinite iff `e ∈ J` (Limit Lemma relative to
  `B`, ComputabilityTheory §4.3). `B′ ≤_T J`: `J` knows `J ↾ (e + 1)` and computes `∅′`, so it
  finds a stage after which the enumeration no longer changes below `e + 1`, and from that stage on
  the construction decides `Φ_e^B(e)`. This step uses that the enumeration is monotone: an
  arbitrary `∅′`-computable approximation to `J` need not have a `J`-computable settling-time
  function.

*Needs:* §§0.2, 1.1; ComputabilityTheory §§3.2, 4.3.

**Checks.**

- The hypothesis `J ≥_T ∅′` cannot be dropped in Shoenfield's theorem: the jump of every set is
  above `∅′`.
- `Σ⁰₂` cannot be weakened to `Δ⁰₃`: relativizing Shore's Exercise 5.3.4 to `∅′` gives a degree
  between `0′` and `0″` containing no set c.e. in `∅′`, while the jump of any `B ≤_T ∅′` is c.e.
  in `∅′`. A route through an arbitrary `∅′`-computable approximation would apply to such a degree.

### Examples

- A `1`-generic below `0′` is low and noncomputable; its two halves are incomparable.

### Dependencies

Layer 1 uses Layer 0 and ComputabilityTheory §§1.1, 2.2, 3.1, 3.2, 4.3 and 5.3.

## Layer 2: perfect trees and minimal degrees

### 2.1 Function trees and splittings

Define binary function trees (Shore, Def. 9.2.1, p. 118): partial maps `T` from strings to strings
whose domain is closed under prefixes, with `σ ⊆ τ → T σ ⊆ T τ` on the domain and
`T (σ⌢0) | T (σ⌢1)` when both converge; the paths of a total tree; subtrees (Def. 9.2.10); the
full subtree above a node, `Fu(T, σ)`; `e`-splitting strings (Def. 5.2.10: `Φ_e^σ(x)↓ ≠
Φ_e^τ(x)↓` for some `x`); the `e`-splitting subtree `Sp(T, e)` (Def. 9.2.17); and **`e`-splitting
trees** (Def. 9.2.17): partial trees `S` such that, for every `σ`, if one of `S (σ⌢0)`,
`S (σ⌢1)` converges then both do and they `e`-split. Trees are partial computable unless said
otherwise, and the whole section is stated relative to an oracle set `C`: trees partial
computable in `C`, and `Φ_e^{C ⊕ G}` in place of `Φ_e^G`. Prove (Shore, §9.2, pp. 117–121), for
every `C`:

- if no two strings on `T` `e`-split, then for every path `G` of `T` with `Φ_e^G` total, `Φ_e^G` is
  computable (Lemma 9.2.16);
- `Sp(T, e)` is a partial computable subtree of `T`, with an index computable from indices of `T`
  and `e`, and it is an `e`-splitting tree: `Sp(T, e)(σ⌢0)` and `Sp(T, e)(σ⌢1)` converge together
  (Prop. 9.2.18);
- **the Computation Lemma** (Lemma 9.2.19): if `S` is a partial computable `e`-splitting tree and
  `G` is a path of `S` with `Φ_e^G` total, then `G ≤_T Φ_e^G`. The search for the next node of `G`
  uses the equiconvergence of the two successors;
- for each `e`, the trees with no `e`-splits or that are `e`-splitting are dense among total trees
  (Lemma 9.2.20).

*Needs:* §0.2; ComputabilityTheory §§0.2, 3.1.

**Checks.**

- The identity tree is `e`-splitting for a functional `Φ_e` that copies its oracle, and has no
  `e`-splits for a functional that ignores it.

### 2.2 Spector's minimal degree

Define a **minimal cover** of `c` as a `d` with `c ⋖ d` (`CovBy` in `SetDegree`). Prove
**Spector's theorem** (Shore, Thm 9.2.21, p. 121, and Exercise 9.2.37): every degree `c` has a
minimal cover computable from `c″`; for `c = 0`, there is a minimal degree below `0″`. For a set
`C` of degree `c`, a sequence of total trees computable in `C`, itself computable from `C″`, meets
for each `e` the diagonalization requirement `G ≠ Φ_e^C` and the minimality requirement (§2.1
relative to `C`: if `Φ_e^{C ⊕ G}` is total, then `Φ_e^{C ⊕ G} ≤_T C` or
`C ⊕ G ≤_T C ⊕ Φ_e^{C ⊕ G}`); the cover is the degree of `C ⊕ G`, where `G` is the common path.

*Needs:* §§0.3, 0.4, 2.1.

**Checks.**

- `D` is not dense: a minimal degree has nothing strictly between it and `0`.

### 2.3 Sacks's minimal degree below `0′`

Prove **Sacks's theorem** (Shore, Thm 9.3.1, p. 124): there is a minimal degree below `0′`.
Follow Shore's construction, which is computable in `∅′`: at each stage, the current string lies on
a finite nested sequence of (indices of) partial computable trees
`T_{0,s} ⊇ T_{1,s} ⊇ ⋯ ⊇ T_{k_s,s}`, each `T_{i+1,s}` being `Sp(Fu(T_{i,s}, j), i)` or
`Fu(T_{i,s}, σ)`. `∅′` recognizes the least `i` at which the current node has no convergent
extension on `T_{i,s}`; the sequence is cut there and rebuilt. Each requirement's tree changes
only finitely often, and from some stage on the set lies on a partial tree that satisfies it. The
constructed set is computable in `∅′`; its computable approximation is a corollary of the Limit
Lemma, not a feature of the construction. Prove the corollaries:

- **a minimal degree is not c.e.**: if it were the degree of a noncomputable c.e. set `B`, Tau
  Ceti's `exists_low_degree_mem_Ioo` gives a c.e. set `A` with `0 < deg A < deg B`, a *set*
  degree strictly between;
- **`R ⊊ D(≤0′)`**: some degree below `0′` is not c.e.

*Needs:* §§0.3, 0.4, 2.1; ComputabilityTheory §§4.3, 9.4; Tau Ceti
`TauCeti.exists_low_degree_mem_Ioo`.

**Checks.**

- Tau Ceti's `TauCeti.not_covBy_degree_of_rePred` (no c.e. degree covers `⊥` in `TuringDegree`) does
  not prove the corollary: by the Check of §0.2 no set degree covers `⊥` in `TuringDegree`, so it
  says nothing about `SetDegree`.

### Examples

- A minimal degree below `0′` and the low degree that Tau Ceti's splitting places below any
  noncomputable c.e. degree: the first is not c.e., the second is.

### Dependencies

Layer 2 uses Layer 0 and ComputabilityTheory §§0.2, 3.1, 4.3 and 9.4.

## Layer 3: infinite-injury infrastructure

### 3.1 Trees of strategies and the true path

For outcomes in a linear order `O` and stage guesses `δ : ℕ → List O`, define:

- `Visits δ β`, the stages whose guess extends `β`; `LeftVisits δ β o`, the stages whose guess
  extends `β ⌢ o'` for some `o' < o`;
- the **decision stages** of `β` (visits whose guess extends `β` properly, and so record an
  outcome of `β`) and its **terminal visits** (the guess is `β` itself);
- `IsLiminfOutcome δ β o`: `Visits δ (β ⌢ o)` is infinite **and** `LeftVisits δ β o` is finite,
  for all outcomes left of `o` together;
- `HasLiminfs δ`: every node visited infinitely often has a liminf outcome;
- `LeftOf γ β`: `γ` and `β` branch at a common node `η`, `γ` through `η ⌢ o'` and `β` through
  `η ⌢ o` with `o' < o`;
- three separate notions for a node `β` at stage `s`:
  - **initialization**: the guess `δ s` lies left of `β` (and the construction resets `β`'s
    parameters);
  - **restraint change**: the value of `β`'s restraint changes from `s` to `s + 1`, including its
    release; this is not by itself an injury;
  - **injury**: the action taken with the guess `δ s` enumerates a number below a use that `β`
    protects. In Miller's minimal-pair construction the action taken with `δ s = f_s` is Miller's
    stage `s + 1`, which is stage `s` in the convention of this roadmap (it enumerates
    `A_{s+1} ∖ A_s`) and is chosen below `f_s`.

Prove, under `HasLiminfs δ`:

- the liminf outcome is unique, and `liminfOutcome` reads it at position `|β|` of the guess at the
  least stage that passes through `β ⌢ o` for a liminf outcome `o`; the **true path** (the liminf
  outcome at each true-path node) is defined by recursion, each of its nodes is visited infinitely
  often, and it is a single branch;
- **nodes strictly left of the true path are visited only finitely often**; equivalently the true
  path is the leftmost path visited infinitely often;
- **a node on the true path is initialized only finitely often**;
- restraint on the true path stabilizes when it changes only at stages that initialize the node.
  Miller's stored restraint `R_β` is recomputed at the visits of `β` and so changes at visits; the
  lemma applies to the *virtual* restraint, the current maximum of the uses `u_α` that `R_β`
  collects, which changes only when some `u_α` grows, at a stage whose guess passes through
  `α ⌢ ∞`, left of `β`. The stored restraint equals the virtual one at the visits of `β`;
- injuries from the left are finitely many, when the acting node lies on the guess the action is
  taken with; and
  if every acting node enumerates above its own restraint and each restraint bounds the uses of
  the nodes to its left, nodes to the right never injure;
- a node with finitely many terminal visits and infinitely many visits has infinitely many
  decision stages; when the guess at stage `s` has length `s`, a node has at most one terminal
  visit.

*Needs:* Mathlib `List.IsPrefix`, `Set.Infinite`, `Set.Finite`, `Nat.sInf_mem`.

**Checks.**

- *The second conjunct is needed.* With the root's outcomes `0, 1, 0, 2, 0, 3, …` in the order
  `∞ < ⋯ < 2 < 1 < 0`, the only outcome taken infinitely often is `0`, yet infinitely many guesses
  lie left of it: the least recurring outcome is not a liminf outcome, and `HasLiminfs` fails.
- *The hypothesis is needed.* With the root's outcomes `0, 1, 2, …`, each taken once, no outcome is
  visited infinitely often; the order `∞ < ⋯ < 1 < 0` is not well-founded and the order-theoretic
  liminf `∞` is never visited.
- *Nodes right of the true path may be initialized infinitely often.* With guesses alternating
  between `∞` and `0` at the root, the liminf outcome is `∞`, and the node `0`, to its right, is
  visited and initialized at infinitely many stages.

### 3.2 Miller's outcome tree

Define Miller's outcomes (Miller, §32, pp. 68–69): `act < wait` for nodes working on positive
requirements and `∞ < ⋯ < 2 < 1 < 0` for nodes working on negative requirements. Prove the
node-by-node criteria for a liminf outcome, over decision stages:

- **negative nodes**: if at each decision stage the outcome is `∞` or the current value of a
  counter `c` (its value after the stage), `c` is monotone, and `c` changes only at a decision
  stage with outcome `∞`, then the liminf outcome is `∞` when `∞` is recorded infinitely often and
  otherwise the final value of `c`;
- **positive nodes**: if the outcome is `act` once the requirement has acted and `wait` before,
  the liminf outcome is `act` or `wait`.

Define Miller's stage guesses: stage `t + 1` builds `f_{t+1}`, of length `t + 1`, level by level
from the counters left by stage `t` (`act` or `wait` at positive levels; `∞` if the agreement test
passes at the current length `l_β`, and `l_β` otherwise, at negative levels), and `l_β` grows
exactly when `β ⌢ ∞` is on the guess. Prove that **Miller's guesses satisfy `HasLiminfs`** for
every pattern of levels, every record of the stages at which positive requirements act and every
agreement test.

Miller (p. 71) proves, for his construction, that after the first stage visiting `β = f↾n` no
guess lies left of `β`: the positive outcome is `act` from the first action on and the negative
counters are monotone. For general stage guesses satisfying `HasLiminfs`, the form stated here is
"at all but finitely many stages".

*Needs:* §3.1.

### 3.3 Two-sided preservation

The `∞` case of the minimal pair (Miller, p. 72 and Figure 5, p. 73) as a statement about stage
approximations. Data at a negative node with outcome `∞`: stage approximations `A₀, A₁` of two
c.e. sets, stage values `val i s x` with uses `use i s x`, a set `T` of stages (the `α ⌢ ∞` stages
past a threshold), the length of agreement `l s` and a use bound `U s`. Hypotheses:

- `pres` (use principle): a stage computation persists while nothing below its use enters;
- `agree`: at stages of `T`, both sides converge and agree below `l t`;
- `use_le`: those uses are at most `U t`;
- `one_side`: at stage `t`, that is in `A_i(t + 1) ∖ A_i(t)`, at most one side receives a number
  below `U t`;
- `restrain`: at the stages strictly between `t` and the next stage `t'` of `T`, that is in
  `A_i(t') ∖ A_i(t + 1)`, nothing below `U t` enters either side;
- `l_mono`: `l` does not decrease along `T`.

Prove: from one stage of `T` to the next, and along any two stages `t ≤ t'` of `T`, the side-`0`
value below `l t` survives and both sides agree on it; if `T` is infinite and the stage values
converge to `B`, every stage of `T` with `x < l t` already carries `B x`; hence, if moreover the
lengths of agreement are unbounded along `T` (for every `x` some `t ∈ T` has `x < l t`), `B x` is
the value at the first stage of `T` with `x < l t`, a search that computes `B` when `T`, `l` and
the stage values are computable.

*Needs:* Mathlib `Nat.findGreatest`, `Nat.find`.

**Checks.**

- `one_side` cannot be dropped: with `T = {0, 2}`, `l = U = 1`, and `0` entering both sides at
  stage `0`, the other hypotheses hold and the agreed value at stage `0` differs from the one at
  stage `2`.
- Unboundedness cannot be dropped from the search: with both sides empty at every stage, every
  value `0` with use `0`, `T = ℕ` and constant length `l = 1`, all six hypotheses hold, `T` is
  infinite and the stage values converge, but no stage of `T` has `1 < l t`, so the search at `1`
  never ends.

### 3.4 True stages and permanent commitments

For an enumeration `A_s` of a c.e. set `A`, a stage `s` is **true**, with witness `a`, when `a`
enters at `s` and no number `≤ a` enters after `s` (Dekker's nondeficiency stages; Miller,
Prop. 17.1, pp. 37–38). A **commitment** made at the end of stage `t` with use `u` protects
`A_{t+1}` below `u`; it **survives** at stage `s` while `A_s` agrees with `A_{t+1}` below `u`, and
is **permanent** if it survives forever. A family of commitments obeys the **hat convention**
when a commitment made at a stage has use at most `a + 1` for the least `a` entering at that
stage. Prove:

- an infinite set enumerated in finite stages has true stages beyond every stage, and their
  witnesses strictly increase;
- after the enumeration of a true stage, every surviving commitment is permanent, and so is every
  new commitment obeying the hat convention;
- **simultaneous window**: at a true stage every current commitment of a family obeying the hat
  convention is permanent, so the whole restraint is bounded by any bound on the uses of the
  permanent commitments;
- **column lemma**: if an element of a c.e. set `B` enters `A` as soon as no current commitment
  protects it, every element of `B` at or above that bound enters `A`;
- a commitment whose segment is already correct on the positions that can still injure it is
  permanent, and a permanent commitment's segment is the final one;
- if permanent commitments record agreements of `Φ` with an approximation `C_s` below their
  lengths, finitely many are made at each stage, and their lengths are unbounded, then `Φ` is the
  limit of the approximations.

*Needs:* ComputabilityTheory §1.2.

**Checks.**

- The hat convention is needed: enumerating `s` at stage `s`, stage `3` is true with witness `3`,
  but a commitment made there with use `10` is injured when `4` enters.
- Finitely many commitments per stage are needed: commitments all made at stage `0` against a wrong
  first approximation give unbounded agreement with the wrong value.

### 3.5 Iterated trees of strategies

Build the framework of Lempp–Lerman (pp. 2–5) for `n + 1` trees:

- the trees `T₀ = {∞, 0}^{<ω}` and `T_{i+1} = ({∞} ∪ ⋃_{j ≤ i} T_j)^{<ω}`, tagged to be pairwise
  disjoint, so the outcomes of `T_{i+1}` are `∞` together with nodes of lower trees (p. 2, (1));
- the partial maps `up : T_i → T_{i+1}` and `lev` (pp. 2–3), and the approximation map
  `λ : T_i → T_{i+1}` defined by induction on length with its four cases, extended to infinite
  paths (p. 3, (2));
- consistency of an instance of `β ∈ T_{i+1}` at `α ∈ T_i` (p. 3, (3.1)–(3.3));
- **the parameter map** `par`: an effective one-one order homomorphism from `⋃ T_i` onto ℕ with
  `par γ < par α` whenever `β ⌢ ⟨γ⟩ ⊆ α` (p. 3, (4)), and **the ordering** `⪯`, an effective
  ω-ordering of the assigned nodes of `T_{i+1}` times ℕ with property (5) (p. 4). Lempp–Lerman fix
  both; their existence is a target here, proved by dovetailing an enumeration of the trees that
  respects the finitely many constraints below each node;
- the assignment of requirements to nodes by reverse induction on `i` and induction on length
  (p. 4, (6.1)–(6.2));
- **the Splitting-Up Lemma** (Lemma 1, pp. 4–5): for a path `Λ₀` of `T₀` and `Λ_j = λ^j(Λ₀)`, (i)
  for `0 < j`, no requirement sits on a finite `Λ_j`; (ii) every initial segment of `Λ_j` is
  eventually an initial segment of `λ^j(Λ₀↾t')`, coherently in `j' < j`; (iii) the instances of a
  requirement of level `i` on `Λ_n` are assigned along the `Λ_j`, `j < i`, in the pattern (a)–(c).
  Lempp–Lerman's proof redefines `Λ₀` at a node with no requirement (p. 4), and density leaves the
  nodes below the `∞` outcomes of `T₃` unassigned. Here the path `Λ₀` stops at the first node with
  no assigned requirement, so that it may be a finite node, and the lemma is stated for paths so
  truncated;
- **true paths** (p. 5): `Λ₀` is computable (each node on it acts and appends `∞` or `0`), and
  `Λ_i = λ^i(Λ₀)` is the true path on `T_i`, computable in `∅⁽ⁱ⁾`.

*Needs:* ComputabilityTheory §3.1; Mathlib `List`, `Nat.find`.

**Checks.**

- `T₀` is binary branching, while every node of `T₁` has infinitely many outcomes, `∞` and each
  node of `T₀`: an outcome `β ⌢ ⟨γ⟩` on `T₁` is witnessed by the outcome of `γ` on `T₀`.

### 3.6 Normalized uses

Lempp–Lerman assume that the use of a given functional is bounded by the stage at which a
computation first appears (p. 2), and that uses are increasing in the argument and nondecreasing in
the stage (p. 14). The stage computations of ComputabilityTheory §0.2 have use at most the stage,
but their uses need not increase in the argument (in the second Check below, the convergent
computations at `0` and `1` have uses `2` and `0`), and they can decrease in the stage (in the
first Check below, a change of the answer at `0` from `1` to `0` lowers the program's use from `4`
to `1`).

Define a **normalized stage approximation**, separate from ComputabilityTheory's stage evaluation,
for a program `e` and a sequence of stage answers `X_s`. At stage `s`, simulate `e` on each argument
`y` with the stage evaluation of ComputabilityTheory §0.2 at stage `⌊s/2⌋` against `X_s`; these
restricted simulations have arguments and uses at most `⌊s/2⌋`. The **recorded use** `û(x, s)` is
`x + 1` plus the largest use of a convergent restricted simulation at an argument `y ≤ x` and a
stage `t ≤ s`. The normalized computation `Φ̂_{e,s}^{X}(x)` converges when `x < ⌊s/2⌋` and the
restricted simulations at stage `s` converge at every `y ≤ x`, with the value of the simulation at
`x`. The recorded use depends on the answers of all stages up to `s`, not only on `X_s`. Prove:

- `û(x, s) ≤ s` whenever `x < ⌊s/2⌋`; `û` is strictly increasing in `x` and nondecreasing in `s`;
- convergence at `x` implies convergence at every `y < x`, at the same stage;
- persistence: if `Φ̂_{e,s}^{X}(x)↓ = v`, `s ≤ t` and `X_t` agrees with `X_s` below `û(x, s)`, then
  `Φ̂_{e,t}^{X}(x)↓ = v`; if the answers agree with `X_s` below `û(x, s)` at every stage from `s`
  to `t`, then `û(x, t) = û(x, s)`, so the use stays bounded by the stage at which the computation
  first appears;
- eventual convergence and stabilization: if the answers converge pointwise to answers `Y` and
  `Φ_e^Y(y)↓` for every `y ≤ x`, then from some stage on `Φ̂_{e,s}^{X}(x)↓ = Φ_e^Y(x)` and `û(x, s)`
  is constant;
- the answers of a c.e. approximation `A_s` converge pointwise to the answers of `⋃_s A_s`, so the
  previous item applies to the stage approximations of c.e. sets.

The functional with these stage computations is an index transformation `e ↦ ê` with
`Φ_ê^Y(x) = Φ_e^Y(x)` whenever `Φ_e^Y(y)↓` for all `y ≤ x`; in particular `Φ_ê^Y = Φ_e^Y` when
`Φ_e^Y` is total, which is the case in which §4.3 applies it.

*Needs:* ComputabilityTheory §0.2 (Tau Ceti `TauCeti.Oracle.Single.Code.evalStage`,
`TauCeti.Oracle.Single.Code.evalStage_use_le`,
`TauCeti.Oracle.Single.Code.evalStage_eq_some_of_eqOn`).

**Checks.**

- The halving is what makes persistence hold. Take the recorded use over unrestricted stage
  computations, with convergence when it is at most `s`, and the program that queries `0` and, on
  answer `1`, also `3` (use `4`; otherwise use `1`). At `x = 2` the computation converges at stage
  `4` with recorded use `4`. If the answer at `0` is `1` at stage `5` only, the recorded use at
  stage `6` is `7 > 6`, so the computation diverges at stage `6` although its answers agree with
  those of stage `4` everywhere.
- The running maximum of the raw uses is not strictly increasing: a program returning the answer
  at `1` on input `0` (use `2`) and `0` without queries on input `1` (use `0`) has running maxima
  `2, 2`; the summand `x + 1` makes them `3, 4`.

### Examples

- Miller's guesses with every level negative and an agreement test that always passes: every
  counter grows, and the true path is `∞, ∞, ∞, …`.

### Dependencies

§§3.1–3.3 use Mathlib only; §3.4 uses ComputabilityTheory §1.2; §3.5 uses
ComputabilityTheory §3.1; §3.6 uses ComputabilityTheory §0.2.

## Layer 4: the c.e. degrees

### 4.1 The Sacks jump theorem with `Δ⁰₂` cone avoidance

Prove: for every `Σ⁰₂` set `J ≥_T ∅′` and every noncomputable `C ≤_T ∅′` there is a c.e. set `A`
with `A′ ≡_T J` and `C ≰_T A` (Sacks 1963; Soare 1976, Thm 4.2, p. 524). The route is a
construction with persistent commitments and true stages, with no tree:

- **data**: `x ∈ J ⟺ ∃n ∀m R(x, n, m)` with `R` computable; the c.e. set
  `B = {⟨x, y⟩ : ∀ n ≤ y ∃ m ¬R(x, n, m)}`, whose column `x` is full if `x ∉ J` and finite if
  `x ∈ J`; a computable approximation `C_s` to `C` (Limit Lemma). Priority
  `R₀, N₀, column 0, R₁, N₁, column 1, …`, with `R_e : Φ_e^A ≠ C` and `N_e`: if `Φ_e^A(e)↓` a
  computation is preserved;
- **commitments** of `R_e` record a length `n > 0` and the segment of `A` below the uses of an
  agreement `Φ_{e,t}^{A}(y) = C_t(y)`, `y < n`; those of `N_e` record a convergent `Φ_{e,t}^A(e)`;
- **stage `s`**: code (each element of `B` in column `i` enters `A` unless it is below a current
  commitment of some `R_e` or `N_e` with `e ≤ i`; elements wait, they are not discarded), then
  discard injured commitments, then commit under the hat convention. Only the requirements `R_e`,
  `N_e` with `e < s` commit at stage `s`, and each of them commits once for every eligible length:
  `R_e` makes a commitment of length `n` for every `n > 0` such that `Φ_{e,s}^{A}(y) = C_s(y)` for
  all `y < n` with uses at most `s`, and `N_e` commits when `Φ_{e,s}^A(e)↓`. So every stage makes
  finitely many new commitments, as §3.4 requires.

Invariants: only coding enumerates `A`; column `i` respects every current commitment of `R_e`,
`N_e` with `e ≤ i`; a commitment is released only by injury, never because `C_s` changes; the
stage order is code, injure, commit; commitments obey the hat convention; and final columns are
described by a flag (finite or cofinite) and a canonical finite set. Verification:

- **(A)** given the descriptions of the columns below `e`, a commitment of `R_e` or `N_e` is
  permanent iff its segment is correct on those columns (§3.4);
- **(B)** `R_e` is met: if `Φ_e^A = C`, then at late true stages the hat agreement is long and its
  commitment permanent, so permanent lengths are unbounded, and searching for a commitment correct
  on the earlier columns computes `C`, a contradiction;
- **(C)** permanent agreement lengths of `R_e` are bounded (§3.4, by (B)), so the uses of permanent
  commitments of `R_e` and `N_e` are bounded. Given computable descriptions of the columns below
  `e`, the question "is there a permanent commitment of `R_e` of length at least `n`?" is c.e., by
  (A): search the stages for a commitment of that length whose segment is correct on those columns.
  So `∅′` finds the bound on lengths as the least `n` with a negative answer, and likewise the bound
  on the uses of permanent commitments of `R_e` and `N_e`, as the least `u` for which "is there a
  permanent commitment with use at least `u`?" has a negative answer. This is what makes the
  induction below uniform;
- **`A` is infinite**, so that §3.4 provides true stages beyond every stage: if `A` were finite,
  nothing would enter `A` after some stage, so no commitment would be injured afterwards and every
  commitment made after that stage would be permanent. `A` would be computable, so `Φ_e^A ≠ C` at
  some `y`, and since `C_t → C` the agreement lengths of `R_e` would eventually stay at most `y`;
  with finitely many commitments at each of the earlier stages, the uses of the commitments of each
  `R_e` and `N_e` would be bounded. `J ≠ ℕ`, since `J ≥_T ∅′` is not computable, so some column `i ∉
  J` of `B` is full, and all but finitely many of its elements would enter `A`, a contradiction;
- **(D)** at the coding step after a true stage, every current commitment of every `R_e`, `N_e`
  with `e ≤ i` is permanent, simultaneously for all `e`, so column `i` of `A` differs from column
  `i` of `B` only below a bound `U_i` (§3.4: simultaneous window and column lemma);
- **`A′ ≤_T J`**, by induction on `i` uniformly in `J`: given the column descriptions below `i`,
  `∅′` computes the bounds of (C) by the searches described there, and `J` says whether column `i`
  of `B` is finite. Column `i` of `B` is an initial segment of `{i} × ℕ`, so if it is finite `∅′`
  finds its length `n₀` as the least `y` with `⟨i, y⟩ ∉ B` (a `Π⁰₁` question); `∅′` then decides
  which of the finitely many elements of column `i` of `B` below `U_i` never enter `A`, every other
  element of that column entering by (D). This describes column `i` of `A`. `A′(e)` is decided by
  (A);
- **`J ≤_T A′`**: `J(x) = 1 - lim_y A(⟨x, y⟩)`, by the Limit Lemma relative to `A`;
- **`C ≰_T A`**: (B) for every `e`.

The persistence of commitments against a `Δ⁰₂` set follows Miller's proof of Sacks splitting
(Thm 31.1, pp. 62–66), where lengths and uses only increase.

*Needs:* §§0.3, 3.4; ComputabilityTheory §§0.2, 1.2, 3.2, 4.3; Tau Ceti
`TauCeti.Approximation.computableIn_jump_iff_exists_converges`.

**Checks.**

- Releasing a commitment when `C_s` changes breaks (A): a computation correct on the lower columns
  loses its protection when `C_s` changes below its length and changes back, column `e` enumerates
  below its use, and the search of (B) can return a computation that is destroyed.

### 4.2 Consequences of the jump theorem

Prove:

- **the Sacks jump theorem** (Sacks 1963; Lempp–Lerman, p. 9): for every `Σ⁰₂` set `J ≥_T ∅′`
  there is a c.e. `A` with `A′ ≡_T J`; it is the case `C = ∅′` of §4.1;
- the jump of a c.e. set is `Σ⁰₂` and computes `∅′`; so **the jumps of the c.e. degrees are exactly
  the degrees of the `Σ⁰₂` sets above `∅′`**;
- **a high incomplete c.e. degree** (Soare 1976, Thm 3.2, p. 521): a c.e. degree `a < 0′` with
  `a′ = 0″`; take `J = ∅″` and `C = ∅′` in §4.1.

*Needs:* §4.1; ComputabilityTheory §3.2; Tau Ceti `TauCeti.ArithmeticalHierarchy.isSigma_one_jump`,
`TauCeti.ArithmeticalHierarchy.isSigma_two_iff_isSigma_one_jump`.

**Checks.**

- The cone avoidance of §4.1 is what makes the high degree incomplete: `∅′` itself is a c.e. set
  whose jump is `∅″`.

### 4.3 Density of the c.e. degrees

Prove **Sacks density** in Lempp–Lerman's form (pp. 13–19): for c.e. sets `D <_T C` there is a c.e.
set `A` with `D <_T A ⊕ D <_T C`; hence between two c.e. degrees `d < c` lies a c.e. degree. The
route is Lempp–Lerman's on four iterated trees `T₀, …, T₃` (§3.5). The functionals `Φ` and `Ψ` of
the requirements are replaced by their normalizations (§3.6), which compute the same total
functions, so the requirements are unchanged and the conventions on uses that Lempp–Lerman assume
(pp. 2 and 14) hold:

- **requirements** (p. 13): (19) `A ≤_T C ⊕ D`; (20) for each `Φ`, `C = Φ^{A⊕D}` implies
  `C ≤_T D`; (21) for each `Ψ`, `A = Ψ^D` implies `C ≤_T D`. A negative requirement threatens to
  build a reduction `Γ_α` (for (20)) or `Δ_α` (for (21)) witnessing `C ≤_T D`; its outcome `∞`
  means the reduction is total and correct, and no requirement is assigned below an `∞` outcome
  on `T₃`. The splitting-up bounds the instances as on p. 13;
- **construction** (pp. 13–14): a `T₀`-node on an instance of (20) checks agreement of `C` and
  `Φ^{A⊕D}` with `A ⊕ D` unchanged below the use (24′), defines `Γ_α^D` on outcome `0`, and takes
  outcome `∞` otherwise; a `T₀`-node on (21) checks (25′), and *whatever the answer* enumerates
  `par β` into `A` when `Δ_α^D(k)↓ ≠ C(k)` (permitting), defining `Δ_α^D` on outcome `0`;
- **verification of (20)** (pp. 14–16): if `C = Φ^{A⊕D}` then `Γ_α^D` is total; an error would be
  caused by an enumeration below its use, and the case analysis on the relative positions of the
  nodes on `T₃`, `T₂` and `T₁` derives a contradiction of the form `par γ < ⋯ < par δ` in every
  case but one, which allows at most one injury per node above `α`; so `C =* Γ_α^D` (p. 16),
  which gives `C ≤_T D`;
- **verification of (21)** (pp. 17–18), symmetric, using the permitting;
- **`A ≤_T C ⊕ D`** (pp. 18–19): a `(C ⊕ D)`-computable set `M ⊆ T₂ × ℕ` (27.1–28.4) whose
  projection is the complement of the true path `Λ₂` (26.1), with `(β, t) ∈ M` implying that `β`
  is off the approximations `λ²(Λ₀ ↾ t')` for `t' ≥ t` (26.2). The reduction (p. 19) decides
  `x ∈ A` as follows, using that `Λ₀` is computable:
  - find whether `x = par β` for some `β ∈ T₂` (`par` is onto); if not, `x ∉ A`;
  - if `β` does not work on an instance (23) of (21), or its argument `k_β` is not in `C`, then
    `x ∉ A`, since only nodes `δ ∈ T₀` working on such an instance with `up²(δ) = β` enumerate
    `par β`, and only after `k_β` has entered `C`;
  - otherwise enumerate `M` and `A` simultaneously, computably in `C ⊕ D`. An off-path
    certificate `(β, t) ∈ M` settles membership by the finite approximation: `x ∈ A` iff
    `x ∈ A_t`, by (26.2);
  - if no certificate appears, take `s` with `k_β ∈ C_s`; the first `δ ⊂ Λ₀` with `up²(δ) = β` and
    `s < par δ` enumerates `par β` into `A` if `Δ^D_{up(β)}(k_β)↓ = 0` at that point, and otherwise
    `par β` never enters `A`; this question is answered with the oracle `D`.

  The two searches run in parallel. The route proves that one of them ends: a certificate
  appears when `β ∉ Λ₂` (26.1), and when `β ∈ Λ₂` there are nodes `δ ⊂ Λ₀` with `up²(δ) = β` and
  `par δ` arbitrarily large.

Lempp–Lerman's variant (21′) (pp. 16–17) is a remark there and is not the route.

*Needs:* §§0.3, 3.5, 3.6; ComputabilityTheory §§0.2, 1.2, 9.4.

**Checks.**

- With `D` computable, the theorem gives, below every noncomputable c.e. degree, a nonzero c.e.
  degree strictly below it; ComputabilityTheory §9.4 obtains this from Sacks splitting by finite
  injury, so the infinite injury is needed only when `D` is not computable.

### 4.4 The Lachlan–Yates minimal pair

Prove **the Lachlan–Yates theorem** (Miller, Thm 32.1, pp. 68–73): there are noncomputable c.e.
sets `A₀, A₁` such that every set computable from both is computable; their degrees form a minimal
pair of c.e. degrees. The route is Miller's construction on the tree of §3.2:

- **requirements**: `P_{e,i}`: `ψ_e ≠ A_i`, on odd levels with outcomes `act < wait`; and
  `N_{e₀,e₁}`: `Φ_{e₀}^{A₀} = Φ_{e₁}^{A₁} = B` total implies `B` computable, on even levels with
  outcomes `∞ < ⋯ < 1 < 0`. Positive nodes `β` carry a restraint `R_β` and followers; negative nodes
  `α` carry a length counter `l_α` and a use bound `u_α`; parameters are never reset;
- **stage `s`** (Miller's stage `s + 1`), which forms `A_{i,s+1}` from `A_{i,s}`: first the
  action, chosen below the guess `f_s`: the least positive node on `f_s` with outcome `wait` and a
  follower `x > R_β` with `ψ_{e,s}(x)↓ = 0` puts `x` into `A_{i,s+1}` (at most one number enters
  `A₀ ∪ A₁` per stage); then the update building `f_{s+1}`
  (§3.2), with `R_β` the maximum of `u_α` over nodes `α` left of `β` and over `α ⊂ β` with
  `β(|α|) ≠ ∞`, and `u_α` raised to the uses of the agreeing computations at `∞` stages;
- **verification**: each positive requirement acts at most once and is never injured; the true path
  exists (§3.2); a positive node on it is met because its restraint stabilizes (§3.1); a negative
  node with finite outcome is met because its counter stops; at a negative node with outcome `∞`,
  `B` is computable by two-sided preservation (§3.3).

The hypothesis `restrain` of §3.3 is the substantive obligation: between successive `α ⌢ ∞`
stages past the threshold, an acting node extends `α ⌢ l_α` or lies right of `α`, so its restraint
includes `u_α` by the clauses of `R_β`, and it enumerates above it; the threshold is the stage
after which nodes left of `α` are not visited (§3.1) and positive nodes above `α` have acted
(each acts at most once). Its derivation uses that the action at stage `s`, which enumerates
`A_{i,s+1} ∖ A_{i,s}`, is chosen below `f_s`; at an `α ⌢ ∞` stage `t` this is the transition
`one_side` controls.

*Needs:* §§0.3, 0.4, 3.1–3.3; ComputabilityTheory §§0.2, 9.1.

**Checks.**

- At most one number enters `A₀ ∪ A₁` per stage. A construction that, between two `α ⌢ ∞`
  stages, enumerated numbers below `u_α` into both sets would violate `one_side` of §3.3, and the
  Check of §3.3 (`T = {0, 2}`, `l = U = 1`, `0` entering both sides at stage `0`) shows that the
  agreed value can then change, so `B` would not be computed by the search of §3.3.

### Examples

- A high incomplete c.e. degree; a c.e. degree strictly between a low c.e. degree and `0′`; a
  minimal pair of c.e. degrees below `0′`, none of whose members is minimal in `D` (§2.3).

### Dependencies

Layer 4 uses Layers 0 and 3 and ComputabilityTheory §§0.2, 1.2, 3.2, 4.3, 9.1 and 9.4.

## Scope and ownership

This roadmap owns the set degrees as a carrier with their jump, `0′`, the c.e. degrees and the
degrees below `0′`; oracle extension and the partial-degree Checks; `1`-generic sets, cone avoidance
and minimal pairs in `D`, independent sets and the embedding of countable partial orders into
`D(≤0′)`, exact pairs and the failure of the lattice property, and the Friedberg and Shoenfield jump
inversion theorems; function trees, Spector's minimal degree and Sacks's minimal degree below `0′`;
trees of strategies with their true paths, Miller's outcome tree, two-sided preservation, true
stages and permanent commitments, Lempp–Lerman's iterated trees of strategies and the normalization
of uses; the Sacks jump theorem with `Δ⁰₂` cone avoidance and its consequences, Sacks density and
the Lachlan–Yates minimal pair.

ComputabilityTheory owns oracle computation, c.e. sets and their stages, the degree lemmas for
sets, the jump, the arithmetical hierarchy with Post's theorem, the Limit Lemma, the finite-injury
calculus, the low simple set, the Friedberg–Muchnik theorem and Sacks splitting with its
corollaries, and names infinite injury, permitting, density arguments and jump inversion as outside
its scope. SecondOrderArithmetic owns Kleene's tree, the low basis theorem and PA degrees.

Outside this roadmap:

- the first-order theory of `D` and of `R`, definability in `D`, the coding of arithmetic
  (Slaman–Woodin), lattice embeddings into `D` and `R`, and initial segments of `D`;
- Robinson's jump interpolation theorem, Shoenfield's thickness lemma as a stand-alone theorem,
  and a second proof of density by index sets;
- hypersimple, hyperhypersimple and maximal sets and the lattice of c.e. sets;
- algorithmic randomness, computable structure theory and Weihrauch reducibility;
- hyperarithmetic sets and hyperdegrees, and Sacks's theorem on countable admissible ordinals.

## Exact supplier contracts

### From Mathlib

- `Nat.RecursiveIn`, `RecursiveIn`, `RecursiveIn.iff_nat`, `RecursiveIn.partrec_of_const`,
  `ComputableIn`, `TuringReducible`, `TuringEquivalent`, `TuringDegree`;
- `Partrec`, `Computable`, `ComputablePred`, `REPred`, `ComputablePred.computable_iff_re_compl_re`,
  `ComputablePred.to_re`, `Nat.rfind`, `Nat.mem_rfind`;
- `toAntisymmetrization`, `Subtype.semilatticeSup`, `Subtype.orderBot`, `CovBy`, `IsLUB`,
  `IsGLB`, `OrderEmbedding`, `DenselyOrdered`;
- `List.IsPrefix`, `Set.Infinite`, `Set.Finite`, `Nat.find`, `Nat.findGreatest`, `Nat.sInf_mem`.

### From Tau Ceti

- relative computability: `RecursiveIn.rfind`;
- sets and degrees: `Set.oracle`, `Set.oracle_eq_indicator`, `Set.computableIn_indicator`,
  `Set.partrec_oracle_iff`, `Set.oracle_compl_turingReducible`, `Set.turingReducible_empty_iff`,
  `Set.turingJoin`, `TauCeti.turingDegree_le_iff`, `TauCeti.toAntisymmetrization_eq_bot_iff`,
  `TauCeti.toAntisymmetrization_oracle_empty`,
  `TuringDegree.toAntisymmetrization_oracle_turingJoin`, `TuringDegree.instSemilatticeSup`,
  `TuringDegree.instOrderBot`;
- the jump: `Set.jump`, `Set.turingReducible_jump`, `Set.not_jump_turingReducible`,
  `Set.turingReducible_jump_jump`, `Set.turingEquivalent_jump_jump`,
  `Set.turingReducible_jump_of_rePred`, `Set.rePred_mem_jump_empty`,
  `Set.not_computablePred_mem_jump`, `Set.strictMono_degree_iterate_jump`;
- hierarchy and approximation: `TauCeti.ArithmeticalHierarchy.IsSigma`,
  `TauCeti.ArithmeticalHierarchy.isSigma_one_jump`,
  `TauCeti.ArithmeticalHierarchy.isSigma_two_iff_isSigma_one_jump`,
  `TauCeti.Approximation.computableIn_jump_iff_exists_converges`;
- substitution of programs (the jump of §0.2): `TauCeti.Oracle.Single.Code.eval_subst`,
  `TauCeti.Oracle.Single.Code.primrec₂_subst`, `TauCeti.Oracle.Single.Code.haltingIndex`;
- stage evaluation (§3.6): `TauCeti.Oracle.Single.Code.evalStage`,
  `TauCeti.Oracle.Single.Code.evalStage_use_le`,
  `TauCeti.Oracle.Single.Code.evalStage_eq_some_of_eqOn`, `TauCeti.Oracle.Single.Code.setAnswers`;
- constructions: `TauCeti.friedberg_muchnik`, `TauCeti.exists_low_degree_mem_Ioo`,
  `TauCeti.not_covBy_degree_of_rePred` (the last for the Check of §2.3).

### From ComputabilityTheory

- §0.2 (stage computations, use and the use principle), §§1.1–1.2 (relative c.e. sets, stages of
  enumerations), §2.2 (reducibility of sets, the parity join, degrees), §3.1 (the jump), §3.2 (the
  arithmetical hierarchy and Post's theorem), §4.3 (the Limit Lemma, relativized), §5.3
  (Kleene–Post), §§6.1 and 6.3 (injury and initialization in finite-injury arguments, compared in
  the Conventions), §8.3 (Friedberg–Muchnik), §9.1 (length of agreement), §9.4 (the connective
  corollaries of Sacks splitting). The jump of §0.2 above also uses the query substitution of
  ComputabilityTheory §0.2.

## References

| Section | Source |
|---|---|
| §0.2 `D` | Shore Thm 3.0.15 (p. 8) |
| §1.1 `1`-generic sets | Shore §6.2: Prop. 6.2.13, Cor. 6.2.19, Prop. 6.2.23 |
| §1.2 cone avoidance, minimal pair | Shore Thm 5.2.2 (p. 37), Thm 5.2.9 (p. 39), Exercise 5.2.11 |
| §1.3 embeddings | Shore 5.1.15, 5.1.23, 5.1.25, 5.1.32 (pp. 32–36), 6.2.23 |
| §1.4 exact pairs | Shore Thms 5.2.14–5.2.15, Prop. 5.2.16 (p. 40), Cor. 5.2.18; Spector 1956 |
| §1.5 jump inversion | Shore 5.3.1, 5.3.4, 5.3.5 (pp. 44–46); Friedberg 1957; Shoenfield 1959 |
| §2.1 trees | Shore §9.2 (pp. 117–121): Defs. 9.2.1, 9.2.10, 9.2.17; Def. 5.2.10 |
| §2.2 Spector's minimal degree | Shore Thm 9.2.21 (p. 121), Exercise 9.2.37; Spector 1956 |
| §2.3 Sacks's minimal degree | Shore Thm 9.3.1 (p. 124); Sacks 1963 (Annals) |
| §§3.1–3.2 trees, Miller's outcomes | Miller §32 (pp. 68–71) |
| §3.3 preservation | Miller §32 (p. 72, Figure 5 p. 73) |
| §3.4 true stages | Miller Prop. 17.1 (pp. 37–38), Thm 31.1 (pp. 62–66) |
| §3.5 iterated trees | Lempp–Lerman §2 (pp. 2–5) |
| §3.6 normalized uses | Lempp–Lerman p. 2, p. 14 |
| §4.1 jump theorem with cone avoidance | Soare 1976 Thm 4.2 (p. 524); Sacks 1963 (TAMS) |
| §4.2 consequences | Lempp–Lerman p. 9; Soare 1976 Thm 3.2 (p. 521) |
| §4.3 density | Lempp–Lerman pp. 13–19; Sacks 1964 |
| §4.4 minimal pair | Miller Thm 32.1 (pp. 68–73); Lachlan 1966; Yates 1966 |

- R. M. Friedberg, "A criterion for completeness of degrees of unsolvability", *J. Symbolic Logic*
  22 (1957), 159–160.
- A. H. Lachlan, "Lower bounds for pairs of recursively enumerable degrees", *Proc. London Math.
  Soc.* (3) 16 (1966), 537–569.
- S. Lempp and M. Lerman, "Priority arguments using iterated trees of strategies", preprint, cited
  by its pages; <https://people.math.wisc.edu/~slempp/papers/oberwolf.pdf>.
- A. W. Miller, *Lecture notes in computability theory* (Math 773, University of Wisconsin);
  <https://people.math.wisc.edu/~awmille1/old/m773-07/cmpthy.pdf>.
- G. E. Sacks, "On the degrees less than 0′", *Ann. of Math.* 77 (1963), 211–231.
- G. E. Sacks, "Recursive enumerability and the jump operator", *Trans. Amer. Math. Soc.* 108
  (1963), 223–239, doi:10.1090/S0002-9947-1963-0155747-3.
- G. E. Sacks, "The recursively enumerable degrees are dense", *Ann. of Math.* 80 (1964), 300–312.
- J. R. Shoenfield, "On degrees of unsolvability", *Ann. of Math.* 69 (1959), 644–653.
- R. A. Shore, *The Turing Degrees: Global and Local Structure*, draft of 2015-05-20;
  <https://pi.math.cornell.edu/~shore/Degrees05212015.pdf>.
- R. I. Soare, "The infinite injury priority method", *J. Symbolic Logic* 41 (1976), 513–530.
- C. Spector, "On degrees of recursive unsolvability", *Ann. of Math.* 64 (1956), 581–592.
- C. E. M. Yates, "A minimal pair of recursively enumerable degrees", *J. Symbolic Logic* 31 (1966),
  159–168.
