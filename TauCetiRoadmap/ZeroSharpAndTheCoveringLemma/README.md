# Roadmap: zero sharp, Silver indiscernibles and Jensen's covering lemma

**Summary.** How far can the universe be from Gödel's constructible universe `L`? This roadmap
proves Jensen's answer: there is a sharp dichotomy, decided by a single set of natural numbers,
`0#`. If `0#` exists, then `L` is a thin skeleton of `V`: every uncountable cardinal is
inaccessible in `L`, there is a closed unbounded class of ordinals indiscernible in `L` from which
all of `L` is definable, and `L` has a nontrivial elementary embedding into itself. If `0#` does
not exist, `L` is close to `V`: every uncountable set of ordinals is covered by a constructible
set of the same cardinality.

The headline theorems are these.

- **Silver indiscernibles.** `0#` is the unique *remarkable* Ehrenfeucht–Mostowski blueprint for
  `L`. If it exists there is a unique closed unbounded class `I` of ordinals, containing every
  uncountable cardinal, such that any two increasing tuples from `I` of the same length satisfy
  the same formulas in `L`, every constructible set is definable in `L` from finitely many members
  of `I`, and `L_γ ≺ L_δ` for `γ < δ` in `I`. Then every uncountable cardinal is inaccessible in
  `L`, `|P(α) ∩ L| = |α|` for every infinite `α`, and `0#` is not constructible (Silver).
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

Layer 0 defines Ehrenfeucht–Mostowski blueprints for `L` and their models. Layer 1 isolates the
remarkable blueprint `0#` and proves Silver's theorems. Layer 2 proves Kunen's theorem and derives
`0#` from large cardinals. Layer 3 proves the covering lemma, following Mitchell's presentation of
Jensen's proof. Layer 4 derives the consequences for cardinals.

## Conventions

- **Universe.** Everything is stated in universe `0`: sets are `ZFSet.{0}`, ordinals `Ordinal.{0}`
  and cardinals `Cardinal.{0}`; the supplier roadmaps are used at `u = 0`.
- **`L`.** `L` is ConstructibleUniverse's `constructibleUniverse`, a structure for
  `FirstOrder.Language.set` by TransitiveModelsAndAbsoluteness §0.1. "In `L`" for cardinal
  notions means the relative predicates of TransitiveModelsAndAbsoluteness §0.2, and `(κ⁺)^L` is
  ConstructibleUniverse's `constructibleSucc κ`. `J_α` is FineStructureOfL's `jensen α`, for
  limit `α`.
- **Ordinals as elements of `L`.** An ordinal `α` is the element `α.toZFSet` of `L`
  (ConstructibleUniverse §0.3), written `ordL α` in the prototype.
