# Roadmap: zero sharp, Silver indiscernibles and Jensen's covering lemma

**Summary.** How far can the universe be from Gödel's constructible universe `L`? This roadmap
proves Jensen's answer: there is a sharp dichotomy, decided by a single set of natural numbers,
`0#`. If `0#` exists, then `L` is a thin skeleton of `V`: every uncountable cardinal is
inaccessible in `L`, there is a closed unbounded class of ordinals indiscernible in `L` from which
all of `L` is definable, and `L` has a nontrivial elementary embedding into itself. If `0#` does
not exist, `L` is close to `V`: every uncountable set of ordinals is covered by a constructible
set of the same cardinality.

The headline theorems are these.

- **Silver indiscernibles.** `0#` is the unique Ehrenfeucht–Mostowski blueprint for `L` that is
  well-founded, unbounded and remarkable. If it exists there is a unique closed unbounded class
  `I` of ordinals, containing every uncountable cardinal, such that any two increasing tuples from
  `I` of the same length satisfy the same formulas in `L`, every constructible set is definable in
  `L` from finitely many members of `I`, and `L_γ ≺ L_δ` for `γ < δ` in `I`. Then every
  uncountable cardinal is inaccessible in `L`, `|P(α) ∩ L| = |α|` for every infinite `α`, and `0#`
  is not constructible (Silver).
- **Kunen's theorem.** `0#` exists exactly when there is an elementary embedding of `L` into
  itself that is not the identity. So `0#` exists if there is a measurable cardinal, and if some
  `λ` satisfies the Erdős partition relation `λ → (ω₁)^{<ω}_2`.
- **Jensen's covering lemma.** If `0#` does not exist, then for every set `x` of ordinals there is
  a constructible set `y ⊇ x` with `|y| = max(|x|, ℵ₁)`.
- **Consequences.** If `0#` does not exist then every singular cardinal `κ` is singular in `L` and
  `(κ⁺)^L = κ⁺`, and the singular cardinal hypothesis holds:
  `λ^{cf λ} = max(λ⁺, 2^{cf λ})` for every singular `λ`. Hence `ℵ_ω` is regular in `L` exactly
  when `0#` exists, and either every uncountable set of ordinals is covered by a constructible set
  of its own cardinality, or every uncountable cardinal is inaccessible in `L`.

ConstructibleUniverse supplies the class `L`, its absoluteness, its definable well-order and the
axiom `V = L`. FineStructureOfL supplies the soundness of the levels `J_α`, condensation, the
extension of embeddings and fine ultrapowers, which carry the proof of the covering lemma.
MeasurableCardinalsAndUltrapowers supplies the ultrapower of the universe, iterated ultrapowers
and Ramsey cardinals, and TransitiveModelsAndAbsoluteness the transitive collapse and elementary
embeddings of transitive classes.

Layer 0 defines Ehrenfeucht–Mostowski blueprints for `L` and their models. Layer 1 isolates `0#`,
the well-founded, unbounded and remarkable blueprint, and proves Silver's theorems. Layer 2 proves
Kunen's theorem and derives `0#` from large cardinals. Layer 3 proves the covering lemma by
Jensen's argument, through suitable sets and witnesses to unsuitability. Layer 4 derives the
consequences for cardinals.

## Conventions

- **Universe.** Everything is stated in universe `0`: sets are `ZFSet.{0}`, ordinals `Ordinal.{0}`
  and cardinals `Cardinal.{0}`; the supplier roadmaps are used at `u = 0`.
- **`L`.** `L` is ConstructibleUniverse's `constructibleUniverse`, a structure for
  `FirstOrder.Language.set` by TransitiveModelsAndAbsoluteness §0.1. "In `L`" for cardinal
  notions means the relative predicates of TransitiveModelsAndAbsoluteness §0.2, and `(κ⁺)^L` is
  ConstructibleUniverse's `constructibleSucc κ`. `J_α` is FineStructureOfL's `jensen α`, for
  limit `α`.
