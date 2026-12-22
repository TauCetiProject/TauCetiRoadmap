# Roadmap: the fine structure of the constructible hierarchy

**Summary.** Jensen's fine structure theory studies definability over the levels of the
constructible hierarchy, one quantifier at a time. Its levels are those of the hierarchy `J_α`,
indexed by limit ordinals: `J_{α+ω}` is the closure of `J_α ∪ {J_α}` under the *rudimentary*
functions, the functions generated from `x \ y`, `{x, y}` and unions over a set by composition. Over
a level `M = J_α` the theory introduces the *projecta* `ρ_n(M)`, which for the sound structures
`J_α` are the least ordinals over which `M` defines by a `Σ_n` formula a new subset, the *standard
codes* that compress `Σ_{n+1}` definability over `M` to `Σ₁` definability over a smaller structure
`M^n`, and *standard parameters* and *soundness*, which say that `M` is the `Σ_{n+1}` hull of its
projectum and a finite set of ordinals.

The headline theorems are these.

- **Rudimentary functions and `Def`.** For a transitive set `U`, the subsets of `U` in the
  rudimentary closure of `U ∪ {U}` are exactly the subsets of `U` definable over `(U, ∈)` with
  parameters. So `J_{α+ω} ∩ P(J_α) = Def(J_α)`, and `L_α ⊆ J_{ω·α} ⊆ L_{ω·α}` for every ordinal
  `α`; in particular `J_α = L_α` whenever `ω·α = α`, and the union of the `J_α` is `L`.
- **`Σ₁` structure.** Each `J_α` has a `Σ₁` Skolem function defined by a single `Σ₁` formula
  uniformly in `α`, and a partial map of `α` onto `J_α` that is `Σ₁` over `J_α`. A
  transitive structure that is `Σ₁`-elementarily embedded in a `J_α` is a `J_β` (condensation).
  Each `J_α` is *acceptable*: a new subset of `τ` appearing at level `ξ + ω` brings with it a map
  of `τ` onto `ξ`.
- **Extension of embeddings.** A `Σ₀`-elementary map between the `n`-th reducts of two acceptable
  structures, taken at very good parameters, extends uniquely to a weakly `rΣ_{n+1}` elementary map
  between the structures, which is `rΣ_{n+1}` elementary when the map of reducts is `Σ₁`-elementary;
  conversely, a structure that maps into an `n`-th reduct is itself a reduct, and an embedding of a
  reduct into a well-founded structure that preserves well-foundedness of rudimentary relations
  lifts to the full structure.
- **Fine ultrapowers.** Extenders over acceptable structures, the extender derived from an
  embedding, the `Σ₀` and `rΣ_{n+1}` ultrapowers by an extender, the preservation of projecta and
  standard parameters by ultrapowers by close extenders, and the well-foundedness of ultrapowers
  by countably complete extenders.
- **The fine structure of `L`.** Every `J_α` is acceptable, sound and solid. For every `n ≥ 1`,
  every `Σ_n` relation over `J_α` is uniformized by a `Σ_n` partial function over `J_α` (Jensen's
  uniformization theorem). If every set is constructible, `□_κ` holds for every uncountable
  cardinal `κ`.

ConstructibleUniverse supplies the operator `Def`, the levels `L_α` and the class `L`.
TransitiveModelsAndAbsoluteness supplies the Lévy hierarchy, `Σ_n`-elementary maps and transitive
classes. This roadmap feeds ZeroSharpAndTheCoveringLemma, whose proof of the covering lemma runs
on the soundness of the `J_α`, condensation, the extension of embeddings and fine ultrapowers.

Layer 0 builds the rudimentary functions, the hierarchies `S_α` and `J_α`, and set theory with one
predicate. Layer 1 treats `J`-structures, `Σ₁` satisfaction and Skolem functions, condensation and
acceptability, and compares `J` with `L`. Layer 2 builds projecta, standard codes and reducts, good
and very good parameters, standard parameters, `rΣ_{n+1}` elementary maps and solidity. Layer 3
proves the downward and upward extension of embeddings. Layer 4 builds fine ultrapowers. Layer 5
proves that every `J_α` is acceptable, sound and solid, the uniformization theorem, and `□` under
`V = L`.

## Conventions

- **Universe.** Everything is stated in universe `0`: sets are `ZFSet.{0}`, ordinals
  `Ordinal.{0}`. TransitiveModelsAndAbsoluteness is used at `u = 0`.
- **Indexing.** The hierarchy `J_α` is indexed by limit ordinals, following Schindler–Zeman:
  `J_0 = ∅`, `J_{α+ω} = rud(J_α ∪ {J_α})`, unions at limits of limits, so `J_α ∩ On = α` and
  `J_ω = V_ω`. Jensen's original `J_α` is `J_{ω·α}` here. In Lean, `jensen α` is the level `S_α` of
  the auxiliary hierarchy of §0.3, which is `J_α` for every limit `α`; statements about `J_α`
  assume `Order.IsSuccLimit α`.
- **Pure `L`.** The theory is developed for the pure hierarchy, without a predicate in the
  construction (Schindler–Zeman's `A = ∅`), and for *`J`-structures* `⟨J_α, B⟩` with one further
  predicate `B`, which the reducts of Layer 2 need. A `J`-structure is a structure for the language
  `set⁺` of §0.4, with membership and the predicate `B ∩ J_α`.
- **Formula classes.** `Σ_n` and `Π_n` for `set⁺` formulas are those of §1.1, built over the `Δ₀`
  formulas of `set⁺` of §0.4 as TransitiveModelsAndAbsoluteness §1.1 builds
  them over `Δ₀` formulas of set theory; the predicate counts as atomic. For a structure `M` and a
  set `X ⊆ M`, `Σ_n^M(X)` is the class of relations on `M` defined over `M` by a `Σ_n` formula
  with parameters from `X`, and `Σ_n^M = Σ_n^M(M)`.
- **Formula codes.** Statements that quantify over formulas inside a structure, such as uniform
  satisfaction and Skolem functions, code formulas by natural numbers through a computable
  injection of `set⁺` formulas into `ℕ` in which a proper subformula has a smaller code, fixed once
  through Mathlib's `FirstOrder.Language.BoundedFormula.encoding`.
- **Embeddings.** `π : M → N` is `Σ_n`-elementary (written `π : M →_{Σ_n} N`) in the sense of
  TransitiveModelsAndAbsoluteness §1.2, for `set⁺`; the critical point is the least ordinal moved.
  `π` is *cofinal* when every element of `N` is a member of `π(x)` for some `x ∈ M`, as in
  TransitiveModelsAndAbsoluteness §1.2; for the transitive structures here, which are closed
  under `x ↦ {x}`, this is equivalent to Schindler–Zeman's form (every element of `N` is a subset
  of some `π(x)`, Definition 1.19).
- **Finite sets of ordinals.** `[X]^{<ω}` is the set of finite subsets of `X`; a finite set of
  ordinals is identified with its decreasing enumeration.
- **Ill-founded structures.** The term models of §3.2 and the ultrapowers of Layer 4 are
  `set⁺`-structures on a type, possibly ill-founded. Their *well-founded part* is the substructure
  of the elements below which membership is well-founded; when it is transitive in the structure,
  its transitive collapse (TransitiveModelsAndAbsoluteness §4.1) is a transitive set, with which it
  is identified. A structure is *well-founded* when it equals its well-founded part.
- **Locators.** Schindler–Zeman is cited by numbered item (Definition, Lemma, Theorem) of their
  chapter, Jensen by lemma or theorem of his 1972 paper as cited there.