- **Blueprints.** Blueprints are theories in the language `set_c`: `FirstOrder.Language.set` with
  constants `c_n` for `n : ℕ` (Mathlib's `L[[ℕ]]`). Their models are Mathlib structures for this
  language, well-founded or not. A model of the language of set theory is *well-founded* when its
  membership relation is.
- **`0#`.** The proposition "`0#` exists" is the existence of a blueprint with Properties I–IV of
  §1.3. Its prototype `ZeroSharpExists` is the equivalent statement that a class of Silver
  indiscernibles exists (§1.4).
- **Partition relations.** `λ → (ω₁)^{<ω}_2` uses Tau Ceti's `IsHomogeneousOn`, as
  MeasurableCardinalsAndUltrapowers' `IsRamsey` does: every colouring of the finite increasing
  tuples of a linear order of cardinality `λ` by two colours has a set of cardinality `ℵ₁` on which
  the colour of a tuple depends only on its length.
- **Locators.** Kanamori–Magidor is cited by numbered item and printed page, Mitchell by numbered
  item of his Handbook chapter, Schindler–Zeman by numbered item.

## Layer 0: Ehrenfeucht–Mostowski blueprints for `L`

### 0.1 Definable Skolem functions under `V = L`

Let `χ(x, y)` be the formula saying that some limit ordinal `δ > ω` and some `z` with "`z = L_δ`"
have `x, y ∈ z` and `z ⊨ ψ[x, y]`, with `ψ` the formula of ConstructibleUniverse §2.1 and
"`z = L_δ`" the formula of ConstructibleUniverse §1.4. Let `WO_χ` be the set of sentences saying
that `χ` is a strict linear order and that every nonempty class defined by a formula with
parameters has a `χ`-least element. Prove:

- in `L`, `χ` defines `<_L`, so `L ⊨ WO_χ`;
- every structure satisfying `Theory.zf`, the axiom of constructibility of ConstructibleUniverse
  §1.4 and `WO_χ` has *definable Skolem functions*: for every formula `∃ y φ(y, x⃗)` there is a
  formula defining in every such structure the `χ`-least witness when one exists, and `∅`
  otherwise. Fix these *Skolem terms* `t_φ` once.

*Needs:* ConstructibleUniverse §§1.4, 2.1.

### 0.2 Blueprints and their models

Define (Kanamori–Magidor, Definition 7.1) an *EM blueprint* as a complete consistent theory `T`
in `set_c` containing `Theory.zf`, the axiom of constructibility, `WO_χ`, the sentences
"`c_m` is an ordinal and `c_m < c_n`" for `m < n`, and for each formula `φ` with `k` free variables
and `n_1 < … < n_k`, `m_1 < … < m_k` the sentence `φ(c_{n_1}, …) ↔ φ(c_{m_1}, …)`. For a linear
order `X` define (Definition 7.2) the model `M(T, X)`: a model of `T` with a set of indiscernible
ordinals of order type `X` whose Skolem hull is the whole model. Prove:

- `M(T, X)` exists and is unique up to isomorphism fixing the indiscernibles, and an order
  embedding `X → Y` induces an elementary embedding `M(T, X) → M(T, Y)`;
- for every model `N` of `Theory.zf` and constructibility with an infinite set `Y` of ordinals
  indiscernible in `N`, the theory of `N` with `c_n` sent to the `n`-th element of an
  `ω`-sequence from `Y` is an EM blueprint, the *blueprint of `Y`*;
- (Ehrenfeucht–Mostowski) if `λ → (ω₁)^{<ω}_2` and `L_λ` has `λ` many ordinals, then `L_λ` has a
  set of indiscernible ordinals of order type `ω₁`.

*Needs:* Mathlib `FirstOrder.Language.withConstants`, `FirstOrder.Language.Theory.IsComplete`,
`FirstOrder.Language.Theory.IsSatisfiable`; Tau Ceti `TauCeti.IsHomogeneousOn`; §0.1.

### Dependencies

Layer 0 uses ConstructibleUniverse §§1.4, 2.1.

## Layer 1: `0#` and Silver indiscernibles

### 1.1 Well-founded blueprints

Say that `T` has **Property I** when `M(T, α)` is well-founded for every ordinal `α`. Prove
(Kanamori–Magidor, Lemmas 7.3–7.4) that `T` has Property I exactly when `M(T, α)` is well-founded
for every countable `α`, and that then the transitive collapse of `M(T, α)` is `L_γ` or `L` for
an ordinal `γ`, with the indiscernibles collapsing to an increasing family `γ^{T,α}_ξ`, `ξ < α`.
Define `Γ^{T,α}` (Definition 7.5).

*Needs:* TransitiveModelsAndAbsoluteness §4.1; ConstructibleUniverse §1.4; §0.2.

### 1.2 Properties II–IV

Define **Property II** (unboundedness: for limit `α` the indiscernibles are cofinal in the
ordinals of `M(T, α)`), **Property III** (for `α` limit, the ordinals of `M(T, α)` below
`γ^{T,α}_ξ` are those of the Skolem hull of the indiscernibles below it) and **Property IV**
(remarkability, in the form of Lemma 7.15). Prove Lemmas 7.10, 7.12 and 7.15 as stated there, and:

- **Lemma 7.13**: under Properties I–III, `|γ^{T,α}_ξ| = |ξ|` for infinite `ξ`, and
  `M(T, λ) = L_λ` for every uncountable cardinal `λ`;
- **Corollary 7.14**: for uncountable cardinals `κ < λ`, `L_κ ≺ L_λ`, and `L_κ ⊨ ZFC`;
- **Lemma 7.16**: under Properties I–IV, for every infinite `α`, `Γ^{T,α}` is closed, and
  `λ ∈ Γ^{T,λ}` for every cardinal `λ > α`;
- **Lemma 7.17**: at most one blueprint has Properties I–IV;
- **Lemma 7.18** and **Corollary 7.19**: under Properties I–IV, for a limit ordinal `α < β`, the
  Skolem hull in `M(T, β)` of the first `α` indiscernibles is `L_{γ^{T,β}_α}`, and
  `γ^{T,β}_ξ = γ^{T,α}_ξ` for `ξ < α`.

*Needs:* §1.1.

### 1.3 `0#`

Define `0#` (Definition 7.20) as the unique blueprint with Properties I–IV when it exists, coded as
the set of codes in `ℕ` of its sentences, and the class of *Silver indiscernibles*
`I = {γ_ξ | ξ ∈ On}`, with `γ_ξ = γ^{0#,α}_ξ` for any limit `α > ξ`. Prove **Theorem 7.21**: if
some `λ` satisfies `λ → (ω₁)^{<ω}_2`, then `0#` exists; and if `0#` exists then `I` is closed and
unbounded, contains every uncountable cardinal, `L` is the Skolem hull of `I`, and for limit
`α < β`, `L_{γ_α}` is the Skolem hull of `{γ_ξ | ξ < α}` and `L_{γ_α} ≺ L_{γ_β}`.

*Needs:* Tau Ceti `TauCeti.IsHomogeneousOn`; §§0.2, 1.2.

**Checks.**

- If `0#` exists, `ℵ₁, ℵ₂` and `ℵ_ω` are members of `I`, and `L_{ℵ₁} ≺ L_{ℵ_ω}` (Corollary 7.14).

### 1.4 Silver indiscernibles as a characterization

Define `SilverIndiscernibles I` for a class `I` of ordinals: `I` is closed and unbounded, contains
every uncountable cardinal, any two increasing tuples from `I` of the same length satisfy the same
formulas in `L`, and every element of `L` is definable in `L` from finitely many members of `I`.
Prove:

- `0#` exists exactly when some class `I` satisfies `SilverIndiscernibles I`, and then `I` is the
  class of §1.3;
- `0#` exists exactly when, for some uncountable limit ordinal `α` with `L_α ⊨ Theory.zf`, some
  set of ordinals below `α` of order type `ω₁` is indiscernible in `L_α`.

*Needs:* §§1.1–1.3.

### 1.5 Consequences of `0#`

Assume that `0#` exists. Prove (Kanamori–Magidor, Theorem 7.22 and the remarks after 7.21):

- every uncountable cardinal is inaccessible in `L`;
- `|P(α) ∩ L| = |α|` for every infinite ordinal `α`; in particular `P(ω) ∩ L` is countable;
- the shift `γ_ξ ↦ γ_{ξ+1}` extends uniquely to an elementary embedding of `L` into itself, which
  is not the identity;
- `0#` is not constructible, and the satisfaction relation of `L` restricted to formulas with
  parameters from `I` is computable from `0#`: a constructible subset of `ω` is computable from
  `0#`.

*Needs:* ConstructibleUniverse §3.2; §§1.3–1.4.

**Checks.**

- Under `V = L`, `0#` does not exist: `ℵ₁` would be inaccessible in `L = V`.

### Dependencies

Layer 1 uses Layer 0, ConstructibleUniverse §§1.4, 3.2 and TransitiveModelsAndAbsoluteness §4.1.

## Layer 2: embeddings of `L` and large cardinals

### 2.1 Kunen's theorem

Prove: if `j : L ↪ₑ[Language.set] L` is an elementary embedding that moves some set, then `0#`
exists. With §1.5, `0#` exists exactly when such an embedding exists.

Route (Paris's proof; Kanamori–Magidor, §10, pp. 152–155). Let `κ` be the critical point
(TransitiveModelsAndAbsoluteness §5.2). The sets `X ⊆ κ` in `L` with `κ ∈ j(X)` form an
`L`-ultrafilter `U`. The ultrapower of `L` by `U` with functions in `L` embeds into `L` through
`[f] ↦ j(f)(κ)`, so it is well-founded and its collapse is `L`. Iterating gives decreasing
classes `M_α` with fixed points `ρ_α`, the facts (a)–(e) there, and a set of indiscernibles of
order type `ω₁` for some `L_β`; §1.4 then gives `0#`.

*Needs:* TransitiveModelsAndAbsoluteness §§4.1, 5.2–5.3; MeasurableCardinalsAndUltrapowers §3.1;
ConstructibleUniverse §§1.3, 2.1; §§1.4–1.5.

### 2.2 `0#` from large cardinals

Prove:

- if some cardinal is measurable then `0#` exists: the ultrapower embedding `j_U` restricts to an
  elementary embedding of `L` into `L^{M_U} = L` with critical point `κ`;
- if `λ → (ω₁)^{<ω}_2` for some `λ`, in particular if some cardinal is Ramsey, then `0#` exists.

*Needs:* MeasurableCardinalsAndUltrapowers §§1.2, 1.4, 2.2–2.3; ConstructibleUniverse §1.3;
§§1.3, 2.1.

**Checks.**

- A measurable cardinal gives a nontrivial elementary embedding of `L` into itself whose critical
  point is the measurable cardinal itself, while the critical point of the embedding of §1.5 is
  the least Silver indiscernible, which is countable.

### Dependencies

Layer 2 uses Layer 1, MeasurableCardinalsAndUltrapowers §§1.2, 1.4, 2.2–2.3, 3.1,
ConstructibleUniverse §§1.3, 2.1 and TransitiveModelsAndAbsoluteness §§4.1, 5.2–5.3.

## Layer 3: the covering lemma

### 3.1 Ultrapowers of levels of `L` by an embedding

For a `Σ₁`-elementary `π : J_κ̄ → J_κ`, an ordinal `β ≤ κ` and a limit `α ≥ κ̄`, define
`Ult_n(J_α, π, β)` as FineStructureOfL's `Ult_n(J_α; E)` for the extender `E` derived from `π`
with length `β` (Mitchell, Definition 3.8). Prove:

- **Proposition 3.9** (Łoś) for `Σ₀` formulas;
- **Proposition 3.11**: with `β̄` least such that `π(β̄) ≥ β`, the ultrapower is defined exactly
  when `ρ_n(J_α) > β̄`, or `ρ_n(J_α) ≥ β̄` and the range of `π` is cofinal in `β`;
- **Lemma 3.10**, in the form used below: if the ultrapower is well-founded, it is a `J_{α̃}`, the
  extended map `π̃ : J_α → J_{α̃}` is `rΣ_{n+1}` elementary and extends `π`, and `π̃` commutes with
  the `Σ_{n+1}` Skolem functions.

*Needs:* FineStructureOfL §§3.2, 4.1–4.2, 5.1.

### 3.2 Suitable sets and the basic construction

Call `X ⊆ L` *suitable* (Mitchell, Definition 3.14) when `X ≺₁ J_κ` for some `κ` and, with
`π : J_κ̄ ≅ X` the inverse of the collapse, `Ult_n(J_α, π, β)` is well-founded whenever it is
defined. Assume that `0#` does not exist. Prove:

- **Lemma 3.12**: if `X ≺₁ J_κ` is suitable, there are a cardinal `ρ < κ` of `L` and `h ∈ L`
  with `X = h''(ρ ∩ X)`; and `X ∩ J_ρ` is suitable for every cardinal `ρ < κ` of `L`;
- **Corollary 3.13**: every suitable set is a member of `L`.

Route. For `X` with `sup X = κ`, `κ ⊄ X`, take `(α, n)` lexicographically largest with
`Ult_n(J_α, π, κ)` defined. If `α` is the height of `L`, `π̃ : L → L` is a nontrivial elementary
embedding and §2.1 gives `0#`. Otherwise soundness of `J_α` (FineStructureOfL §5.1) gives
`J_α = h̄''ρ̄` for `ρ̄ = ρ_{n+1}(J_α) < κ̄`, and `X = J_κ ∩ h̃''(X ∩ ρ)` with `h̃ ∈ L`.

*Needs:* FineStructureOfL §§1.4, 2.3, 5.1; ConstructibleUniverse §0.3; §§2.1, 3.1.

### 3.3 Countably closed sets

Call `X ≺₁ J_κ` *countably closed* (Definition 3.15) when `X = Y ∩ J_κ` for some `Y ≺ H_λ`,
`λ ≥ κ`, closed under `ω`-sequences. Prove **Proposition 3.16**: every countably closed
`X ≺₁ J_κ` is suitable, hence, if `0#` does not exist, a member of `L`. Deduce that if `0#` does
not exist, every set `x` of ordinals is covered by some `y ∈ L` with `|y| ≤ |x|^ℵ₀`.

Route. An ultrapower defined from `π` is the ultrapower by an extender that is `ℵ₀`-complete,
by FineStructureOfL §4.4 (Lemma 8.14) applied to the collapse of `Y`, so it is well-founded
(Corollary 8.13).

*Needs:* TransitiveModelsAndAbsoluteness §§0.4, 3.3; FineStructureOfL §4.4; §3.2.

### 3.4 Witnesses to unsuitability

Define *witnesses to the unsuitability* of `X ≺₁ J_κ` (Definition 3.18): `ω`-chains of
`Σ₀`-elementary maps `i_k : m_k → m_k+1` in `X` whose direct limit pulled back along `π⁻¹` is a
`Σ_n` code of some `J_α` and whose direct limit is not the code of a well-founded `J_α̃`, with
critical points nondecreasing and `m_k ∈ m_{k+1}`; their *support* and *height*; *minimal*
witnesses. Prove **Lemma 3.19** and **Corollaries 3.20–3.21**: `X` is unsuitable exactly when it
has a witness; a witness for `X` contained in `X' ≺₁ X` is a witness for `X'`, minimality
transfers as stated there, and a witness is not a member of any `Y ≺₁ H_τ` with `X = Y ∩ J_κ`; the
union of an increasing sequence of suitable sets of uncountable cofinality is suitable.

*Needs:* TransitiveModelsAndAbsoluteness §§0.4, 5.5; FineStructureOfL §4.2; §§3.1–3.3.

### 3.5 The covering lemma

For a cardinal `δ` with `ω < δ < κ`, define `Col(δ⁺, J_κ)`, the functions `σ : ξ → J_κ` with
`ξ < δ⁺`, with its closed unbounded and stationary subsets, and prove Fodor's lemma for it and
**Proposition 3.23**. Prove **Lemma 3.22**: the suitable sets are unbounded in `[J_κ]^δ`, and
**Lemma 3.17**. Prove **Jensen's covering lemma** (Mitchell, Theorem 1.1): if `0#` does not exist,
then for every set `x` of ordinals there is `y ∈ L` with `x ⊆ y` and `|y| = max(|x|, ℵ₁)`.

*Needs:* Mathlib `IsStationary`, `Cardinal.IsRegular`; §§3.2–3.4.

### Dependencies

Layer 3 uses Layer 2, FineStructureOfL §§1.4, 2.3, 3.2, 4.1–4.2, 4.4, 5.1, ConstructibleUniverse
§0.3 and TransitiveModelsAndAbsoluteness §§0.4, 3.3, 5.5.

## Layer 4: consequences for cardinals

### 4.1 Singular cardinals and successors

Assume that `0#` does not exist. Prove:

- every singular cardinal is singular in `L`, and `(κ⁺)^L = κ⁺` for every singular cardinal `κ`;
- if `κ ≥ ℵ₂` is regular in `L`, then `cf κ = |κ|`.

Prove that `ℵ_ω` is regular in `L` exactly when `0#` exists (Kanamori–Magidor, Theorem 7.25 and
§29), and **Jensen's dichotomy**: either every uncountable set of ordinals is a subset of a
constructible set of the same cardinality, or every uncountable cardinal is inaccessible in `L`.

*Needs:* Mathlib `Ordinal.cof`; TransitiveModelsAndAbsoluteness §0.2; §§1.5, 3.5.

### 4.2 The singular cardinal hypothesis

Prove (Mitchell, Theorem 2.1): if `0#` does not exist, then `λ ^ cf λ = max (λ⁺) (2 ^ cf λ)` for
every singular cardinal `λ`, and `2 ^ λ = λ⁺` for every singular strong limit `λ`.

Route. A function `cf λ → λ` is determined by a covering set in `L` of cardinality
`max(ℵ₁, cf λ)` and a function from `cf λ` into it; GCH in `L` (ConstructibleUniverse §3.3) and
§4.1 count them.

*Needs:* Mathlib `Cardinal.power`, `Ordinal.cof`, `Cardinal.IsStrongLimit`; ConstructibleUniverse
§3.3; §§3.5, 4.1.

**Checks.**

- For `λ = ℵ_ω`: if `0#` does not exist then `ℵ_ω ^ ℵ₀ = max (ℵ_{ω+1}) (2 ^ ℵ₀)`.

### Dependencies

Layer 4 uses Layers 1–3, ConstructibleUniverse §3.3 and TransitiveModelsAndAbsoluteness §0.2.

## Scope and ownership

This roadmap owns Ehrenfeucht–Mostowski blueprints for `L`, `0#` and its properties, Silver
indiscernibles, Kunen's theorem on elementary embeddings of `L`, `0#` from measurable cardinals and
from `λ → (ω₁)^{<ω}_2`, the covering lemma for `L` with Mitchell's suitable sets and witnesses, and
the consequences for singular cardinals and the singular cardinal hypothesis.

Ramsey cardinals and the iterated ultrapowers of measurable cardinals are
MeasurableCardinalsAndUltrapowers; the general theory of fine structure is FineStructureOfL.

Outside this roadmap:

- sharps of other sets and inner models (`x#`, `0†`), the Dodd–Jensen core model and covering
  lemmas for core models with measurable cardinals or beyond;
- the strong covering lemma beyond Lemma 3.17, Magidor's covering theorem and the covering
  properties of `L[U]`;
- `0#` as a `Π¹₂` singleton and descriptive set theory of `0#`, including the equivalence of `0#`
  with `Π¹₁` determinacy;
- forcing over `L` and generic reals over `L` (Forcing).

## Exact supplier contracts

### From Mathlib

- `FirstOrder.Language.withConstants`, `FirstOrder.Language.Theory.IsComplete`,
  `FirstOrder.Language.Theory.IsSatisfiable`, `FirstOrder.Language.ElementaryEmbedding`,
  `IsClub`, `IsStationary`, `Ordinal.cof`, `Cardinal.IsRegular`, `Cardinal.IsStrongLimit`,
  `Cardinal.aleph`, `Cardinal.power`.

### From Tau Ceti

- `FirstOrder.Language.set`, `FirstOrder.Language.Theory.zf`, `TauCeti.IsHomogeneousOn`.

### From ConstructibleUniverse

- §0.3 (`constructibleUniverse`), §1.3 (absoluteness of `L` in inner models), §1.4 (the axiom of
  constructibility), §2.1 (the uniform definition of `<_L`), §3.2 (constructible subsets of a
  cardinal), §3.3 (GCH in `L`).

### From FineStructureOfL

- §1.4 (condensation), §2.3 (projecta and soundness), §3.2 (upward extension and the term model),
  §§4.1–4.2 (extenders and fine ultrapowers), §4.4 (completeness and well-foundedness), §5.1
  (soundness of every `J_α`).

### From MeasurableCardinalsAndUltrapowers

- §1.2 (`IsMeasurable`), §1.4 (`IsRamsey`), §§2.2–2.3 (the ultrapower by a measure), §3.1 (model
  ultrafilters and their ultrapowers), at `u = 0`.

### From TransitiveModelsAndAbsoluteness

- §0.1 (the structure on a class), §0.2 (cardinals in a class), §0.4 (`H_κ`), §3.3 (elementary
  substructures of `H_θ`), §4.1 (the transitive collapse), §§5.2–5.3 (critical points), §5.5
  (direct limits), at `u = 0`.

## References

- A. Kanamori and M. Magidor, *The evolution of large cardinal axioms in set theory*, in Higher
  Set Theory, Lecture Notes in Mathematics 669, Springer, 1978, pp. 99–275,
  [doi:10.1007/BFb0103104](https://doi.org/10.1007/BFb0103104): §7, "Indiscernibles and the
  Story of `0#`", pp. 131–141; §10, pp. 152–155 (Kunen's theorem by Paris's proof); §29 (the
  covering lemma).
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
  Springer, 2003: Chapter 18, "Large Cardinals and L".
