# Roadmap: admissible sets, Barwise compactness and solid models

**Summary.** An admissible set is a nonempty transitive set satisfying Kripke–Platek set theory
`KP`: extensionality, pairing, union, separation and collection for bounded formulas, and
foundation. Admissible sets are the natural domains of generalized recursion. Over them, `Σ`
formulas (bounded formulas closed under unbounded `∃`) behave like computably enumerable sets, and
countable admissible sets index the fragments of infinitary logic in which compactness survives.
The roadmap develops admissible set theory over pure sets, the constructible hierarchy, the
admissible fragments of `L_{ω₁ω}` with their proof theory, and the model theory of ill-founded
models of set theory.

The headline theorems are:

- **`Σ` reflection and `Σ` recursion** in `KP`, and the **truncation lemma**: the well-founded
  core of a model of `KP` collapses to an admissible set.
- **`ω₁ᶜᵏ` is the least admissible ordinal above `ω`**, the hyperarithmetic sets are exactly the
  subsets of `ω` in `L_{ω₁ᶜᵏ}`, and a set of numbers is `Π¹₁` exactly when it is `Σ` over
  `L_{ω₁ᶜᵏ}`; relative to a real `a`, `ω₁^a` is the least ordinal above `ω` admissible in `a`.
- **Karp completeness** for countable theories of `L_{ω₁ω}`, and **Barwise completeness and
  compactness**: for a countable admissible set `A`, every theory of `L_A` that entails a
  sentence of `L_A` derives it in `A`'s internal calculus; when the theory is `Σ` on `A` in an
  admissible language, its consequences are `Σ` on `A`, and it has a model as soon as each of its
  subtheories lying in `A` does.
- **Solid models of prescribed height** (Jensen): a consistent `Σ` theory on a countable
  admissible set `A` that contains the membership diagram of `A` and `ZF⁻` has a model whose
  well-founded core has exactly the ordinals of `A`. As consequences, **Sacks's theorem** (every
  countable admissible ordinal above `ω` is `ω₁^a` for a real `a`) and **admissible boundedness**.
- **Nadel's bound**: a countable relational structure `M` coded in an admissible set `A` has
  internal Scott rank at most `o(A) + 1`; when `ω ∈ A`, the language is countable with an
  admissible coding on `A`, and the rank is below `o(A)`, `M` has a Scott sentence in `L_A`.

Mathlib supplies pure sets `ZFSet`, von Neumann ordinals and ranks, ordinal arithmetic, and
first-order syntax and semantics with downward Löwenheim–Skolem. Tau Ceti supplies the language of
set theory with its ZF axioms, bounded formulas and their absoluteness, the infinitary syntax with
fragments, consistency properties and model existence (also omitting types), back-and-forth
equivalence, Scott sentences and internal Scott rank. Four roadmaps sit next to this one:

- HigherRecursionTheory supplies Kleene's notations, the hyperarithmetic sets with Kleene's
  theorem, Spector–Gandy and the Gandy basis theorem. This roadmap identifies its objects with
  constructible sets below `ω₁ᶜᵏ` and recovers its effective Nadel bound at `A = L_{ω₁ᶜᵏ}`.
- InfinitaryModelExistence owns fragments, model existence, omitting types and interpolation for
  `L_{ω₁ω}`; this roadmap adds the deductive calculi and the admissible fragments.
- Forcing works over the same carrier, transitive sets in `ZFSet` with Tau Ceti's ZF sentences.
- TransitiveModelsAndAbsoluteness supplies the sets `H_κ` and the Mostowski collapse.

Layer 0 states `KP`, admissible sets and their ordinals. Layer 1 proves `Σ` persistence,
reflection and recursion, the well-founded core and truncation. Layer 2 builds the constructible
hierarchy. Layer 3 connects it with higher recursion theory. Layer 4 codes admissible languages and
formulas by sets and builds the external and internal calculi. Layer 5 proves Barwise completeness
and compactness. Layer 6 is Jensen's theory of solid models, with Sacks's theorem and boundedness.
Layer 7 proves Nadel's bound.

## Conventions

- **Sets.** Sets are Mathlib's `ZFSet.{u}`. A set `A` is a structure for Tau Ceti's language of
  set theory `FirstOrder.Language.set` through `ZFSet.instStructureCoe`, with the inherited
  membership. Elements of `A` form the type `↥A : Type (u + 1)`. Layers 0–2 are stated for an
  arbitrary universe `u`, with `Small.{u}` and models `M : Type w` in the realization lemmas, so
  that `KP`, admissibility, `Σ` recursion, truncation, `Def`, `L_α`, absoluteness of `L` and
  condensation apply to sets and ordinals of any universe. Layers 3–7 use them at `u = 0`: there
  everything is countable or hereditarily countable, and HigherRecursionTheory works at
  `Ordinal.{0}`.
- **Formulas.** `Δ₀` formulas are Tau Ceti's `FirstOrder.Language.BoundedFormula.IsDeltaZero`.
  Parameters of schemas are indexed by `Fin n`.
- **Models of `KP`.** A *model of `KP`* is any nonempty structure for the language of set theory
  satisfying `KP.theory` (§0.1), well-founded or not. An *admissible set* is a transitive one
  containing `∅` (§0.2). Statements of Layer 1 made for models of `KP` hold in particular in
  admissible sets; the general form is what truncation (§1.6) needs.
- **Predicates.** `set⁺` is the language of set theory with one further unary relation symbol
  (§0.4). A set `A` with a set `a` is the `set⁺`-structure `(A, ∈, a ∩ A)`. Layers 0–2 are stated
  for `set⁺`: the pure case is `a = ∅`, and the case of a real `a ⊆ ω` gives relative
  admissibility and `L_α[a]`.
- **Ordinals.** Ordinals are `Ordinal.{u}` and cardinals `Cardinal.{u}` (`u = 0` from Layer 3
  on), read as sets by `Ordinal.toZFSet`. Natural numbers are
  finite von Neumann ordinals. `o(A)` is `ordinalOf A` (§0.3).
- **Infinitary logic.** `L_{ω₁ω}` is Tau Ceti's `FirstOrder.Language.BoundedFormulaω`, with
  conjunctions and disjunctions indexed by `ℕ`. `Theoryω`, `Theoryω.Model`, `Theoryω.Entails` and
  `Theoryω.IsSatisfiable` are Tau Ceti's; models are nonempty.
- **Codes.** Formulas are coded by sets (§4.1). A conjunction or disjunction is coded by the *set*
  of the codes of its members, so a code determines a formula only up to the enumeration of its
  conjunctions and disjunctions. Jensen codes them by functions on an index set instead; sets are
  needed here because the internal `⋁` rule and the membership diagram are indexed by sets `u ∈ A`
  that have no enumeration in `A`.
- **Universes.** The universe `u` of sets is separate from the universes of the languages:
  Layers 0–2 are polymorphic in `u`, and Layers 3–7 fix `u = 0`. A language with a constant for
  each element of a set `A : ZFSet.{0}` has `Type 1` constant symbols, so it is a
  `FirstOrder.Language.{1, 0}`. Layers 4–6 are stated for
  `FirstOrder.Language.{u, v}`; Layer 7 uses `FirstOrder.Language.{0, 0}`.
- **Higher recursion theory.** `ω₁ᶜᵏ`, `ω₁^Y`, `Σ¹₁`, `Π¹₁`, `Δ¹₁` (lightface, with witnesses in
  Baire space, and relativized by joining an oracle), `O^Y`, `H_a` and `HYP` are those of
  HigherRecursionTheory (§§1.2, 2.1, 2.4, 3.2, 5.3 there). There `ω₁^Y` is defined by notations
  relative to `Y`; §3.1 proves that it is the supremum of the order types of the well-orders of
  `ℕ` computable from `Y`.
- **Locators.** Barwise is cited by chapter and section of *Admissible Sets and Structures*.
  Jensen is cited by chapter, lemma and printed page of his Singapore lectures, *Subcomplete
  Forcing and L-Forcing*, Chapters 0–2. Marks, Montalbán and Marker are the lecture notes listed
  in the References.

## Layer 0: Kripke–Platek set theory

### 0.1 `KP` as sentences of set theory

Define, for a formula `φ` with parameters `Fin n` and distinguished variables:

- the collection instance `KP.collection φ`:
  `∀ u, (∀ x ∈ u, ∃ y, φ(x, y)) → ∃ v, ∀ x ∈ u, ∃ y ∈ v, φ(x, y)`;
- the foundation instance `KP.foundationSchema φ`:
  `(∃ x, φ(x)) → ∃ x, φ(x) ∧ ∀ y ∈ x, ¬ φ(y)`;
- `KP.theory`: Tau Ceti's `set.extensionality`, `set.pairing` and `set.union`, the instances of
  Tau Ceti's `set.separation` at `Δ₀` formulas, the collection instances at `Δ₀` formulas, and the
  foundation instances at all formulas (Jensen, Chapter 1, p. 12, which takes foundation for all
  formulas; Barwise §I.2 for the form with urelements).

Prove the realization lemmas: a structure satisfies a collection or foundation instance exactly
when the displayed statement holds with membership read through `Structure.RelMap mem`.

*Needs:* Mathlib `FirstOrder.Language.Formula.iAlls`, `FirstOrder.Language.Formula.relabel`;
Tau Ceti `FirstOrder.Language.set`, `FirstOrder.Language.set.extensionality`,
`FirstOrder.Language.set.pairing`, `FirstOrder.Language.set.union`,
`FirstOrder.Language.set.separation`, `FirstOrder.Language.BoundedFormula.IsDeltaZero`.

**Checks.**

- Every transitive set satisfies extensionality and every foundation instance, because `∈` is
  well-founded (`ZFSet.mem_wf`) and the realized membership is the true one.
- The empty structure satisfies every sentence of `KP.theory`: each is a universal statement,
  except a foundation instance without parameters, an implication whose antecedent `∃ x, φ(x)`
  fails in the empty structure.
- Marks, Definition 5.1, has the foundation axiom only. For transitive sets the two agree; for the
  ill-founded models of truncation (§1.6) the schema is needed.

### 0.2 Admissible sets

Define `IsAdmissible A := A.IsTransitive ∧ A ⊨ KP.theory ∧ ∅ ∈ A` (Barwise §II.1). Prove:

- for transitive `A`, `A ⊨ KP.theory` iff `A` satisfies pairing, union, `Δ₀`-separation and
  `Δ₀`-collection with membership the true one, because `Δ₀` formulas are absolute
  (`IsDeltaZero.realize_val_comp`);
- an admissible set contains every hereditarily finite set, in particular every finite von
  Neumann ordinal;
- `V_ω` (`ZFSet.vonNeumann ω`) is admissible (Barwise §II.2);
- for a regular uncountable cardinal `κ` of `Cardinal.{u}`, the set `H(κ)` of the sets
  hereditarily of cardinality below `κ`, TransitiveModelsAndAbsoluteness's `ZFSet.hereditarilyLT κ`
  (§0.4 there), is admissible (Barwise §II.3): it is transitive, and it satisfies pairing, union
  and collection by §2.3 there.

*Needs:* Mathlib `ZFSet.IsTransitive`, `ZFSet.vonNeumann`, `ZFSet.card`, `ZFSet.mem_wf`,
`Cardinal.IsRegular`; Tau Ceti `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp`;
TransitiveModelsAndAbsoluteness §§0.4, 2.3; §0.1.

**Checks.**

- `∅` is transitive and satisfies `KP.theory` but is not admissible: the clause `∅ ∈ A` excludes
  it.
- `V_{ω+1}` is not admissible: it fails pairing, since a set containing `ω` has rank above `ω`.
- `H(ω₁)` is admissible and also satisfies the collection schema for all formulas
  (TransitiveModelsAndAbsoluteness §2.3, collection for every relation on `H_κ`).

### 0.3 The ordinal of a set

Define `ordinalOf A := sInf {α | α.toZFSet ∉ A}`, Barwise's `o(A)`. Prove:

- for transitive `A`, `α.toZFSet ∈ A ↔ α < ordinalOf A`;
- `ordinalOf A` is a limit ordinal above `0` when `A` is admissible: `α ∪ {α}` is formed by
  pairing, union and `Δ₀`-separation;
- `ordinalOf (V_ω) = ω` and `ordinalOf (H(κ)) = κ`.

*Needs:* Mathlib `Ordinal.toZFSet`, `ZFSet.sUnion`, `ZFSet.IsTransitive`; §0.2.

**Checks.**

- `ordinalOf ∅ = 0` and `ordinalOf {∅} = 1`.

### 0.4 Set theory with a predicate