## Layer 0: rudimentary functions and the Jensen hierarchy

### 0.1 Rudimentary functions

Define, for a class `B` of sets, the *rudimentary in `B`* functions `(Fin k → ZFSet) → ZFSet` as
the least class containing the projections, `x ↦ x_i \ x_j`, `x ↦ {x_i, x_j}`, `x ↦ x_1 ∩ B`, and
closed under composition and under `f ↦ (x ↦ ⋃_{y ∈ x_1} f(y, x_2, …, x_k))` (Schindler–Zeman,
Definition 1.1); *rudimentary* means rudimentary in `∅` (`IsRud`). A relation is rudimentary in
`B` when it is the set of arguments at which some rudimentary in `B` function is nonempty
(Definition 1.2). Prove:

- the closure properties of Proposition 1.3: non-membership and membership in `B` are
  rudimentary in `B`; rudimentary in `B` relations are closed under complement, intersection and
  bounded quantification; definition by cases and `y ∩ {z | R(z, x)}` preserve rudimentariness;
- `x ∪ y`, `{x_1, …, x_k}`, ordered pairs and tuples, `x × y` are rudimentary;
- the fifteen functions `F_0, …, F_14` of Schindler–Zeman, §1 (`{x, y}`, `x \ y`, `x × y`,
  `{⟨u, z, v⟩ | z ∈ x ∧ ⟨u, v⟩ ∈ y}`, `{⟨u, v, z⟩ | z ∈ x ∧ ⟨u, v⟩ ∈ y}`, `⋃ x`, `dom x`,
  `∈ ∩ (x × x)`, `{x''{z} | z ∈ y}`, `⟨x, y⟩`, `x''{y}`, `⟨left y, x, right y⟩`,
  `⟨left y, right y, x⟩`, `{left y, ⟨right y, x⟩}`, `{left y, ⟨x, right y⟩}`, with `left` and
  `right` the coordinates of an ordered pair and `∅` elsewhere), defined here as `basisFn` with
  `pairLeft`, `pairRight`, `triple` and `relImage` for `left`, `right`, triples and `x''{z}`, are
  rudimentary (`isRud_basisFn`);
- every relation defined by a `Δ₀` formula of set theory is rudimentary, and every relation
  defined by a `Δ₀` formula of `set⁺` whose predicate is read as `B` is rudimentary in `B`;
- **the basis theorem**: every rudimentary function is a composition of projections and the
  functions `F_0`–`F_14` (Jensen, Lemma 1.8, as cited by Schindler–Zeman, §1 after Lemma 1.7).

Route for the basis theorem: induction on the generation of rudimentary functions, as in Jensen's
proof of his Lemma 1.8; Schindler–Zeman's list includes Jensen's.

*Needs:* Mathlib `ZFSet.pair`, `ZFSet.prod`, `ZFSet.sUnion`; Tau Ceti
`FirstOrder.Language.BoundedFormula.IsDeltaZero`; §0.4.

**Checks.**

- `x ↦ ⋃ x` and `x ↦ x ∪ {x}` are rudimentary; the constant function with value `ω` is not, since
  a rudimentary function takes hereditarily finite values at hereditarily finite arguments.

### 0.2 Rudimentary closure and definability

For a set `U` define `rud(U)`, the set of the values of rudimentary functions at tuples from `U`.
Prove:

- `rud(U)` is a set, includes `U`, is closed under every rudimentary function, and is transitive
  when `U` is;
- **Lemma 1.4**: for transitive `U`, `P(U) ∩ rud(U ∪ {U}) = Def(U)`, the operator of
  ConstructibleUniverse §0.1 (`rud_inter_powerset_eq_definableSubsets`, with `definableSubsets`
  for `Def`);
- **Lemma 1.5** (`Σ₀` comprehension): if `U` is transitive and closed under rudimentary functions,
  every element of `U` lies in a transitive element of `U`, and `B ∩ u ∈ U` for every `u ∈ U`, then
  for every `Δ₀` formula of `set⁺` with parameters in `U`, its predicate read as `B`, and every
  `x ∈ U` the subset of `x` it defines is in `U`.

*Needs:* ConstructibleUniverse §0.1; §§0.1, 0.4.

**Checks.**

- `rud({∅}) = V_ω`.

### 0.3 The hierarchies `S` and `J`

Define the operator `S(U) = ⋃_{i ≤ 14} F_i''(U ∪ {U})²` with the fifteen functions `F_0, …, F_14` of
§0.1 (Schindler–Zeman's `F_15`, which intersects with the predicate of the construction, is absent
for pure `L`) (`jensenStep`), the hierarchy `S_0 = ∅`, `S_{α+1} = S(S_α)`, unions at limits, and
`J_α = S_α` (`jensen`).
Prove, for every ordinal `α` and every limit ordinal `λ` (Schindler–Zeman, §1):

- every `S_α` is transitive, `S_α ⊆ S_β` for `α ≤ β`, and `S_α ∈ S_{α+1}`;
- `J_λ` is closed under rudimentary functions, `J_λ ∩ On = λ` (`ordinalOf_jensen`, with
  `ordinalOf A` the least ordinal that is not a member of `A`), and `J_{λ+ω} = rud(J_λ ∪ {J_λ})`
  (`jensen_add_omega`); the same holds for `λ = 0` with `J_ω = V_ω`;
- **Lemma 1.7**: `P(J_λ) ∩ J_{λ+ω} = Def(J_λ)` (`sep_subset_jensen_add_omega`);
- **Lemma 1.8**: for every relation `B` that is `Σ₀`-definable over `J_λ` with parameters,
  `⟨J_λ, B⟩` is amenable: `B ∩ x ∈ J_λ` for every `x ∈ J_λ`;
- `|J_λ| = |λ|` for every infinite limit `λ`;
- an amenable structure `⟨J_λ, B⟩` is closed under the functions rudimentary in `B`.

*Needs:* Mathlib `Ordinal.limitRecOn`, `Ordinal.toZFSet`, `ZFSet.range`; ConstructibleUniverse
§0.1; §§0.1–0.2.

**Checks.**

- `S_n` is finite for every natural number `n`, and `J_ω = S_ω = V_ω`.
- `S_{ω+1}` is not closed under `x ↦ {x}`: each `F_i` raises rank by at most a fixed finite
  amount, so every element of `S_{ω+1}` has rank at most `ω + c` for one natural number `c`, while
  `S_ω = V_ω` is an element of `S_{ω+1}` of rank `ω` (it is `F_1(V_ω, ∅)`) and `c + 1` iterated
  singletons of `V_ω` have rank `ω + c + 1`.

### 0.4 Set theory with one predicate

Define `set⁺`, the sum (`FirstOrder.Language.sum`) of Tau Ceti's `FirstOrder.Language.set` with a
language whose only symbol is a unary relation symbol `P`, and its `Δ₀` formulas: the least class
of formulas containing the atomic ones, `P t` among them, and closed under the propositional
connectives and the bounded quantifiers `∀ x ∈ t` and `∃ x ∈ t`. For a set `U` and a class `B`,
`⟨U, B⟩` is the `set⁺`-structure on `U` with membership and with `P` read as `B ∩ U`. This language
belongs in Layer 0 of AdmissibleSets, which defines it in its §0.4 together with Kripke–Platek set
theory in it. Prove:

- if `U ⊆ W` are transitive sets, every `Δ₀` formula of `set⁺` with parameters in `U` has the same
  truth value in `⟨U, B⟩` and in `⟨W, B⟩`;
