# Roadmap: Gödel's constructible universe

**Summary.** The constructible universe `L` is the union of Gödel's hierarchy `L_α`: start from
the empty set, at each successor step take the subsets of the previous level that are first-order
definable over it with parameters, and take unions at limits. This roadmap develops `L` as a class
of sets: its levels, its place among the inner models, its canonical well-order, and the
condensation arguments that compute its power sets.

The headline theorems are these.

- **`L` is an inner model.** `L` is a transitive class containing every ordinal and satisfying
  ZF, and the levels `L_β` that are elementary substructures of `L` form a closed unbounded class
  of ordinals.
- **Absoluteness and minimality.** The hierarchy is computed correctly in every transitive class
  satisfying Kripke–Platek set theory: such a class `M` contains `L_α` for each of its ordinals
  `α`, and the sets that `M` believes constructible are exactly the members of these `L_α`. So
  `L` is contained in every inner model, and there is a sentence of set theory, the *axiom of
  constructibility* `V = L`, that holds in a transitive set satisfying KP exactly when the set is
  a level `L_α`, and in an inner model exactly when the model is `L`. It holds in `L`.
- **Choice.** `L` has a well-order, definable uniformly over its limit levels, in which every set
  has a set of predecessors. So `L` satisfies ZFC, and every level `L_α` with `α` infinite is in
  bijection with `α` by a function in `L`.
- **The generalized continuum hypothesis.** Every constructible subset of an infinite ordinal `α`
  lies in `L_{|α|⁺}`. The same argument run inside `L` shows that for every infinite cardinal `κ`
  of `L`, `L` contains a bijection between its set of subsets of `κ` and the next cardinal of
  `L`. So `L` satisfies GCH, and if every set is constructible then `2^κ = κ⁺` for every infinite
  cardinal `κ`.
- **Diamond.** If every set is constructible, then for every regular uncountable `κ` and every
  stationary `S ⊆ κ` there are sets `A_α ⊆ α` for `α ∈ S` such that for every `X ⊆ κ` the set
  of `α ∈ S` with `X ∩ α = A_α` is stationary (Jensen).
- **Scott's theorem.** If there is a measurable cardinal, then some set is not constructible.

The AdmissibleSets roadmap supplies the definability operator `Def`, the levels `L_α`, their
transitivity and ordinals, the admissibility of regular uncountable cardinals, the `Δ₁`
definition of `L_α` in Kripke–Platek set theory and Gödel's condensation lemma for
`Σ₁`-elementary substructures of limit levels. TransitiveModelsAndAbsoluteness supplies transitive
classes as structures, inner models, reflection for a continuous hierarchy and recursion inside
transitive models of ZF.
MeasurableCardinalsAndUltrapowers supplies the ultrapower of the universe by a measure. This
roadmap feeds FineStructureOfL, which refines `L_α` into Jensen's hierarchy `J_α`, and
ZeroSharpAndTheCoveringLemma, which studies how far `V` can be from `L`.

Layer 0 proves the basic properties of `Def` and of the levels and defines the class `L`. Layer 1
proves that `L` is an inner model, that the hierarchy is absolute, and that `L` is the least inner
model satisfying `V = L`. Layer 2 builds the canonical well-order and proves `L ⊨ ZFC`. Layer 3
uses condensation to bound the constructible subsets of a cardinal and proves GCH in `L`, and
diamond under `V = L`. Layer 4 proves Scott's theorem.

## Conventions

- **Universe.** Everything is stated for an arbitrary universe `u`: sets are `ZFSet.{u}`,
  ordinals `Ordinal.{u}` and cardinals `Cardinal.{u}`. The suppliers are used at the same `u`:
  TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers are stated for every
  universe, and so are Layers 0–2 of AdmissibleSets, which supply the hierarchy.
- **The hierarchy.** `Def X` is the pure form `definableSubsets X` of AdmissibleSets' `Def(X, a)`
  (its §2.1, in the form of its prototype): the subsets of `X` definable over `(X, ∈)` by a
  first-order formula of `FirstOrder.Language.set` with parameters from `X`. `L_α` is
  AdmissibleSets' `constructible α = L_α[∅]`, defined by `Ordinal.limitRecOn` with `L_0 = ∅`,
  `L_{α+1} = Def (L_α)` and unions at limits. The prototype restates both definitions under the
  AdmissibleSets names.