Define `set⁺`, the sum of `FirstOrder.Language.set` with a language having one unary relation
symbol `P`; its `Δ₀` formulas (atomic formulas, including `P t`, closed under the connectives and
bounded quantifiers); and `KP⁺`, the theory `KP` with separation and collection for `Δ₀` formulas
of `set⁺`. For sets `A` and `a`, `(A, a)` is the `set⁺`-structure with `P` read as `a ∩ A`; `A` is
*admissible in `a`* when `A` is transitive, contains `∅` and `(A, a) ⊨ KP⁺`. Prove:

- the `Δ₀` formulas of `set⁺` are absolute between transitive sets read with the same `a`, and
  Tau Ceti's `Δ₀` formulas are those of `set⁺` without `P`;
- `A` is admissible in `∅` iff `IsAdmissible A`;
- if `A` is admissible and `a ∈ A`, then `A` is admissible in `a`: `P t` is the `Δ₀` formula
  `t ∈ a` with parameter `a`;
- if `A` is admissible in `a`, then `IsAdmissible A`: the `Δ₀` formulas of
  `FirstOrder.Language.set` map to `Δ₀` formulas of `set⁺` along
  `FirstOrder.Language.LHom.sumInl`, with the same meaning in `(A, a)`, so the axioms of `KP` are
  instances of those of `KP⁺`.

*Needs:* Mathlib `FirstOrder.Language.sum`, `FirstOrder.Language.LHom.sumInl`; Tau Ceti
`FirstOrder.Language.BoundedFormula.IsDeltaZero`,
`FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`; §§0.1–0.2.

**Checks.**

- `V_ω` is admissible in every `a ⊆ ω`: separation and collection only ever meet finite sets.

### Examples

- `V_ω` with `o(V_ω) = ω`, and `H(ω₁)` with `o(H(ω₁)) = ω₁`.

### Dependencies

Layer 0 uses Mathlib, Tau Ceti and TransitiveModelsAndAbsoluteness §§0.4, 2.3.

## Layer 1: `Σ` formulas, reflection, recursion and truncation

### 1.1 `Σ` formulas and definability