- a `Δ₀` formula of `FirstOrder.Language.set` maps along `FirstOrder.Language.LHom.sumInl` to a
  `Δ₀` formula of `set⁺` that holds in `⟨U, B⟩` exactly where the original holds in `U`; and with
  `B = ∅` a `Δ₀` formula of `set⁺` holds in `⟨U, ∅⟩` exactly where the formula of set theory
  obtained by replacing each atomic formula `P t` by falsity holds in `U`.

Route for the first: induction on `Δ₀` formulas, as in Tau Ceti's
`FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`; for `t ∈ U`, `t ∈ B ∩ U` exactly
when `t ∈ B ∩ W`.

*Needs:* Mathlib `FirstOrder.Language.sum`, `FirstOrder.Language.LHom.sumInl`; Tau Ceti
`FirstOrder.Language.set`, `FirstOrder.Language.BoundedFormula.IsDeltaZero`,
`FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`.

### Dependencies

§§0.1–0.2 use the language of §0.4, and §§0.2–0.3 use ConstructibleUniverse §0.1.

## Layer 1: `J`-structures and `Σ₁` definability

### 1.1 `J`-structures and the Lévy hierarchy for `set⁺`

Define the `Σ_n` and `Π_n` formulas of `set⁺` as in TransitiveModelsAndAbsoluteness §1.1 over the
`Δ₀` formulas of `set⁺` (§0.4), and `Σ_n`-elementary maps of
`set⁺`-structures as in TransitiveModelsAndAbsoluteness §1.2. TransitiveModelsAndAbsoluteness
states its results for the language `set` only; the `set⁺` versions of its §§1.1–1.2 (closure of
the classes under bounded quantification and the propositional connectives, composition of
`Σ_n`-elementary maps, and the Tarski–Vaught test) are targets of this section, proved as there.
For the language `set`, `Suggested.lean` restates the classes and maps of
TransitiveModelsAndAbsoluteness §§1.1–1.2 under their names, `IsLevySigma`, `IsLevyPi` and
`IsSigmaElementary`.

Define a *`J`-structure* as a pair `⟨J_α, B⟩` with `α` a limit ordinal that is amenable
(Definition 1.9), and `Σ_n^M(X)`. Prove that `⟨J_α, ∅⟩` is a `J`-structure, and that a
`J`-structure `⟨J_α, B⟩` determines `α` and `B ∩ J_α`.

*Needs:* TransitiveModelsAndAbsoluteness §§1.1–1.2; §§0.3–0.4.

### 1.2 Uniform definability of the hierarchy

Define Schindler–Zeman's well-order `<_β` of `S_β`, by recursion: at limits the union, and at
successors `β = β̄ + 1` the old elements first, then the new ones ordered by their
`<_{β̄,lex}`-least representation `F_i(u, v)`, where `u, v ∈ S_β̄ ∪ {S_β̄}`, the order `<_β̄` is
extended to `S_β̄ ∪ {S_β̄}` by putting `S_β̄` last, and `<_{β̄,lex}` is the lexicographic order of
the triples `(i, u, v)`. Prove, for every `J`-structure `M = ⟨J_α, B⟩`:

- **Lemma 1.10**: for `β < α` the sequence `⟨S_γ | γ < β⟩` is in `J_α`, and "`x = S_γ`" is `Σ₁`
  over `J_α` by a formula independent of `α`;
- **Lemma 1.11**: `<_β` well-orders `S_β`, `<_γ` is an initial segment of `<_β` for `γ ≤ β`, for
  `β < α` the sequence `⟨<_γ | γ < β⟩` is in `J_α`, and "`x = <_γ`" is uniformly `Σ₁` over `J_α`.

*Needs:* §§0.3, 1.1.

### 1.3 `Σ₁` satisfaction and the `Σ₁` Skolem function

Prove, for `J`-structures (Schindler–Zeman, §1):

- **Propositions 1.12–1.13**: `Σ₀` satisfaction over a `J`-structure is `Δ₁`, uniformly;
- **Theorem 1.14**: there is a `Σ₁` formula `Φ(i, a)` such that for every `J`-structure `M`, every
  `Σ₁` formula `φ` with code `i` and every assignment `a`, `M ⊨ φ[a]` exactly when `M ⊨ Φ(i, a)`;
- **Theorem 1.15**: there is a `Σ₁` formula `Ψ(i, a, y)` defining, in every `J`-structure `M`, a
  partial `Σ₁` Skolem function `h_M`: whenever `φ_i = ∃ v φ_j` and `M ⊨ φ_i[a]`, then
  `h_M(i, a)` is defined and `M ⊨ φ_j[a, h_M(i, a)]`;
- consequently, for every `Σ₁` formula `φ(x, y, w⃗)` there is a `Σ₁` formula `ψ(x, y, w⃗)` such
  that in every `J`-structure `M` and for all `w⃗` in `M`, `ψ` defines a partial function of `x`
  that is defined exactly where `∃ y φ` holds and whose graph is contained in that of `φ`
  (`exists_uniform_sigma_one_uniformization` for the pure levels);
- for `X ⊆ M` the *`Σ₁` hull* `h_M''(ω × X^{<ω})` is the least `Σ₁`-elementary substructure of `M`
  containing `X`;
- **Lemma 1.17**: there is a `Σ₁^M` surjection of `[α]^{<ω}` onto `J_α`; if `α` is closed under
  Gödel pairing there is a `Σ₁^M` surjection of `α` onto `J_α`; and for every `α` there is a
  `Σ₁^M` partial map of `α` onto `J_α` (`exists_sigma_one_surjection` for the pure levels).

*Needs:* §§1.1–1.2.

### 1.4 Condensation

Prove **Theorem 1.16**: if `M = ⟨J_α, B⟩` is a `J`-structure, `M̄` is a transitive
`set⁺`-structure and `π : M̄ →_{Σ₁} M`, then `M̄ = ⟨J_ᾱ, B̄⟩` for some `ᾱ ≤ α` and `B̄`, and it is a
`J`-structure. For the pure levels this is `exists_eq_jensen_of_isSigmaElementary`.

*Needs:* §§1.2–1.3.

**Checks.**

- A `Σ₀`-elementary map does not suffice: the inclusion of the transitive set `ω + 1` in `J_{ω·2}`
  is `Σ₀`-elementary and `ω + 1` is not a level `J_ᾱ`.

### 1.5 Acceptability

Define the *Q-formulas* (Definition 1.18), the formulas `∀u ∃v (u ⊆ v ∧ ψ(v, x⃗))` with `ψ` a
`Σ₁` formula of `set⁺`, and the *acceptable* `J`-structures: `⟨J_α, B⟩` such that whenever `ξ < α`
is a limit ordinal, `τ < ξ`, and some subset of `τ` is in `J_{ξ+ω}` and not in `J_ξ`, then `J_{ξ+ω}`
contains a surjection of `τ` onto `ξ` (Definition 1.20; `IsAcceptable` for the pure levels). Prove:

- Q-formulas are preserved downward by `Σ₁`-elementary maps and upward by cofinal
  `Σ₁`-elementary maps between transitive structures;
- **Lemma 1.21**: there is a Q-sentence that a transitive structure closed under pairing
  satisfies exactly when it is an acceptable `J`-structure;
- **Corollary 1.22**: acceptability passes down along `Σ₁`-elementary maps, and up along
  Q-preserving maps, in particular cofinal `Σ₀`-elementary ones;