- **The class.** `L` is the class `constructibleUniverse = {x | ∃ α, x ∈ L_α}`, a
  `Set ZFSet.{u}`, with the structure of TransitiveModelsAndAbsoluteness §0.1. A set is
  *constructible* when it is a member of `L`. "In `L`", for cardinals and successor cardinals,
  means the relative predicate `IsCardinalIn constructibleUniverse` of
  TransitiveModelsAndAbsoluteness §0.2, and
  `constructibleSucc κ` is the least ordinal above `κ` that is a cardinal in `L`. The prototype
  restates `ZFClass.IsTransitive`, the structure on a class, `IsCardinalIn` and `IsInnerModel` of
  TransitiveModelsAndAbsoluteness and `IsMeasurable` of MeasurableCardinalsAndUltrapowers under
  their names.
- **`V = L` as a hypothesis.** A theorem that assumes `V = L` takes the hypothesis
  `∀ x : ZFSet.{u}, x ∈ constructibleUniverse`. The *sentence* `V = L` of §1.4 is a different
  object, a `Language.set.Sentence` evaluated in a structure.
- **Internal and external statements.** Theorems about `L` that hold whether or not `V = L` are
  stated with the relative predicates and with functions that are members of `L`, so that they say
  what `L` satisfies. Their consequences for `V` under the hypothesis `V = L` use Mathlib's
  cardinals.
- **Functions as sets.** A function that is a set is coded by its graph, with Mathlib's
  `ZFSet.IsFunc` and Tau Ceti's `ZFSet.IsInjFunc` and `ZFSet.IsSurjFunc`.
- **Locators.** Jech is cited by chapter and Kanamori–Magidor by section.

## Layer 0: the constructible hierarchy

### 0.1 Definable subsets

Prove, for every set `X`:

- `Def X ⊆ P(X)`; if `X` is finite then `Def X = P(X)`;
- `X ∈ Def X`, and every finite subset of `X` is in `Def X`;
- if `X` is transitive then `X ⊆ Def X` and `Def X` is transitive;
- if `X` is infinite then `|Def X| = |X|`, and if `X` is finite then `|Def X| = 2^|X|`;
- `Def X` is AdmissibleSets' `Def(X, ∅)`: a `set⁺` formula whose predicate is read as empty is
  equivalent over every structure to the formula of set theory obtained by replacing each atomic
  predicate formula by falsity.

Route for the cardinality: `Def X` is the image of the countable set of formulas times the finite
tuples of `X`.

*Needs:* Mathlib `ZFSet.powerset`, `ZFSet.card`; AdmissibleSets §§0.4, 2.1.

**Checks.**

- `Def ∅ = {∅}` and `Def {∅} = {∅, {∅}}`.
- `Def ω ≠ P(ω)`: `Def ω` is countable.

### 0.2 The levels

AdmissibleSets §2.1 proves that the levels increase with `α` and that `L_ω = V_ω`. Prove, for
every ordinal `α`:

- `L_α ∈ L_{α+1}`, `L_α ∉ L_α`, and `rank x < α` for every `x ∈ L_α`;
- `α.toZFSet ∈ L_{α+1}`, and `rank (L_α) = α`;
- `L_n = V_n` for every natural number `n`;
- `|L_α| = |α|` for every infinite `α`, and `L_α` is countable for every countable `α`;
- `L_α ⊆ V_α`, with strict inclusion for `ω < α ≤ ω₁`.

*Needs:* Mathlib `ZFSet.rank`, `ZFSet.vonNeumann`, `Ordinal.card`; AdmissibleSets §2.1; §0.1.

**Checks.**

- Some subset of `ω` is not in `L_{ω+1}`, so `L_{ω+1} ≠ V_{ω+1}`: `L_{ω+1}` is countable and
  `P(ω)` is not.

### 0.3 The class `L`

Define `constructibleUniverse : Set ZFSet.{u}` as `{x | ∃ α, x ∈ constructible α}` and the
*constructible rank* `constructibleRank x`, the least `α` with `x ∈ L_{α+1}`. Prove:

- `constructibleUniverse` is a transitive class containing `α.toZFSet` for every ordinal `α`;
- `x ∈ L_{α}` exactly when `x ∈ constructibleUniverse` and `constructibleRank x < α`;
- every finite subset of `L` and every pair of members of `L` is in `L`, and `L` is closed under
  `ZFSet.sUnion`, `ZFSet.prod` and the formation of ordered pairs;