- **Restated definitions.** The prototype restates at universe `0`, under their names, what it
  uses of these suppliers: the structure on a class and `IsCardinalIn`, `IsRegularIn`,
  `IsStrongLimitIn` and `IsInaccessibleIn` (TransitiveModelsAndAbsoluteness §§0.1–0.2),
  `definableSubsets`, `constructible`, `constructibleUniverse` and `constructibleSucc`
  (ConstructibleUniverse's Conventions and ConstructibleUniverse §0.3), and `IsMeasurable`
  (MeasurableCardinalsAndUltrapowers §1.2).
- **Ordinals as elements of `L`.** An ordinal `α` is the element `α.toZFSet` of `L`
  (ConstructibleUniverse §0.3, restated as `toZFSet_mem_constructibleUniverse`), written `ordL α`
  in the prototype.
- **Blueprints.** Blueprints are theories in the language `set_c`: `FirstOrder.Language.set` with
  constants `c_n` for `n : ℕ` (Mathlib's `L[[ℕ]]`). Their models are Mathlib structures for this
  language, well-founded or not. A model of the language of set theory is *well-founded* when its
  membership relation is.
- **`0#`.** The proposition "`0#` exists" is the existence of a blueprint with Properties I–IV of
  §1.3. Its prototype `ZeroSharpExists` is the equivalent statement that a class of Silver
  indiscernibles exists (§1.4). As a set of natural numbers, `0#` is read in the prototype through
  `zeroSharp`, the codes of the formulas true in `L` of `ℵ_1 < … < ℵ_n` (§1.5).
- **Partition relations.** `λ → (ω₁)^{<ω}_2`, written `ErdosOmegaOne λ` in the prototype, uses
  Tau Ceti's `IsHomogeneousOn`, as MeasurableCardinalsAndUltrapowers' `IsRamsey` does: every
  colouring of the finite increasing tuples of a linear order of cardinality `λ` by two colours
  has a set of cardinality `ℵ₁` on which the colour of a tuple depends only on its length.
- **Locators.** Kanamori–Magidor is cited by numbered item and printed page, Mitchell by numbered
  item in the numbering of the preprint of his Handbook chapter listed in the References,
  Schindler–Zeman by numbered item.

## Layer 0: Ehrenfeucht–Mostowski blueprints for `L`

### 0.1 Definable Skolem functions under `V = L`

Let `χ(x, y)` be the formula saying that some limit ordinal `δ > ω` and some `z` with "`z = L_δ`"
have `x, y ∈ z` and `z ⊨ ψ[x, y]`, with `ψ` the formula of ConstructibleUniverse §2.1 and
"`z = L_δ`" the formula of ConstructibleUniverse §1.5. Let `WO_χ` be the set of sentences saying
that `χ` is a strict linear order and that every nonempty class defined by a formula with
parameters has a `χ`-least element. Prove:

- `χ` defines `<_L` in `L`, and `<_L ∩ L_α` in `L_α` for every limit `α > ω` with
  `L_α ⊨ Theory.zf`; so `L ⊨ WO_χ` and `L_α ⊨ WO_χ`;
- every structure satisfying `Theory.zf`, the axiom of constructibility of ConstructibleUniverse
  §1.4 and `WO_χ` has *definable Skolem functions*: for every formula `∃ y φ(y, x⃗)` there is a
  formula defining in every such structure the `χ`-least witness when one exists, and `∅`
  otherwise. Fix these *Skolem terms* `t_φ` once.

Route. The first item is the absoluteness of "`z = L_δ`" and of satisfaction between transitive
models of `Theory.zf` (ConstructibleUniverse §§1.3, 1.5) together with the definition of `<_L`
(ConstructibleUniverse §2.1).

*Needs:* ConstructibleUniverse §§1.3–1.5, 2.1.

### 0.2 Blueprints and their models

Define (Kanamori–Magidor, Definition 7.1) an *EM blueprint* as a complete consistent theory `T`
in `set_c` containing `Theory.zf`, the axiom of constructibility, `WO_χ`, the sentences
"`c_m` is an ordinal and `c_m < c_n`" for `m < n`, and for each formula `φ` with `k` free variables
and `n_1 < … < n_k`, `m_1 < … < m_k` the sentence `φ(c_{n_1}, …) ↔ φ(c_{m_1}, …)`. For a linear
order `X` define (Definition 7.2) `M(T, X)`: a `set`-structure `M` with an order embedding `e` of
`X` into the ordinals of `M` such that for `x_1 < … < x_n` in `X`, `M ⊨ φ(e(x_1), …, e(x_n))`
exactly when `φ(c_0, …, c_{n-1}) ∈ T`, and `M` is the closure of the range of `e` under the Skolem
terms of §0.1. The range of `e` is the set of *indiscernibles* of `M(T, X)`. Prove:

- `M(T, X)` exists and is unique up to isomorphism commuting with `e`;
- **Lemma 7.3**: an order embedding `X → Y` induces a unique elementary embedding
  `M(T, X) → M(T, Y)` commuting with the embeddings of the indiscernibles;
- for every limit ordinal `α > ω` with `L_α ⊨ Theory.zf` and every infinite set `Y` of ordinals
  below `α` that is indiscernible in `L_α`, the theory of `L_α` with `c_n` sent to the `n`-th
  element of an increasing `ω`-sequence from `Y` is an EM blueprint, the *blueprint of `Y`*, and
  does not depend on the sequence;
- the prototype's `IsIndiscernibleInL`, restricted to a set of ordinals below `α` and read in
  `L_α`, agrees with Tau Ceti's `FirstOrder.Language.IsIndiscernibleOn` for the images under
  `FirstOrder.Language.BoundedFormula.toOmega` of the first-order formulas;
- **Theorem 7.0** (Ehrenfeucht–Mostowski): if `λ → (ω₁)^{<ω}_2`, then for every structure in a
  countable language whose domain includes `λ` some subset of `λ` of order type `ω₁` is a set of
  indiscernibles for it;
- if `λ → (ω₁)^{<ω}_2`, then the least cardinal `κ` with `κ → (ω₁)^{<ω}_2` is inaccessible
  (Jech, Chapter 17).

Route for the first two items. Expand `FirstOrder.Language.set`, not `set_c`, by a function
symbol for each Skolem term of §0.1. The images under `FirstOrder.Language.BoundedFormula.toOmega`
of the first-order formulas of the expansion form a fragment. Read `T` as the template that
declares an instance in `m` variables true when the sentence of `set_c` obtained by putting
`c_0, …, c_{m-1}` for its variables and the defining formulas for the Skolem symbols is in `T`;
the constants occur only in these sentences, not in the template's language. This template is a
Skolem template for that fragment in the sense of Tau Ceti's
`FirstOrder.Language.EMTemplate.IsSkolemTemplate`, with the witness of a member `∀ y ψ` the Skolem
symbol of `∃ y ¬ψ'`, where `ψ'` is the formula of set theory obtained from `ψ` by the defining
formulas: coherence is the indiscernibility of `T`, finite satisfiability holds in any model of
`T`, with the Skolem functions it defines, at `c_0, …, c_{m-1}`, and `ω`-completeness is vacuous,
the fragment having no countable connectives. `M(T, X)` is the reduct to `set` of the term model
of this template over `X` (HanfNumbers §2.3), with its skeleton as `e` (HanfNumbers §2.4). It is
unique: sending the value of a Skolem term at `e(x_1), …, e(x_n)` to its value at
`e'(x_1), …, e'(x_n)` is well defined and an isomorphism, because `T` decides every equation and
membership between such values. Lemma 7.3 is the functoriality of the term model (HanfNumbers
§2.3), with uniqueness because `M(T, X)` is generated by the indiscernibles.

*Needs:* Mathlib `FirstOrder.Language.withConstants`, `FirstOrder.Language.Theory.IsComplete`,
`FirstOrder.Language.Theory.IsSatisfiable`, `Cardinal.IsInaccessible`; Tau Ceti
`TauCeti.IsHomogeneousOn`, `FirstOrder.Language.IsIndiscernibleOn`,
`FirstOrder.Language.BoundedFormula.toOmega`, `FirstOrder.Language.EMTemplate.IsSkolemTemplate`;
HanfNumbers §§2.3–2.4; ConstructibleUniverse §0.2; §0.1.

### 0.3 Levels of `L` at inaccessible cardinals

Prove that `L_κ ⊨ Theory.zfc` for every inaccessible cardinal `κ`. The statement belongs to
ConstructibleUniverse Layer 2, beside ConstructibleUniverse §2.2, and is stated here, where it is
used.

Route. Replacement in `L_κ` follows from the regularity of `κ` and `|L_γ| < κ` for `γ < κ`
(ConstructibleUniverse §0.2); the other axioms hold as in ConstructibleUniverse §§1.2, 2.2, whose
proofs use of `L` only that it is the union of the `L_γ` over a limit of ordinals closed under the
operations used.

*Needs:* Mathlib `Cardinal.IsInaccessible`; ConstructibleUniverse §§0.2, 1.2, 2.2.

### Dependencies

Layer 0 uses ConstructibleUniverse §§0.2, 1.2–1.5, 2.1–2.2 and HanfNumbers §§2.3–2.4.

## Layer 1: `0#` and Silver indiscernibles

### 1.1 Well-founded blueprints

Say that `T` has **Property I** when `M(T, α)` is well-founded for every ordinal `α`. Prove
(Kanamori–Magidor, Lemma 7.4) that `T` has Property I exactly when `M(T, α)` is well-founded for
every countable `α`, and that then the transitive collapse of `M(T, α)` is `L_δ` for some ordinal
`δ` (the remark after Lemma 7.3), with the indiscernibles collapsing to an increasing family
`γ^{T,α}_ξ`, `ξ < α`. Define `Γ^{T,α} = {γ^{T,α}_ξ | ξ < α}` (Definition 7.5). Prove **Lemma
7.8**: if `T` has Property I then only countably many subsets of `ω` are constructible.

*Needs:* TransitiveModelsAndAbsoluteness §4.1; ConstructibleUniverse §§1.3–1.4; §0.2.

### 1.2 Properties II–IV

Write `t` for Skolem terms of §0.1 and `c⃗` for tuples of constants. Define, as sets of sentences
that `T` contains (Kanamori–Magidor, Lemmas 7.10, 7.12 and 7.15):

- **Property II** (unboundedness): for every `t` and `n`, "`t(c_0, …, c_{n-1})` is not an
  ordinal, or `t(c_0, …, c_{n-1}) < c_n`";
- **Property III**: for every `t`, `n ≥ 1`, `m` and `n ≤ i_1 < … < i_m`, `n ≤ j_1 < … < j_m`,
  "if `t(c_0, …, c_{n-1}, c_{i_1}, …, c_{i_m}) ≤ c_{n-1}` then it equals
  `t(c_0, …, c_{n-1}, c_{j_1}, …, c_{j_m})`";
- **Property IV** (remarkability): the same for every `n`, with `< c_n` in place of `≤ c_{n-1}`.

Prove:

- **Lemma 7.11**: under Properties I–II, for limit `α`, `Γ^{T,α}` is cofinal in the ordinals of
  `M(T, α)`;
- **Lemma 7.13**: under Properties I–III, `|γ^{T,α}_ξ| = |ξ|` for every `ω ≤ ξ < α`, and
  `M(T, λ) = L_λ` for every uncountable cardinal `λ`;
- **Corollary 7.14**: for uncountable cardinals `κ < λ`, `L_κ ≺ L_λ`, and `L_κ ⊨ ZFC`;
- **Lemma 7.16**: under Properties I–IV, for every infinite `α`, `Γ^{T,α}` is closed, and every
  uncountable cardinal `λ < α` belongs to `Γ^{T,α}`;
- **Lemma 7.17**: at most one blueprint has Properties I–IV;
- **Lemma 7.18** and **Corollary 7.19**: under Properties I–IV, for a limit ordinal `α < β`, the
  Skolem hull in `M(T, β)` of `{γ^{T,β}_ξ | ξ < α}` is `L_{γ^{T,β}_α}`, `M(T, α)` is
  `L_{γ^{T,β}_α}`, and `γ^{T,β}_ξ = γ^{T,α}_ξ` for `ξ < α`.

*Needs:* Mathlib `Cardinal.mk`; §1.1.

### 1.3 `0#`

Define `0#` (Definition 7.20) as the unique blueprint with Properties I–IV when it exists, coded as
the set of the codes in `ℕ`, under `FirstOrder.Language.BoundedFormula.encoding` and Mathlib's
`Encodable` instances, of its sentences; and the class of *Silver indiscernibles*
`I = {γ_ξ | ξ ∈ On}`, with `γ_ξ = γ^{0#,α}_ξ` for any limit `α > ξ` (well defined by
Corollary 7.19). Prove:

- **Silver's lemma**: if for some uncountable limit ordinal `α` with `L_α ⊨ Theory.zf` some set
  of ordinals below `α` of order type `ω₁` is indiscernible in `L_α`, then `0#` exists.
- **Theorem 7.21**: if some `λ` satisfies `λ → (ω₁)^{<ω}_2`, then `0#` exists
  (`zeroSharpExists_of_erdosOmegaOne`); and if `0#` exists then `I` is closed and unbounded,
  contains every uncountable cardinal, `L` is the Skolem hull of `I`, and for limit `α < β`,
  `L_{γ_α}` is the Skolem hull of `{γ_ξ | ξ < α}` and `L_{γ_α} ≺ L_{γ_β}`.

Route for Silver's lemma (Jech, Chapter 18). Choose the pair `(α, X)` minimizing first `α` and
then the `ω`-th element of `X`. The blueprint of `X` has Property I by Lemma 7.4, since its models
of countable order type embed into `L_α`; a failure of Property II, III or IV yields a set of
indiscernibles of order type `ω₁` for a smaller level or with a smaller `ω`-th element, by the
arguments of Kanamori–Magidor, Lemmas 7.10, 7.12 and 7.15.

Route for Theorem 7.21. For the first part, take `κ ≤ λ` least with `κ → (ω₁)^{<ω}_2`; by
§§0.2–0.3 `κ` is inaccessible, `L_κ ⊨ Theory.zfc`, and Theorem 7.0 applied to `L_κ` gives the
hypothesis of Silver's lemma. The rest is Lemmas 7.13–7.19.

*Needs:* Tau Ceti `TauCeti.IsHomogeneousOn`; §§0.2–0.3, 1.1–1.2.

**Checks.**

- If `0#` exists, `ℵ₁, ℵ₂` and `ℵ_ω` are members of `I`, and `L_{ℵ₁} ≺ L_{ℵ_ω}` (Corollary 7.14).

### 1.4 Silver indiscernibles as a characterization

Define `SilverIndiscernibles I` for a class `I` of ordinals: `I` is closed and unbounded, contains
every uncountable cardinal, any two increasing tuples from `I` of the same length satisfy the same
formulas in `L`, and every element of `L` is definable in `L` from finitely many members of `I`.
Prove:

- `0#` exists exactly when some class `I` satisfies `SilverIndiscernibles I`, and then `I` is the
  class of §1.3; in particular at most one class satisfies it (`silverIndiscernibles_unique`);
- `0#` exists exactly when, for some uncountable limit ordinal `α` with `L_α ⊨ Theory.zf`, some
  set of ordinals below `α` of order type `ω₁` is indiscernible in `L_α`;
- if `SilverIndiscernibles I`, then `L_γ ≺ L` for every `γ ∈ I`, so the inclusion of `L_γ` in
  `L_δ` is an elementary embedding for all `γ < δ` in `I` (`silverIndiscernibles_elementary`).

Route for the first item. If `0#` exists, the class of §1.3 has these properties by Theorem 7.21,
its members being the collapses of the indiscernibles of the models `M(0#, α)`. Conversely, let
`I` have them. The class of the `β` with `L_β ≺ L` is closed and unbounded (ConstructibleUniverse
§1.1), so it has a member `α > ℵ_{ω₁}`; `L_α` satisfies `Theory.zf` (ConstructibleUniverse §1.2),
and the cardinals `ℵ_{1+ξ}`, `ξ < ω₁`, lie in `I` and so are indiscernible in `L_α`, so Silver's
lemma (§1.3) gives `0#`. Two classes with these properties
satisfy in `L` the same formulas at increasing tuples, those true of `ℵ_1 < … < ℵ_n`, which lie in
both. So sending the element of `L` defined by a formula from members of the one class to the
element defined by the same formula from the members of the other in the same positions is a
well-defined `∈`-automorphism of `L`, onto by the definability clause. It is the identity, and it
sends the `ξ`-th member of the one class to the `ξ`-th member of the other, so the classes are
equal.

Route for the second item. One direction is Silver's lemma (§1.3); for the other, take `α = ℵ₂`
and the first `ω₁` Silver indiscernibles, using Corollary 7.14.

Route for the third item. The classes `I` and `{β | L_β ≺ L}` (ConstructibleUniverse §1.1) are
closed and unbounded, so they have common members `γ₀ < δ₀`, and `L_{γ₀} ≺ L_{δ₀}`. Written with
the formulas `Λ` and `Sat` of ConstructibleUniverse §1.5, "`L_x ≺ L_y`" is a
formula that holds in `L` at `(γ₀, δ₀)`, hence at every `γ < δ` in `I` by indiscernibility. As
`I` is unbounded, `L` is the union of the elementary chain of the `L_δ`, `δ ∈ I`, so `L_γ ≺ L`.

*Needs:* Mathlib `IsClub`; ConstructibleUniverse §§1.1–1.2, 1.5; §§1.1–1.3.

### 1.5 Consequences of `0#`

Assume that `0#` exists. Prove (Kanamori–Magidor, Theorem 7.22 and the remarks after 7.21):

- every uncountable cardinal is inaccessible in `L` (`isInaccessibleIn_of_zeroSharpExists`);
- `|P(α) ∩ L| = |α|` for every infinite ordinal `α`; in particular `P(ω) ∩ L` is countable
  (`card_powerset_inter_of_zeroSharpExists`);
- the shift `γ_ξ ↦ γ_{ξ+1}` extends uniquely to an elementary embedding of `L` into itself, which
  is not the identity;
- `0#` is not constructible (`zeroSharp_not_mem_constructibleUniverse`). The prototype reads `0#`
  as `zeroSharp`, the set of the codes, under Tau Ceti's `FirstOrder.Language.BoundedFormula.code`,
  of the formulas `φ(v_0, …, v_{n-1})` of set theory with `L ⊨ φ(ℵ_1, …, ℵ_n)`; by §1.4 these are
  the formulas that `L` satisfies at any `n` increasing Silver indiscernibles, so `zeroSharp` is
  `0#` under a recursive recoding of formulas;
- for every constructible `x ⊆ ℕ`, the characteristic function of `x` is Turing reducible
  (Mathlib `TuringReducible`) to that of `0#`; and the set of codes of the pairs `(φ, n)` with
  `L ⊨ φ(γ_0, …, γ_{n-1})` is `0#` itself, read through the map sending `φ(c_0, …, c_{n-1})` to
  `(φ, n)`.

*Needs:* Mathlib `TuringReducible`; Tau Ceti `FirstOrder.Language.BoundedFormula.code`;
ConstructibleUniverse §3.2; §§1.3–1.4.

**Checks.**

- Under `V = L`, `0#` does not exist: `ℵ₁` would be inaccessible in `L = V`.

### Dependencies

Layer 1 uses Layer 0, ConstructibleUniverse §§1.1–1.5, 3.2 and TransitiveModelsAndAbsoluteness
§4.1.

## Layer 2: embeddings of `L` and large cardinals

### 2.1 Kunen's theorem

Prove: if `j : L ↪ₑ[Language.set] L` is an elementary embedding that moves some set, then `0#`
exists. With §1.5, `0#` exists exactly when such an embedding exists
(`zeroSharpExists_iff_exists_elementaryEmbedding`).

Route (Paris's proof; Kanamori–Magidor, §10, pp. 152–155). Let `κ` be the critical point
(TransitiveModelsAndAbsoluteness §5.2). The sets `X ⊆ κ` in `L` with `κ ∈ j(X)` form an
`L`-ultrafilter `U` (MeasurableCardinalsAndUltrapowers §3.1, with `L ⊨ ZFC` by
ConstructibleUniverse §2.2). The ultrapower of `L` by `U` with functions in `L` embeds into `L`
through `[f] ↦ j(f)(κ)`, so it is well-founded and its collapse is `L`. Iterating gives
decreasing classes `M_α` with fixed points `ρ_α`, the facts (a)–(e) there, and a class of
indiscernibles for `L`; by reflection (ConstructibleUniverse §1.1) some `L_β` with `β` above the
first `ω₁` of them is an elementary substructure of `L`, so they are indiscernible in `L_β` and
`L_β ⊨ Theory.zf`. §1.4 then gives `0#`.

The statement quantifies over all elementary embeddings in Lean's sense, not only definable ones:
replacement for formulas mentioning `j` holds through `ZFSet.image`, which is what the iteration
uses.

*Needs:* TransitiveModelsAndAbsoluteness §§4.1, 5.2–5.3; MeasurableCardinalsAndUltrapowers §3.1;
ConstructibleUniverse §§1.1, 1.3, 2.1–2.2; §§1.4–1.5.

### 2.2 `0#` from large cardinals

Prove:

- if some cardinal is measurable then `0#` exists (`zeroSharpExists_of_isMeasurable`): the
  ultrapower embedding `j_U` restricts to an elementary embedding of `L` into `L^{M_U} = L` with
  critical point `κ`, and §2.1 applies;
- if some cardinal is Ramsey then `0#` exists, by Theorem 7.21 (§1.3), since a Ramsey cardinal
  `κ` satisfies `κ → (ω₁)^{<ω}_2`.

*Needs:* MeasurableCardinalsAndUltrapowers §§1.2, 1.4, 2.2–2.3; ConstructibleUniverse §1.3;
§§1.3, 2.1.

**Checks.**

- A measurable cardinal gives a nontrivial elementary embedding of `L` into itself whose critical
  point is the measurable cardinal itself, while the critical point of the embedding of §1.5 is
  the least Silver indiscernible, which is countable.

### Dependencies

Layer 2 uses Layer 1, MeasurableCardinalsAndUltrapowers §§1.2, 1.4, 2.2–2.3, 3.1,
ConstructibleUniverse §§1.1, 1.3, 2.1–2.2 and TransitiveModelsAndAbsoluteness §§4.1, 5.2–5.3.

## Layer 3: the covering lemma

### 3.1 Ultrapowers of levels of `L` by an embedding

Let `N` be transitive, `π : N → N'` a `Σ₀`-elementary map, `β` an ordinal and `M` transitive with
`P(ν) ∩ M ⊆ N` for every `ν ∈ N ∩ On` with `sup π''ν < β`. Define (Mitchell, Definition 3.8)
`Ult(M, π, β)`: the pairs `(a, f)` with `f ∈ M`, `dom f ∈ N` and `a ∈ [β]^{<ω} ∩ π(dom f)`,
identified and related by membership when `π` of the corresponding set of tuples contains the
pair of their `a`'s, as a `set`-structure on the quotient type (possibly ill-founded, in the
sense of FineStructureOfL's Conventions), with `i(x) = [a, C_x]`.

For `π : J_κ̄ → J_κ` and `β ≤ κ`, let `β̄` be the least `β̄ < κ̄` with `π(β̄) ≥ β`, and
`β̄ = κ̄` when there is none (as when `β = κ`). Write `C_n(J_α)` for the `n`-th reduct `J_α^n` of
FineStructureOfL §2.4, Mitchell's `Σ_n` code (Definition 3.2). Say that `Ult_n(J_α, π, β)` is
*defined* when `Ult(C_n(J_α), π, β)` is, that is, when every subset of an ordinal `ν < κ̄` with
`sup π''ν < β` that is in `C_n(J_α)` is in `J_κ̄`, and moreover every `a ∈ [β]^{<ω}` lies in
`π(dom f)` for some `f ∈ C_n(J_α)` with `dom f ∈ J_κ̄`. Prove:

- **Proposition 3.9** (Łoś) for `Σ₀` formulas;
- **Proposition 3.11**: if every subset of an ordinal below `κ̄` that is in `J_α` is in `J_κ̄`,
  then `Ult_n(J_α, π, β)` is defined exactly when `ρ_n(J_α) > β̄` and `β̄ < κ̄`, or
  `ρ_n(J_α) ≥ β̄` and `sup π''β̄ = β`;
- **Lemma 3.10** (upward extension): if `Ult_n(J_α, π, β)` is defined, then with
  `M̃_n = Ult(C_n(J_α), π, β)`:
  1. there is a structure `M̃_0`, built from `M̃_n` by the term model of FineStructureOfL §3.2,
     with `M̃_n = C_n(M̃_0)` formally, and if `M̃_0` is well-founded then `M̃_0 = J_α̃` for some
     `α̃` and `M̃_n = C_n(J_α̃)`;
  2. there is `π̃ : J_α → M̃_0` with `π̃↾J_β̄ = π↾J_β̄`;
  3. `π̃` preserves the `Σ_k` codes for `k ≤ n`: `π̃ ∘ h^k_{J_α} = h^k_{M̃_0} ∘ π̃` wherever
     either side is defined;
  4. some `h̃`, `Σ₁`-definable over `M̃_n` (with the parameter `π̃(p_1(C_n(J_α)))`), satisfies
     `π̃ ∘ h^{n+1}_{J_α} = h̃ ∘ π̃` wherever either side is defined.

Say that `Ult_n(J_α, π, β)` is *well-founded* when `M̃_0` is.

*Needs:* FineStructureOfL §§2.3–2.5, 3.2, 5.1.

**Checks.**

- For `π` the identity of `J_{ω·2}`, `β = ω + 1` (so `β̄ = ω + 1`) and `α = ω`, the hypothesis of
  Proposition 3.11 holds, as `J_ω ⊆ J_{ω·2}`, and `Ult_0(J_ω, π, β)` is not defined: the subset
  condition holds, but no `f ∈ J_ω` has `{ω} ∈ dom f`, and accordingly `ρ_0(J_ω) = ω < β̄`.

### 3.2 Suitable sets and the basic construction

Call `X ⊆ L` *suitable* (Mitchell, Definition 3.14) when `X ≺₁ J_κ` for some `κ` and, with
`π : J_κ̄ ≅ X` the inverse of the collapse, `Ult_n(J_α, π, β)` is well-founded for every triple
`(α, n, β)` for which it is defined. Assume that `0#` does not exist. Prove:

- **Lemma 3.12**: if `X ≺₁ J_κ` is suitable, `sup(X ∩ On) = κ` and `κ ⊄ X`, there are an
  infinite cardinal `ρ < κ` of `J_κ` and `h ∈ L` with `X = h''(ρ ∩ X)`; and `X ∩ J_ρ` is suitable
  for every infinite cardinal `ρ < κ` of `J_κ`;
- **Corollary 3.13**: every suitable set is a member of `L`.

Route for Lemma 3.12. Let `π : J_κ̄ → X`; as `κ ⊄ X`, `π` has a critical point `μ < κ̄`.

- If `P(δ) ∩ L ⊆ J_κ̄` for every `δ < κ̄`, then `U = {Y ⊆ μ | Y ∈ L, μ ∈ π(Y)}` is an
  `L`-ultrafilter (MeasurableCardinalsAndUltrapowers §3.1). The ultrapower of each `J_α` by `U`
  embeds into `Ult_0(J_α, π, κ)` by `[f]_U ↦ [{μ}, f]`, so the ultrapower of `L` by `U` is
  well-founded; its collapse is a transitive model of `Theory.zf` and the axiom of
  constructibility containing every ordinal, hence `L` (ConstructibleUniverse §§1.3–1.4), and the
  ultrapower map is a nontrivial elementary embedding of `L` into `L`. §2.1 gives `0#`.
- Otherwise let `(α, n)` be lexicographically largest with `Ult_n(J_α, π, κ)` defined, so that
  `ρ_{n+1}(J_α) < κ̄ ≤ ρ_n(J_α)`. Soundness of `J_α` (FineStructureOfL §5.1) gives
  `J_α = h̄''ρ̄` for `ρ̄ = ρ_{n+1}(J_α)` and `h̄ = h^{n+1}_{J_α}`, and Lemma 3.10 with
  `Ult_n(J_α, π, κ) = J_α̃` gives `X = J_κ ∩ h̃''(X ∩ ρ)` with `h̃ ∈ L` and `ρ = π(ρ̄)`; `ρ` is a
  cardinal of `J_κ` because the projectum `ρ̄` is a cardinal of `J_α ⊇ J_κ̄`.

Route for Corollary 3.13. Induction on `κ`. Every `X ≺₁ J_κ` is `Σ₁`-elementary in
`J_{sup(X ∩ On)}`, and suitable there when suitable for `κ`, so assume `sup(X ∩ On) = κ`. If
`κ ⊆ X` then `X = J_κ`, the union of the `S_ξ` for `ξ < κ` (FineStructureOfL §0.3): by induction
on `ξ`, if `S_ξ ⊆ X` then `S_ξ ∈ X`, because `ξ ∈ X` and "`x = S_ξ`" is uniformly `Σ₁`
(FineStructureOfL §1.2, Lemma 1.10), so `X` contains every `F_i(a, b)` with `a, b ∈ S_ξ ∪ {S_ξ}`,
each `F_i` of FineStructureOfL §0.1 having a `Δ₀` graph, that is, all of `S_{ξ+1}`. Otherwise
Lemma 3.12 and the induction hypothesis for `X ∩ J_ρ` give `X ∈ L`.

*Needs:* MeasurableCardinalsAndUltrapowers §3.1; FineStructureOfL §§0.1, 0.3, 1.2–1.4, 2.1, 2.3,
5.1; ConstructibleUniverse §§0.3, 1.3–1.4, 2.2; §§2.1, 3.1.

### 3.3 Countably closed sets

Call `X ≺₁ J_κ` *countably closed* (Definition 3.15) when `X = Y ∩ J_κ` for some `Y ≺ H_λ`, `λ`
a regular cardinal with `λ > κ`, such that every countable sequence of elements of `Y` is in `Y`.
Prove:

- for every regular `λ > ω₁` and every `x ⊆ H_λ` there is `Y ≺ H_λ` with `x ⊆ Y`, closed under
  countable sequences, and `|Y| ≤ |x|^ℵ₀ + 2^ℵ₀`: close `x` under Skolem functions and countable
  sequences in `ω₁` alternating steps (TransitiveModelsAndAbsoluteness §3.3);
- **Proposition 3.16**: every countably closed `X ≺₁ J_κ` is suitable, hence, if `0#` does not
  exist, a member of `L`.

Deduce that if `0#` does not exist, every set `x` of ordinals is covered by some `y ∈ L` with
`|y| ≤ |x|^ℵ₀ + 2^ℵ₀`.

Route for Proposition 3.16. An ultrapower defined from `π` is the ultrapower by an extender that
is `ℵ₀`-complete, by FineStructureOfL §4.4 (Lemma 8.14) applied to the collapse of `Y` and the
regular `λ`, so it is well-founded (Corollary 8.13).

*Needs:* TransitiveModelsAndAbsoluteness §§0.4, 3.3; FineStructureOfL §4.4; §3.2.

### 3.4 Witnesses to unsuitability

Define (Mitchell, Definition 3.18) a *witness to the unsuitability* of `X ≺₁ J_κ`, with
`π : J_κ̄ ≅ X` as before: an `ω`-chain `w` of `Σ₀`-elementary maps `i_k : m_k → m_{k+1}` between
transitive sets such that

1. `i_k ∈ X` and `m_k ∈ X` for each `k`;
2. the direct limit of `π⁻¹[w]` is `C_n(J_α)` for some `α` and `n`;
3. the direct limit of `w` is not `C_n` of any well-founded `J_α̃`;
4. the critical points `β_k` of the `i_k` are nondecreasing;
5. `m_k ∈ m_{k+1}`, and some `f ∈ m_{k+1}` has `f''β_k = i_k''m_k`.

Its *support* is `sup β_k`, its *height* is `(α, n)`, and it is *minimal in `X`* when its height
is least among the witnesses with the same support. Prove:

- the direct limit of an `ω`-chain of `Σ₀`-elementary maps between transitive sets exists as a
  `set`-structure, possibly ill-founded, with `Σ₀`-elementary limit maps;
- **Lemma 3.19**: `X` is unsuitable exactly when it has a witness; a witness for `X` contained in
  `X' ≺₁ X` is a witness for `X'`, and if `X = Y ∩ J_κ` with `Y ≺₁ H_τ` for a cardinal `τ > κ`,
  no witness for `X` is a member of `Y`;
- **Corollary 3.20**: the union of an increasing sequence of suitable sets, of uncountable
  cofinality, is suitable;
- **Corollary 3.21**: every countably closed set is suitable (a second proof of Proposition
  3.16).

Route for the first direction of Lemma 3.19. Clauses 4 and 5 give that the direct limit of `w` is
`Ult(dir lim π⁻¹[w], π, β)` for the support `β`, so clause 3 makes `X` unsuitable.

*Needs:* TransitiveModelsAndAbsoluteness §§0.4, 3.3; FineStructureOfL §§2.4, 4.2; §§3.1–3.3.

### 3.5 The covering lemma

For cardinals `ω < δ < κ`, let `Col(δ⁺, J_κ)` be the set of functions `σ : ξ → J_κ` with
`ξ < δ⁺`, partially ordered by extension. A subset is *closed unbounded* when every `σ` has an
extension in it and the union of every chain in it of length below `δ⁺` is in it; *stationary*
when it meets every closed unbounded subset. Prove:

- Fodor's lemma for `Col(δ⁺, J_κ)`: if `S` is stationary and `F(σ) ∈ ran σ` for `σ ∈ S`, then `F`
  is constant on a stationary subset of `S`;
- **Proposition 3.23**: if `S` is stationary, `cf(dom σ) > ω` for `σ ∈ S`, and `F(σ)` is a
  countable subset of `ran σ`, there are a stationary `S' ⊆ S` and `σ₀ ∈ S'` with `σ₀ ⊆ σ` and
  `F(σ) ⊆ ran σ₀` for every `σ ∈ S'`;
- the set of `σ` with `ran σ = Y ∩ J_κ` for some `Y ≺₁ H(κ⁺)` containing a given set contains a
  closed unbounded subset of `Col(δ⁺, J_κ)`;
- **Lemma 3.22**: the suitable sets are unbounded in `[J_κ]^δ`;
- **Jensen's covering lemma** (Mitchell, Theorem 1.1): if `0#` does not exist, then for every set
  `x` of ordinals there is `y ∈ L` with `x ⊆ y` and `|y| = max(|x|, ℵ₁)`
  (`exists_mem_constructibleUniverse_superset`).

*Needs:* Mathlib `Cardinal.IsRegular`, `Ordinal.cof`; TransitiveModelsAndAbsoluteness §§0.4, 3.3;
§§3.2–3.4.

### Dependencies

Layer 3 uses §2.1, MeasurableCardinalsAndUltrapowers §3.1, FineStructureOfL §§0.1, 0.3, 1.2–1.4,
2.1, 2.3–2.5, 3.2, 4.2, 4.4, 5.1, ConstructibleUniverse §§0.3, 1.3–1.4, 2.2 and
TransitiveModelsAndAbsoluteness §§0.4, 3.3.

## Layer 4: consequences for cardinals

### 4.1 Singular cardinals and successors

Assume that `0#` does not exist. Prove:

- every singular cardinal is singular in `L` (`not_isRegularIn_of_not_zeroSharpExists`), and
  `(κ⁺)^L = κ⁺` for every singular cardinal `κ` (`constructibleSucc_eq_of_not_zeroSharpExists`);
- if `κ ≥ ℵ₂` is regular in `L`, then `cf κ = |κ|`.

Prove that `ℵ_ω` is regular in `L` exactly when `0#` exists (Kanamori–Magidor, Theorem 7.25 and
§29; `isRegularIn_aleph_omega_iff`), and **Jensen's dichotomy** (`covering_or_inaccessible`):
either every uncountable set of ordinals is a subset of a constructible set of the same
cardinality, or every uncountable cardinal is inaccessible in `L`.

*Needs:* Mathlib `Ordinal.cof`; TransitiveModelsAndAbsoluteness §0.2; §§1.5, 3.5.

### 4.2 The singular cardinal hypothesis

Prove (Mitchell, Theorem 2.1): if `0#` does not exist, then `λ ^ cf λ = max (λ⁺) (2 ^ cf λ)` for
every singular cardinal `λ` (`power_cof_eq_of_not_zeroSharpExists`), and `2 ^ λ = λ⁺` for every
singular strong limit `λ`.

Route. A function `cf λ → λ` is determined by a covering set in `L` of cardinality
`max(ℵ₁, cf λ)` and a function from `cf λ` into it; GCH in `L` (ConstructibleUniverse §3.3) and
§4.1 count them.

*Needs:* Mathlib `Cardinal.instPowCardinal`, `Cardinal.power_def`, `Ordinal.cof`,
`Cardinal.IsStrongLimit`; ConstructibleUniverse §3.3; §§3.5, 4.1.

**Checks.**

- For `λ = ℵ_ω`: if `0#` does not exist then `ℵ_ω ^ ℵ₀ = max (ℵ_{ω+1}) (2 ^ ℵ₀)`.

### Dependencies

Layer 4 uses §1.5, Layer 3, ConstructibleUniverse §3.3 and TransitiveModelsAndAbsoluteness §0.2.

## Scope and ownership

This roadmap owns Ehrenfeucht–Mostowski blueprints for `L`, `0#` and its properties, Silver
indiscernibles, Kunen's theorem on elementary embeddings of `L`, `0#` from measurable cardinals and
from `λ → (ω₁)^{<ω}_2`, the covering lemma for `L` with its suitable sets and witnesses to
unsuitability, and the consequences for singular cardinals and the singular cardinal hypothesis.

Ramsey cardinals and the iterated ultrapowers of measurable cardinals are
MeasurableCardinalsAndUltrapowers; the general theory of fine structure is FineStructureOfL. The
Ehrenfeucht–Mostowski term model of a Skolem template, from which the models `M(T, X)` above are
taken, is HanfNumbers §§2.3–2.4.

Outside this roadmap:

- sharps of other sets and inner models (`x#`, `0†`), the Dodd–Jensen core model and covering
  lemmas for core models with measurable cardinals or beyond;
- the strong covering lemma beyond the constructibility of suitable and countably closed sets
  (§§3.2–3.3 above), Magidor's covering theorem and the covering properties of `L[U]`;
- `0#` as a `Π¹₂` singleton and descriptive set theory of `0#`, including the equivalence of `0#`
  with `Π¹₁` determinacy;
- forcing over `L` and generic reals over `L` (Forcing).

## Exact supplier contracts

### From Mathlib

- `FirstOrder.Language.withConstants`, `FirstOrder.Language.Theory.IsComplete`,
  `FirstOrder.Language.Theory.IsSatisfiable`, `FirstOrder.Language.ElementaryEmbedding`,
  `FirstOrder.Language.BoundedFormula.encoding`, `IsClub`, `Ordinal.cof`, `Order.succ`,
  `Cardinal.ord`, `Cardinal.mk`, `Cardinal.IsRegular`, `Cardinal.IsInaccessible`,
  `Cardinal.IsStrongLimit`, `Cardinal.aleph`, `Cardinal.instPowCardinal`, `Cardinal.power_def`,
  `TuringReducible`.

### From Tau Ceti

- `FirstOrder.Language.set`, `FirstOrder.Language.Theory.zf`, `FirstOrder.Language.Theory.zfc`,
  `ZFSet.instStructureCoe`, `ZFSet.IsInjFunc`, `TauCeti.IsHomogeneousOn`,
  `FirstOrder.Language.IsIndiscernibleOn`, `FirstOrder.Language.BoundedFormula.toOmega`,
  `FirstOrder.Language.EMTemplate.IsSkolemTemplate` (the Skolem templates of HanfNumbers §2.2),
  `FirstOrder.Language.BoundedFormula.code`.

### From HanfNumbers

- §2.3 (the Ehrenfeucht–Mostowski term model of a Skolem template over a linear order, its truth
  lemma, generation by the skeleton and functoriality), §2.4 (stretching: the term model over any
  linear order realizes the template), for languages of type `Language.{0, 0}`.

### From ConstructibleUniverse

- §0.2 (the basic properties of the levels `L_α` of its Conventions, and `|L_α| = |α|` for
  infinite `α`), §0.3 (`constructibleUniverse`, and every ordinal is in `L`), §1.1 (reflection
  for `L`), §1.2 (`L` satisfies `Theory.zf`),
  §1.3 (absoluteness of `L` in inner models), §1.4 (the axiom of constructibility and
  minimality), §1.5 (the uniform formula for `z = L_δ`), §2.1 (the uniform definition of `<_L`),
  §2.2 (choice in `L`), §3.2 (constructible subsets of a cardinal), §3.3 (GCH in `L`).

### From FineStructureOfL

- §0.1 (the functions `F_0`–`F_14`), §0.3 (the hierarchy `S_ξ`), §1.2 (Lemma 1.10: "`x = S_ξ`"
  is uniformly `Σ₁`), §1.3 (the `Σ₁` Skolem function), §1.4 (condensation), §2.1 (a projectum below
  the height is a cardinal, Lemma 2.2), §2.3 (projecta and soundness), §2.4 (the reducts
  `J_α^n`), §2.5 (`rΣ_{n+1}` elementary maps), §3.2 (upward extension and the term model), §4.2
  (fine ultrapowers), §4.4 (completeness and well-foundedness), §5.1 (soundness of every `J_α`).

### From MeasurableCardinalsAndUltrapowers

- §1.2 (`IsMeasurable`), §1.4 (`IsRamsey`), §§2.2–2.3 (the ultrapower by a measure), §3.1 (model
  ultrafilters and their ultrapowers), at `u = 0`.

### From TransitiveModelsAndAbsoluteness

- §0.1 (the structure on a class), §0.2 (cardinals in a class), §0.4 (`H_κ`), §3.3 (elementary
  substructures of `H_θ`), §4.1 (the transitive collapse), §§5.2–5.3 (critical points), at
  `u = 0`.

## References

- A. Kanamori and M. Magidor, *The evolution of large cardinal axioms in set theory*, in Higher
  Set Theory, Lecture Notes in Mathematics 669, Springer, 1978, pp. 99–275,
  [doi:10.1007/BFb0103104](https://doi.org/10.1007/BFb0103104): §7, "Indiscernibles and the
  Story of `0#`", pp. 131–141 (Theorem 7.0 and Definitions and Lemmas 7.1–7.25); §10,
  pp. 152–155 (Kunen's theorem by Paris's proof); §29 (the covering lemma).
- W. J. Mitchell, *The covering lemma*, in Handbook of Set Theory, M. Foreman and A. Kanamori
  (eds.), Springer, 2010, pp. 1497–1594,
  [doi:10.1007/978-1-4020-5764-9_19](https://doi.org/10.1007/978-1-4020-5764-9_19); preprint at
  https://people.clas.ufl.edu/wjm/files/covering.pdf, whose numbering is the one cited: §1
  (Theorem 1.1), §2 (Theorem 2.1), §§3.1–3.2.
- R. Schindler and M. Zeman, *Fine structure*, in Handbook of Set Theory, Springer, 2010,
  pp. 605–656, [doi:10.1007/978-1-4020-5764-9_10](https://doi.org/10.1007/978-1-4020-5764-9_10):
  §§8–9.
- J. H. Silver, *Some applications of model theory in set theory*, Ann. Math. Logic 3 (1971),
  45–110, [doi:10.1016/0003-4843(71)90010-6](https://doi.org/10.1016/0003-4843(71)90010-6).
- K. J. Devlin and R. B. Jensen, *Marginalia to a theorem of Silver*, in ⊨ISILC Logic
  Conference, Lecture Notes in Mathematics 499, Springer, 1975, pp. 115–142,
  [doi:10.1007/BFb0079419](https://doi.org/10.1007/BFb0079419).
- T. Jech, *Set Theory*, The Third Millennium Edition, Springer Monographs in Mathematics,
  Springer, 2003: Chapter 17, "Large Cardinals" (Erdős cardinals); Chapter 18, "Large Cardinals
  and L" (Silver's lemma).