- **Lemmas 1.23–1.24**: for `M = J_α` acceptable and `ρ ∈ M` an infinite cardinal in `M`, every
  subset in `M` of an element of `J_ρ` is in `J_ρ`; if `ρ` is a successor cardinal in `M`, every
  `a ⊆ J_ρ` in `M` of cardinality below `ρ` in `M` is in `J_ρ`;
- **Corollaries 1.25–1.27**: in these situations `J_ρ` satisfies ZFC⁻, the sentences of Tau Ceti
  `Theory.zfc` other than Power Set, when `ρ` is a successor cardinal in `M`; satisfies ZC, the
  sentences of `Theory.zfc` other than the instances of Replacement, when `ρ > ω` is a limit
  cardinal in `M`; and `J_ρ = H_ρ^M`, the sets of `M` whose transitive closure has cardinality
  below `ρ` in `M`.

*Needs:* Tau Ceti `Theory.zfc`; TransitiveModelsAndAbsoluteness §§0.2, 2.1; §§1.1–1.4.

### 1.6 `J` and `L`

Prove, for every ordinal `α`:

- `L_α ⊆ J_{ω·α} ⊆ L_{ω·α}` (`constructible_subset_jensen`, with `constructible α` for `L_α`);
- `J_α = L_α` whenever `ω·α = α` (`jensen_eq_constructible`);
- the union of the `J_λ` over limit ordinals `λ` is the class `L` of ConstructibleUniverse §0.3
  (`constructibleUniverse_eq`, with `constructibleUniverse` for `L`).

Route. By induction on `α`, `L_α ∈ J_{ω·α+ω}`: the sequence of the `L_γ` for `γ < α` is
`Σ₁`-definable over `J_{ω·α}` (§1.2), and `Def(L_γ)` is computed from `L_γ` and its
satisfaction relation by `Σ₀` comprehension (§0.2). The upper bound uses that each element of
`S(U)` is definable over `U ∪ {U}` from finitely many parameters.

*Needs:* ConstructibleUniverse §§0.1–0.3; §§0.2–0.3, 1.2.

**Checks.**

- `J_ω = L_ω = V_ω` (§0.3 and ConstructibleUniverse §0.2), and `J_{ω^ω} = L_{ω^ω}` and
  `J_{ω₁} = L_{ω₁}`, since `ω·ω^ω = ω^ω` and `ω·ω₁ = ω₁`.

### Dependencies

Layer 1 uses Layer 0, TransitiveModelsAndAbsoluteness §§0.2, 1.1–1.2, 2.1 and ConstructibleUniverse
§§0.1–0.3.

## Layer 2: projecta, codes and parameters

### 2.1 The first projectum

For an acceptable `J`-structure `M = ⟨J_α, B⟩` define `ρ(M)`, the least `ρ` such that some subset
of `ρ` in `Σ₁^M` is not a member of `M` (Definition 2.1). For the pure levels this is
`firstProjectum`, with `IsSigmaDefinableOver` for the subsets of a set that are `Σ_n` over it with
parameters. Prove:

- `ω ≤ ρ(M) ≤ α`;
- **Lemma 2.2**: if `ρ(M) < α` then `ρ(M)` is a cardinal in `M` (`isCardinalIn_firstProjectum`,
  with `IsCardinalIn` the cardinals in a class of TransitiveModelsAndAbsoluteness §0.2);
- **Lemma 2.3**: `ρ(M)` is a `Σ₁` cardinal in `M`: no `Σ₁^M` partial map sends some `γ < ρ(M)`
  onto `ρ(M)`;
- **Corollary 2.4**: for `B' ⊆ J_{ρ(M)}` in `Σ₁^M`, `⟨J_{ρ(M)}, B'⟩` is amenable, and
  `J_{ρ(M)} = H_{ρ(M)}^M`.

*Needs:* TransitiveModelsAndAbsoluteness §0.2; §§1.3, 1.5.

**Checks.**

- `ρ(J_ω) = ω`, and `ρ(J_{ω₁}) = ω₁`: a `Σ₁` subset of a countable ordinal over `J_{ω₁}` is
  already defined over some countable level, by regularity of `ω₁`.

### 2.2 Standard codes, reducts and good parameters

For `M` acceptable, `ρ = ρ(M)` and `p ∈ M`, define the *standard code*
`A^p_M = {(i, x) ∈ ω × H_ρ^M | M ⊨ φ_i(x, p)}`, with `φ_i` the `Σ₁` formula of code `i`, the
*reduct* `M^p = ⟨J_ρ, A^p_M⟩` (Definition 2.5), the *good parameters* `P_M`, the finite sets
`p ⊆ [ρ, α)` such that some `Σ₁^M({p})` set has intersection with `ρ` outside `M`
(Definition 2.6), and the *very good parameters* `R_M`, those with `h_M''(ω × (ρ ∪ {p})^{<ω}) = M`
(Definition 2.8). For `δ = ρ`, or `δ < ρ` a cardinal in `M`, define the truncated code
`A^{p,δ}_M = A^p_M ∩ J_δ` and `M^{p,δ} = ⟨J_δ, A^{p,δ}_M⟩`. Prove:

- `M^p` is a `J`-structure (Corollary 2.4);
- **Lemma 2.7**: `p ∈ P_M` exactly when `A^p_M ∩ (ω × ρ) ∉ M`;
- **Lemma 2.9**: `R_M ⊆ P_M` and `P_M` is nonempty;
- for `p ∈ R_M`, every `Σ₁^M` subset of `J_ρ` is `Σ₀^{M^p}`, with a parameter from `J_ρ`.

*Needs:* §§1.3, 2.1.

### 2.3 Iterated projecta and soundness

Define, by recursion on `n` (Definition 5.1), the `n`-th projectum `ρ_n(M)`, the parameter sets
`Γ^n_M`, the `n`-th standard code `A^{n,p}_M` and the `n`-th reduct `M^{n,p}`:

- `ρ_0(M) = α`, `Γ^0_M = {∅}`, `A^{0,∅}_M = ∅` and `M^{0,∅} = M`;
- `ρ_{n+1}(M) = min{ρ(M^{n,p}) | p ∈ Γ^n_M}`;
- `Γ^{n+1}_M` is the set of sequences `p = ⟨p(0), …, p(n)⟩` with `p(i)` a finite subset of
  `[ρ_{i+1}(M), ρ_i(M))`;
- for `p ∈ Γ^{n+1}_M`, `A^{n+1,p}_M = A^{p(n), ρ_{n+1}(M)}_{M^{n,p↾n}}` and
  `M^{n+1,p} = (M^{n,p↾n})^{p(n), ρ_{n+1}(M)}`, the truncated codes and reducts of §2.2;

and the ultimate projectum `ρ_ω(M) = min_n ρ_n(M)`. Define the good and very good parameters
`P^n_M`, `R^n_M` (Definition 5.2): `P^0_M = R^0_M = {∅}`, and `p ∈ P^{n+1}_M` when
`p↾n ∈ P^n_M`, `ρ(M^{n,p↾n}) = ρ_{n+1}(M)` and `p(n) ∈ P_{M^{n,p↾n}}`, with `R` in place of `P`
throughout for `R^{n+1}_M`. Define, for `p ∈ Γ^{n+1}_M`, the Skolem functions `h^{n+1}_M` by
recursion (Schindler–Zeman, before Lemma 5.4): `h^0_M` is the identity, and
`h^{n+1}_M(i, x) = h^n_M((i)_0, h_{M^{n,p↾n}}((i)_1, ⟨x, p(n)⟩))` for `i ∈ ω` and `x` in
`M^{n+1,p}`, where `h_{M^{n,p↾n}}` is the `Σ₁` Skolem function of §1.3 for the reduct and `(i)_0`,
`(i)_1` are the coordinates of `i` under a fixed pairing of `ω`; so `h^1_M(i, x)` is
`h_M((i)_1, ⟨x, p(0)⟩)`. `M` is *`n`-sound* when `R^n_M = P^n_M`, *sound* when `n`-sound for
every `n` (Definition 5.7). Prove:

- `ρ_1(M) = ρ(M)`, and `ρ_{n+1}(M) ≤ ρ_n(M)`;
- **Lemma 5.3**: `R^n_M ⊆ P^n_M ≠ ∅`; for `p ∈ R^n_M`, `ρ(M^{n,p}) = ρ_{n+1}(M)` and every
  `A^{n,q}_M` is rudimentary over `M^{n,p}` in parameters;
- **Lemma 5.4**: the `(n+1)`-st Skolem function `h^{n+1}_M` is `Σ_ω^M`, and
  `M = h^{n+1}_M''(ω × [ρ_{n+1}(M)]^{<ω})` for `p ∈ R^{n+1}_M`;
- **the `Δ₁` reduction of `h^m`**: for `p ∈ R^n_M`, `0 < m ≤ n`, `i ∈ ω` and `φ` a `Σ₀` formula,
  the relation `φ(x, h^m_M(i, y))` of `x, y ∈ M^{m,p↾m}` is `Δ₁` over `M^{m-1,p↾(m-1)}`,
  uniformly (Schindler–Zeman, proof of Lemma 5.5);
- **Lemmas 5.5–5.6**: for `p ∈ R^n_M`, `Σ_ω^M ∩ P(M^{n,p}) = Σ_ω^{M^{n,p}}`, and a `Σ_{n+1}^M`
  subset of `M^{n,p}` is `Σ₁^{M^{n,p}}`.

*Needs:* §§2.1–2.2.

### 2.4 Standard parameters

Define the order `<*` on finite sets of ordinals by `a <* b` when `max(a △ b) ∈ b`
(Definition 6.1), the `n`-th standard parameter `p_n(M)`, the `<*`-least element of `P^n_M`
(Definition 6.3), where a sequence `p ∈ Γ^n_M` is compared through the finite set `⋃_{i<n} p(i)`
(as the `p(i)` lie in the disjoint intervals `[ρ_{i+1}(M), ρ_i(M))`, this is the lexicographic
order of `p(0), p(1), …` under `<*`), the `n`-th reduct `M^n = M^{n, p_n(M)}` at the standard
parameter, and the standard parameter `p(M)` when the `p_n(M)` cohere (Definition 6.6). Prove:

- **Lemma 6.2**: `<*` well-orders the finite sets of ordinals, and is rudimentary;
- **Lemma 6.4**: every `p ∈ R^n_M` extends to some element of `P^{n+1}_M`;
- **Corollaries 6.5, 6.7** and **Lemma 6.8**: if `M` is `n`-sound and `n > 0` then
  `p_{n-1}(M) = p_n(M)↾(n-1)`; if `M` is sound then `p(M)` exists; `M` is sound exactly when
  `p_n(M) ∈ R^n_M` for every `n`.

*Needs:* §2.3.

**Checks.**

- `{1} <* {0, 2}` and `{0, 1} <* {2}`; `<*` is not the order by cardinality.

### 2.5 `rΣ_{n+1}` elementary maps

Define (Definition 5.12) `π : M → N` *`rΣ_{n+1}` elementary* when some `p ∈ R^n_M` has
`π(p) ∈ R^n_N` and `π` restricts to `Σ₁`-elementary maps `M^{i,p↾i} → N^{i,π(p)↾i}` for `i ≤ n`,
and *weakly `rΣ_{n+1}` elementary* when the last of these is only `Σ₀`-elementary. Prove
**Lemma 5.13**: an `rΣ_{n+1}` elementary map commutes with `h^{n+1}`.

*Needs:* §2.3.

### 2.6 Solidity

For an acceptable `M`, a finite set `p` of ordinals of `M` and `ν ∈ p`, a *witness* for `ν ∈ p`
(Definition 7.1) is a pair `(W, r)` of an acceptable structure `W` with `ν ⊆ W` and a finite set
`r` of ordinals of `W` such that, for every `Σ₁` formula `φ` and all `ξ_0, …, ξ_l < ν`, if
`M ⊨ φ(ξ_0, …, ξ_l, p \ (ν+1))` then `W ⊨ φ(ξ_0, …, ξ_l, r)`. Define the *standard witness*
`W^{ν,p}_M`, the transitive collapse of the `Σ₁` hull (§1.3) of `ν ∪ (p \ (ν+1))` in `M`
(Definition 7.3); `M` is *`1`-solid* when
`W^{ν,p_1(M)}_M ∈ M` for every `ν ∈ p_1(M)` (Definition 7.5), and *`n`-solid*, for `n > 0`, when
for every `k < n`, `p_1(M^k) = p_n(M)(k)` and `M^k` is `1`-solid (Definition 7.10). An
*`n`-embedding* `π : M → N` is an `rΣ_{n+1}` elementary map between `n`-sound structures with
`π(p_k(M)) = p_k(N)` for `k ≤ n`, `π(ρ_k(M)) = ρ_k(N)` for `k < n` and
`ρ_n(N) = sup π''ρ_n(M)` (Definition 7.13). Prove, for acceptable `M̄`, `M`:

- **Lemma 7.2**: if `p ∈ P_M` and every `ν ∈ p` has a witness in `M`, then `p = p_1(M)`;
- **Lemma 7.4**: for `ν ∈ p ∈ P_M`, `W^{ν,p}_M ∈ M` exactly when some witness for `ν ∈ p` is in
  `M`;
- **Lemma 7.6** and **Corollary 7.7**: if `π : M̄ → M` is `Σ₁`-elementary, `π` sends a witness in
  `M̄` for `ν̄ ∈ p̄` to a witness for `π(ν̄) ∈ π(p̄)`; so if `M̄` is `1`-solid and
  `π(p_1(M̄)) ∈ P_M`, then `p_1(M) = π(p_1(M̄))` and `M` is `1`-solid;
- **Lemma 7.8** and **Corollary 7.9**: if `π : M̄ → M` is `Σ₁`-elementary and `π(W̄, r̄)` is a
  witness for `π(ν̄) ∈ π(p̄)`, then `(W̄, r̄)` is a witness for `ν̄ ∈ p̄`; so if `M` is `1`-solid
  and every `W^{ν,p_1(M)}_M` is in the range of `π`, then `p_1(M̄) = π⁻¹(p_1(M))` and `M̄` is
  `1`-solid;
- **Lemma 7.11**: if `n > 0`, `π : M̄ → M` is `rΣ_n` elementary as witnessed by `p_{n-1}(M̄)`, `M̄`
  is `n`-solid and `π(p_1(M̄^{n-1})) ∈ P_{M^{n-1}}`, then `p_n(M) = π(p_n(M̄))` and `M` is
  `n`-solid;
- **Lemma 7.12**: if `n > 0`, `π : M̄ → M` is `rΣ_n` elementary as witnessed by
  `π⁻¹(p_{n-1}(M))`, `M` is `n`-solid with the standard witnesses of each `M^k`, `k < n`, in the
  range of `π`, and `π⁻¹(p_{n-1}(M)) ∈ P^{n-1}_{M̄}`, then `p_n(M̄) = π⁻¹(p_n(M))` and `M̄` is
  `n`-solid.