- every subset of `L` that is a set is included in some `L_α`, and every set of ordinals is
  included in some `L_α`.

*Needs:* Mathlib `ZFSet.sUnion`, `ZFSet.prod`, `Ordinal.bddAbove_of_small`;
TransitiveModelsAndAbsoluteness §0.1; §§0.1–0.2.

**Checks.**

- `constructibleRank (α.toZFSet) = α` and `constructibleRank (L_α) = α`.

### Dependencies

Layer 0 uses AdmissibleSets §2.1 and TransitiveModelsAndAbsoluteness §0.1.

## Layer 1: `L` as an inner model

### 1.1 Reflection for `L`

Prove that the set of ordinals `β` such that the inclusion of `L_β` in `L` is an elementary
embedding is closed and unbounded, and that its members above `ω` are limit ordinals.

Route. The family `α ↦ L_α` is monotone and continuous (AdmissibleSets §2.1), so
TransitiveModelsAndAbsoluteness §3.1 applies.

*Needs:* Mathlib `IsClub`; TransitiveModelsAndAbsoluteness §3.1; AdmissibleSets §2.1; §0.3.

### 1.2 `L` is an inner model

Prove that `L` satisfies `Theory.zf` and `KP.theory`, and that it is an inner model in the sense
of TransitiveModelsAndAbsoluteness §2.4. Prove that for every `β > ω` at which `L_β` is an
elementary substructure of `L` (§1.1), `L_β` is admissible.

Route. Admissibility of `L_β`: it is transitive, contains `∅`, and satisfies every sentence of
`KP.theory` that `L` satisfies. Use the criteria of TransitiveModelsAndAbsoluteness §2.1. Pairing,
Union, Power Set and Infinity follow from §0.3: a subset of `L` is included in some `L_α`, so `L_α`
is a witness. Separation: given `x ∈ L_α` and parameters, choose `β > α` with `L_β ≺ L` (§1.1, whose
proof does not use this section); the set defined in `L` is defined over `L_β` by the same formula,
so it is in `Def (L_β)`. Replacement: the values of a function on `x ∈ L` lie in some `L_γ` by §0.3.
Foundation holds in every transitive class. Collection in `KP.theory` is derived the same way as
Replacement.

*Needs:* TransitiveModelsAndAbsoluteness §§2.1, 2.4; AdmissibleSets §§0.1–0.2; §§0.3, 1.1.

**Checks.**

- `L_ω` is admissible and is not an elementary substructure of `L`: `L` satisfies the axiom of
  infinity and `L_ω` does not.

### 1.3 Absoluteness of the hierarchy

Prove that a transitive class satisfying `Theory.zf` satisfies `KP.theory`: Collection follows
from Replacement applied to the least rank of a witness, with the rank and the sets `V_α ∩ M` of
TransitiveModelsAndAbsoluteness §1.4.

Let `M` be a transitive class with `∅ ∈ M` satisfying `KP.theory`. Prove:

- for every ordinal `α` with `α.toZFSet ∈ M`, `L_α ∈ M`;
- the formula `y = L_α` of AdmissibleSets §2.3 holds in `M` at `(y, α.toZFSet)` exactly when
  `y = L_α`;
- the class of the `x ∈ M` that `M` believes constructible, meaning that `M` satisfies
  `∃ α y, y = L_α ∧ x ∈ y` at `x`, is `⋃ {L_α | α.toZFSet ∈ M}`.

For a transitive set `A` with `∅ ∈ A` satisfying `KP.theory` the last class is `L_{ordinalOf A}`
(AdmissibleSets §2.3). Prove the class form: if `M` satisfies `Theory.zf` and contains every
ordinal then `L ⊆ M`.

Route. "`y = L_α`" is `Δ₁` in `KP` (AdmissibleSets §2.3), and `KP` proves by `Σ` recursion that
`L_α` exists for every ordinal `α` (AdmissibleSets §1.4). So `M` contains a `y` it believes to be
`L_α`. The `Σ` form `φ` of the formula is true at `(y, α.toZFSet)` in `M`, so by `Σ` reflection
in `M` (AdmissibleSets §1.3) some `a ∈ M` has `M ⊨ φ^(a)[y, α.toZFSet]`, where `φ^(a)` is the
`Δ₀` formula of AdmissibleSets §1.1. Choose a regular uncountable `κ` with `a, y, α.toZFSet ∈ H(κ)`.
By the absoluteness of `Δ₀` formulas for transitive classes (TransitiveModelsAndAbsoluteness
§0.1), `φ^(a)` holds at `(y, α.toZFSet)` in `H(κ)`, and so does `φ`, which it implies
(AdmissibleSets §1.1). `H(κ)` is admissible (AdmissibleSets §0.2) and the formula has its true
meaning in it (AdmissibleSets §2.3), so `y = L_α`.

