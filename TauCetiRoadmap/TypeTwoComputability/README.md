# Roadmap: Type-2 computability on Baire space

**Summary.** A Type-2 machine computes a map from Baire space `ℕ → ℕ` to itself: reading
finitely many entries of the input stream, it produces any requested entry of the output stream.
Computable maps are continuous, because each output entry depends on a finite prefix of the input.
Relative to an advice stream the converse holds as well: a map is continuous exactly when it is
computable relative to some advice (Moschovakis, Exercise 3D.21). The roadmap proves a uniform form
of the converse. One fixed oracle program, the interpreter, computes every continuous map from that
map's advice table, so the program does not depend on the map and only the advice does.

The roadmap builds on Tau Ceti's single-oracle programs, their evaluation and their finite-use
theorems, and on Mathlib's product topology and cylinders on `ℕ → ℕ`. It takes query substitution
from the ComputabilityTheory roadmap, which lists Type-2 computability among the topics it leaves
to other roadmaps.

Layer 0 sets up joins of streams, prefix codes and the continuity criterion. Layer 1 defines
Type-2 computability relative to an advice stream and proves finite use. Layer 2 proves that
computable maps are continuous. Layer 3 builds the advice table and the interpreter and proves the
characterization. Layer 4 composes computations. Layer 5 specializes to Cantor space, where
compactness gives a modulus of continuity recursive in the advice.

## Conventions

- **Baire and Cantor space.** Baire space is `ℕ → ℕ` and Cantor space is `ℕ → Bool`, each with
  Mathlib's product topology over discrete factors. Cylinders are Mathlib's `PiNat.cylinder x m`,
  the streams agreeing with `x` below `m`. Maps into Baire space are written `F : (ℕ → ℕ) → ℕ → ℕ`.
- **Programs.** Programs are Tau Ceti's `TauCeti.Oracle.Single.Code`, evaluated relative to a
  partial oracle by `Code.eval`. A stream `O : ℕ → ℕ` is used as the total oracle `(O : ℕ →. ℕ)`.
- **Join.** `join p x` reads the advice `p` at even addresses and the input `x` at odd addresses:
  `join p x (2k) = p k` and `join p x (2k + 1) = x k`. Every computation of a map runs on an oracle
  of the form `join p x`.
- **Quantifiers.** A map is computable relative to `p` when one program computes it on every input
  and at every output coordinate: `∃ e, ∀ x n`. The advice `p` depends on the map, never on the
  input.
- **Locators** refer to Moschovakis, *Descriptive Set Theory*, second edition (2009).

## Layer 0: Baire space, joins and prefixes

### 0.1 Joins

Define `join p x`. Prove `join p x (2k) = p k`, `join p x (2k + 1) = x k`, and that `y ∈ cylinder
x m` implies `join p y ∈ cylinder (join p x) (2m)`.

*Needs:* Mathlib `PiNat.cylinder`.

**Checks.**

- The join of the constant streams `0` and `1` is the parity stream `k ↦ k % 2`.

### 0.2 Prefix codes