*Needs:* TransitiveModelsAndAbsoluteness §4.1; §§1.3–1.4, 2.4–2.5.

### Dependencies

Layer 2 uses Layer 1 and TransitiveModelsAndAbsoluteness §§0.2, 4.1.

## Layer 3: extension of embeddings

### 3.1 Downward extension

Prove (Schindler–Zeman, §§3, 5):

- **Lemma 3.1**: if `π : M̄^{p̄} →_{Σ₀} M^p` with `p̄ ∈ R_{M̄}`, then `π` has a unique extension
  `π̃ : M̄ →_{Σ₀} M` with `π̃(p̄) = p`, and `π̃` is `Σ₁`-elementary;
- **Lemma 3.2**: if moreover `p ∈ R_M` and `π` is `Σ_n`-elementary, then `π̃` is
  `Σ_{n+1}`-elementary;
- **Lemma 3.3**: if `N` is a `J`-structure, `p ∈ R_M` and `π : N →_{Σ₀} M^p`, then there are
  unique `M̄`, `p̄` with `p̄ ∈ R_{M̄}` and `N = M̄^{p̄}`;
- **Lemmas 5.8–5.10**: the same for the `n`-th reducts, with the extension `Σ_{ℓ+n}`-elementary
  when `π` is `Σ_ℓ`-elementary.

*Needs:* §§1.4, 2.2–2.3.

### 3.2 Upward extension

Define (Definition 4.1) a *strong* embedding: a `Σ₁`-elementary map such that every relation
rudimentary over the target by a definition whose counterpart over the source is well-founded is
itself well-founded. Prove **Lemma 4.2** and **Lemma 5.11**: if `π : M̄^{n,p̄} → N` is strong, `N`
is acceptable and `p̄ ∈ R^n_{M̄}`, then there are unique `M`, `p` with `M` acceptable,
`p ∈ R^n_M` and `M^{n,p} = N`, and the extension `π̃ : M̄ → M` of §3.1 is strong. Prove the term
model form used in Layer 4: without the hypothesis that `π` is strong, the construction gives a
structure `M`, possibly ill-founded, and a map `π̃`, with the same properties for its well-founded
part.

*Needs:* TransitiveModelsAndAbsoluteness §4.1; §§2.2–2.3, 3.1.

### Dependencies

Layer 3 uses Layers 1–2 and TransitiveModelsAndAbsoluteness §4.1.

## Layer 4: fine ultrapowers

### 4.1 Extenders

For an acceptable `M` and an ordinal `μ ∈ M`, an *`M`-ultrafilter on `[μ]^k`* is a set `U` of
subsets of `[μ]^k` that are members of `M`, such that for every `X ⊆ [μ]^k` in `M` exactly one of
`X` and `[μ]^k \ X` is in `U`, `∅ ∉ U`, and `U` is closed under finite intersections and supersets
in `M`. This differs from the `M`-ultrafilter of MeasurableCardinalsAndUltrapowers §3.1, which is
taken over a transitive model of ZFC and is required to be `M`-complete and to contain no
singleton: here `M` is only acceptable, and `U` may be principal.

Define (Definition 8.1) a *`(κ, ν)`-extender over* `M`, for ordinals `κ < ν`: a family
`E = ⟨E_a | a ∈ [ν]^{<ω}⟩` of `M`-ultrafilters `E_a` on `[μ_a]^{|a|}`, for ordinals `μ_a ∈ M`, such
that:

- *coherency*: for `a ⊆ b` and `X ⊆ [μ_a]^{|a|}` in `M`, `X ∈ E_a` exactly when `X^{ab} ∈ E_b`,
  where `X^{ab}` is the set of the `u ∈ [μ_b]^{|b|}` whose elements at the places that the elements
  of `a` occupy in `b` form a member of `X`;
- *uniformity*: `[μ]^{|a|} ∉ E_a` for every `μ < μ_a`;
- *normality*: if `f ∈ M` is a function on `[μ_a]^{|a|}` with `f(u) < max u` for `E_a`-almost every
  `u`, then there is `ξ < max a` such that, for `b = a ∪ {ξ}`, `f` sends the part of `u` at the
  places of `a` in `b` to the element of `u` at the place of `ξ` in `b`, for `E_b`-almost every `u`;
- *critical point `κ`*: for `a ⊆ κ`, `X ∈ E_a` exactly when `a ∈ X`; `E_{{κ}}` contains no
  singleton; and every `E_a` contains the intersection of every sequence in `M` of fewer than `κ`
  of its members.

Put `σ(E) = sup{μ_a + 1}`; `E` is *short* when `σ(E) = κ + 1`. Prove **Theorem 8.2**: if `M`
and `N` are acceptable, `π : M →_{Σ₀} N` is cofinal with critical point `κ` and `ν ≤ N ∩ On`, then
`E_a = {X ∈ P([μ_a]^{|a|}) ∩ M | a ∈ π(X)}`, with `μ_a` least such that `a ⊆ π(μ_a)`, is a `(κ,
ν)`-extender over `M`, the extender *derived from `π`* (Definition 8.3). Prove that the same
definition gives a `(κ, ν)`-extender over `M` for a `Σ₀`-elementary `π : M → N` with critical point
`κ` that is not cofinal, provided `ν ≤ sup π''(M ∩ On)`, by the same proof; this is the form used in
Lemma 8.14. Prove that an extender over `M` is an extender over every acceptable `N` with the same
subsets of each `μ_a`.

*Needs:* §1.5.

### 4.2 The `Σ₀` and `rΣ_{n+1}` ultrapowers

Prove **Theorem 8.4**: for a `(κ, ν)`-extender `E` over an acceptable `M` there are `N` and
`π : M →_{Σ₀} N` cofinal with critical point `κ`, whose well-founded part is transitive and
includes `ν`, with `N = {π(f)(a) | a ∈ [ν]^{<ω}, f ∈ M}` and `X ∈ E_a ↔ a ∈ π(X)`, unique up to
isomorphism; define `Ult_0(M; E) = N` and `π_E = π` (Definition 8.5). Define `Ult_n(M; E)` for
`n`-sound `M` with `σ(E) ≤ ρ_n(M)`, that is, with `μ_a < ρ_n(M)` for every `a`, from the `Σ₀`
ultrapower of `M^n` and the term model of §3.2 (Definition 8.6), and write `π_E : M → Ult_n(M; E)`
also for its ultrapower map, the extension by §3.2 of the map `M^n → Ult_0(M^n; E)`. Prove:

- **Łoś's theorem** for `Ult_0`: `N ⊨ φ[π(f_1)(a_1), …]` for `Σ₀` formulas `φ` exactly when the
  corresponding set is in `E_a` for `a` the union of the `a_i`;
- **Theorem 8.7**: if `M` is `n`-sound and `(n+1)`-solid, `Ult_n(M; E)` is transitive and
  `π_E(p_{n+1}(M))` is a good parameter, then `π_E` is an `n`-embedding, `Ult_n(M; E)` is
  `(n+1)`-solid and `π_E(p_{n+1}(M)) = p_{n+1}(Ult_n(M; E))`;
- **Lemma 8.8** (interpolation): if `π : M̄ → M` is `rΣ_{n+1}` elementary with critical point
  `κ`, `ν ≤ sup π''ρ_n(M̄)`, `M̄` is `n`-sound with `ρ_n(M̄) > κ`, and `E` is the
  `(κ, ν)`-extender derived from `π`, then every `μ_a` is below `ρ_n(M̄)`, so `Ult_n(M̄; E)` is
  defined, and there is a weakly `rΣ_{n+1}` elementary `σ : Ult_n(M̄; E) → M` with `σ↾ν = id`
  and `σ ∘ π_E = π`.