Define `IsSigma`: the closure of the `Δ₀` formulas of `set⁺` under `⊓`, `⊔`, bounded `∀` and `∃`
(Tau Ceti's `allMem` and `exMem`), and unbounded `∃` (Barwise §I.4). A relation on a structure is
*`Σ`-definable* when a `Σ` formula with parameters defines it, and *`Δ₁`-definable* when it and its
complement are `Σ`-definable. For a `Σ` formula `φ` and a variable `a`, define `φ^(a)`, the `Δ₀`
formula obtained by bounding every unbounded `∃ y` by `∃ y ∈ a`. Prove, in every model of `KP⁺`,
that `φ^(a) → φ^(b)` when `a ⊆ b`, and `φ^(a) → φ`. `Suggested.lean` declares `IsSigma` over
`FirstOrder.Language.set`, and states Layers 1–2 there, the case of the empty predicate.

*Needs:* Tau Ceti `FirstOrder.Language.BoundedFormula.allMem`,
`FirstOrder.Language.BoundedFormula.exMem`; §0.4.

**Checks.**

- "`x` is an ordinal" and "`f` is a function with domain `x`" are `Δ₀`; "`x` is countable" is `Σ`.

### 1.2 Upward persistence

Prove that a `Σ` formula true at some elements of a `set⁺`-structure `M` stays true at their
images in every end extension `N` of `M`: an embedding under which every `N`-member of an image
is itself an image (Barwise §I.8). In particular `Σ` formulas persist from a transitive set to
every transitive superset read with the same predicate.

*Needs:* Tau Ceti `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`; §1.1.

**Checks.**

- Unbounded `∀` does not persist: `∀ y, (y ∈ x ∨ y = x)` holds at `x = 2` in the transitive set
  `3` and fails at `2` in `4`.

### 1.3 `Σ` reflection, `Σ` collection and `Δ₁` separation

In every model of `KP⁺` (Barwise §I.4), prove:

- **`Σ` reflection**: `φ → ∃ a, φ^(a)` for `Σ` formulas `φ`, by induction on `IsSigma`. The only
  step that uses collection is bounded `∀`, where `Δ₀`-collection is applied to the `Δ₀` formula
  `φ^(a)` in the pair `(x, a)`;
- **`Σ` collection**: if `∀ x ∈ u, ∃ y, φ(x, y)` with `φ` in `Σ`, some `v` has
  `∀ x ∈ u, ∃ y ∈ v, φ(x, y)`;
- **`Δ₁` separation**: if a relation and its complement are defined by `Σ` formulas `φ` and `ψ`,
  then `{x ∈ u | φ(x)}` exists: reflect `∀ x ∈ u, (φ ∨ ψ)` to some `a` and separate by `φ^(a)`.

*Needs:* §§1.1–1.2.

**Checks.**

- In `V_ω`, collection holds for every relation, since every element is finite.

### 1.4 `Σ` recursion

In every model `N` of `KP⁺` (Barwise §I.6), prove: if `G` is `Σ`-definable with total graph,
there is a unique `Σ`-definable `F` with total graph and `F(x) = G(F↾x)`, where `F↾x` is the
element of `N` whose members are the pairs `(y, F(y))`, `y ∈ x`.

Route. Let `P(f)` say that `f` is a function on a transitive domain with `f(y) = G(f↾y)` for
`y ∈ dom f`; `P` is `Σ`, `P(f) ↔ ∃ w, P₀(f, w)` with `P₀` in `Δ₀`. Two such `f` agree on their
common domain, by the foundation schema. For existence at `x`, apply `Σ` collection to
`∀ y ∈ x, ∃ (f, w), P₀(f, w) ∧ y ∈ dom f`, separate the *verified witnesses* `(f, w)` with
`P₀(f, w)` by `Δ₀` separation, take the union `g` of their first components, and add the pair
`(x, G(g↾x))`. Separation by `P` itself is not available, since `P` is only `Σ`. The domain of
`g` is transitive and contains every element of `x`, so the new domain is transitive and no
transitive closure is needed.

For an admissible set `A`, read `F` as a function `A → A` with `F↾x = restrictGraph F x ∈ A`. Also
prove, for admissible `A`, recursion along any well-founded relation `r ∈ A` on a set in `A`, with
`r`-predecessors in place of members, by the same proof with induction along `r` (Barwise §V.3).

Instances to prove: the transitive closure `TC(x)`, the rank (`ZFSet.rank` on admissible sets),
ordinal addition, multiplication and exponentiation (so `o(A)` is closed under them for admissible
`A`), and the rank of a well-founded relation in `A`, which is below `o(A)`.

*Needs:* Mathlib `ZFSet.rank`, `ZFSet.pair`, `ZFSet.sUnion`; §§0.3, 1.1–1.3.

**Checks.**

- For admissible `A`, `rank` maps `A` onto the ordinals below `o(A)`.
- `o(A) ≠ ω·2` for admissible `A`: closure under addition puts `ω + ω` below `o(A)` once
  `ω < o(A)`.

### 1.5 Transitive `Σ` reflection

For `A` admissible in `a`, prove: if a `Σ` formula holds in `A` at parameters `v₁, …, vₖ`, it holds
in some transitive `b ∈ A` containing them. Adjoin `{v₁, …, vₖ}` to the reflecting set of §1.3
before taking its transitive closure (§1.4), and use that `φ^(b)` is `b ⊨ φ` for transitive `b`,
by `Δ₀` absoluteness.

*Needs:* Tau Ceti `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp`; §§1.3–1.4.

**Checks.**

- The parameters must be adjoined: for `φ(v) := ∃ y, y ∈ v` and `v = {{∅}}`, the set `{{∅}}`
  reflects `φ`, and its transitive closure `{∅, {∅}}` does not contain `v`.

### 1.6 The well-founded core and truncation

The Mostowski collapse is TransitiveModelsAndAbsoluteness §4.1: for a well-founded extensional
relation `r` on a type `X` with `Small.{u} X`, its `collapse r : X → ZFSet.{u}` satisfies
`collapse r x = {collapse r y | r y x}`, is unique with this property, and is injective with range
a transitive set. Barwise §I.7 is this case. Prove:

- **the well-founded core** of a `set⁺`-structure `N`: the elements accessible for `∈^N`. It is
  closed under `∈^N`-predecessors. When the core is `Small.{u}`, as it is for every `N : Type u`,
  its collapse `wfc(N) : ZFSet.{u}` (by `Acc.rec`) is defined and transitive, and when
  `N` is extensional, `N` is an end extension of `wfc(N)` along the collapse;
- **truncation** (Barwise §II.8; Jensen, Chapter 1, Lemma 21, pp. 16–17, for `ZF⁻`, and the note
  after it, p. 17, which states the `KP` form as Ville's lemma): if `N` is an extensional model of
  `KP⁺` with `Small.{u}` core, then `wfc(N)` is admissible in `a`, the collapse of the core
  part of `P^N`.

Route for truncation. The core ordinals form an initial segment of the `N`-ordinals, and the
`N`-ordinals outside it have no least element, since an ordinal all of whose members are in the
core is in the core. Given `u` in the core with `wfc(N) ⊨ ∀ x ∈ u, ∃ y, φ(x, y)` (`φ` in `Δ₀`),
let `ρ` be the rank function of `N` (§1.4 inside `N`), absolute on the core. The `Σ` property of
`N`-ordinals `β`, "`∀ x ∈ u, ∃ y, ρ(y) < β ∧ φ(x, y)`", holds at some `β` by `Σ` collection, so
at a least `β*` by the foundation schema. `β*` is in the core: otherwise a smaller `N`-ordinal
outside the core exists, lies above the ranks of the core witnesses and has the property. Collect
witnesses of rank below `β*` (`Σ` collection) and cut down to those of rank below `β*` (`Δ₁`
separation); the result `v` has rank at most `β*`, so it is in the core, and `Δ₀` absoluteness for
the end extension gives `wfc(N) ⊨ ∀ x ∈ u, ∃ y ∈ v, φ(x, y)`. Separation, pairing and union pass
to `wfc(N)` the same way; extensionality and foundation hold in every transitive set.

*Needs:* Mathlib `Acc`, `Acc.rec`, `ZFSet.range`, `Small`; Tau Ceti
`FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`;
TransitiveModelsAndAbsoluteness §4.1; §§1.3–1.4.

**Checks.**

- If `N` is well-founded, `wfc(N)` is the collapse of all of `N`: the transitive collapse of a
  well-founded extensional model of `KP` is admissible.

### Examples

- Collapsing `(Ordinal.ToType α, <)` gives `α.toZFSet`.

### Dependencies

Layer 1 uses Layer 0 and TransitiveModelsAndAbsoluteness §4.1.

## Layer 2: the constructible hierarchy

### 2.1 `Def` and `L_α`

Define the external definability operator `Def(X, a)`: the subsets of `X` definable over
`(X, ∈, a ∩ X)` by a first-order `set⁺` formula with parameters in `X`; and `L_α[a]` by
`Ordinal.limitRecOn`: `L_0[a] = ∅`, `L_{α+1}[a] = Def(L_α[a], a)`, and unions at limits.
`constructible α := L_α[∅]`. Prove: each `L_α[a]` is transitive, the hierarchy is increasing and
continuous, `ordinalOf (L_α[a]) = α`, and `L_ω[a] = V_ω`.

*Needs:* Mathlib `Ordinal.limitRecOn`, `ZFSet.powerset`, `ZFSet.sep`, `ZFSet.iUnion`; §§0.3–0.4.

**Checks.**

- `L_{ω+1}` contains every subset of `ω` definable over `V_ω`, in particular every c.e. set.

### 2.2 Admissible ordinals

Define `IsAdmissibleOrdinal α := IsAdmissible (constructible α)`, and `α` *admissible in `a`*
when `L_α[a]` is admissible in `a` (§0.4). Prove: admissible ordinals are limit ordinals; `ω` is
admissible in every `a`; every regular uncountable cardinal of `Cardinal.{u}` is admissible in
every `a`, since `L_γ[a]` has cardinality `|γ|` for infinite `γ`.

*Needs:* Mathlib `Cardinal.IsRegular`, `Ordinal.card`; §§0.2–0.4, 2.1.

**Checks.**

- `ω + 1` is not admissible (§0.3), and neither is `ω·2` (§1.4, Checks).

### 2.3 Absoluteness of `L`

Prove (Barwise §II.6; Marks, Exercise 5.4): there are finitely many explicit operations, each
`Δ₀`, the Gödel operations, such that for transitive `X`,
`Def(X, a) = 𝒫(X) ∩ cl(X ∪ {X, a ∩ X})`, where `cl` is closure under them; and "`y = L_α[a]`"
is `Δ₁` in `KP⁺`. Hence for `A` admissible in `a`, the constructible sets of `A` are `L_{o(A)}[a]`,
which is admissible in `a`. First-order satisfaction `(X, ∈, a ∩ X) ⊨ φ[s]` for sets `X` is `Δ₁`
in `KP⁺` as a relation of `(X, φ, s)`, with formulas coded in `V_ω`.

*Needs:* §§1.3–1.4, 2.1–2.2.

**Checks.**

- `L_{o(A)} ⊆ A` for admissible `A`; in particular `L_{ω₁} ⊆ H(ω₁)`.

### 2.4 Condensation

For a limit ordinal `α > ω` and `X ⊆ L_α` with `(X, ∈) ≺_{Σ₁} (L_α, ∈)`, prove that the Mostowski
collapse of `X` is `L_β` for some `β ≤ α` (Gödel's condensation lemma, in the form of Devlin,
*Constructibility*, Chapter II, §5). Here `≺_{Σ₁}` is Lévy `Σ₁`-elementarity,
TransitiveModelsAndAbsoluteness §1.2: the inclusion preserves and reflects formulas
`∃ y₁ ⋯ ∃ yₖ ψ` with `ψ` in
`Δ₀` and parameters from `X`. This is weaker than elementarity for the `Σ` formulas of §1.1, which
allow bounded `∀` in front of `∃`, and it is all the route uses. Full elementarity and admissibility
of `α` are special cases; this is the generality in which the lemma is used for `L`, so it is stated
here.

Route. First prove, without `KP`, that there is a formula `Λ(y, γ)` of the form `∃ w, ψ` with
`ψ` in `Δ₀` such that for every limit `α > ω` and all `y, γ ∈ L_α`, `L_α ⊨ Λ(y, γ)` iff `γ` is an
ordinal and `y = L_γ`. `Λ` says that there is a sequence `⟨L_ν : ν ≤ γ⟩` with unions at limits
and each successor step given by the Gödel operations of §2.3 together with a witnessing
satisfaction relation for `Def`; every clause is `Δ₀` in the witnesses. Correctness has two
halves. If a transitive set satisfies `Λ(y, γ)` then `y = L_γ`, since `ψ` is absolute (§1.2);
this is the upward persistence used below. Conversely, the true witnesses `W(γ)` for `γ` lie in
`L_{max(γ, ω)+n}` for some finite `n`, by induction on `γ`:

- `γ ≤ ω`: `⟨L_m : m < ω⟩ = ⟨V_m : m < ω⟩` and the satisfaction relations of the finite levels
  are definable over `L_ω = V_ω` (§2.1), so they lie in `L_{ω+1}`. The satisfaction relation of
  a finite `L_m` is an infinite subset of `V_ω`, which is why the bound is not `L_{γ+ω}`.
- `γ = δ + 1` with `δ ≥ ω`: the finite sequences of elements of `L_δ` are elements of `L_{δ+3}`,
  so the restriction of satisfaction for `L_δ` to formulas of depth `≤ m` is definable over
  `L_{δ+j}` for a finite `j` that does not depend on `m`. Being such a restriction is `Δ₀` in
  the witnesses, so the sequence of restrictions, its union and `L_{δ+1} = Def(L_δ)` are
  elements of `L_{δ+k}` for a fixed finite `k`, and `W(γ) ∈ L_{δ+n+k}` when `W(δ) ∈ L_{δ+n}`.
- `γ > ω` a limit: then `γ ≥ ω·2`, so by induction `W(ν) ∈ L_γ` for every `ν < γ`, and `Λ` is
  correct over `L_γ` for `ν < γ`. Hence `⟨L_ν : ν < γ⟩` and the satisfaction relations of
  these levels are definable over `L_γ` by `Λ` itself; they lie in `L_{γ+1}`, and
  `W(γ) ∈ L_{γ+n}` for a fixed finite `n`.

Since `α > ω` is a limit, `α ≥ ω·2`, so `L_{max(γ, ω)+n} ⊆ L_α` for every `γ < α`. Then:

1. `X` is extensional, since `L_α` satisfies `∃ z, z ∈ x ↔ z ∉ y` for distinct `x, y ∈ X`;
   let `π : X → M` be the collapse (§1.6). Being an ordinal is `Δ₀`, so `π` maps the ordinals
   of `X` onto those of `M`, an ordinal `β ≤ α`; `β` is a limit, since `L_α` satisfies
   `∃ z, z = γ ∪ {γ}` for `γ ∈ X`.
2. For an ordinal `γ ∈ X`, `L_α ⊨ ∃ y, Λ(y, γ)`, so the same holds in `X` and, transporting along
   `π`, `M` contains some `y` with `M ⊨ Λ(y, π γ)`; by upward persistence `y = L_{π γ}`. As `M` is
   transitive, `L_β ⊆ M`.
3. For `x ∈ X`, `L_α ⊨ ∃ γ ∃ y, Λ(y, γ) ∧ x ∈ y`, so `π x` lies in some `L_{π γ}`, hence
   `M ⊆ L_β`.

*Needs:* Mathlib `FirstOrder.Language.ElementarySubstructure`; TransitiveModelsAndAbsoluteness
§1.2; §§1.2, 1.6, 2.1, 2.3.

**Checks.**

- For a countable elementary substructure of `L_{ω₁}` from
  `FirstOrder.Language.exists_elementarySubstructure_card_eq`, the collapse is a countable
  `L_β`.
- Some elementarity is needed: `X = {∅, {∅}, {{∅}}} ⊆ L_ω` is transitive, so it is its own
  collapse, and it is no `L_β`, since `L_2` has two elements and `L_3` has four. It is not
  `Σ₁`-elementary: `L_ω` satisfies `∃ z, z = {∅, {∅}}`, and `X` has no such element.
- At `α = ω` every element of `L_ω` is the unique solution of a `Δ₀` formula preceded by `∃`,
  without parameters, so `X ≺_{Σ₁} L_ω` forces `X = L_ω`.

### Examples

- `L_ω = V_ω`, and `L_{ω₁} ⊆ H(ω₁)`.

### Dependencies

Layer 2 uses Layers 0–1 and TransitiveModelsAndAbsoluteness §1.2.

## Layer 3: bridges to higher recursion theory

### 3.1 `ω₁^a` and Kleene normal form relative to a real

HigherRecursionTheory relativizes notations, `O^Y`, the hierarchy `H^Y_a` and Kleene's theorem to
an oracle (§§2.1–3.2, 5.3 there), states Spector–Gandy's first two steps for an oracle `Y` (§6.1
there), and states the Gandy basis theorem relative to a real `p` (§8.4 there, *Relativization*).
Its §2.4 identifies `ω₁ᶜᵏ` with the supremum of the computable well-orders only for the empty
oracle. Prove, for every real `a ⊆ ω`:

- `ω₁^a` is the supremum of the order types of the `a`-computable well-orders of `ℕ`, and of the
  ranks of the `a`-computable well-founded trees: the proof of HigherRecursionTheory §2.4 with
  `φ^a_e` in place of `φ_e` throughout;
- Kleene normal form relative to `a`: a `Π¹₁(a)` set is `{n | T_n` is well-founded`}` for an
  `a`-computable sequence of trees, by HigherRecursionTheory §1.3 with `a` joined to the witness
  as in its §1.2.

*Needs:* HigherRecursionTheory §§1.2–1.3, 2.1–2.4.

**Checks.**

- At `a = ∅` both bullets are HigherRecursionTheory §§2.4 and 1.3 themselves.

### 3.2 `ω₁ᶜᵏ` is the least admissible ordinal above `ω`

Prove `IsLeast {α | ω < α ∧ IsAdmissibleOrdinal α} ω₁ᶜᵏ`.

Lower bound (Marks, Lemma 5.2, p. 44, and Corollary 5.3, p. 45, in the transitive case): for
admissible `A` with `ω ∈ A`, every computable well-order of `ℕ` lies in `L_{ω+1} ⊆ A`, and its rank
function is in `A` by `Σ` recursion along it (§1.4), so its order type is below `o(A)`. Hence
`ω₁ᶜᵏ ≤ o(A)`.

Upper bound, a derived variant of Marks, Theorem 5.9 (p. 45), which instead takes the standard
part of an `ω`-model of `KP + Infinity` omitting `O` (his Exercises 5.7–5.8, p. 45):

1. `L_{ω₁}` is admissible (§2.2). A countable elementary substructure, coded on `ℕ`, is a real
   coding an `ω`-model of `KP + Infinity`.
2. "`x` codes an `ω`-model of `KP + Infinity`" is hyperarithmetic in `x`, uniformly: satisfaction
   in the coded structure is computable in the `ω`-th jump of `x`, and standardness of the coded
   `ω` is arithmetical in `x`. So the set of such codes is `Δ¹₁` and nonempty.
3. The Gandy basis theorem (HigherRecursionTheory §6.3) gives such an `x` with `ω₁^x = ω₁ᶜᵏ`.
4. By truncation (§1.6) the core `W` of the coded model is admissible, and `ω ∈ W`. Every ordinal
   of the core is the order type of an `x`-computable well-order, so `o(W) ≤ ω₁^x = ω₁ᶜᵏ` by the
   supremum form of `ω₁^x` (§3.1), and the lower bound gives `o(W) = ω₁ᶜᵏ`.
5. §2.3 makes `L_{ω₁ᶜᵏ}` admissible.

*Needs:* Mathlib `FirstOrder.Language.exists_elementarySubstructure_card_eq`;
HigherRecursionTheory §§1.2, 2.4, 3.2, 5.3, 6.3; §§1.4, 1.6, 2.2–2.3, 3.1.

**Checks.**

- Since `ω` is admissible and excluded, the theorem makes `ω₁ᶜᵏ` the second admissible ordinal;
  by §1.4 it is closed under ordinal exponentiation, consistent with `ε₀ < ω₁ᶜᵏ`
  (HigherRecursionTheory §2.4, Checks).

### 3.3 `HYP = 𝒫(ω) ∩ L_{ω₁ᶜᵏ}`

Prove that `X ⊆ ℕ` is hyperarithmetic iff its set of von Neumann numerals is in `L_{ω₁ᶜᵏ}`.

- `⊆`: for `a ∈ O`, build `H_a` inside `L_{ω₁ᶜᵏ}` by `Σ` recursion along `<_O` below `a`. That
  relation is c.e. (HigherRecursionTheory §2.2), so it is in `L_{ω+1}`. A successor step is the
  Turing jump and a limit step the effective join (HigherRecursionTheory §3.2), both `Δ₀` in the
  parameter `V_ω = L_ω`, which carries the graphs of `+` and `·` and the finite computations. A set
  computable from `H_a` is then in `L_{ω₁ᶜᵏ}` by `Δ₁` separation, and Kleene's theorem
  (HigherRecursionTheory §5.2) makes every `Δ¹₁` set computable from some `H_a`.
- `⊇`: for `β < ω₁ᶜᵏ`, construct by effective transfinite recursion (HigherRecursionTheory §2.3)
  a real coding `(L_β, ∈)`. Each `Def` step uses full first-order satisfaction, computable in the
  `ω`-th jump of the previous code, so the code of `L_β` is computable in `H_b` for a notation `b`
  of `ω·β`, which is below `ω₁ᶜᵏ`. Each subset of `ω` in `L_β` is arithmetical in the code, since
  finding the elements coding the numerals takes a jump.

*Needs:* HigherRecursionTheory §§2.2–2.3, 3.1–3.2, 5.1–5.2; §§1.3–1.4, 2.1, 2.3, 3.2.

**Checks.**

- `∅^(ω)` is in `L_{ω₁ᶜᵏ}`, and `O` is not, since `O` is not `Σ¹₁` (HigherRecursionTheory §2.6).

### 3.4 Spector–Gandy in `L` form

Prove (Marks, Theorem 5.11): `X ⊆ ℕ` is `Π¹₁` iff it is defined over `L_{ω₁ᶜᵏ}` by a `Σ` formula
without parameters.

- `⇐`: `L_{ω₁ᶜᵏ} ⊨ φ(n)` for a `Σ` formula `φ` iff some hyperarithmetic real codes an `L_β`,
  `β < ω₁ᶜᵏ`, satisfying `φ(n)`, by upward persistence (§1.2). "The real codes a well-founded
  model of `V = L`" is `Π¹₁`, and a hyperarithmetic quantifier in front of a `Π¹₁` matrix gives a
  `Π¹₁` set (HigherRecursionTheory §6.1).
- `⇒`: a `Π¹₁` set is `{n | T_n` is well-founded`}` for computable trees `T_n`
  (HigherRecursionTheory §1.3). A well-founded computable tree has rank below `ω₁ᶜᵏ`
  (HigherRecursionTheory §2.4), so its rank function is in `L_{ω₁ᶜᵏ}` by §1.4, and "`T_n` has a
  rank function" is `Σ` without parameters, since `ω` and the computable map `n ↦ T_n` are
  `Δ₁`-definable over `L_{ω₁ᶜᵏ}` without parameters.

*Needs:* HigherRecursionTheory §§1.3, 2.4, 6.1; §§1.4, 2.3, 3.2–3.3.

**Checks.**

- `O` is `Σ` over `L_{ω₁ᶜᵏ}` and not an element of it: `Σ` sets of numbers need not be elements.

### 3.5 Relativization

Prove §§3.2–3.4 relative to every real `a ⊆ ω`: `ω₁^a` is the least ordinal above `ω` admissible
in `a`, `L_{ω₁^a}[a] ∩ 𝒫(ω) = HYP(a)`, and `Π¹₁(a)` is `Σ` over `L_{ω₁^a}[a]`. The proofs are
those of §§3.2–3.4, with `a` as oracle and as the predicate of `set⁺`, §3.1 in place of
HigherRecursionTheory §§2.4 and 1.3, and the relativized results of HigherRecursionTheory listed
in §3.1.

*Needs:* HigherRecursionTheory §§2.1–3.2, 5.3, 6.1, 8.4; §§2.1–2.3, 3.1–3.4.

**Checks.**

- If `a` computes a well-order of type at least `α`, then no `β` with `ω < β ≤ α` is admissible in
  `a`, since `ω₁^a > α`.
- Marker, Definition 9.37 and its footnote (p. 120), calls a countable ordinal admissible when it
  is some `ω₁^z`, and records Sacks's theorem that this agrees with `L_α ⊨ KP`. The agreement
  holds above `ω` only: `ω` is admissible (§2.2) and below every `ω₁^z`.

### Examples

- `L_{ω₁ᶜᵏ}` contains every arithmetical set and every hyperarithmetic real, and not `O`.

### Dependencies

Layer 3 uses Layers 0–2 and HigherRecursionTheory.

## Layer 4: admissible languages, fragments and calculi

### 4.1 Admissible languages and set codes

Define:

- `SymbolCoding L`: maps `funCode`, `relCode` from the symbols of `L` (with arities) to sets, and
  its injectivity;
- `IsAdmissibleLanguage A κ` (Barwise §III.1; Jensen, Chapter 2, p. 22 and Corollary 8, p. 24):
  `κ` is injective, its codes lie in `A`, and "`x` codes a function symbol of arity `n`" and
  "`x` codes a relation symbol of arity `n`" are `Δ₁` on `A` with parameters. Symbols may be coded
  by arbitrary elements of `A`, so a constant may name an element of `A`;
- the set codes `codeTerm` and `code` of terms and `L_{ω₁ω}` formulas: tagged pairs, with `⋁` and
  `⋀` coded by `pair 5 u` and `pair 6 u` for the *set* `u` of member codes; and
  `IsFormulaCode n x`.

Prove:

- an admissible language on a countable `A` has countably many symbols;
- **equal codes give equivalent formulas**: under an injective coding, `code φ = code ψ` implies
  `φ.Realize v xs ↔ ψ.Realize v xs` in every structure, by induction on `φ` generalizing `ψ`;
- **countable representatives**: a theory with countably many codes has a countable subtheory with
  the same codes and the same models (choose one sentence per code).

*Needs:* Mathlib `ZFSet.pair`, `ZFSet.range`, `Function.Injective.countable`; Tau Ceti
`FirstOrder.Language.BoundedFormulaω`, `FirstOrder.Language.Theoryω.Model`; §§0.2, 1.1.

**Checks.**

- Two enumerations of the same countable set of formulas give one code to their disjunctions.

### 4.2 Admissible fragments

Define `admissibleFragment κ A` for transitive `A`: the formulas whose codes lie in `A`, as a Tau
Ceti `FirstOrder.Language.Fragment`. Prove its closure fields from transitivity of `A`, and:

- for admissible `A` and an admissible language, every first-order formula has its code in `A`,
  without `ω ∈ A`;
- the fragment is closed under substitution of terms for bound variables, with codes computed by
  `Σ` recursion in `A`;
- **the retagged coding** `κ⁺ = κ.withConstants` of `L[[ℕ]]`: a symbol `s` of `L` gets the code
  `(0, κ s)` and the `k`-th Henkin constant the code `(1, k)`. Every finite ordinal is in `A`, so
  this needs no `ω ∈ A`. A coding of `L[[ℕ]]` that agrees with `κ` on the symbols of `L` need not
  exist: `κ` may use every element of `A` as a code. Prove that `κ⁺` is admissible when `κ` is;
  that the translation along `L →ᴸ L[[ℕ]]` preserves membership in the fragment in both
  directions, the translation of codes and its inverse being `Σ`-recursive in `A`; and that the
  fragment of `κ⁺` contains Tau Ceti's constant instances of the fragment of `κ`, each
  with finitely many Henkin constants. The translation and the replacement of §4.5 recurse on the
  tags of codes, so these transfer results need only an injective coding with symbol codes in
  `A`, the hypotheses of §5.2, and not the `Δ₁` clauses of an admissible language.

*Needs:* Mathlib `FirstOrder.Language.lhomWithConstants`; Tau Ceti
`FirstOrder.Language.Fragment`, `FirstOrder.Language.BoundedFormulaInf.substBounds`,
`FirstOrder.Language.Fragment.instances`, `FirstOrder.Language.LHom.onBoundedFormulaInf`;
§§1.4, 4.1.

**Checks.**

- For `A = V_ω` and a coding of a finite language with symbol codes in `V_ω`, a formula is in the
  fragment iff each of its conjunctions and disjunctions has finitely many distinct member codes.
  The fragment is not the first-order formulas: `⋀_k φ` with every conjunct equal to `φ` has the
  code of `⋀ {φ}`, which is in `V_ω`.
- The **exhaustive coding** of the language with one constant for each element of `A`, each
  constant coded by the element it names, is admissible for admissible `A`: "`x` codes a constant
  of arity `n`" is "`n` has no members", which is `Δ₀`. It leaves no element of `A` for a fresh
  symbol, so the Henkin constants need retagging. Proved in `Suggested.lean`
  (`isAdmissibleLanguage_exhaustiveCoding`, `exhaustiveCoding_surjective`).

### 4.3 The external calculus

Define `IsLogicalAxiom` (the propositional axioms for `→` and `⊥`, instantiation at a term, the
vacuous-quantifier axiom, which encodes nonempty domains, and the equality axioms) and the
infinitary Hilbert calculus `Derives T n φ`, with modus ponens, generalization, and `⋀`
introduction and `⋁` elimination with one premise for each index (Barwise §III.4). Prove
soundness, `Derives T 0 φ → T.Entails φ`; the deduction theorem; and that formulas with equal
codes under an injective coding are interderivable.

*Needs:* Tau Ceti `FirstOrder.Language.BoundedFormulaInf.substBounds`,
`FirstOrder.Language.Theoryω.Entails`; §4.1.

**Checks.**

- `(∀ x, x = x) → ∃ x, x = x` is derivable, through the vacuous-quantifier axiom; it fails in the
  empty structure.

### 4.4 Karp completeness

Prove (Barwise §III.4): for a countable theory `T` of `L_{ω₁ω}`, `T.Entails φ → Derives T 0 φ`.
Route: restrict to the countable sublanguage of the symbols of `T ∪ {φ}`
(`FirstOrder.Language.BoundedFormulaInf.setSymbSublang`). Map `T` and `φ` into `L[[ℕ]]` along
`L.lhomWithConstants ℕ` (`FirstOrder.Language.LHom.onTheoryω`,
`FirstOrder.Language.LHom.onBoundedFormulaInf`), giving `T'` and `φ'`. The sets
`T' ∪ {¬φ'} ∪ s`, with `s` a finite set of sentences of `L[[ℕ]]`, from which `⊥` is not derivable
in the calculus of `L[[ℕ]]`, form a Tau Ceti consistency property. Its `⋁` clause is `⋁`
elimination with its `ℕ`-indexed premises. Its counterexample clause takes a Henkin constant not
in `s`, which exists since `T'` and `φ'` have none, and uses **constant generalization**: if `c`
does not occur in a set `Γ` of sentences nor in `ψ`, and `Γ` derives `ψ(c)`, then `Γ` derives
`∀ v, ψ(v)`. Prove constant generalization, and **conservativity**: a derivation in `L[[ℕ]]` of
`φ'` from `T'` gives a derivation in `L` of `φ` from `T`. Route: replace *all* Henkin constants at
once by one new free variable, inserted at a fixed position. For `j ≤ n`, the replacement at level
`n` puts the new variable in slot `j` of level `n + 1` and moves the slots at and above `j` up by
one; on formulas of `L` it is `φ.mapBound j.succAbove`. Under a quantifier `j` stays fixed: the
premise of a generalization at level `n` lives at level `n + 1`, and its last slot, the variable
being generalized, goes to the last slot of level `n + 2`, which is the slot the image rule
generalizes. Each rule goes to the same rule, each logical axiom to a logical axiom, and the
members of `T'` and `φ'`, which contain no Henkin constant, go to their lifts by one level.
Starting at level `0` with `j = 0`, this gives a derivation of the lift of `φ` from `T` at
level `1`. Generalize the new variable and
discharge the vacuous quantifier by the vacuous-quantifier axiom of §4.3. Then apply
`FirstOrder.Language.ConsistencyProperty.model_existence` and restrict the model to `L`.

Define the **finitary subcalculus** `DerivesFin T n φ`: the rules of §4.3 without `⋀`
introduction, `⋀` elimination, `⋁` introduction and `⋁` elimination. Prove that it is a
subcalculus (`DerivesFin.derives`) and **Gödel's completeness theorem** as the first-order case of
Karp's: for a countable first-order theory `T` and a first-order sentence `φ`, both read in
`L_{ω₁ω}` by `FirstOrder.Language.BoundedFormula.toOmega`, if the image of `T` entails the image
of `φ`, then `DerivesFin` derives the image of `φ` from the image of `T`. Route: run the
consistency property above with finitary derivability, on sets of images of first-order sentences
of `L[[ℕ]]`; their `⋀` and `⋁` clauses never apply. Conservativity sends each rule to the same
rule, so it sends finitary derivations to finitary ones.

*Needs:* Tau Ceti `FirstOrder.Language.ConsistencyProperty`,
`FirstOrder.Language.ConsistencyProperty.model_existence`,
`FirstOrder.Language.BoundedFormulaInf.setSymbSublang`, `FirstOrder.Language.LHom.onTheoryω`,
`FirstOrder.Language.BoundedFormula.toOmega`; §4.3.

**Checks.**

- Images of first-order formulas contain no `⋀` and no `⋁`: Mathlib's `⊓`, `⊔` and `∃` are
  abbreviations through `→`, `⊥` and `∀` (`φ ⊓ ψ = ¬(φ → ¬ψ)`, `∃ x, φ = ¬∀ x, ¬φ`), and `toOmega`
  preserves these constructors. So `DerivesFin` is the calculus that the first-order case needs.
- Conservativity cannot send distinct Henkin constants to distinct fresh slots: a `⋀`
  introduction may have premises mentioning infinitely many constants `c₀, c₁, …`, and a level has
  only finitely many slots. One variable for all of them suffices, since the conclusion and the
  axioms mention none.
- The insertion position must stay fixed under quantifiers. Putting the new variable in the last
  slot of the next level at every level would, inside the premise of a generalization at level
  `n`, put it in slot `n + 1` and move the generalized variable to slot `n`. The image rule
  generalizes the last slot, so it would bind the Henkin variable instead.

### 4.5 The internal calculus

Define `InternalDerives κ A S n x` (after Jensen, Chapter 2, pp. 19–21, with set-coded
connectives): the least family of codes in `A` containing the codes in `S` and the codes of
logical axioms, closed under modus ponens on codes, generalization, and the infinitary rules
indexed by sets `u ∈ A` of codes rather than by enumerations. Every rule but modus ponens asks
for its conclusion in `A`, so every derivable code lies in `A` (`InternalDerives.mem`), as every
formula of Jensen's `A`-finite proofs does (p. 20).

Codes number variables by their slot, so a code does not determine its level. The generalization
rule is: from the code of `χ.castLE → y` at level `n + 1`, with `χ` at level `n`, derive the code of
`χ → ∀ y` at level `n`. Lifting the antecedent is the side condition "`x` is not free in `χ`" of
Jensen's rule (p. 20) and of the external rule (§4.3). Prove:

- **internal to external**: over a countable transitive `A` and an injective coding, every
  internally derivable code is the code of a formula derivable in the external calculus from any
  theory with the given axiom codes. A rule over `u ∈ A` becomes a rule over an enumeration of `u`,
  and the premises are aligned by §4.3;
- **internal deduction theorem**: for admissible `A`, if `x` is derivable from `S` and the code of
  `σ`, then the code of `σ → x` is derivable from `S`;
- **retagging preserves derivability**: the translation of §4.2 along `L →ᴸ L[[ℕ]]` preserves
  internal derivability in both directions. Forward, each rule goes to the same rule. Backward
  (**conservativity**): a derivation for `κ⁺` of the image of `x` from the image of `S` may
  mention any Henkin constants. Replace all of them at once by one new free variable and undo
  the retagging. The replacement is a family of `Σ`-recursive maps on codes in `A` indexed by an
  insertion position `j ≤ n`: at level `n` it puts the new variable in slot `j` of level `n + 1`
  and moves the slots at and above `j` up by one, and under a quantifier `j` stays fixed, as in
  §4.4. It carries each rule to the same rule (the premise of a generalization at level `n` is
  mapped at level `n + 1` with the same `j`, so the generalized variable stays in the last slot)
  and each logical axiom to a logical axiom. It sends the image of a code without Henkin
  constants, such as a member of `S` or `x`, to its lift by one level (`mapBound j.succAbove`),
  and an axiom used at level `m` to the same axiom used at level `m + 1`. With `j` the last slot
  of level `n + 1` the lift is `castLE`, and the result is a derivation for `κ` of the code of
  `x.castLE` from `S` at level `n + 1`. Generalize the new variable (with antecedent `⊤`) and
  discharge the vacuous quantifier by the vacuous-quantifier axiom (§4.3);
- **constant generalization**: for the retagged coding of §4.2, if a Henkin constant `c` occurs
  neither in the codes of `S` nor in `ψ`, and `ψ(c)` is internally derivable from `S`, so is
  `∀ v, ψ(v)`. Replacing `c` by a fresh slot is a `Σ`-recursive map on codes in `A` that carries
  each rule to the same rule;
- **proof objects**: a proof object is a function `p ∈ A` with domain an ordinal `α` such that each
  `p(i)` is a set of pairs `(m, x)`, with `x` a code at level `m`, each obtained by one rule from
  pairs in the earlier `p(j)`, `j < i` (Jensen's sequences `⟨p_i | i < α⟩`, p. 20); it proves its
  pairs;
- for an admissible language on a **countable** admissible `A`, the relations "formula code",
  "sentence code", substitution on codes and "logical axiom" are `Δ₁` on `A`, by `Σ` recursion on
  codes from the `Δ₁` symbol relations that `IsAdmissibleLanguage` provides (§4.1). Countability
  is part of the statement: `IsFormulaCode` asks for a formula of `L_{ω₁ω}`, whose conjunctions
  are enumerated by `ℕ`, and the recursion recognizes a set of member codes in `A` as a
  conjunction only because every subset of a countable `A` is countable;
- **verification of proof objects**, at three complexities:
  - relative to an explicit set of axiom codes `s ∈ A`, "`p` is a proof object from `s`" is
    `Δ₁` on `A`: every pair of `p` is a logical axiom, a member of `s`, or obtained by one rule
    from earlier pairs, a bounded condition on `Δ₁` relations;
  - relative to a set `S` of codes that is `Σ` on `A`, "`p` is a proof object from `S`" is `Σ` on
    `A`: the clause "in `S`" is `Σ`, and `Σ` is closed under the bounded quantifier over the pairs
    of `p`;
  - with explicit witnesses, for `S` defined by `∃ y, θ(x, y)` with `θ` `Δ₀`, "`p` is a proof object
    from `S` and `w` assigns to each pair of `p` that is neither a logical axiom nor obtained by a
    rule a `y` with `θ`" is `Δ₁` on `A`; its projection on `p` is the `Σ` relation above.

*Needs:* Mathlib `Set.Countable`; §§1.3–1.4, 4.1–4.3.

**Checks.**

- The lifted antecedent is needed. For `χ = ¬ ∀ z, ¬ R z` at level `0`, the code of `χ` at level
  `1` is the code of `¬ ∀ z, ¬ R x₀`, which implies `R x₀`. Generalizing from that premise would
  give `(∃ z, R z) → ∀ x, R x`. The code of `χ.castLE` is the code of `¬ ∀ z, ¬ R z` at level `1`
  instead.
- Over `A = V_ω` every infinitary rule has a finite index set `u`, so each internal derivation is
  a finite tree of codes.
- Countability of `A` is needed for the `Δ₁` recognition of formula codes. For an uncountable
  admissible `A`, such as `H(ω₂)`, a set `u ∈ A` of `ω₁` sentence codes satisfies every clause of
  the recursion, but no formula of `L_{ω₁ω}` has the code `(⋀, u)`.

### Examples

- `L_{ω₁ᶜᵏ}` with a computable coding of a finite relational language: its fragment contains the
  computable infinitary formulas of HigherRecursionTheory §9.1, through §3.3.

### Dependencies

Layer 4 uses Layers 0–1 and, in its Checks and Examples, Layer 3.

## Layer 5: Barwise completeness and compactness

### 5.1 `Σ` sets of codes

Define `IsSigmaOnSet A S`: `S ∩ A` is `Σ`-definable on `A`.

*Needs:* §1.1.

**Checks.**

- The set of codes of first-order sentences of an admissible language on `A` is `Δ₁` on `A`.

### 5.2 Barwise completeness, internal form

Prove, for `A` countable and admissible:

- **Theorem** (Jensen, Chapter 2, Theorem 7, pp. 23–24; Barwise §III.5): for an injective coding
  with codes in `A`, no definability assumed, and a theory `T` whose sentences have codes in `A`,
  if `T` entails `φ` with code in `A`, then `code φ` is internally derivable from `code '' T`.
- **`A`-finite derivations** (Jensen, Chapter 2, Lemmas 1–3, pp. 21–22): for an admissible
  language and `code '' T` that is `Σ` on `A`, every internally derivable code has a proof object
  in `A` (§4.5), so the internally derivable codes are `Σ` on `A`.

Route for the theorem. Jensen argues through the Lindenbaum algebra and Rasiowa–Sikorski; the route
here goes through Tau Ceti's model existence. Pass to a countable representative of `T` (§4.1).
Code the sentences of `L[[ℕ]]` by the retagged coding `κ⁺` of §4.2, which codes the Henkin
constants in `A` apart from the retagged symbols of `L`. The sets `T' ∪ {¬φ'} ∪ s`, with `T'`
and `φ'` the images in `L[[ℕ]]` and `s` a finite set of sentences in the constant instances of
`L_A`, from which `⊥` is not internally derivable for `κ⁺`, form a consistency property. Its `⋁`
clause is one internal `⋁` elimination over the set `u ∈ A` of the codes of the disjuncts, which
is in `A` by transitivity; no collection is needed. Its counterexample clause uses constant
generalization (§4.5). Apply `FirstOrder.Language.ConsistencyProperty.model_existence`, and return
from `κ⁺` to `κ` by conservativity (§4.5): all Henkin constants become one new variable, which is
then generalized and its vacuous quantifier discharged. The map on codes is `Σ`-recursive, so
`Δ₁`, on `A` (§§4.2, 4.5).

Route for `A`-finiteness, after Jensen's Lemma 1 (p. 21): show the codes with a proof object in
`A` are closed under the rules. For a rule over `u ∈ A`, collect *verified* proof objects of the
premises with their `Δ₀` witnesses by `Σ` collection, and separate the set `w` of them by `Δ₀`
separation. Take an ordinal `α ∈ A` bounding their domains and combine them stagewise: `p*(i)` is
the union of the `p(i)` over `p ∈ w` with `i ∈ dom p`, for `i < α`, and `p*(α)` holds the
conclusion alone. A premise proved at stage `i` of its own proof object stays at stage `i`, so
every pair of `p*` below `α` is justified as before, and the conclusion follows by one inference
from pairs at earlier stages. This needs no concatenation and no recursion on the premises.

*Needs:* Tau Ceti `FirstOrder.Language.ConsistencyProperty`,
`FirstOrder.Language.ConsistencyProperty.model_existence`, `FirstOrder.Language.Fragment.instances`;
§§1.3, 4.1–4.2, 4.5, 5.1.

**Checks.**

- Countable representatives are needed: one code can have continuum many Lean sentences, while
  model existence starts from a countable set.

### 5.3 Barwise completeness, `Σ` form, and Barwise compactness

For `A` countable admissible, an admissible language and `T` whose sentences all have codes in `A`
and with `code '' T` `Σ` on `A`, prove (Jensen, Chapter 2, Corollary 8, p. 24; Barwise §III.5).
The first hypothesis is separate because `IsSigmaOnSet` constrains only `code '' T ∩ A`:

- **completeness**: the codes of the sentences of `L_A` entailed by `T` form a `Σ` set on `A`;
- **compactness**: if every subtheory of `T` whose set of codes is an element of `A` has a model,
  then `T` has a model. If `T` has none, `⊥` has an internal proof object `p ∈ A` from
  `code '' T` (§5.2). Follow Jensen's Lemma 2 (p. 21): let `s` be the set of codes of the pairs of
  `p` that are neither logical axioms nor obtained by one rule from pairs at earlier stages. This
  condition is local to `p` and `Δ₁` on `A` (§4.5), so `s ∈ A` by `Δ₁` separation inside the union
  of the stages of `p`. Since `p` is a proof object from `code '' T`, `s ⊆ code '' T`, and `p` is a
  proof object from `s`. No `Σ` reflection on `code '' T` is used. The subtheory with codes `s`
  derives `⊥` internally, so it has no model by internal to external (§4.5) and soundness.

*Needs:* §§4.3, 4.5, 5.2.

**Checks.**

- For `A = V_ω` compactness is first-order compactness for the theories whose codes are `Σ` on
  `V_ω`, that is, the c.e. theories.
- The codes of `T` must lie in `A`. At `A = V_ω`, let `σ` be the conjunction over `k` of `¬²ᵏ ⊥`,
  `⊥` under `2k` negations. Its conjuncts have distinct codes, so its code is not in `V_ω`, and
  for `T = {σ}` the set `code '' T ∩ V_ω` is empty, hence `Σ`. The only subtheory whose set of
  codes is an element of `V_ω` is empty and has a model, but `T` has none.
- The `Δ₁` clauses of an admissible language cannot be dropped from completeness. Take
  `A = L_{ω₁ᶜᵏ}` and `S = ℕ ∖ O`, which is not `Σ` on `A` (else `O` would be `Δ₁` on `A`, hence in
  `A` by `Δ₁` separation, against §3.3). Code nullary relation symbols `P_n`, `n ∈ S`, by `n`, and
  take the empty theory. The code of `P_n → P_n` is built from `n` alone and is the code of a valid
  sentence iff `n ∈ S`, so a `Σ` set of valid codes would make `S` `Σ` on `A`.

### 5.4 Barwise–Kreisel compactness at `L_{ω₁ᶜᵏ}`

Prove that §5.3 at `A = L_{ω₁ᶜᵏ}`, through §§3.3–3.4, gives HigherRecursionTheory §9.3: a `Π¹₁`
theory of hyperarithmetic sentences has a model if each of its `Δ¹₁` subtheories does (Montalbán,
Corollary VI.23, p. 103, the Barwise–Kreisel form of Theorem VI.22, p. 102; Marker,
Corollary 11.9, p. 137).

The two codings must be connected. Targets, for a relational language with a computable
presentation as in HigherRecursionTheory §9.1, possibly with infinitely many symbols, its `n`-th
symbol coded by `natCode n`. This coding is admissible on `L_{ω₁ᶜᵏ}` (§4.1): it is injective with
codes in `L_ω`, and the arity map is computable, so "`x` codes a relation symbol of arity `l`" is
`Δ₁` on `L_{ω₁ᶜᵏ}`.

- **decoding**: the map sending a HigherRecursionTheory index of a hyperarithmetic sentence (§9.1
  there, a labelled tree) to the set code of its decoded formula is `Σ` on `L_{ω₁ᶜᵏ}`, with image
  the codes in the fragment. Route: the code is defined by `Σ` recursion on the well-founded tree,
  which is in `L_{ω₁ᶜᵏ}` by §3.3;
- **forward transfer**: the image of a `Π¹₁` set of indices is `Σ` on `L_{ω₁ᶜᵏ}`, by §3.4; the
  image of a `Δ¹₁` set is an element of `L_{ω₁ᶜᵏ}`: `Σ¹₁` bounding (HigherRecursionTheory §4.2)
  bounds the ranks of its trees below `ω₁ᶜᵏ`, so its image lies in some `L_β` and is an element by
  `Δ₁` separation;
- **witness collection**: if `T` is a `Π¹₁` set of indices and `s ∈ L_{ω₁ᶜᵏ}` is a set of codes
  contained in the image of `T`, then some `Δ¹₁` subset of `T` has an image containing `s`. Route:
  "`i ∈ T` and `i` decodes to `x`" is `Σ` on `L_{ω₁ᶜᵏ}` (§3.4 and decoding); `Σ` collection over
  `x ∈ s` gives a set in `L_{ω₁ᶜᵏ}` of indices with their verified `Δ₀` witnesses; `Δ₀`
  separation keeps the verified ones, and their projection to indices is a subset of `T` in
  `L_{ω₁ᶜᵏ}`, which is `Δ¹₁` by §3.3.

The converses of forward transfer are false: decoding is many-to-one, so the image of a set of
indices does not determine its complexity (Checks).

Route for Barwise–Kreisel. Let `T` be a `Π¹₁` set of indices each of whose `Δ¹₁` subsets has a
model, and let `T*` be the set of decoded sentences. Its codes are `Σ` on `L_{ω₁ᶜᵏ}` by forward
transfer. Given `s ∈ L_{ω₁ᶜᵏ}` contained in the codes of `T*`, witness collection gives a `Δ¹₁`
subset of `T` whose image contains `s`; its model is a model of the sentences of `T*` with codes in
`s`, by equal codes give equivalent formulas (§4.1). Barwise compactness (§5.3) then gives a model
of `T*`.

*Needs:* HigherRecursionTheory §§4.2, 9.1, 9.3; §§1.3, 3.3–3.4, 4.1, 5.3.

**Checks.**

- `{∀ x ⋁ₙ P_n x, ∃ x Q x} ∪ {∀ x (Q x → ¬ P_n x) | n ∈ ℕ}` has no model while each finite part
  does: finite subtheories do not suffice, and the whole computable theory is its own `Δ¹₁`
  subtheory.
- Decoding is many-to-one. The sentences `⋀_k φ_{n,k}`, with `φ_{n,k} = ⊤` for `k = n` and `⊥`
  otherwise, are pairwise distinct, and all have the code of `⋀ {⊤, ⊥}`. So every set of their
  indices, of any complexity, has the same one-element image, and an index set with `Σ` (or even
  finite) image need not be `Π¹₁`. Proved in `Suggested.lean` (`indicatorConj_injective`,
  `code_indicatorConj`).

### Examples

- At `A = L_{ω₁ᶜᵏ}`, Barwise compactness applies to every computable theory of computable
  infinitary sentences.

### Dependencies

Layer 5 uses Layers 0–1 and 4, and §§3.3–3.4 and HigherRecursionTheory §§4.2, 9.1, 9.3 in §5.4.

## Layer 6: solid models, prescribed height and Sacks's theorem

### 6.1 Truncation for `∈`-theories

For a structure `N` of a language extending the language of set theory, define the membership
relation `epsMem`, the well-founded core (`Acc` for `epsMem`), the collapse `collapse x` by
`Acc.rec`, and `wfcCollapse N`, its range (Jensen, Chapter 1, §1.2, p. 16, `wfc`). Jensen calls a
model *solid* when its core is transitive with the true membership; reading off the collapsed core
replaces his reduction to solid models. Prove that `wfcCollapse N` is admissible when the reduct
of `N` to the language of set theory is a model of `KP`, by §1.6.

*Needs:* Mathlib `FirstOrder.Language.LHom.sumInl`, `Acc.rec`; §1.6.

**Checks.**

- For a well-founded `N`, `wfcCollapse N` is the collapse of all of `N`.

### 6.2 `∈`-theories and membership diagrams

For admissible `A`, define `EpsLang A`: membership, a constant `x̲` for each `x ∈ A`, and countably
many further constants, with membership coded by `(0, 2)`, `x̲` by `(1, x)`, and the `k`-th further
constant by `(2, k)`. This coding is the roadmap's own, in the style of Jensen's arithmetization
(Chapter 2, pp. 19 and 24), which codes membership as `⟨0, ⟨2, 1⟩⟩` and `x̲` as `⟨1, ⟨0, x⟩⟩`.
Define the **membership diagram** (Jensen, Chapter 2, p. 24, the basic axioms): `z̲ ∈ x̲` for
`z ∈ x ∈ A`, and `∀ v, v ∈ x̲ → ⋁_{z ∈ x} v = z̲` for each `x ∈ A`, the disjunction along any
enumeration of `x` (all enumerations give one code), with `∀ v, v ∉ x̲` for `x = ∅`. Define `ZF⁻` as
Jensen does (Chapter 0, p. 1): extensionality, foundation, empty set, pairing, union, infinity,
separation and the **collection** schema. Prove:

- `EpsLang A` with this coding is an admissible language on `A`;
- **`ZF⁻ ⊢ KP`**: every model of `ZF⁻` is a model of `KP.theory`. Separation and collection contain
  their `Δ₀` instances; the foundation schema follows from the foundation axiom applied to
  `{y ∈ TC({x}) | φ(y)}`, with the transitive closure built by recursion on `ω` from collection
  and infinity;
- **the names name their elements** (Jensen, Chapter 2, Lemma 9, p. 24): for `A` transitive and
  countable, in any model of the membership diagram, `x̲` lies in the core and collapses to `x`,
  by `∈`-induction; so `A ⊆ wfcCollapse N`. Transitivity puts the members of `x` in `A`, where
  the diagram names them, and countability gives every nonempty `x` the enumeration its sentence
  `∀ v, v ∈ x̲ → ⋁_{z ∈ x} v = z̲` needs;
- **internal satisfaction**: for a model `N` of the membership diagram and `ZF⁻`, an element `S`
  of `N` that `N` believes is a structure, and a sentence of `L_A` with code `x`, the structure on
  the `N`-members of the universe of `S` satisfies the sentence iff `N` believes that `S` satisfies
  `x̲`. Satisfaction for codes is `Δ₁` in `KP`, by `Σ` recursion on codes, and the equivalence is
  proved by induction on `x`, using the membership diagram at the conjunctions and disjunctions.

*Needs:* §§1.4, 1.6, 4.1, 6.1.

**Checks.**

- `ZF⁻` is not Tau Ceti's `Theory.zf` without power set: that keeps replacement, which without the
  power set axiom does not prove collection (Jensen, Chapter 0, p. 1).
- `H(ω₁)` satisfies `ZF⁻` (§0.2, Checks), and with the names read as themselves it is a model of
  the membership diagram of every countable transitive `A`.
- Transitivity is needed for the names. For `A = {{∅}}` the membership diagram is empty: the only
  element `{∅}` has the member `∅ ∉ A`. The one-point structure with empty membership is a model,
  and the name of `{∅}` collapses to `∅`. Proved in `Suggested.lean`
  (`membershipDiagram_badA_model`, `collapse_name_badA`).

### 6.3 Solid models of prescribed height

Prove (Jensen, Chapter 2, Lemma 11, pp. 24–26): let `A` be countable and admissible and `T` a theory
of `EpsLang A` with codes in `A` that is `Σ` on `A`, contains the membership diagram and the
sentences of `ZF⁻` (Jensen asks only that `T` prove them), and has a model. Then `T` has a model `N`
whose well-founded core has exactly the ordinals of `A`: `ordinalOf (wfcCollapse N) = ordinalOf A`.

Route, after Jensen:

1. `o(A) ≤ o(wfcCollapse N)` for every model, by §6.2.
2. Add new constants `e_x`, one for each `x ∈ A`, coded by `(3, x)`, and let `E` be the set of
   them. Its set of codes is `Δ₁` on `A` and is not an element of `A`, since `A ∉ A`. Jensen
   asks for exactly this (p. 25: `E` is `Δ₁` and not `M`-finite). The `ℕ`-indexed further
   constants would not do when `ω ∈ A`: the set of their codes is then an element of `A`, and a
   single formula of `L_A` could mention all of them. Since `E ∉ A`, every formula with code in
   `A` mentions an `A`-finite set of members of `E`, and misses some `e ∈ E`.
3. Add the axioms `e ∈ On` and `β̲ < e` for `e ∈ E` and ordinals `β ∈ A`, giving `T_E`. It is `Σ`
   on `A` and has a model by §5.3: an `A`-finite part mentions ordinals bounded by some
   `β* < o(A)`, and every `e` can be read as `β̲*` in a model of `T`.
4. Replace `T_E` by a countable representative `T'_E` with the same codes and models (§4.1):
   `T_E` can be uncountable, since one code has continuum many Lean sentences, and
   `model_existence_omitting` starts from a countable set. Internal derivability depends only on
   codes, so the derivations below are the same for `T_E` and `T'_E`. Take Tau Ceti's Henkin
   constants of `L[[ℕ]]` as Jensen's class `C`, coded by the retagged coding of §4.2, and the
   consistency property of the sets `T'_E ∪ s`, `s` a finite set of sentences in the constant
   instances of `L_A`, from which `⊥` is not internally derivable.
   Omit the type in one free variable
   `q(v) = {v ∈ On} ∪ {β̲ < v | β ∈ A} ∪ {v ≤ e | e ∈ E}`,
   the negations of Jensen's `Δ(v)` (p. 25).
5. The hypothesis of `model_existence_omitting`: for each member `T'_E ∪ s` and Henkin constant
   `c` some `φ ∈ q` has `T'_E ∪ s ∪ {¬φ(c)}` consistent. Otherwise `T_E ∪ s` derives every `φ(c)`.
   Pick `e ∈ E` not in `s`, by step 2. A proof object in `A` (§5.2) of `c ≤ e` uses the axioms
   `β̲ < e` only for `β` in a set in `A`, bounded by some `β₀ < o(A)`. By the internal deduction
   theorem and constant generalization (§4.5), `e` behaves as a free variable (Jensen's Claim,
   p. 25): `T_E ∪ s` derives `∀ v, (v ∈ On ∧ ⋀_{β < β₀} β̲ < v) → c ≤ v`, so `c ≤ β̲₀`, while
   `β̲₀ < c` is in `q`. So `T_E ∪ s` derives `⊥`, against consistency.
6. Build a model of `T'_E` omitting `q` with
   `FirstOrder.Language.ConsistencyProperty.model_existence_omitting`; `q` is countable, indexed
   by the ordinals of `A` and by `E`. Its reduct `N` to the language of `T_E` is a model of
   `T'_E`, hence of `T_E`.
   Every element is named by a Henkin constant, so every ordinal of `N` above every `β̲` is
   above some `e`. If the core had an ordinal `o(A)`, its `N`-preimage `δ` would be above every
   `β̲`, so `e < δ` for some `e`; then `e` is in the core, so `e = β̲` for some `β < o(A)`,
   against `β̲ < e`. By §6.2 and `ZF⁻ ⊢ KP` (§6.2), the core is admissible (§6.1) with the
   ordinals of `A`.

*Needs:* Tau Ceti `FirstOrder.Language.ConsistencyProperty.model_existence_omitting`; §§4.1–4.2,
4.5, 5.2–5.3, 6.1–6.2.

**Checks.**

- At `A = V_ω`, the membership diagram with `ZF⁻` has the model `H(ω₁)`, and the theorem gives a
  model whose core has height `ω`: a model of `ZF⁻` whose `ω` is ill-founded.
- The theorem controls the ordinals of the core, not the core itself: the core may contain sets
  outside `A`.

### 6.4 Sacks's theorem

Prove (Sacks 1976, by Jensen's proof: Chapter 2, Lemma 10, pp. 24–25): every countable admissible
ordinal `α > ω` is `ω₁^a` for some `a ⊆ ω`.

Route. Apply §6.3 at `A = L_α` to the theory with the first further constant `(2, 0)` of §6.2,
written `å`, the membership diagram,
`ZF⁻`, `å ⊆ ω̲`, and for each `β` with `ω < β < α` the axiom "`β̲` is not admissible in `å`",
written through the `Δ₁` definitions of §2.3. Jensen writes `β < α`; `β = ω` must be excluded,
since `ω` is admissible in every `a` (§2.2). The theory is `Σ` on `L_α`. It has a model
`(H(ω₁), ∈, a)` with `a` computing a well-order of type at least `α`, by §3.5, Checks. In a model
`N` whose core has height `α`, `a := å^N` is a real in the core, the core is admissible (§6.1)
and contains `a`, so `L_α[a]` is admissible in `a` (§§0.4, 2.3). No `β ∈ (ω, α)` is admissible in
`a`: "`β` is admissible in `a`" is `Σ`, so it would persist from `L_α[a]` to the core and to `N`
(§1.2). So `α` is the least ordinal above `ω` admissible in `a`, which is `ω₁^a` by §3.5.

Also prove: the countable admissible ordinals are `ω` and the ordinals `ω₁^a`, `a ⊆ ω`, and they
are unbounded in `ω₁`.

*Needs:* Mathlib `Cardinal.aleph0`, `Ordinal.card`; §§0.2, 0.4, 1.2, 2.2–2.3, 3.5, 6.1–6.3.

**Checks.**

- `α = ω` is excluded: `ω` is admissible and differs from every `ω₁^a`, which is at least
  `ω₁ᶜᵏ`.

### 6.5 Admissible boundedness

Prove, for `A` countable admissible, an admissible language with a binary relation symbol `≺`,
and `T` whose sentences all have codes in `A` and with `code '' T` `Σ` on `A`: if for every
`β < o(A)` the theory `T` has a model in which `≺` is well-founded of rank at least `β`, then `T`
has a model in which `≺` is ill-founded (Barwise §III.7; §VII.3 treats
arbitrary fragments).

Route. Form the theory of `EpsLang A` with the first further constant `(2, 0)` of §6.2, written
`M̲`, the membership diagram, `ZF⁻`,
"`M̲` is a structure satisfying `σ̲`" for each `σ ∈ T`, "`≺^{M̲}` is well-founded", and "`≺^{M̲}`
has rank at least `β̲`" for each ordinal `β ∈ A`. It is `Σ` on `A`. Each `A`-finite part has a
model `H(ω₁)` with `M̲` a countable model of `T` of large enough rank, from downward
Löwenheim–Skolem for the fragment of `T` and the sentences "rank at least `β`"
(InfinitaryModelExistence §2.3). So by §5.3 and §6.3 there is a model `N` whose core has the
ordinals of `A`. The structure `M` on the `N`-members of the universe of `M̲` models `T` (§6.2).
If `≺^M` were well-founded, induction along it would put the `N`-rank of every element of `M`
into the core, since an `N`-ordinal all of whose members lie in the core lies in the core; the
rank of `≺^{M̲}` would then be a core ordinal at least every `β ∈ A`, against §6.3.

*Needs:* InfinitaryModelExistence §2.3; §§1.6, 5.3, 6.2–6.3.

**Checks.**

- No theory that is `Σ` on `L_{ω₁ᶜᵏ}`, in particular no computable infinitary sentence, has the
  well-orders as its models: each well-order type below `ω₁ᶜᵏ` would be a model, so it would
  have an ill-founded model.

### Examples

- For `α = ω₁ᶜᵏ`, §6.4 returns some `a` with `ω₁^a = ω₁ᶜᵏ`, such as a Gandy basis witness of
  §3.2.

### Dependencies

Layer 6 uses Layers 0–5 and InfinitaryModelExistence §2.3.

## Layer 7: Nadel's bound

### 7.1 Codes of structures and the back-and-forth levels

For a countable relational structure `M` in a language with a coding `κ`, and an injective
labelling `e : M → ZFSet.{0}`, define `tupleCode` and `structCode κ e`: the set of labels and, for
each relation symbol, its code with the set of codes of the tuples in the relation.

For `A` admissible with `structCode κ e ∈ A` and `ω ∈ A`, prove that `β ↦ E_β`, the set of pairs
of tuple codes related by Tau Ceti's `TauCeti.BFEquiv β`, is `Σ`-definable with values in `A`
for `β < o(A)`, by `Σ` recursion along the ordinals (§1.4): `E_0` is equality of atomic types,
`E_{β+1}` adds the back and forth clauses over the labels, and a limit level is the intersection.
The recursion handles all tuple lengths at once, since `E_{β+1}` on `n`-tuples uses `E_β` on
`(n+1)`-tuples; this needs `ω ∈ A`.

If `ω ∉ A`, then `A = V_ω`: ranks of elements of `A` lie in `A` (§1.4), so they are finite, and
`V_ω ⊆ A` by §0.2. A structure coded in `V_ω` is finite.

*Needs:* Tau Ceti `TauCeti.BFEquiv`, `TauCeti.BFEquiv.zero`; §§0.2, 1.4, 4.1.

**Checks.**

- For `(ℚ, <)` labelled by numerals, `E_0` is already the orbit relation on tuples of every
  length.

### 7.2 The tuple form

Prove (Barwise §VII.7; Nadel 1974): for `A` admissible and `M` countable with
`structCode κ e ∈ A`, tuples `a, b` with `BFEquiv β n a b` for every `β < o(A)` are automorphic.

Route, for `ω ∈ A`. Let `E_∞ = ⋂_{β < o(A)} E_β`. If `(ā, b̄) ∈ E_∞` and some `c` has no `d` with
`(āc, b̄d) ∈ E_∞`, `Σ` collection over the labels gives one `β* < o(A)` bounding the levels at
which each `d` fails, so `(ā, b̄) ∉ E_{β*+1}`, and `β* + 1 < o(A)` since `o(A)` is a limit. So
`E_∞` is a tuple back-and-forth system, and `TauCeti.IsTupleBFSystem.exists_equiv_comp_eq` gives
the automorphism. For `ω ∉ A`, `M` is finite and `TauCeti.bfEquiv_iff_exists_equiv_comp_eq` gives
the automorphism from the finite levels.

*Needs:* Tau Ceti `TauCeti.IsTupleBFSystem`, `TauCeti.IsTupleBFSystem.exists_equiv_comp_eq`,
`TauCeti.bfEquiv_iff_exists_equiv_comp_eq`; §§1.3, 7.1.

**Checks.**

- The levels must be taken jointly: in a Harrison order one element `x` has, for each
  `β < ω₁ᶜᵏ`, a non-automorphic `BFEquiv β` partner (HigherRecursionTheory §9.5).

### 7.3 The bound

Prove: `internalScottRank M ≤ ordinalOf A + 1` for `M` countable with `structCode κ e ∈ A`. By
§7.2, `o(A) ∈ orbitStable a` for every tuple `a`, so `orbitRank a ≤ o(A)`. At `A = L_{ω₁ᶜᵏ}`, with
§3.3 putting the code of a computable structure into `A`, this is HigherRecursionTheory §9.4.

*Needs:* Tau Ceti `TauCeti.internalScottRank`, `TauCeti.orbitStable`, `TauCeti.orbitRank`,
`TauCeti.orbitRank_le`, `TauCeti.mem_orbitStable_iff_of_countable`,
`TauCeti.internalScottRank_le_iff`, `TauCeti.internalScottRank_lt_omega0`; §§3.3, 7.2.

**Checks.**

- For `A = V_ω` the bound reads `internalScottRank M ≤ ω + 1`, and
  `TauCeti.internalScottRank_lt_omega0` gives the sharper finite bound.
- The Harrison order attains the bound at `A = L_{ω₁ᶜᵏ}` (HigherRecursionTheory §9.5).

### 7.4 Scott sentences in `L_A` and Nadel's bound relative to a real

For `A` admissible with `ω ∈ A`, a relational language with countably many symbols and an
admissible coding on `A` (`IsAdmissibleLanguage A κ`, §4.1), and `M` countable with
`structCode κ e ∈ A`, prove: if `internalScottRank M < o(A)`, then `M` has a Scott sentence with
code in `A`, a sentence `σ` such that a countable `N` satisfies `σ` iff `N ≅ M`. At
`A = L_{ω₁ᶜᵏ}` this corresponds to one direction of Nadel's theorem as stated by Montalbán,
Theorem VI.15 (a computable structure of computable Scott rank has a computable Scott sentence),
with HigherRecursionTheory §9.6 comparing the rank conventions.

The target is existential: Tau Ceti's `TauCeti.scottSentence M` need not have its code in `A`. Its
conjunctions are `iInfAlong` along `IndexCoding.ofEncodableWith (Encodable.ofCountable X)`, padded
with `⊤` at the indices the chosen encoding does not decode, so its code contains the code of `⊤`
exactly when that noncomputable encoding is not onto `ℕ`, a choice unrelated to `A`. Also prove
that the padding is neutral: `⋀ (u ∪ {⊤})` is equivalent to `⋀ u`, and `⋁ (u ∪ {⊥})` to `⋁ u`.

Route. `TauCeti.selfStabilizationOrdinal M ≤ internalScottRank M < o(A)`
(`TauCeti.selfStabilizationOrdinal_le_internalScottRank`). By `Σ` recursion on `β < o(A)` as in
§7.1, define set codes of the Scott formulas at level `β`, as functions of the tuple codes, with
conjunctions over all tuples coded by sets; the arities read off the `Δ₁` relation symbol relation
of `IsAdmissibleLanguage` give the atomic diagrams. These codes are values in `A`. Each is the code
of a sentence equivalent to the corresponding `TauCeti.scottSentenceAt M β`: they differ only by
padding, which is neutral, and equal codes give equivalent formulas (§4.1). At the
self-stabilization ordinal the sentence is equivalent to `TauCeti.scottSentence M`, so it is a
Scott sentence by `TauCeti.realize_scottSentence_iff`.

Also prove Nadel's bound relative to a real (Nadel, as stated in Marker, Theorem 11.17, where
`ω₁^M` is `ω₁^a`). A countable structure `M` for a relational language `L` is *coded by a real
`a ⊆ ω`* when `M` has universe `ℕ`, the relation symbols are numbered by an injection
`k : (Σ l, L.Relations l) → ℕ`, and `a` is the set of the numbers `⟨0, k R, l⟩` for `R` of arity
`l` and `⟨1, k R, ⌜x⌝⟩` for `M ⊨ R x`; here `⟨…⟩` is iterated `Nat.pair` and `⌜x⌝` the standard
code of a finite sequence of numbers. Marker codes the atomic diagram; the first part records the
language and the arities, which the atomic diagram omits for empty relations. Take
`κ.relCode R = natCode (k R)` and `e n = natCode n`, and prove:

- `structCode κ e ∈ L_{ω₁^a}[a]`. The structure `(L_ω[a], ∈, a ∩ L_ω[a])` is `(V_ω, ∈, a)`, over
  which the decoding `⌜x⌝ ↦ tupleCode x` is definable, so each `{tupleCode x | M ⊨ R x}` is
  definable from `k R`, uniformly, and lies in `L_{ω+1}[a]`. The set of its pairs with the codes
  `natCode (k R)`, read off the first part of `a`, and the pair of that set with `ω` lie in
  `L_{ω+n}[a]` for a fixed finite `n`, which is contained in `L_{ω₁^a}[a]` since `ω₁^a` is a limit
  above `ω`.
- `internalScottRank M ≤ ω₁^a + 1`, from §7.3 at `A = L_{ω₁^a}[a]`. It is admissible in `a` by
  §3.5, hence admissible by §0.4, its ordinal is `ω₁^a`, and it contains `structCode κ e` by the
  previous bullet.

*Needs:* Tau Ceti `TauCeti.scottSentence`, `TauCeti.scottSentenceAt`,
`TauCeti.realize_scottSentence_iff`, `TauCeti.selfStabilizationOrdinal`,
`TauCeti.selfStabilizationOrdinal_le_internalScottRank`,
`FirstOrder.Language.BoundedFormulaInf.iInfAlong`, `TauCeti.IndexCoding.ofEncodableWith`;
§§0.4, 1.4, 2.1, 2.3, 3.3, 3.5, 4.1, 7.1–7.3.

**Checks.**

- At `A = H(ω₁)` the hypothesis holds for every countable `M`, as `o(H(ω₁)) = ω₁`, recovering
  that every countable structure has a Scott sentence (`TauCeti.realize_scottSentence_iff`).
- `IsAdmissibleLanguage` is needed. Take `M = ℕ` and relation symbols `R_n`, all empty, with
  `R_n` of arity `1` or `2` according to a real `r` that is not hyperarithmetic, and code `R_n` by
  `n`. Then `structCode κ e` is the pair of `ω` and `{(n, ∅) | n ∈ ℕ}`, an element of
  `L_{ω₁ᶜᵏ}`, and all elements of `M` are automorphic, so its internal Scott rank is small. Every
  Scott sentence of `M` mentions every `R_n`, since making `R_n` nonempty gives a structure not
  isomorphic to `M`, and each occurrence of `R_n` in a code records its arity as the number of
  argument pairs. The set of `n` with an occurrence of arity `1` is then `Δ₁` in the code, so a
  code in `L_{ω₁ᶜᵏ}` would put `r` in `L_{ω₁ᶜᵏ}`, making it hyperarithmetic (§3.3).
- Padding changes codes: a conjunction of `⊥` along a coding of `Unit` into `ℕ` has a code
  different from that of the constant `ℕ`-indexed conjunction of `⊥`. Proved in
  `Suggested.lean` (`code_iInfAlong_unit_ne`).

### Examples

- `(ℚ, <)` and the random graph have internal Scott rank `1`, since tuples of the same atomic
  type are automorphic, and Scott sentences coded in every admissible `A` with `ω ∈ A` that
  contains their codes.

### Dependencies

Layer 7 uses Layers 0–1, 4 and §§2.1, 2.3, 3.3, 3.5.

## Scope and ownership

This roadmap owns Kripke–Platek set theory over pure sets and over sets with one predicate,
admissible sets and ordinals, `Σ` reflection and recursion, the well-founded core and truncation,
the constructible hierarchy with absoluteness and condensation, the identification of `ω₁ᶜᵏ`,
`HYP` and Spector–Gandy with their admissible forms, relative to a real, the set coding of
`L_{ω₁ω}`, the infinitary deductive calculi with Karp completeness, Barwise completeness and
compactness, Jensen's solid models of prescribed height with Sacks's theorem and admissible
boundedness, and Nadel's bound with Scott sentences in admissible fragments.

Other roadmaps name this material as outside their own scope: CountableStructureSpaces (Out of
scope for this roadmap), InfinitaryModelExistence (Out of scope: the infinitary Hilbert calculus,
its completeness, admissible fragments, Barwise compactness and Nadel's bound), HanfNumbers (Out of
scope), CountableModelCounting (Scope and ownership), ComputabilityTheory (Scope and ownership:
admissible recursion theory) and HigherRecursionTheory (Scope and ownership).

Outside this roadmap:

- admissible sets with urelements (`KPU`), `HYP_M` over a structure, the admissible cover,
  recursively saturated and resplendent structures and the Barwise–Schlipf theorem;
- forcing over admissible sets, which Forcing also names as outside its scope, and realizing
  infinite sequences of admissible ordinals as `ω₁^a`;
- interpolation for `L_{ω₁ω}` and its admissible fragments (InfinitaryModelExistence);
- the converse of §7.4, that a Scott sentence coded in `A` bounds the internal Scott rank below
  `o(A)`;
- `α`-recursion, `E`-recursion, `Σ`-admissibility of uncountable structures, and fine structure
  beyond condensation;
- the syntax of uncountable admissible fragments: §§4.5 and 5.2 recognize formula codes for
  countable `A`, and an uncountable `A` would need a set-indexed syntax or a further argument;
- the lightface pointclasses, notations and the effective Nadel bound (HigherRecursionTheory),
  the forcing relation and generic extensions (Forcing), and the sets `H_κ` and the Mostowski
  collapse (TransitiveModelsAndAbsoluteness). This roadmap keeps the statements that `H(κ)` is
  admissible with `o(H(κ)) = κ`, the well-founded core and truncation.

## Exact supplier contracts

### From Mathlib

- `ZFSet`, `ZFSet.IsTransitive`, `ZFSet.IsTransitive.subset_of_mem`, `ZFSet.mem_wf`, `ZFSet.pair`,
  `ZFSet.range`, `ZFSet.sep`, `ZFSet.powerset`, `ZFSet.iUnion`, `ZFSet.sUnion`, `ZFSet.rank`,
  `ZFSet.vonNeumann`, `ZFSet.card`;
- `Ordinal.toZFSet`, `Ordinal.limitRecOn`, `Ordinal.omega0`, `Ordinal.card`, `Ordinal.ToType`,
  `Cardinal.IsRegular`, `Cardinal.aleph0`;
- `WellFounded.fix`, `Acc`, `Acc.rec`, `Small`, `Set.Countable`, `Function.Injective.countable`;
- `FirstOrder.Language.sum`, `FirstOrder.Language.LHom.sumInl`,
  `FirstOrder.Language.LHom.onSentence`, `FirstOrder.Language.constantsOn`,
  `FirstOrder.Language.withConstants`, `FirstOrder.Language.Formula.iAlls`,
  `FirstOrder.Language.Formula.relabel`, `FirstOrder.Language.ElementarySubstructure`,
  `FirstOrder.Language.exists_elementarySubstructure_card_eq`, `FirstOrder.Language.Equiv`,
  `FirstOrder.Language.IsRelational`.

### From Tau Ceti

- set theory: `FirstOrder.Language.set`, `ZFSet.instStructureCoe`,
  `FirstOrder.Language.set.extensionality`, `FirstOrder.Language.set.emptySet`,
  `FirstOrder.Language.set.pairing`, `FirstOrder.Language.set.union`,
  `FirstOrder.Language.set.infinity`, `FirstOrder.Language.set.foundation`,
  `FirstOrder.Language.set.separation`, `FirstOrder.Language.set.powerSet`,
  `FirstOrder.Language.Theory.zf`;
- bounded formulas: `FirstOrder.Language.BoundedFormula.IsDeltaZero`,
  `FirstOrder.Language.BoundedFormula.allMem`, `FirstOrder.Language.BoundedFormula.exMem`,
  `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp`,
  `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`;
- infinitary logic: `FirstOrder.Language.BoundedFormulaω`, `FirstOrder.Language.Sentenceω`,
  `FirstOrder.Language.Theoryω`, `FirstOrder.Language.Theoryω.Model`,
  `FirstOrder.Language.Theoryω.Entails`, `FirstOrder.Language.Theoryω.IsSatisfiable`,
  `FirstOrder.Language.BoundedFormulaInf.substBounds`,
  `FirstOrder.Language.BoundedFormulaInf.setSymbSublang`, `FirstOrder.Language.Fragment`,
  `FirstOrder.Language.Fragment.instances`;
- model existence: `FirstOrder.Language.ConsistencyProperty`,
  `FirstOrder.Language.ConsistencyProperty.model_existence`,
  `FirstOrder.Language.ConsistencyProperty.model_existence_omitting`;
- back and forth and Scott rank: `TauCeti.BFEquiv`, `TauCeti.BFEquiv.zero`,
  `TauCeti.IsTupleBFSystem`, `TauCeti.IsTupleBFSystem.exists_equiv_comp_eq`,
  `TauCeti.bfEquiv_iff_exists_equiv_comp_eq`, `TauCeti.orbitStable`, `TauCeti.orbitRank`,
  `TauCeti.orbitRank_le`, `TauCeti.mem_orbitStable_iff_of_countable`,
  `TauCeti.internalScottRank`, `TauCeti.internalScottRank_le_iff`,
  `TauCeti.internalScottRank_lt_omega0`, `TauCeti.selfStabilizationOrdinal`,
  `TauCeti.selfStabilizationOrdinal_le_internalScottRank`, `TauCeti.scottSentence`,
  `TauCeti.scottSentenceAt`, `TauCeti.realize_scottSentence_iff`.

### From HigherRecursionTheory

- §1.2 (`Σ¹₁`, `Π¹₁`, `Δ¹₁` with Baire-space witnesses), §1.3 (Kleene normal form), §2.1 (`O`),
  §2.2 (the c.e. relation `<*`), §2.3 (effective transfinite recursion), §2.4 (`ω₁ᶜᵏ` and `ω₁^Y`,
  with the computable well-orders and the ranks of computable well-founded trees), §2.6 (`O` is
  not `Σ¹₁`), §§3.1–3.2 (the hierarchy `H_a`), §4.2 (`Σ¹₁` bounding), §§5.1–5.2 (Kleene's
  theorem), §5.3 (relativization), §6.1 (Spector–Gandy), §6.3 (the Gandy basis theorem), §8.4
  (the results relativized to a real), §9.1 (computable infinitary formulas), §9.3
  (Barwise–Kreisel), §§9.4–9.5 (the effective Nadel bound and the Harrison order attaining it),
  §9.6 (comparison of rank conventions). Notations, `O^Y`, `H^Y_a` and `HYP(Y)` are stated there
  for an oracle; the supremum form of `ω₁^Y` and Kleene normal form relative to a real are targets
  of §3.1 here.
- `Suggested.lean` defines `omega1CKRel`, `omega1CK`, `IsSigma11`, `IsDelta11` with these
  meanings, since it cannot import HigherRecursionTheory.

### From InfinitaryModelExistence

- §2.3, downward Löwenheim–Skolem for fragments of `L_{ω₁ω}`.

### From TransitiveModelsAndAbsoluteness

- §0.4: `ZFSet.hereditarilyLT κ`, written `H_κ` there and `H(κ)` here, with
  `x ∈ H_κ ↔ card (transitiveClosure x) < κ`, transitivity, `β.toZFSet ∈ H_κ ↔ β < κ.ord`, and,
  for regular `κ`, `x ∈ H_κ` exactly when `x ⊆ H_κ` and `card x < κ` (§0.2).
- §1.2: `Σ_n`-elementary maps, for the Lévy `Σ₁`-elementarity of condensation (§2.4).
- §2.3: pairing, union and collection for every relation in `H_κ`, for regular uncountable `κ`
  (§0.2).
- §4.1: the collapsing map `collapse r` of a set-like well-founded relation, its membership law
  and uniqueness, and, for an extensional relation, its injectivity, with range a transitive set
  when the type is `Small.{u}` (§§1.6, 2.4).

## References

| Section | Source |
|---|---|
| §0.1 `KP` | Jensen Ch. 1 (p. 12); Marks Def. 5.1 (p. 44); Barwise §I.2 (for `KPU`) |
| §§0.2–0.3 admissible sets, `V_ω`, `H(κ)` | Barwise §§II.1–II.3 |
| §§1.1–1.3 `Σ` formulas, persistence, reflection | Barwise §§I.4, I.8 |
| §1.4 `Σ` recursion | Barwise §§I.6, V.3 |
| §1.6 core and truncation | Barwise §II.8; Jensen Ch. 1, Lemma 21 and note (pp. 16–17) |
| §2.3 absoluteness of `L` | Barwise §II.6; Marks Ex. 5.4 |
| §2.4 condensation | Devlin Ch. II, §5 |
| §3.1 `ω₁^a`, normal form relative to a real | HigherRecursionTheory §§1.2–1.3, 2.4, relativized |
| §3.2 least admissible | Marks Lemma 5.2 (p. 44), Cor. 5.3, Thm 5.9, Exs. 5.7–5.8 (p. 45) |
| §3.4 Spector–Gandy | Marks Thm 5.11 (p. 46) |
| §3.5 relativization | Marker Def. 9.37 and footnote (p. 120) |
| §4.1 admissible languages | Barwise §III.1; Jensen Ch. 2 (p. 22), Cor. 8 (p. 24) |
| §§4.3–4.4 calculus, Karp | Barwise §III.4 |
| §4.5 internal calculus | Jensen Ch. 2 (pp. 19–22) |
| §5.2 completeness | Jensen Ch. 2, Thm 7 (pp. 23–24), Lemmas 1–3 (pp. 21–22); Barwise §III.5 |
| §5.3 Barwise compactness | Jensen Ch. 2, Cor. 8 (p. 24); Barwise §III.5 |
| §5.4 Barwise–Kreisel | Montalbán Thm VI.22, Cor. VI.23 (pp. 102–103); Marker Cor. 11.9 (p. 137) |
| §6.1 solid models | Jensen Ch. 1, §1.2 (p. 16) |
| §6.2 `ZF⁻`, names | Jensen Ch. 0 (p. 1); Ch. 2 (pp. 19, 24), Lemma 9 (p. 24) |
| §6.3 prescribed height | Jensen Ch. 2, Lemma 11 (pp. 24–26) |
| §6.4 Sacks's theorem | Jensen Ch. 2, Lemma 10 (pp. 24–25); Sacks 1976 |
| §6.5 boundedness | Barwise §III.7 |
| §§7.2–7.3 Nadel's bound | Barwise §VII.7; Nadel 1974 |
| §7.4 Scott sentences, relative Nadel bound | Montalbán Thm VI.15; Marker Thm 11.17 (p. 142) |

- J. Barwise, *Admissible Sets and Structures*, Perspectives in Mathematical Logic, Springer,
  1975.
- K. J. Devlin, *Constructibility*, Perspectives in Mathematical Logic, Springer, 1984.
- R. B. Jensen, *Subcomplete Forcing and L-Forcing*, lectures at the National University of
  Singapore, World Scientific book manuscript of 2012-07-21, Chapters 0–2, cited by printed page;
  <https://www.math.uni-bonn.de/~raesch/jensen/jensen/pdf/Singapore_Lectures_final_version.pdf>.
- D. Marker, *Lectures on Infinitary Model Theory*, Math 512 lecture notes, University of
  Illinois at Chicago, Fall 2013.
- A. Marks, *Effective descriptive set theory* (lecture notes, 2024-08-21), section 5.
- A. Montalbán, *Computable Structure Theory: Beyond the Arithmetic* (draft, 2025-04-22).
- M. Nadel, "Scott sentences and admissible sets", *Annals of Mathematical Logic* 7 (1974),
  267–294.
- G. E. Sacks, "Countable admissible ordinals and hyperdegrees", *Advances in Mathematics* 20
  (1976), 213–262.