Define `prefixCode x m`, the code (Mathlib's `Encodable.encode`) of the list `PiNat.res x m` of the
first `m` entries of `x`. Prove that `prefixCode y m = prefixCode x m` exactly when `y ∈ cylinder x
m`, and that equal prefix codes have equal lengths.

*Needs:* Mathlib `PiNat.res`, `PiNat.cylinder_eq_res`, `Encodable.encode_inj`.

**Checks.**

- `prefixCode x 0` is the code of the empty list for every `x`; prefixes of different lengths have
  different codes, even of the zero stream, because `PiNat.res x m` has length `m`.

### 0.3 The continuity criterion

A map `F : (ℕ → ℕ) → ℕ → ℕ` is continuous exactly when for every `x` and `n` there is `m` such that
`F y n = F x n` for every `y ∈ cylinder x m`. Route: continuity into a product is coordinatewise
continuity, a map into the discrete `ℕ` is continuous when its fibres are open, and the cylinders
form a basis.

*Needs:* Mathlib `continuous_pi_iff`, `continuous_discrete_rng`,
`PiNat.isTopologicalBasis_cylinders`, `PiNat.isOpen_cylinder`.

**Checks.**

- The map sending `x` to the constant stream `0` when `x = 0` and to the constant stream `1`
  otherwise is not continuous: every cylinder around the zero stream contains a nonzero stream.
- The map `F x n = x (x 0)` is continuous, and at `x` it needs `m = max 1 (x 0 + 1)`. No single `m`
  serves every `x`, so the criterion is pointwise on Baire space; compare §5.2.

### Examples

- The identity, the shift `x ↦ (n ↦ x (n + 1))` and the coordinatewise maps `x ↦ (n ↦ g (x n))`
  are continuous by §0.3.

### Dependencies

§§0.1–0.3 use only Mathlib.

## Layer 1: oracle computation of stream maps

### 1.1 Definitions

Define `ComputesIn p e F`: for every `x` and `n`, `Code.eval (join p x) e n = Part.some (F x n)`.
Define `Type2ComputableIn p F` as `∃ e, ComputesIn p e F`, and `Type2Computable F` as the existence
of one program `e` with `Code.eval x e n = Part.some (F x n)` for every `x` and `n`.

*Needs:* §0.1; Tau Ceti `TauCeti.Oracle.Single.Code`, `TauCeti.Oracle.Single.Code.eval`.

**Checks.**

- The program that queries address `2n + 1` on input `n` computes the identity relative to every
  advice.
- The quantifier order matters. If the advice could depend on the input, every map would qualify:
  for each `x` take `p = F x` and the program that queries address `2n`. The definition fixes the
  program before the input, and the advice before both.

### 1.2 Finite use

If `y ∈ Code.eval O e n` for a total oracle `O`, there is `m` such that `y ∈ Code.eval O' e n` for
every `O' ∈ cylinder O m`. Route: the value is the output of a successful bounded run against the
answers of `O` (completeness of bounded evaluation); the run succeeds against any answers agreeing
below its use, and its output is then a value relative to `O'` (soundness).

*Needs:* Tau Ceti `TauCeti.Oracle.Single.Code.exists_evaln_eq_some_of_mem_eval`,
`TauCeti.Oracle.Single.Code.evaln_eq_some_of_eqOn`, `TauCeti.Oracle.Single.Code.evaln_sound`.

**Checks.**

- The program that queries address `2 · O(1) + 1` on input `0` has use `2 · O(1) + 2`, which
  depends on the oracle: finite at every oracle, bounded at none uniformly on Baire space.

### 1.3 Relativization

A Type-2 computable map is computable relative to every advice. Route: substitute for each query
of the program the query at the odd address `2z + 1`, which reads the input inside the join.

*Needs:* §1.1; ComputabilityTheory §0.2 (query substitution).

### Examples

- A constant map at a stream `a` is computable relative to `a`, by the program that queries address
  `2n`. When `a` is not computable it is not Type-2 computable, so the advice is needed.

### Dependencies

§1.1 uses Layer 0 and Tau Ceti; §1.2 uses only Tau Ceti; §1.3 uses ComputabilityTheory §0.2.

## Layer 2: continuity

### 2.1 Computable maps are continuous

If `F` is computable relative to some advice `p`, then `F` is continuous. Route: fix `x` and `n`; by
§1.2 the value `F x n` persists on a cylinder around `join p x`, and by §0.1 the joins of the
streams in `cylinder x m` lie in it for large `m`; conclude by §0.3.

*Needs:* §§0.1, 0.3, 1.1, 1.2.

**Checks.**

- The discontinuous map of §0.3 is computable relative to no advice.

### Dependencies

§2.1 uses Layers 0 and 1.

## Layer 3: the fixed interpreter

### 3.1 The advice table

Define the advice table of `F`: at `Nat.pair n (prefixCode x m)` it stores `F x n + 1` when
`F · n` is constant on `cylinder x m`, and `0` otherwise; every other address holds `0`. Prove that
this entry is well defined, that is independent of the stream `x` chosen for the prefix.

*Needs:* §0.2.

**Checks.**

- For a constant map at `a` the entry at `Nat.pair n (prefixCode x 0)` is `a n + 1`, so the advice
  table computes `a`: the table is not computable in general.

### 3.2 The prefix-search program

Construct one program `e` with two properties, for all `p`, `x` and `n`. If the entry of `p` at
`Nat.pair n (prefixCode x m)` is positive and the entries at `Nat.pair n (prefixCode x i)` vanish
for `i < m`, then `Code.eval (join p x) e n = Part.some (entry − 1)`. If the entries at
`Nat.pair n (prefixCode x m)` vanish for every `m`, then `Code.eval (join p x) e n = Part.none`.
Route: on input `n`, for
`m = 0, 1, …` query the input at the addresses `2i + 1` with `i < m`, form `prefixCode x m`, and
query the advice at `2 · Nat.pair n (prefixCode x m)`; return the first positive answer minus one.
The program is built from oracle queries and primitive recursive steps, as Tau Ceti builds its
universal program, and must work for every oracle at once.

*Needs:* §§0.1–0.2, 1.1; Tau Ceti `TauCeti.Oracle.Single.Code.exists_forall_eval_eq_of_partrec`,
`TauCeti.Oracle.Single.Code.eval_comp`, `TauCeti.Oracle.Single.Code.eval_oracle`; Mathlib
`Nat.rfind`.

**Checks.**

- Relative to the zero advice the program diverges on every input and every stream, by the second
  property; the interpreter of §3.3 therefore needs advice whose entries become positive along
  every input.

### 3.3 The interpreter

There is one program `e` such that for every continuous `F`, `e` computes `F` relative to the advice
table of `F`. Route: take the program of §3.2. For `x` and `n`, the entries along the prefixes of
`x` become positive exactly when `F · n` is constant on the prefix's cylinder, which happens for
some prefix by §0.3; the first positive entry is `F x n + 1`.

*Needs:* §§0.3, 3.1, 3.2.

**Checks.**

- The program is chosen before the map: the statement is `∃ e, ∀ F, Continuous F → …`, and only
  the advice depends on `F`.

### 3.4 The characterization

A map `F : (ℕ → ℕ) → ℕ → ℕ` is continuous exactly when it is computable relative to some advice
(Moschovakis, Exercise 3D.21, p. 117, stated there for his recursive functions on product spaces).
Route: §2.1 and §3.3. The roadmap proves the oracle-program form directly and does not compare the
two models.

*Needs:* §§2.1, 3.3.

### Dependencies

§3.1 uses Layer 0; §3.2 uses Layers 0–1 and Tau Ceti; §§3.3–3.4 use Layers 0–2.

## Layer 4: composition

### 4.1 Composition with joined advice

There is a primitive recursive operation `c` on programs such that if `eF` computes `F` relative to
`p` and `eG` computes `G` relative to `q`, then `c eF eG` computes `G ∘ F` relative to `join p q`.
Route: the composite runs on `join (join p q) x`. Relocate the queries of `eF` (address `2j` to
`4j`, address `2j + 1` unchanged) so that it reads `join p x` inside that oracle; in `eG`, replace a
query at `2k` by a query at `4k + 2`, which reads `q k`, and a query at `2k + 1` by the relocated
`eF` on input `k`, which returns `F x k`. Both replacements are query substitutions.

*Needs:* §1.1; ComputabilityTheory §0.2 (query substitution, primitive recursive in the programs).

**Checks.**

- With `F` and `G` the identity and the program of §1.1's first Check for both, the composite
  computes the identity relative to `join p q`.
- By §2.1 the composite of continuous maps is continuous, so the composition theorem is consistent
  with §3.4; the content is the explicit advice `join p q` and the uniform operation on programs.

### Dependencies

§4.1 uses Layer 1 and ComputabilityTheory §0.2.

## Layer 5: Cantor space

### 5.1 The specialization

Embed Cantor space in Baire space by `toBaire x n = (x n).toNat`. A map `F : (ℕ → Bool) → ℕ →
Bool` is computable relative to `p` when one program `e` gives `Code.eval (join p (toBaire x)) e n =
Part.some (F x n).toNat` for every `x` and `n`. Prove that `F` is continuous exactly when it is
computable relative to some advice. Route: for the forward direction apply §3.3 to the continuous
extension `y ↦ (n ↦ (F (fun i => decide (0 < y i)) n).toNat)`, which agrees with `F` on the points
`toBaire x`; the converse repeats §2.1 at those points, by finite use.

*Needs:* §§2.1, 3.3; Mathlib `Bool.toNat`.

### 5.2 The uniform modulus

If `F` is computable relative to `p` on Cantor space, there is `μ : ℕ → ℕ`, recursive in `p`, such
that `F x n = F y n` whenever `x` and `y` agree below `μ n`. Route: for each `n`, search for the
least `m` such that, for every binary word `w` of length `m`, the bounded run of the program at fuel
`m` on input `n` succeeds against the finite answer list that interleaves `p 0, …, p (m − 1)` with
`w`. Each test is effective: the list `p 0, …, p (m − 1)` is read from the oracle, and for each of
the `2^m` words the run is primitive recursive by `Code.primrec_evaln_list`. The search terminates:
for each `x` the run on input `n` succeeds at some fuel, and only below its use does it read
`x`, so the cylinders on which a run at some fuel succeeds cover Cantor space; compactness gives a
finite subcover, and `Code.evaln_mono` raises the finitely many fuels to one. A successful run at
fuel `m` uses only addresses below `m`, which gives the modulus. The unrelativized form of this
search is `uniformPrefixTableSearch` in the related repository `computable-analysis` (Scope and
ownership).

*Needs:* §§1.2, 5.1; Tau Ceti `TauCeti.Oracle.Single.Code.evaln`,
`TauCeti.Oracle.Single.Code.evaln_mono`, `TauCeti.Oracle.Single.Code.evaln_use_le`,
`TauCeti.Oracle.Single.Code.primrec_evaln_list`; Mathlib `CompactSpace (ℕ → Bool)`,
`Nat.RecursiveIn`.

**Checks.**

- The Baire-space map `x ↦ x (x 0)` of §0.3 has no uniform modulus, so compactness is what §5.2
  uses: the corresponding statement fails on Baire space.

### Dependencies

§5.1 uses Layers 2–3; §5.2 uses Layer 1, §5.1 and Tau Ceti's bounded evaluation.

## Downstream consumers

None at present.

## Scope and ownership

This roadmap owns joins of streams and prefix codes as used here, Type-2 computability of total maps
on Baire space relative to an advice stream, the continuity of computable maps, the advice table,
the prefix-search program and the interpreter, the characterization of continuity, composition with
joined advice, and the Cantor-space specialization with its uniform modulus.

Oracle programs, their evaluation, bounded evaluation and finite use belong to Tau Ceti, and query
substitution to the ComputabilityTheory roadmap (§0.2). Partial stream maps, represented spaces,
computable analysis on the reals and Weihrauch reducibility are outside this roadmap.

The public repository `cameronfreer/computable-analysis` (at commit `8e75bb7`) is related work,
not a supplier. It develops Type-2 computability with its own oracle programs: `Type2Computable`
and `type2Computable_continuous` in `ComputableAnalysis/TypeTwo/Continuity.lean`, and realizers
with advice (`AdvisedRealizes`, `continuous_advisedRealizable`) for represented spaces, and the
unrelativized uniform prefix search on Cantor space (`uniformPrefixTableSearch` in
`ComputableAnalysis/TypeTwo/PrefixTable.lean`). This roadmap states the corresponding results for
Tau Ceti's programs.

## Exact supplier contracts

### From Mathlib

- `PiNat.cylinder`, `PiNat.res`, `PiNat.cylinder_eq_res`, `PiNat.isTopologicalBasis_cylinders`,
  `PiNat.isOpen_cylinder`, for Layer 0.
- `continuous_pi_iff`, `continuous_discrete_rng`, for §0.3; `Encodable.encode_inj`, for §0.2.
- `Nat.RecursiveIn`, `Nat.rfind`, and compactness of `ℕ → Bool`, for §§3.2 and 5.2.

### From Tau Ceti

- `TauCeti.Oracle.Single.Code` and `TauCeti.Oracle.Single.Code.eval`, for Layer 1.
- `TauCeti.Oracle.Single.Code.exists_evaln_eq_some_of_mem_eval`,
  `TauCeti.Oracle.Single.Code.evaln_eq_some_of_eqOn` and `TauCeti.Oracle.Single.Code.evaln_sound`,
  for §1.2.
- `TauCeti.Oracle.Single.Code.exists_forall_eval_eq_of_partrec`, for §3.2: a partial recursive
  function is computed by one program relative to every oracle.
- `TauCeti.Oracle.Single.Code.evaln`, `TauCeti.Oracle.Single.Code.evaln_mono`,
  `TauCeti.Oracle.Single.Code.evaln_use_le` and `TauCeti.Oracle.Single.Code.primrec_evaln_list`,
  for §5.2.

### From ComputabilityTheory

- §0.2, query substitution: primitive recursive on programs, independent of the oracle, and
  evaluating to the outer program against the inner program's function. Used in §§1.3 and 4.1.

## References

| Targets | Source and locator |
| --- | --- |
| §0.3 continuity criterion | Standard; the product topology on `ℕ → ℕ` |
| §1.2 finite use | Soare, the use principle III.1.9, in Tau Ceti's form |
| §§2.1, 3.4 continuity and the characterization | Moschovakis, Exercise 3D.21, p. 117 |
| §§3.1–3.3 advice table and interpreter | This roadmap's uniform form of the converse of Exercise 3D.21 |
| §4.1 composition | Derived from query substitution (ComputabilityTheory §0.2) |
| §5.2 uniform modulus | Derived from compactness of Cantor space and bounded evaluation |

- Y. N. Moschovakis, [*Descriptive Set Theory*](https://www.math.ucla.edu/~ynm/lectures/dst2009/dst2009.pdf),
  second edition, Mathematical Surveys and Monographs 155, American Mathematical Society, 2009.
- R. I. Soare, *Recursively Enumerable Sets and Degrees*, Springer, 1987.
- C. Freer, [`computable-analysis`](https://github.com/cameronfreer/computable-analysis/tree/8e75bb7b52),
  commit `8e75bb7`: `ComputableAnalysis/TypeTwo/Continuity.lean`,
  `ComputableAnalysis/TypeTwo/PrefixTable.lean`,
  `ComputableAnalysis/RepresentedSpace/FunctionSpace.lean`,
  `ComputableAnalysis/Metric/Admissibility.lean`.