*Needs:* TransitiveModelsAndAbsoluteness §4.1; §§2.5–2.6, 3.2, 4.1.

### 4.3 Close extenders

Call a `(κ, ν)`-extender `E` over an acceptable `M` *close* to `M` (Definition 8.9) when for every
`a ∈ [ν]^{<ω}`, `E_a` is `Σ₁^M` in a parameter from `M`, and `E_a ∩ Y ∈ M` for every `Y ∈ M` of
cardinality at most `κ` in `M`. Prove **Theorem 8.10**: if `E` is a short
`(κ, ν)`-extender close to `M`, `ρ_{n+1}(M) ≤ κ < ρ_n(M)`, `M` is `n`-sound and `Ult_n(M; E)` is
transitive, then `P(κ) ∩ M = P(κ) ∩ Ult_n(M; E)` and `ρ_{n+1}(M) = ρ_{n+1}(Ult_n(M; E))`; if `M`
is `(n+1)`-solid, so is the ultrapower, and `π_E` preserves `p_{n+1}`.

*Needs:* §§2.6, 4.2.

### 4.4 Completeness and well-foundedness

Call an extender `E` over `M` *`λ`-complete* (Definition 8.11) when for every sequence
`⟨(a_i, X_i) | i < λ⟩` with `X_i ∈ E_{a_i}` there is an order-preserving map `τ` from `⋃_i a_i`
into the ordinals with `τ''a_i ∈ X_i` for every `i < λ`. Prove:

- **Lemma 8.12**: if `M` is acceptable, `E` is a `(κ, ν)`-extender over `M` and `λ < |κ|` is an
  infinite cardinal, then `E` is `λ`-complete exactly when for every `Σ₀`-elementary substructure
  `U` of `Ult_0(M; E)` of cardinality `λ` there is a `Σ₀`-elementary map `φ : U → M` with
  `φ(π_E(x)) = x` whenever `π_E(x) ∈ U`;
- **Corollary 8.13**: for such `M` and `E`, if `E` is `ℵ₀`-complete, then `Ult_0(M; E)` is
  well-founded, and so is `Ult_n(M; E)` for every `n` for which it is defined, that is, with `M`
  `n`-sound and `σ(E) ≤ ρ_n(M)`;
- **Lemma 8.14**: if `θ` is regular, `π : H̄ → H_θ` is elementary and not the identity with `H̄`
  transitive and closed under `λ`-sequences, `κ = crit π`, `λ < κ`, `M` is acceptable, `ρ > κ` is
  regular in `M` with `H_ρ^M ⊆ H̄`, and `ν = sup π''ρ`, then the `(κ, ν)`-extender derived from
  `π↾H_ρ^M` (§4.1) is `λ`-complete.

*Needs:* TransitiveModelsAndAbsoluteness §0.4; §4.2.

### Dependencies

Layer 4 uses Layers 1–3 and TransitiveModelsAndAbsoluteness §§0.4, 4.1.

## Layer 5: the fine structure of `L`

### 5.1 Every `J_α` is acceptable, sound and solid

Prove **Lemmas 9.1 and 9.2**: for every limit ordinal `α`, `J_α` (with the empty predicate) is
acceptable and sound (`isAcceptable_jensen` states acceptability). Route: simultaneous induction
on `α`, using soundness of `J_α` to prove acceptability of `J_{α+ω}`, with condensation (§1.4) and
downward extension (§3.1).

Prove that every `J_α` is *solid*: `n`-solid (§2.6) for every `n > 0`. Schindler–Zeman do not state
it; their proof of Theorem 9.5 uses it when it puts the standard witnesses of the reducts `J_α^k`
into the range of a hull. The route, given the soundness of `J_α`, is this roadmap's own derivation
from the results it cites: first, `p_1(J_α^k) = p_{k+1}(J_α)(k)`, by the minimality of the
standard parameters and Corollary 6.5. Let `N = J_α^k` and `ν ∈ p_1(N)`. By condensation
(§1.4) and downward extension (§3.1, Lemmas 5.8–5.10), `W^{ν,p_1(N)}_N = J_ᾱ^{k,p̄}` for a limit
`ᾱ ≤ α` and some `p̄ ∈ R^k_{J_ᾱ}`, with a `Σ₁`-elementary `σ̃ : J_ᾱ → J_α` sending `p̄` to
`p_k(J_α)`. If `ᾱ < α`, the witness is in `J_α`, of cardinality `|ν| < ρ_k(J_α)` there, so it is in
`J_{ρ_k(J_α)}` (Corollary 1.27). If `ᾱ = α`, then `p̄ = p_k(J_α)`, since `σ̃` moves no ordinal down
and `p_k(J_α)` is `<*`-least; so the witness is `N` itself, and `N` is the `Σ₁` hull of `ν` and the
preimage `r` of `p_1(N) \ (ν+1)` under the collapse. Then `p_1(N)` is `Σ₁`-definable over `N` from
`r` and ordinals below `ν`, which gives a good parameter of `N` that is `<*`-below `p_1(N)`, against
its minimality.

*Needs:* §§1.4–1.5, 2.3–2.4, 2.6, 3.1.

### 5.2 `Σ_n` uniformization

Prove **Jensen's uniformization theorem** (Jensen, Theorem 3.1): for every limit ordinal `α` and
every `n ≥ 1`, every relation `R ⊆ J_α × J_α` that is `Σ_n^{J_α}` is uniformized by a partial
function `f` that is `Σ_n^{J_α}`: `f(x)` is defined exactly when `R(x, y)` for some `y`, and then
`R(x, f(x))` (`exists_sigma_uniformization`). Prove the consequence that `J_α` has a `Σ_n` Skolem
function that is `Σ_n^{J_α}` in a parameter `q`, and that the `Σ_n` hull in `J_α` of a set `X`
with `q ∈ X` is the image of `ω × X^{<ω}` under it; for `n = 1` the function `h_{J_α}` of §1.3
needs no parameter.

Route (Jensen, §3). Let `p ∈ R^{n-1}_{J_α}` and `N = J_α^{n-1,p}`. By Lemma 5.4 every element of
`J_α` is `h^{n-1}(i, z)` for some `i ∈ ω` and `z ∈ N` (for `n = 1`, `h^0` is the identity and `N`
is `J_α`); by the `Δ₁` reduction of §2.3 and Lemma 5.6 the pullback `R̃` of `R`, the set of pairs
`((i, z), (j, w))` with `R(h^{n-1}(i, z), h^{n-1}(j, w))`, is `Σ₁` over `N` in a parameter.
Uniformize `R̃` by a `Σ₁^N` partial function `f̃` (§1.3, `N` being a `J`-structure), and put
`f(x) = h^{n-1}(f̃(x̂))`, where `x̂` is the least pair `(i, z)` with `h^{n-1}(i, z) = x` in the
order of `ω × N` given by the canonical well-order of `N` (§1.2); taking the least preimage makes
`f(x)` depend on `x` alone.

*Needs:* §§1.2–1.3, 2.3, 5.1.

**Checks.**

- For `n = 1` the uniformizing function is given by §1.3 alone.

### 5.3 `□` under `V = L`