*Needs:* AdmissibleSets §§0.2, 1.1, 1.3, 1.4, 2.3; TransitiveModelsAndAbsoluteness §§0.1, 1.4, 2.4;
§§0.3, 1.2.

**Checks.**

- For the admissible set `H(ℵ₁)` of AdmissibleSets §0.2 the sets it believes constructible are
  exactly the members of `L_{ω₁}`.

### 1.4 The axiom of constructibility and minimality

Prove that there is a sentence `σ` of `FirstOrder.Language.set` such that:

- for every transitive set `A` with `∅ ∈ A` satisfying `KP.theory`, `A ⊨ σ` exactly when
  `A = L_{ordinalOf A}`;
- for every inner model `M`, `M ⊨ σ` exactly when `M = L`;
- `L ⊨ σ`.

Fix such a sentence, the *axiom of constructibility* `V = L`, by the formula of AdmissibleSets
§2.3: `∀ x, ∃ α y, y = L_α ∧ x ∈ y`. Prove that `L` is the least inner model: it is an inner model
(§1.2) and is included in every inner model (§1.3). Prove that `L_α ⊨ V = L` for every `α` such
that `L_α` is admissible.

*Needs:* AdmissibleSets §2.3; TransitiveModelsAndAbsoluteness §2.4; §§1.2–1.3.

**Checks.**

- If `κ` is inaccessible then `V_κ ⊨ V = L` exactly when `V_κ = L_κ`.

### 1.5 Uniform definability over limit levels

The levels `L_δ` with `δ > ω` a limit ordinal need not be admissible, and §2.1 needs the
hierarchy to be definable over each of them by one formula. Prove that there are:

- a formula `Λ(y, γ)` such that for every limit ordinal `δ > ω`, every `γ < δ` and every
  `y ∈ L_δ`, `L_δ ⊨ Λ[y, γ.toZFSet]` exactly when `y = L_γ`;
- a formula `Sat(X, n, s)` such that for every limit ordinal `δ > ω`, every `X ∈ L_δ`, every
  formula of set theory with code `n` (the codes of AdmissibleSets §2.3) and every finite
  assignment `s ∈ L_δ` into `X`, `L_δ ⊨ Sat[X, n, s]` exactly when `(X, ∈)` satisfies the formula
  at `s`;
- both formulas are `Σ₁`, and `Λ` also defines `y = L_γ` in every transitive class satisfying
  `KP.theory` (§1.3).

Route (Jech, Chapter 13). `L_δ` is closed under the Gödel operations of AdmissibleSets §2.3, since
`Def(L_γ)` contains each finite combination of elements of `L_γ`. Satisfaction for a set
`X ∈ L_δ` is obtained from `X` by a recursion of length `ω`, and `⟨L_ξ | ξ ≤ γ⟩` by a recursion of
length `γ + 1`; by induction on `γ < δ`, each stage of both recursions belongs to `L_δ`, and the
formulas say that a function in `L_δ` follows the recursion.

*Needs:* AdmissibleSets §2.3; §§0.1–0.3, 1.3.

### Dependencies

Layer 1 uses Layer 0, AdmissibleSets §§0.1–0.2, 1.1, 1.3–1.4, 2.1, 2.3 and
TransitiveModelsAndAbsoluteness §§0.1, 1.4, 2.1, 2.4, 3.1.

## Layer 2: the canonical well-order

### 2.1 The well-order `<_L`

Define the canonical well-order `<_L` of `L` (Jech, Chapter 13) by recursion on the level:
`x <_L y` when `constructibleRank x < constructibleRank y`, or both have rank `α` and
the least defining pair of `x` over `L_α` precedes that of `y`. A *defining pair* of
`x ∈ Def (L_α)` is an element `(k, φ)` of `Σ k, Language.set.Formula (Fin 1 ⊕ Fin k)` with a
tuple `p : Fin k → L_α` such that `x = {z ∈ L_α | L_α ⊨ φ[z, p]}`. Defining pairs are ordered
first by the formula, through its code in `V_ω` of AdmissibleSets §2.3 followed by Ackermann's
bijection `V_ω ≃ ℕ`, and then, for one formula, by the tuples `p` lexicographically from the last
entry by `<_L` restricted to `L_α`. Prove:

- `<_L` restricted to `L` is a well-order, and `constructibleRank x < constructibleRank y`
  implies `x <_L y`;
- for every `y ∈ L` the class `{x ∈ L | x <_L y}` is a set, included in
  `L_{constructibleRank y + 1}`, and a member of `L`;
- for every `α`, the set `{(x, y) ∈ L_α × L_α | x <_L y}` is a member of `L`;
- **uniform definability**: there is a formula `ψ` with two free variables such that for every
  limit ordinal `δ > ω` and all `x, y ∈ L_δ`, `L_δ ⊨ ψ[x, y]` exactly when `x <_L y`;
- for every infinite cardinal `κ`, the order type of `<_L` on `L_{κ.ord}` is `κ.ord`.

Route for uniform definability: the map `α ↦ <_L ∩ L_α²` is defined, over each `L_δ` with
`δ > ω` limit, by a recursion along `Λ` whose steps use `Sat` (§1.5); the Ackermann order on
`V_ω` is `Δ₀` over `L_δ` in the parameter `V_ω = L_ω`.

*Needs:* Mathlib `IsWellOrder`; AdmissibleSets §2.3; §§0.2–0.3, 1.5.

**Checks.**

- On ordinals, `<_L` is the usual order: `α.toZFSet <_L β.toZFSet` exactly when `α < β`.

### 2.2 Choice in `L`

Prove that `L` satisfies `Theory.zfc`. Prove that for every infinite ordinal `α` there is a
function in `L` from `α.toZFSet` onto `L_α`, and that every set in `L` is the range of a function
in `L` whose domain is an ordinal.

Route. A family `F ∈ L` of nonempty disjoint sets has the selector that picks the `<_L`-least member
of each, which is in `L` because `<_L` restricted to a level containing `⋃ F` is in `L` (§2.1) and
`L` satisfies Separation (§1.2). The function onto `L_α`: `Def X` computed in `L` is the true
`Def X`, since satisfaction for sets is `Δ₁` (AdmissibleSets §2.3), and inside `L` it is the image
of `ω × X^{<ω}` under the map sending a defining pair to the set it defines. So `L` believes
`|Def X| ≤ |X|` for infinite `X`, and induction on `α` inside `L` gives a function in `L` from `α`
onto `L_α`.
The last clause is TransitiveModelsAndAbsoluteness §2.4 for `L`.

*Needs:* TransitiveModelsAndAbsoluteness §§1.4, 2.1, 2.4; AdmissibleSets §2.3; §§1.2, 2.1.

### Dependencies

Layer 2 uses Layers 0–1, AdmissibleSets §2.3 and TransitiveModelsAndAbsoluteness §§1.4, 2.1, 2.4.

## Layer 3: condensation and the power sets of `L`

### 3.1 Skolem hulls in `L`

For a limit ordinal `δ > ω` and `Y ⊆ L_δ`, the *Skolem hull* `Hull_δ(Y)` is the set of the
`x ∈ L_δ` that are the `<_L`-least `x` with `L_δ ⊨ φ[x, p]` for some formula `φ` and some finite
tuple `p` from `Y`. Prove:

- `Y ⊆ Hull_δ(Y)`, and `(Hull_δ(Y), ∈)` is an elementary substructure of `(L_δ, ∈)`;
- `|Hull_δ(Y)| ≤ max |Y| ℵ₀`;
- `Hull_δ(Y)` is monotone in `Y`, and the hull of the union of a chain of sets is the union of
  their hulls;
- **in `L`**: if `Y ∈ L` and some function in `L` maps the ordinal `κ ≥ ω` onto `Y`, then
  `Hull_δ(Y) ∈ L` and some function in `L` maps `κ` onto `Hull_δ(Y)`.

Prove the **condensation lemma in the form used below**: if `δ > ω` is a limit and `X` is an
elementary substructure of `L_δ`, then the transitive collapse `π_X` of `X`
(TransitiveModelsAndAbsoluteness §4.2) maps `X` onto `L_γ` for some `γ ≤ δ`, and is the identity on
every transitive subset of `X`. The collapse in AdmissibleSets §2.4 is that of
TransitiveModelsAndAbsoluteness §4.1, which agrees with `π_X` (§4.2 there).