For an infinite cardinal `κ`, `□_κ` (`Square`) is the statement that there is a family `C_ν`, for
limit ordinals `κ < ν < κ⁺`, such that each `C_ν` is a closed unbounded subset of `ν` of order
type at most `κ`, and `C_μ = C_ν ∩ μ` whenever `μ < ν` is a limit point of `C_ν`. Prove
**Theorem 9.5** (Jensen, Theorem 5.2): if every set is constructible, then `□_κ` holds for every
uncountable cardinal `κ` (`square_of_forall_mem`).

Prove it in two steps.

- **The restricted family** (Schindler–Zeman, Theorem 9.5). Let `S` be the set of `ν < κ⁺` with
  `J_ν ≺ J_{κ⁺}`, a closed unbounded set. For `ν ∈ S` let `α(ν)` be the largest `α ≥ ν` such
  that `α = ν` or `ν` is a cardinal in `J_α`, and `n(ν)` the `n` with
  `κ = ρ_{n+1}(J_{α(ν)}) < ν ≤ ρ_n(J_{α(ν)})`. Let `D_ν` be the set of `ν̄ ∈ S ∩ ν` with
  `n(ν̄) = n(ν)` for which there is a weakly `rΣ_{n(ν)+1}` elementary
  `σ : J_{α(ν̄)} → J_{α(ν)}` with `σ↾ν̄ = id`, `σ(p_{n+1}(J_{α(ν̄)})) = p_{n+1}(J_{α(ν)})`, and
  `σ(ν̄) = ν` when `ν̄ ∈ J_{α(ν̄)}`; such a `σ` is unique. Prove that `D_ν` is closed, that
  `D_ν̄ = D_ν ∩ ν̄` for `ν̄ ∈ D_ν`, and that `D_ν` is unbounded in `ν` when `cf ν > ω`
  (Claim 1, by interpolation, Lemma 8.8, through a countable hull containing the standard
  witnesses of §2.6 of the reducts `J_{α(ν)}^k`, `k ≤ n(ν)`, which are elements of these reducts by
  the solidity of `J_{α(ν)}` (§5.1)). From the `D_ν` define by recursion `C_ν ⊆ ν` closed of order
  type at most `κ`, for `ν ∈ S`, coherent at its limit points (Claim 3).
- **Full `□_κ`** from the restricted family, by the argument of Devlin, *Constructibility*,
  pp. 158ff., as cited by Schindler–Zeman (Jech, Chapter 27, presents the theorem).

*Needs:* Mathlib `IsClub`; ConstructibleUniverse §0.3; TransitiveModelsAndAbsoluteness §4.1;
§§1.4, 2.4–2.6, 3.1, 4.2, 5.1.

**Checks.**

- `□_ω` holds in every model of ZFC, taking `C_ν` a cofinal `ω`-sequence for each countable limit
  `ν > ω`; the theorem is about uncountable `κ`.

### Dependencies

Layer 5 uses Layers 1–4, ConstructibleUniverse §0.3 and TransitiveModelsAndAbsoluteness §4.1.

## Scope and ownership

This roadmap owns rudimentary functions, the hierarchies `S_α` and `J_α` and their comparison with
`L_α`, `J`-structures with one predicate, uniform `Σ₁` satisfaction and Skolem functions,
condensation for `J`-structures, acceptability, projecta, standard codes and reducts, good, very
good and standard parameters, soundness and solidity, `rΣ_{n+1}` elementary maps and
`n`-embeddings, the downward and upward extension of embeddings, extenders over acceptable
structures, the fine ultrapowers `Ult_0` and `Ult_n` with their preservation and well-foundedness
theorems, the acceptability, soundness and solidity of every `J_α`, `Σ_n` uniformization over
`J_α`, and `□` under `V = L`.

Condensation for the levels `L_α`, for `Σ₁`-elementary substructures of limit levels, is
AdmissibleSets §2.4, and the class `L`, its well-order and GCH are ConstructibleUniverse; §1.6
relates the two hierarchies. The language `set⁺` with one predicate and its `Δ₀` formulas belong
to AdmissibleSets (its §0.4); §0.4 states them with the predicate read by a class rather than a
set, and without Kripke–Platek set theory in that language. The ordinal of a set, which §0.3
defines, is AdmissibleSets §0.3.

Outside this roadmap:

- `J`-hierarchies `J^A_α` relative to a predicate in the construction, `L[A]`, and extender
  sequences, premice, mice and core models;
- Jensen's `Σ*` theory and the other variants of fine structure;
- `0#`, Silver indiscernibles and the covering lemma (ZeroSharpAndTheCoveringLemma);
- morasses, `◇⁺` and Jensen's other combinatorial principles in `L` beyond `□`; diamond is
  ConstructibleUniverse §3.4.

## Exact supplier contracts

### From Mathlib

- `ZFSet`, `ZFSet.pair`, `ZFSet.prod`, `ZFSet.sUnion`, `ZFSet.range`, `ZFSet.sep`,
  `Ordinal.limitRecOn`, `Ordinal.toZFSet`, `Order.IsSuccLimit`, `IsClub`,
  `FirstOrder.Language.BoundedFormula.encoding`, `FirstOrder.Language.sum`,
  `FirstOrder.Language.LHom.sumInl`.

### From Tau Ceti

- `FirstOrder.Language.set`, `ZFSet.instStructureCoe`, `Theory.zfc`,
  `FirstOrder.Language.BoundedFormula.IsDeltaZero`,
  `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`, `ZFSet.IsSurjFunc`.

### From TransitiveModelsAndAbsoluteness

- §0.2 (cardinals in a class, `IsCardinalIn`), §0.4 (`H_κ`), §1.1 (the Lévy hierarchy,
  `IsLevySigma` and `IsLevyPi`), §1.2 (`Σ_n`-elementary maps, `IsSigmaElementary`), §2.1 (the
  axioms of `Theory.zfc` as sentences), §4.1 (transitive collapse), all at `u = 0`.
  `Suggested.lean` restates the four definitions named under their names.

### From ConstructibleUniverse

- §0.1 (the operator `Def`, `definableSubsets`), §0.2 (the levels `L_α`, `constructible`), §0.3
  (the class `L`, `constructibleUniverse`). `Suggested.lean` restates the three definitions named
  under their names.

## References

- R. Schindler and M. Zeman, *Fine structure*, in Handbook of Set Theory, M. Foreman and
  A. Kanamori (eds.), Springer, 2010, pp. 605–656,
  [doi:10.1007/978-1-4020-5764-9_10](https://doi.org/10.1007/978-1-4020-5764-9_10); draft of
  11 September 2006 on Zeman's page,
  https://webapps.math.uci.edu/~mzeman/RTG-2010/GSS-2012/finestructure.pdf, whose numbering of
  Definitions, Lemmas and Theorems is the one cited.
- R. B. Jensen, *The fine structure of the constructible hierarchy*, Ann. Math. Logic 4 (1972),
  229–308, [doi:10.1016/0003-4843(72)90001-0](https://doi.org/10.1016/0003-4843(72)90001-0):
  Lemma 1.8 (the basis), Theorem 3.1 (`Σ_n` uniformization), Theorem 5.2 (`□` in `L`), as cited
  by Schindler–Zeman.
- K. J. Devlin, *Constructibility*, Perspectives in Mathematical Logic, Springer, 1984,
  [doi:10.1007/978-3-662-21723-8](https://doi.org/10.1007/978-3-662-21723-8): pp. 158ff., as
  cited by Schindler–Zeman for the passage from the restricted family to full `□_κ`.
- T. Jech, *Set Theory*, The Third Millennium Edition, Springer Monographs in Mathematics,
  Springer, 2003: Chapter 27, "Combinatorial Principles in L", for `□` in `L` (§5.3).