Route. The hull is elementary by the Tarski–Vaught test, using the uniform definability of `<_L`
(§2.1). It is computed in `L` from `L_δ` and `<_L ∩ L_δ²`, which are in `L`, by a recursion that
is absolute for `L` (TransitiveModelsAndAbsoluteness §1.4). Condensation is AdmissibleSets §2.4,
with the identity on transitive subsets from TransitiveModelsAndAbsoluteness §4.2.

*Needs:* Mathlib `FirstOrder.Language.Embedding.isElementary_of_exists`; AdmissibleSets §2.4;
TransitiveModelsAndAbsoluteness §§1.4, 4.1–4.2; §§1.2, 2.1–2.2.

**Checks.**

- `Hull_δ(∅)` is countable and is the set of elements of `L_δ` definable over `L_δ` without
  parameters.

### 3.2 Constructible subsets of a cardinal

Prove:

- for every infinite ordinal `α`, every constructible subset of `α.toZFSet` is a member of
  `L_{(|α|⁺).ord}`, where `|α|⁺` is the successor cardinal of `α.card` in `Cardinal.{u}`;
- **in `L`**: for every infinite ordinal `κ` that is a cardinal in `L`, every constructible subset
  of `κ.toZFSet` is a member of `L_{constructibleSucc κ}`.

Route. Let `x ⊆ α` be in `L`, with `α = κ` in the second statement. Choose `δ` above both `α`
and `constructibleRank x` with `L_δ ≺ L` (§1.1), and let `X = Hull_δ(α ∪ {x})`. By §3.1 the
collapse of `X` is some `L_γ` and fixes `x` and every ordinal below `α`, so `x ∈ L_γ`. For the
first statement, `|γ| ≤ |X| ≤ |α|`. For the second, the
hull and its collapse are in `L` together with a function from `κ` onto `X` (§3.1,
TransitiveModelsAndAbsoluteness §1.4), so `γ` has a function in `L` from `κ` onto it, and
`γ < constructibleSucc κ`.

*Needs:* Mathlib `Order.succ`, `Cardinal.ord`; TransitiveModelsAndAbsoluteness §§0.2, 1.4; §§1.1,
3.1.

**Checks.**

- Every constructible subset of `ω` is in `L_{ω₁}`, so the constructible reals are at most
  `ℵ₁` many.

### 3.3 The generalized continuum hypothesis in `L`

Prove:

- **in `L`**: for every infinite ordinal `κ` that is a cardinal in `L`, the set of the
  constructible subsets of `κ.toZFSet` is a member of `L`, and some function in `L` is a bijection
  from it onto `(constructibleSucc κ).toZFSet`;
- if `∀ x, x ∈ constructibleUniverse`, then `2 ^ κ = Order.succ κ` for every infinite
  `κ : Cardinal.{u}`.

Route. By §3.2 the constructible subsets of `κ` lie in `L_{constructibleSucc κ}`, which by §2.2
has a function in `L` from `constructibleSucc κ` onto it. Cantor's theorem in `L`, with `L ⊨ ZFC`,
gives the reverse inequality. Under `V = L` the relative notions are the absolute ones
(TransitiveModelsAndAbsoluteness §0.2).

*Needs:* Mathlib `Cardinal.cantor`; TransitiveModelsAndAbsoluteness §§0.2, 2.1; §§2.2, 3.2.

**Checks.**

- Under `∀ x, x ∈ constructibleUniverse`, `2 ^ ℵ₀ = ℵ₁`.
- `constructibleSucc κ ≤ (Order.succ κ.card).ord` for every infinite cardinal `κ` of `L`.

### 3.4 Diamond under `V = L`

Assume `∀ x, x ∈ constructibleUniverse`. Prove that for every regular uncountable
`κ : Cardinal.{u}` and every stationary `S ⊆ Set.Iio κ.ord` there is a family `A α ⊆ Set.Iio α`,
`α ∈ S`, such that for every `X ⊆ Set.Iio κ.ord` the set of `α ∈ S` with
`X ∩ Set.Iio α = A α` is stationary in `Set.Iio κ.ord` (Mathlib's `IsStationary`).

Prove the lemma on hulls it uses, without the hypothesis `V = L`: for a regular uncountable `κ`, a
limit ordinal `δ > κ` with `L_δ` admissible and `p ∈ L_δ`, the set of `α < κ` with
`Hull_δ(α ∪ {p}) ∩ κ.toZFSet = α.toZFSet` includes a closed unbounded subset of `κ`.

Route (Jensen; Jech, Chapter 13, for `κ = ω₁`). Define `(A α, C α)` for `α ∈ S` by recursion: the
`<_L`-least pair of a subset `A ⊆ α` and a club `C ⊆ α` with `A ∩ ξ ≠ A ξ` for all `ξ ∈ C ∩ S`,
when there is one. If some `X` and club `C` defeat the sequence, take the `<_L`-least such pair,
which is definable over `L_{κ⁺}` from `κ` and `S` (§2.1, and `P(κ) ⊆ L_{κ⁺}` by §3.2). By the
lemma on hulls with `p = (κ, S)`, some `α ∈ S` has `Hull_{κ⁺}(α ∪ {p})` meeting `κ` in exactly
`α`. Its collapse is some `L_γ`, in which the
same definitions pick `(X ∩ α, C ∩ α)` as the counterexample at `α`, so `A α = X ∩ α` and
`α ∈ C`, a contradiction.

*Needs:* Mathlib `IsStationary`, `IsClub`, `Cardinal.IsRegular`; AdmissibleSets §2.2; §§2.1,
3.1–3.3.

**Checks.**

- The conclusion for `S = Set.Iio ℵ₁.ord` implies `2 ^ ℵ₀ = ℵ₁`: every real is guessed at some
  countable `α`.

### Dependencies

Layer 3 uses Layers 0–2, AdmissibleSets §§2.2, 2.4 and TransitiveModelsAndAbsoluteness
§§0.2, 1.4, 2.1, 4.1–4.2.

## Layer 4: measurable cardinals and `L`

### 4.1 Scott's theorem

Prove that if some `κ : Cardinal.{u}` is measurable then some set is not constructible.

Route (Scott; Kanamori–Magidor, §2). Let `U` witness that `κ` is measurable. The collapsed
ultrapower `M_U` is an inner model and not every set is in it (MeasurableCardinalsAndUltrapowers
§§2.2–2.3). By §1.3 `L ⊆ M_U`, so `L` is not every set.

*Needs:* MeasurableCardinalsAndUltrapowers §§1.2, 2.2–2.3; §1.3.

**Checks.**

- Under `∀ x, x ∈ constructibleUniverse` there is no measurable cardinal.

### Dependencies

Layer 4 uses Layer 1 and MeasurableCardinalsAndUltrapowers §§1.2, 2.2–2.3.

## Scope and ownership

This roadmap owns the constructible universe as a class: the properties of `Def` and of the levels
beyond those of AdmissibleSets §2.1, the class `L`, reflection for `L`, `L ⊨ ZF`, the
absoluteness of the hierarchy for transitive classes satisfying `KP`, the axiom of
constructibility and the minimality of `L`, the canonical well-order and `L ⊨ ZFC`, Skolem hulls
in `L`, the bound on constructible subsets, GCH in `L`, diamond under `V = L`, and Scott's
theorem.

The AdmissibleSets roadmap owns `Def`, the levels `L_α` with their transitivity, increase,
continuity and ordinals and `L_ω = V_ω`, admissible ordinals, the `Δ₁` definition of `L_α` in `KP`
and condensation for limit levels and `Σ₁`-elementary substructures (its §§2.1–2.4). This roadmap
consumes condensation and does not restate it.
The cardinality `|L_α| = |α|` of the pure levels is §0.2 here. The route of AdmissibleSets §2.4
builds a `Σ` formula defining `y = L_γ` over every limit level above `ω` inside its proof of
condensation, without stating it as a target; §1.5 states such a formula `Λ`, with its correctness
in transitive classes satisfying `KP`, together with the satisfaction formula `Sat`, because §2.1
uses them.

Outside this roadmap:

- Jensen's hierarchy `J_α`, the fine structure of `L`, `□` and `Σ_n` uniformization
  (FineStructureOfL);
- `0#`, Silver indiscernibles, Kunen's theorem on embeddings of `L` and Jensen's covering lemma
  (ZeroSharpAndTheCoveringLemma);
- generic extensions of transitive models of ZFC (Forcing Layer 5), among them a Cohen real
  outside the ground (Forcing Layer 8), and the consistency of `V ≠ L` as a statement about
  formal derivations;
- relative constructibility `L[A]` and `L[U]` beyond AdmissibleSets' `L_α[a]` for a set `a`, and
  `HOD`;
- the relativization of these results to an arbitrary model of ZF, and Gödel's relative
  consistency of ZFC + GCH as a statement about formal derivations.

## Exact supplier contracts

### From Mathlib

- `ZFSet`, `ZFSet.powerset`, `ZFSet.sep`, `ZFSet.sUnion`, `ZFSet.prod`, `ZFSet.rank`,
  `ZFSet.vonNeumann`, `ZFSet.card`, `ZFSet.IsFunc`, `ZFSet.IsTransitive`, `Ordinal.toZFSet`,
  `Ordinal.limitRecOn`, `Ordinal.card`, `Ordinal.bddAbove_of_small`, `Cardinal.ord`,
  `Cardinal.IsRegular`, `Cardinal.cantor`, `Order.succ`, `IsWellOrder`, `IsClub`,
  `IsStationary`;
- `FirstOrder.Language.ElementaryEmbedding`,
  `FirstOrder.Language.Embedding.isElementary_of_exists`,
  `FirstOrder.Language.BoundedFormula.encoding`.

### From Tau Ceti

- `FirstOrder.Language.set`, `ZFSet.instStructureCoe`, `FirstOrder.Language.Theory.zf`,
  `FirstOrder.Language.Theory.zfc`, `ZFSet.IsInjFunc`, `ZFSet.IsSurjFunc`.

### From AdmissibleSets

- §0.1 (`KP.theory`), §0.2 (`IsAdmissible`, and the admissibility of `H(κ)`), §0.3 (`ordinalOf`),
  §0.4 (the language `set⁺`), §1.1 (`Σ` formulas and the `Δ₀` formula `φ^(a)`, which implies
  `φ`), §1.3 (`Σ` reflection in models of `KP`), §1.4 (`Σ` recursion in models of `KP`), §2.1
  (`definableSubsets`, `constructible`, transitivity, the levels increasing and continuous,
  `ordinalOf (L_α) = α`, `L_ω = V_ω`), §2.2 (every regular uncountable cardinal is admissible),
  §2.3 (the `Δ₁` formula for `y = L_α` in `KP`, satisfaction for sets `Δ₁` in `KP`, and the
  constructible sets of an admissible set), §2.4 (condensation for limit `α > ω` and
  `Σ₁`-elementary substructures of `L_α`).

### From TransitiveModelsAndAbsoluteness

- §0.1 (`ZFClass.IsTransitive`, the structure on a class, and the absoluteness of `Δ₀` formulas
  for transitive classes), §0.2 (`IsCardinalIn` and its agreement with Mathlib's notions in the
  universe), §1.4 (recursion and its absoluteness in transitive models of ZF), §2.1 (the criteria
  for the axioms), §2.4 (`IsInnerModel`), §3.1 (reflection for a monotone continuous hierarchy),
  §4.1 (the transitive collapse of a relation), §4.2 (the collapse `π_X` of a class and its
  identity on transitive subclasses).

### From MeasurableCardinalsAndUltrapowers

- §1.2 (`IsMeasurable`), §2.2 (the collapsed ultrapower `M_U` and `j_U`), §2.3 (`M_U` is an inner
  model and not every set is in it).

## References

- K. Gödel, *The consistency of the axiom of choice and of the generalized continuum-hypothesis*,
  Proc. Nat. Acad. Sci. U.S.A. 24 (1938), 556–557,
  [doi:10.1073/pnas.24.12.556](https://doi.org/10.1073/pnas.24.12.556).
- T. Jech, *Set Theory*, The Third Millennium Edition, Springer Monographs in Mathematics,
  Springer, 2003: Chapter 13, "Constructible Sets".
- R. B. Jensen, *The fine structure of the constructible hierarchy*, Ann. Math. Logic 4 (1972),
  229–308, [doi:10.1016/0003-4843(72)90001-0](https://doi.org/10.1016/0003-4843(72)90001-0):
  diamond in `L`.
- A. Kanamori and M. Magidor, *The evolution of large cardinal axioms in set theory*, in Higher
  Set Theory, Lecture Notes in Mathematics 669, Springer, 1978, pp. 99–275,
  [doi:10.1007/BFb0103104](https://doi.org/10.1007/BFb0103104): §2, "Scott's Work".
- D. Scott, *Measurable cardinals and constructible sets*, Bull. Acad. Polon. Sci. Sér. Sci.
  Math. Astronom. Phys. 9 (1961), 521–524.
