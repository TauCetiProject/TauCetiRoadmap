# Roadmap: transitive models of set theory, absoluteness and elementary embeddings

**Summary.** A class of sets is *transitive* when it contains every member of each of its members.
With the membership relation it inherits, a transitive class is a structure for the language of set
theory, and the same formula can be read in it and in the universe of all sets. This roadmap builds
the tools for comparing the two readings and for moving between transitive classes: the cumulative
hierarchy `V_α` and the sets `H_κ` of sets of hereditary cardinality below `κ`, the Lévy hierarchy
of formulas, absoluteness, the axioms of set theory in transitive classes, reflection, elementary
substructures, the transitive collapse, and elementary embeddings.

The headline theorems are these.

- **Absoluteness.** A formula all of whose quantifiers are bounded has the same truth value in a
  transitive class and in the universe. A map between structures that preserves `Σ_n` formulas
  preserves `Σ_{n+1}` formulas upward and `Π_{n+1}` formulas downward. In a transitive class
  satisfying ZF, a function defined by recursion on membership from an absolute step is absolute;
  in particular the rank, the transitive closure, and the hierarchy `V_α` computed inside the
  class are the true ones cut down to the class.
- **Natural models.** For a limit ordinal `λ > ω`, the set `V_λ` satisfies every axiom of ZFC
  except Replacement. For an ordinal `λ > ω`, the image of every function from a member of `V_λ`
  to `V_λ` is a member of `V_λ` exactly when `λ` is an inaccessible cardinal, and then `V_λ`
  satisfies ZFC. For a regular uncountable cardinal `κ`, the set `H_κ` satisfies every axiom of
  ZFC except Power Set, and it satisfies Power Set exactly when `κ` is a strong limit.
- **Reflection.** Let `(W_α)` be an increasing sequence of sets indexed by the ordinals, with
  unions taken at limits, and let `W` be its union. The ordinals `β` for which `W_β` is an
  elementary substructure of `W` form a closed unbounded class. In particular `V_β` is an
  elementary substructure of the universe for a closed unbounded class of `β`.
- **The transitive collapse.** A well-founded relation in which the predecessors of each element
  form a set has a unique map `c` to sets with `c(x) = {c(y) | y` a predecessor of `x}`. Its range
  is a transitive class, and when the relation is extensional `c` is an isomorphism onto that
  class with its membership. The only isomorphism between two transitive classes is the identity.
- **Elementary embeddings.** Let `j : M → N` be an elementary embedding between transitive classes
  that is not the identity, where `M` satisfies ZFC, or `M` satisfies ZF and `N ⊆ M`. Then `j`
  moves an ordinal. The least ordinal `κ` moved, the *critical point*, is an uncountable regular
  cardinal in the sense of `M`, and `j` is continuous at every limit ordinal whose cofinality in
  `M` is below `κ`. When `N ⊆ M`, `j` is the identity on the sets of `M` of rank below `κ`, every
  subset of `V_κ` lying in `M` lies in `N`, and `κ` is inaccessible in `M`. A directed system of elementary embeddings between transitive classes has a direct limit,
  which is again a transitive class when it is well-founded.

Mathlib supplies the universe of sets `ZFSet`, von Neumann ordinals, the rank, the hierarchy `V_α`
with its cardinality, regular, strong limit and inaccessible cardinals, closed unbounded sets, and
first-order syntax and semantics with elementary embeddings, the Löwenheim–Skolem theorems and
direct limits. The Tau Ceti library supplies the language of set theory, the axioms of ZFC as
sentences, the structure on a transitive set, and the absoluteness of bounded formulas, which were
built for the Forcing roadmap. The Forcing roadmap applies transitive models as grounds of generic
extensions. The MeasurableCardinalsAndUltrapowers roadmap applies the collapse to ultrapowers of
the universe and uses the theory of critical points throughout.

Layer 0 sets up transitive classes as structures, the cumulative hierarchy, the transitive closure
and `H_κ`. Layer 1 is the Lévy hierarchy, `Σ_n`-elementary maps, the list of absolute notions and
the absoluteness of recursion. Layer 2 decides which axioms hold in a transitive class, in `V_λ`
and in `H_κ`, and introduces inner models. Layer 3 proves reflection and studies elementary
substructures of `H_θ`. Layer 4 is the transitive collapse. Layer 5 is the theory of elementary
embeddings between transitive classes and their direct limits.

## Conventions

- **Sets and universes.** Sets are Mathlib's `ZFSet.{u}`, for an arbitrary universe `u`. Ordinals
  are `Ordinal.{u}` and are read as sets by `Ordinal.toZFSet`; cardinals are `Cardinal.{u}`, and a
  cardinal `κ` is read as the set `κ.ord.toZFSet`. `V_ α` is Mathlib's `ZFSet.vonNeumann α`.
- **Classes.** A class is a `Set ZFSet.{u}` (Mathlib's `ZFClass`): an arbitrary collection of sets
  in the sense of Lean, with no definability requirement. The universe is `Set.univ`. A set `x` is
  read as the class `(x : Set ZFSet)` of its members.
- **Language.** The language of set theory is Tau Ceti's `FirstOrder.Language.set`, with the
  membership symbol `FirstOrder.Language.mem`. `ZFSet` is a structure for it by
  `ZFSet.instStructureSet`, a set `M` by `ZFSet.instStructureCoe`, and a class by the instance of
  §0.1. ZF and ZFC are Tau Ceti's `FirstOrder.Language.Theory.zf` and `Theory.zfc`, whose axioms
  are stated in weak forms: Pairing, Union and Power Set assert a set containing the required
  elements, and Replacement asserts a set containing the image.
- **Formulas.** Bounded formulas are Tau Ceti's `BoundedFormula.IsDeltaZero`, built from `⊥` and
  atomic formulas by implication and the bounded universal quantifier `allMem`. The language has no
  function symbols, so every term is a variable.
- **Elementarity.** Elementary embeddings and elementary substructures are Mathlib's
  `M ↪ₑ[L] N` and `L.ElementarySubstructure M`. An elementary embedding between classes is an
  elementary embedding between their types of elements.
- **Arbitrary functions.** Statements quantify over arbitrary Lean functions and arbitrary Lean
  subsets, not over definable ones. A statement of the form "for every function `f` from a set `x`
  to a class `C`" refers to a Lean function `x → C`. Satisfaction in the universe `ZFSet.{u}` is an
  ordinary Lean proposition, so a statement may quantify over all formulas at once; §3.2 is of
  this kind and is not a theorem scheme of ZFC.
- **Relative notions.** "`α` is a cardinal in `C`", "regular in `C`", "a strong limit in `C`" and
  "inaccessible in `C`" are the predicates of §0.2 on an ordinal `α` and a class `C`. They are
  stated by the absence of certain functions in `C` and need no formula; §1.3 proves that they
  agree with satisfaction of the corresponding formulas.
- **Homes.** `TauCeti/SetTheory/ZFC/Class/` for Layer 0 and §2.4, `TauCeti/ModelTheory/SetTheory/`
  for Layers 1 and 2, `TauCeti/SetTheory/ZFC/Reflection.lean` for Layer 3,
  `TauCeti/SetTheory/ZFC/Collapse.lean` for Layer 4 and `TauCeti/SetTheory/ZFC/Embedding/` for
  Layer 5.

## Layer 0: transitive classes and the cumulative hierarchy

### 0.1 Transitive classes as structures

Define, for a class `C`:

- `ZFClass.IsTransitive C`: every member of a member of `C` is a member of `C`. Prove: the
  universe and the empty class are transitive; `(x : Set ZFSet)` is transitive exactly when
  `x.IsTransitive`; unions and intersections of transitive classes are transitive; `C` is
  transitive exactly when `(x : Set ZFSet) ⊆ C` for every `x ∈ C`; a nonempty transitive class
  contains `∅`.
- the structure on the type `↥C` of elements of `C`, with membership inherited from `ZFSet`, and
  the realization lemma `RelMap mem x ↔ (x 0 : ZFSet) ∈ (x 1 : ZFSet)`. For a set `M` the types
  `↥M` and `↥(M : Set ZFSet)` carry the same structure.
- the inclusion embeddings `C ↪[Language.set] ZFSet` and, for `C ⊆ D`, `C ↪[Language.set] D`.

Prove **absoluteness of bounded formulas for transitive classes**: for a transitive class `C`, a
`Δ₀` formula holds in `C` at elements of `C` exactly when it holds in `ZFSet` at the same
elements, and for transitive classes `C ⊆ D` exactly when it holds in `D`. Prove that every
transitive class satisfies Extensionality and every class satisfies Foundation.

*Needs:* Mathlib `ZFSet`, `ZFSet.IsTransitive`, `ZFClass`,
`FirstOrder.Language.Embedding`; Tau Ceti `FirstOrder.Language.set`,
`ZFSet.instStructureSet`, `ZFSet.instStructureCoe`,
`FirstOrder.Language.BoundedFormula.IsDeltaZero`,
`FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`,
`FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp`,
`ZFSet.IsTransitive.realize_extensionality`, `ZFSet.realize_foundation_coe`.

**Checks.**

- In the class `{{∅}}`, which is not transitive, the `Δ₀` formula `∃ y ∈ x, y = y` fails at
  `x = {∅}` and holds in `ZFSet`: absoluteness needs transitivity.
- The class of all ordinals `{x | x.IsOrdinal}` is transitive and is not `(x : Set ZFSet)` for
  any set `x`.

### 0.2 Ordinals and cardinals inside a class

For a transitive class `C`, prove that `{α : Ordinal | α.toZFSet ∈ C}` is a lower set, and that an
element `x` of `C` satisfies Tau Ceti's `isOrdinalFormula` in `C` exactly when `x.IsOrdinal`.

Define, for a class `C` and an ordinal `α`, using Tau Ceti's `ZFSet.IsInjFunc` and Mathlib's
`ZFSet.IsFunc`:

- `IsCardinalIn C α`: for no `β < α` does `C` contain an injection of `α.toZFSet` into
  `β.toZFSet`;
- `IsRegularIn C α`: `ω ≤ α`, `IsCardinalIn C α`, and for no `β < α` does `C` contain a function
  from `β.toZFSet` to `α.toZFSet` whose range is unbounded in `α`;
- `IsStrongLimitIn C α`: for no `β < α` does `C` contain an injection of `α.toZFSet` into
  `ZFSet.powerset β.toZFSet`;
- `IsInaccessibleIn C α`: `ω < α`, `IsRegularIn C α` and `IsStrongLimitIn C α`.

Prove:

- each of the four predicates passes from a class `D` to every class `C ⊆ D`;
- for the universe: `IsCardinalIn Set.univ α ↔ α = α.card.ord`;
  `IsRegularIn Set.univ α ↔ α.card.IsRegular ∧ α = α.card.ord`;
  `IsStrongLimitIn Set.univ α ↔ ∀ β < α, 2 ^ β.card < α.card`;
  `IsInaccessibleIn Set.univ α ↔ α.card.IsInaccessible ∧ α = α.card.ord`.

Hence a cardinal of the universe is a cardinal in every class, and an inaccessible cardinal is
inaccessible in every class.

*Needs:* Mathlib `Ordinal.toZFSet`, `ZFSet.IsOrdinal`, `ZFSet.isOrdinal_iff_mem_range_toZFSet`,
`Cardinal.IsRegular`, `Cardinal.IsStrongLimit`, `Cardinal.IsInaccessible`, `Cardinal.ord`;
Tau Ceti `ZFSet.IsInjFunc`, `ZFSet.exists_isInjFunc_iff_card_le`,
`FirstOrder.Language.set.isOrdinalFormula`, `ZFSet.IsTransitive.realize_isOrdinalFormula`; §0.1.

**Checks.**

- In the class `(ω + 2 : Ordinal).toZFSet`, the ordinal `ω + 1` is a cardinal, since the class
  contains no function with infinite domain, and it is not a cardinal of the universe: the
  predicates can gain instances in a smaller class and never lose them.
- `IsRegularIn Set.univ ω` holds and `IsRegularIn Set.univ (ω + ω)` fails.

### 0.3 The cumulative hierarchy

Mathlib characterizes `V_ α` by the rank and computes its cardinality. Prove in addition:

- `β.toZFSet ∈ V_ α ↔ β < α`, and `ZFSet.omega ∈ V_ α ↔ ω < α`;
- rank computations: `rank (ZFSet.pair x y) = max (rank x) (rank y) + 2`, the rank of
  `ZFSet.prod x y` is at most `max (rank x) (rank y) + 2`, and the rank of `ZFSet.funs x y` is at
  most `max (rank x) (rank y) + 3`;
- for a limit ordinal `λ`, the set `V_ λ` is closed under unordered and ordered pairs, unions,
  power sets, products `ZFSet.prod` and function sets `ZFSet.funs`, and contains every subset of
  each of its members;
- `card (V_ ω) = ℵ₀` and `card (V_ (ω + α)) = ℶ_ α` (Mathlib `ZFSet.card_vonNeumann`,
  `Cardinal.beth_eq_preBeth`);
- for an inaccessible cardinal `κ`: `card (V_ κ.ord) = κ`, and `x ∈ V_ κ.ord` exactly when
  `x ⊆ V_ κ.ord` and `card x < κ`.

*Needs:* Mathlib `ZFSet.vonNeumann`, `ZFSet.mem_vonNeumann`, `ZFSet.rank`, `ZFSet.rank_pair`,
`ZFSet.rank_powerset`, `ZFSet.card_vonNeumann`, `ZFSet.pair`, `ZFSet.prod`, `ZFSet.funs`,
`Cardinal.beth_eq_preBeth`, `Cardinal.IsInaccessible`.

**Checks.**

- `V_ (ω + 1)` is not closed under pairs: `ω ∈ V_ (ω + 1)` and `{ω} ∉ V_ (ω + 1)`. The limit
  hypothesis is needed.
- `card (V_ (ω + 1)) = 2 ^ ℵ₀`, so `V_ (ω + 2)` has an uncountable member.

### 0.4 Transitive closure and hereditary cardinality

Define `transitiveClosure x`, the least transitive set that includes `x`, and prove:

- `x ⊆ transitiveClosure x`, it is transitive, and it is included in every transitive set that
  includes `x`;
- `transitiveClosure x = x ∪ ⋃ y ∈ x, transitiveClosure y`;
- `rank (transitiveClosure x) = rank x`; monotonicity; `transitiveClosure x = x` for transitive
  `x`; `(rank x).card ≤ card (transitiveClosure x)`.

Define, for a cardinal `κ`, the set `hereditarilyLT κ`, written `H_κ`, of the sets `x` with
`card (transitiveClosure x) < κ`, as a subset of `V_ κ.ord` cut out by `ZFSet.sep`, and prove:

- `x ∈ H_κ ↔ card (transitiveClosure x) < κ`, for every cardinal `κ`;
- `H_κ` is transitive and increasing in `κ`, and `β.toZFSet ∈ H_κ ↔ β < κ.ord`;
- `H_ℵ₀ = V_ ω`: a set is in `V_ ω` exactly when its transitive closure is finite;
- for a regular cardinal `κ`: `x ∈ H_κ` exactly when `x ⊆ H_κ` and `card x < κ`;
- `H_κ ⊆ V_ κ.ord`, with equality when `κ` is inaccessible;
- for an infinite cardinal `κ` and `λ < κ`, every subset of `λ.ord.toZFSet` is in `H_κ`.

*Needs:* Mathlib `ZFSet.IsTransitive`, `ZFSet.IsTransitive.sUnion'`, `ZFSet.rank`, `ZFSet.card`,
`ZFSet.sep`, `ZFSet.vonNeumann`, `Cardinal.IsRegular`; §0.3.

**Checks.**

- `transitiveClosure {{∅}} = {∅, {∅}}`, which does not contain `{{∅}}` itself: the closure
  includes `x` and need not contain it.
- `V_ (ω + 1) ∈ V_ ℵ₁.ord` and `V_ (ω + 1) ∉ H_ℵ₁`, so `H_ℵ₁ ≠ V_ ℵ₁.ord`.
- For `κ = ℵ_ω` the set `{(ℵ_ n).ord.toZFSet | n}` is a countable subset of `H_κ` that is not a
  member of `H_κ`: the characterization for regular `κ` fails at a singular cardinal.

### Dependencies

§0.1 and §0.3 use Mathlib and the Tau Ceti library only. §0.2 uses §0.1. §0.4 uses §0.3.

## Layer 1: the Lévy hierarchy and absoluteness

### 1.1 `Σ_n` and `Π_n` formulas

Define by simultaneous induction the predicates `IsLevySigma n φ` and `IsLevyPi n φ` on bounded
formulas `φ` of the language of set theory (Jech, Chapter 13; Schindler, Chapter 5,
Definition 5.1, for the case `n = 0`):

- `IsLevySigma 0 φ` and `IsLevyPi 0 φ` each hold exactly when `φ.IsDeltaZero`;
- `IsLevySigma (n + 1)` is the least class containing the `Π_n` formulas and closed under the
  existential quantifier `BoundedFormula.ex`;
- `IsLevyPi (n + 1)` is the least class containing the `Σ_n` formulas and closed under the
  universal quantifier `BoundedFormula.all`.

So a `Σ_{n+1}` formula is a block of existential quantifiers followed by a `Π_n` formula. Prove:

- `Σ_n` and `Π_n` formulas are `Σ_m` and `Π_m` for every `m > n`;
- both classes are closed under relabelling of free variables and under substitution of variables;
- for every `Σ_n` formula `φ` there is a `Π_n` formula that holds, in every structure and at every
  assignment, exactly when `φ` fails, and conversely;
- every formula is equivalent in every nonempty structure to a `Σ_n` formula for some `n`, by
  Mathlib's prenex normal form.

Define, for a structure `M`, a set `A ⊆ M` of parameters and a set `s` of tuples `α → M`:
`s` is *`Σ_n`-definable over `M` with parameters in `A`* when
`s = {v | φ.Realize (Sum.elim v p)}` for some `k`, some `Σ_n` formula `φ` with free variables
`α ⊕ Fin k` and some `p : Fin k → M` with values in `A`; likewise `Π_n`-definable; and
`Δ_n`-definable when it is both. Prove, for `n ≥ 1` and in every structure: the `Σ_n`-definable
sets are closed under finite intersections and unions, under preimages by maps of the index type,
and under projection along a coordinate; complements exchange `Σ_n` and `Π_n`. Prove, in every
structure satisfying ZF and for `n ≥ 1`: if `R`, a set of tuples `(v, x)`, is `Σ_n`-definable then
so is `{(v, u) | ∀ x ∈ u, R (v, x)}`; this uses Replacement in the form of Collection.

*Needs:* Mathlib `FirstOrder.Language.BoundedFormula`, `FirstOrder.Language.BoundedFormula.ex`,
`FirstOrder.Language.BoundedFormula.toPrenex`, `FirstOrder.Language.BoundedFormula.realize_toPrenex`,
`FirstOrder.Language.BoundedFormula.relabel`; Tau Ceti
`FirstOrder.Language.BoundedFormula.IsDeltaZero`, `FirstOrder.Language.BoundedFormula.IsDeltaZero.subst`,
`FirstOrder.Language.Theory.zf`.

**Checks.**

- `∃ y, x ∈ y` is `Σ₁` and not `Δ₀`: it holds at `x = 2` in `ZFSet` and fails at `x = 2` in the
  transitive set `3`, so it is not absolute, and by §0.1 it is not equivalent to a `Δ₀` formula.
- The sentence `∀ x, ∃ y, x ∈ y` is `Π₂`. It holds in the transitive set `ω` and fails in the
  transitive set `ω + 1`, so by §1.2 no `Σ₁` sentence is equivalent to it in all transitive sets.

### 1.2 `Σ_n`-elementary maps

For structures `M` and `N` of the language of set theory, a map `f : M → N` is
*`Σ_n`-elementary* when for every `Σ_n` formula `φ` and every assignment `v` in `M`,
`φ.Realize (f ∘ v) ↔ φ.Realize v`. Prove (Kanamori, §0):

- `f` is `Σ_n`-elementary exactly when the same holds for `Π_n` formulas; a `Σ_{n+1}`-elementary
  map is `Σ_n`-elementary;
- a `Σ₀`-elementary map is injective and preserves and reflects membership; an embedding whose
  range contains every `N`-member of each of its elements is `Σ₀`-elementary (Tau Ceti's
  `IsDeltaZero.realize_embedding`); in particular the inclusion of a transitive class in a larger
  transitive class is `Σ₀`-elementary;
- if `f` is `Σ_n`-elementary, then a `Σ_{n+1}` formula true in `M` at `v` is true in `N` at
  `f ∘ v`, and a `Π_{n+1}` formula true in `N` at `f ∘ v` is true in `M` at `v`;
- the **Tarski–Vaught criterion**: `f` is `Σ_{n+1}`-elementary exactly when it is
  `Σ_n`-elementary and, for every `Π_n` formula `φ` with free variables `α ⊕ Fin k`, every
  `v : α → M` and every `b : Fin k → N` with `φ.Realize (Sum.elim (f ∘ v) b)` in `N`, there is
  `a : Fin k → M` with `φ.Realize (Sum.elim (f ∘ v) (f ∘ a))` in `N`;
- the underlying map of an elementary embedding is `Σ_n`-elementary for every `n`, and a map
  between nonempty structures that is `Σ_n`-elementary for every `n` is the underlying map of an
  elementary embedding;
- **cofinal maps**: if `M` and `N` are transitive classes and `f : M → N` is `Σ₀`-elementary and
  cofinal, meaning that every element of `N` is a member of `f x` for some `x ∈ M`, then `f` is
  `Σ₁`-elementary.

*Needs:* Mathlib `FirstOrder.Language.ElementaryEmbedding`,
`FirstOrder.Language.Embedding`; Tau Ceti
`FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_embedding`; §§0.1, 1.1.

**Checks.**

- The inclusion of `V_ ω` in `V_ (ω + 1)` is `Σ₀`-elementary and not `Σ₁`-elementary: the `Σ₁`
  sentence `∃ x, (∅ ∈ x ∧ ∀ y ∈ x, ∃ z ∈ x, y ∈ z)` holds in `V_ (ω + 1)`, witnessed by `ω`, and
  fails in `V_ ω`.
- The inclusion of `V_ ω` in `V_ (ω + 1)` is not cofinal, since `ω` belongs to no member of
  `V_ ω`.

### 1.3 The standard absolute notions

Tau Ceti supplies `Δ₀` formulas, with their realization in transitive sets, for transitive sets
and ordinals. Its formulas for singletons, unordered and ordered pairs, functions, injections and
surjections have realization lemmas in transitive sets and are not `Δ₀`: `set.singletonFormula`
is `∀ t, t ∈ y ↔ t = x`, whose quantifier is not bounded.
Define `Δ₀` formulas for the following notions, prove that each is `Δ₀`, and prove for each the
realization lemma in a transitive class: `y = {x}`; `z = {x, y}`; `z` is the ordered pair of `x`
and `y`; `f` is a function from `x` to `y`; `f` is an injection of `x` into `y`; `f` is a
surjection of `x` onto `y`; `x = ∅`; `x ⊆ y`; `z = x ∪ y`; `z = x ∩ y`; `y = ⋃ x`;
`y = x ∪ {x}`; `x` is a successor ordinal; `x` is a limit ordinal; `x` is a natural number;
`x = ω`; `x` is a set of ordered pairs; `y` is the domain of `x`; `y` is the range of `x`;
`z = x × y`; `g` is the restriction of the function `f` to `x`; `y` is the image of `x` under
`f`; `f(x) = y`.

Define formulas for the following notions and prove their complexity and their realization in a
transitive class `C`:

- "`x` is a cardinal" (`Π₁`), realized at an ordinal `α` of `C` by `IsCardinalIn C α`;
- "`x` is a regular cardinal" (`Π₁`), realized by `IsRegularIn C α`;
- "`y` is the power set of `x`" (`Π₁`), realized at `x, y ∈ C` by
  `(y : Set ZFSet) = (ZFSet.powerset x : Set ZFSet) ∩ C`;
- "`x` is a strong limit cardinal" (`Π₁`, stated as: no function is an injection of `x` into
  the subsets of a member of `x`) and "`x` is inaccessible" (`Π₁`), realized by
  `IsStrongLimitIn C α` and `IsInaccessibleIn C α`;
- "`x` is countable" (`Σ₁`), realized by `ω ∈ C` together with the existence in `C` of an
  injection of `x` into `ω`.

*Needs:* Mathlib `ZFSet.omega`, `ZFSet.powerset`, `ZFSet.prod`, `ZFSet.IsFunc`; Tau Ceti
`FirstOrder.Language.set.pairFormula`, `FirstOrder.Language.set.isFuncFormula`,
`FirstOrder.Language.set.isInjFuncFormula`, `FirstOrder.Language.set.isOrdinalFormula`,
`ZFSet.IsTransitive.realize_isInjFuncFormula`,
`FirstOrder.Language.BoundedFormula.exMem`; §§0.1–0.2, 1.1–1.2.

**Checks.**

- If `C` is a countable transitive class with `ω ∈ C` and the set `y` of the subsets of `ω` lying
  in `C` is a member of `C`, then `C` satisfies "`y` is the power set of `ω`" and
  `y ≠ ZFSet.powerset ω`: the notion is not absolute.
- "`x` is countable" holds of `ℵ₁.ord` in no transitive class, and holds of an infinite countable
  ordinal `α` in the universe while failing in the transitive class `(α + 1).toZFSet`, whose only
  member that is a function is `∅`.

### 1.4 Recursion in transitive models of ZF

Let `M` be a transitive class satisfying ZF. Prove (Jech, Chapter 13, for the method):

- **well-foundedness is absolute**: a set `r ∈ M` of ordered pairs satisfies in `M` the statement
  that every nonempty subset of its field has an `r`-minimal element exactly when the relation
  `{(a, b) | ZFSet.pair a b ∈ r}` is well-founded;
- **recursion**: let `φ` be a formula with free variables `x, f, y` and parameters such that
  `M ⊨ ∀ x f, ∃! y, φ`, and write `G x f` for that `y`. There is a formula `φ.recursion`,
  constructed from `φ` alone, and a unique `F : M → M` such that for every `x ∈ M` the set
  `F↾x = {ZFSet.pair z (F z) | z ∈ x}` is in `M`, `F x = G x (F↾x)`, and
  `M ⊨ φ.recursion(x, y) ↔ y = F x`. The formula `φ.recursion(x, y)` says that some function `g`
  with transitive domain containing `x` satisfies `φ(z, g↾z, g z)` at every `z` in its domain and
  has `g x = y`;
- **absoluteness of recursion**: if `M ⊆ N` are transitive classes satisfying ZF, `φ` defines a
  total function on each, and `φ` has the same truth value in `M` and in `N` at all elements of
  `M`, then `φ.recursion` has the same truth value in `M` and in `N` at all elements of `M`, so
  the function `F` computed in `N` extends the one computed in `M`.

Instances to prove, for a transitive class `M` satisfying ZF, with formulas `rankFormula`,
`transitiveClosureFormula` and `vonNeumannFormula` obtained from the recursion theorem:

- for `x ∈ M`: `(rank x).toZFSet ∈ M`, and `M ⊨ rankFormula(x, y) ↔ y = (rank x).toZFSet`;
- for `x ∈ M`: `transitiveClosure x ∈ M`, and
  `M ⊨ transitiveClosureFormula(x, y) ↔ y = transitiveClosure x`;
- for `α.toZFSet ∈ M`: the set `V_ α ∩ M` of the elements of `M` of rank below `α` is a member of
  `M`, and `M ⊨ vonNeumannFormula(α, y) ↔ (y : Set ZFSet) = (V_ α : Set ZFSet) ∩ M`.

*Needs:* Mathlib `ZFSet.rank`, `ZFSet.vonNeumann`, `ZFSet.pair`, `WellFounded`; Tau Ceti
`FirstOrder.Language.Theory.zf`, `FirstOrder.Language.set.realize_replacement_of_model_zf`,
`FirstOrder.Language.set.realize_separation_of_model_zf`; §§0.1, 0.4, 1.1–1.3.

**Checks.**

- For `M = V_ κ.ord` with `κ` inaccessible, `V_ α ∩ M = V_ α` for `α < κ.ord`.
- In a countable transitive class `M` satisfying ZF, the set `V_ (ω + 1) ∩ M` is countable, while
  `V_ (ω + 1)` is not: the hierarchy computed in `M` is the true one cut down to `M`, and is not
  the true one.

### Dependencies

Layer 1 uses Layer 0. §1.4 is the only section of this layer that assumes ZF in the class.

## Layer 2: the axioms in transitive classes

### 2.1 Criteria, axiom by axiom

For a transitive class `C`, prove the following characterizations of satisfaction of Tau Ceti's
axiom sentences (Jech, Chapter 12):

- `C ⊨ set.emptySet` exactly when `C` is nonempty;
- `C ⊨ set.pairing` exactly when for all `x, y ∈ C` some `z ∈ C` has `x ∈ z` and `y ∈ z`;
- `C ⊨ set.union` exactly when for every `x ∈ C` some `z ∈ C` includes `⋃₀ x`;
- `C ⊨ set.powerSet` exactly when for every `x ∈ C` some `z ∈ C` contains every subset of `x`
  that lies in `C`;
- `C ⊨ set.infinity` exactly when some `z ∈ C` contains `∅` and contains `y ∪ {y}` for each of
  its members `y`;
- `C ⊨ set.separation φ` exactly when for every `x ∈ C` and all parameters in `C`, the set of the
  `y ∈ x` at which `φ` holds in `C` is a member of `C`;
- `C ⊨ set.replacement φ` exactly when for every `x ∈ C` and all parameters in `C` such that `φ`
  defines in `C` a function on `x`, some `z ∈ C` contains its values;
- `C ⊨ set.choice` exactly when every `F ∈ C` whose members are nonempty and pairwise disjoint
  has a selector in `C`.

Prove the consequences for a transitive class `C` satisfying every instance of Separation: if `C`
satisfies Pairing then `{x, y} ∈ C` for `x, y ∈ C`; if Union then `⋃₀ x ∈ C`; if Power Set then
the set of the subsets of `x` lying in `C` is a member of `C`; if Infinity then `ZFSet.omega ∈ C`.

Prove the two sufficient conditions that do not mention formulas: if every subset of every member
of `C` is a member of `C`, then `C` satisfies every instance of Separation; if for every `x ∈ C`
and every function `f : x → C` some `z ∈ C` contains the range of `f`, then `C` satisfies every
instance of Replacement.

*Needs:* Mathlib `ZFSet.sUnion`, `ZFSet.powerset`, `ZFSet.omega`, `ZFSet.sep`; Tau Ceti
`FirstOrder.Language.set.realize_pairing`, `FirstOrder.Language.set.realize_union`,
`FirstOrder.Language.set.realize_powerSet`, `FirstOrder.Language.set.realize_infinity`,
`FirstOrder.Language.set.realize_separation`, `FirstOrder.Language.set.realize_replacement`,
`FirstOrder.Language.set.realize_choice`, `ZFSet.IsTransitive.realize_emptySet_iff`,
`ZFSet.IsTransitive.sep_mem_of_realize_separation`; §0.1.

**Checks.**

- The transitive set `ω` satisfies the right-hand side for Pairing, with `z = max x y + 1`, and
  `{0, 2} ∉ ω`: the sentence does not give the pair without Separation, which `ω` fails at
  `{y ∈ 3 | y ≠ 1}`.
- The universe satisfies each right-hand side, in agreement with Tau Ceti's `ZFSet.model_zfc`.

### 2.2 The sets `V_λ`

Prove (Jech, Chapter 12; Kanamori, §1):

- for a limit ordinal `λ`, `V_ λ` satisfies Extensionality, Foundation, Empty Set, Pairing,
  Union, Power Set, Choice and every instance of Separation; it satisfies Infinity exactly when
  `λ > ω`;
- `V_ ω` satisfies every instance of Replacement, and `V_ (ω + ω)` fails an instance of
  Replacement;
- for an ordinal `λ > ω`: the range of every function `f : x → V_ λ` with `x ∈ V_ λ` is a member
  of `V_ λ` exactly when `λ = κ.ord` for an inaccessible cardinal `κ`;
- for an inaccessible cardinal `κ`, `V_ κ.ord ⊨ Theory.zfc`.

*Needs:* Mathlib `ZFSet.vonNeumann`, `Cardinal.IsInaccessible`, `ZFSet.range`; Tau Ceti
`FirstOrder.Language.Theory.zfc`, `FirstOrder.Language.Theory.zfc_model_iff`,
`FirstOrder.Language.Theory.zf_model_iff`; §§0.3, 2.1.

**Checks.**

- In `V_ (ω + ω)` the formula "`y = ω + x`", for `x` a natural number, defines a function on `ω`
  whose values are contained in no member of `V_ (ω + ω)`.
- The closure condition holds at `λ = ω` and at `λ = 1` and fails at `λ = 2`, where
  `x = {∅}` and `f ∅ = {∅}` have range `{{∅}} ∉ V_ 2`: the hypothesis `λ > ω` is needed for the
  equivalence.
- If `κ` is the least ordinal with `V_ κ ⊨ Theory.zfc`, then `κ` has cofinality `ω`, so it is
  not `κ'.ord` for an inaccessible `κ'`: satisfaction of ZFC by `V_ κ` does not imply the closure
  condition.

### 2.3 The sets `H_κ`

For a regular uncountable cardinal `κ`, prove:

- `H_κ` satisfies Extensionality, Foundation, Empty Set, Pairing, Union, Infinity, Choice, every
  instance of Separation and every instance of Replacement;
- **collection**: for every `u ∈ H_κ` and every relation `R` on `H_κ` such that each `x ∈ u` has
  some `y ∈ H_κ` with `R x y`, there is `v ∈ H_κ` such that each `x ∈ u` has some `y ∈ v` with
  `R x y`;
- `H_κ` satisfies Power Set exactly when `κ` is a strong limit; hence `H_κ ⊨ Theory.zfc` exactly
  when `κ` is inaccessible;
- every set of `H_κ` is, in the sense of `H_κ`, of cardinality below `κ`: for `x ∈ H_κ` there are
  `α < κ.ord` and a bijection between `α.toZFSet` and `x` that is a member of `H_κ`.

*Needs:* Mathlib `Cardinal.IsRegular`, `Cardinal.IsStrongLimit`, `ZFSet.card`; Tau Ceti
`FirstOrder.Language.Theory.zfc`, `ZFSet.IsSurjFunc`; §§0.4, 2.1.

**Checks.**

- In `H_ℵ₁` every set is countable in the sense of `H_ℵ₁`, so `H_ℵ₁` fails Power Set at `ω`.
- For singular `κ = ℵ_ω`, `H_κ` fails the collection statement: take `u = ω` and
  `R n y ↔ y = (ℵ_ n).ord.toZFSet`.

### 2.4 Inner models

Define `IsInnerModel C`: the class `C` is transitive, contains `α.toZFSet` for every ordinal `α`,
and satisfies `Theory.zf`. Prove:

- `IsInnerModel Set.univ`, and the universe satisfies `Theory.zfc`;
- a transitive class satisfying ZF is an inner model exactly when it is not `Small.{u}`;
- for an inner model `C`: `(rank x).toZFSet ∈ C` and `V_ α ∩ C ∈ C` (§1.4); every cardinal of the
  universe is a cardinal in `C`, every regular cardinal is regular in `C`, and every inaccessible
  cardinal is inaccessible in `C`;
- for a transitive class `C` satisfying `Theory.zfc`, every set of `C` is the range of a function
  in `C` whose domain is an ordinal.

*Needs:* Mathlib `Small`, `ZFSet.rank`; Tau Ceti `ZFSet.model_zfc`,
`FirstOrder.Language.Theory.zf`; §§0.1–0.2, 1.4, 2.1.

**Checks.**

- For an inaccessible `κ`, the class `(V_ κ.ord : Set ZFSet)` is transitive and satisfies ZFC and
  is not an inner model.
- The class of all ordinals is transitive, contains all ordinals and fails Separation:
  `{y ∈ 3 | y ≠ 1} = {0, 2}` is not an ordinal.

### Dependencies

Layer 2 uses Layers 0 and 1.

## Layer 3: reflection and elementary substructures

### 3.1 Reflection for a cumulative hierarchy

Let `W : Ordinal.{u} → ZFSet.{u}` be monotone for inclusion and continuous, meaning that
`W λ = ⋃ α < λ, W α` for every limit ordinal `λ`, and let `C = ⋃ α, (W α : Set ZFSet)`. Prove the
**reflection theorem** (Jech, Chapter 12):

- the set of ordinals `β` such that the inclusion of `W β` in `C` is an elementary embedding is
  closed and unbounded, that is, it is `IsClub` in `Ordinal.{u}`.

Route. For each formula `φ` with a distinguished variable, the function sending `α` to the least
`β` such that every tuple of `W α` for which `φ` has a witness in `C` has one in `W β` is defined
because `W α` is `Small.{u}`. There are countably many formulas with free variables in `ℕ`, and
no countable set is cofinal in `Ordinal.{u}`, so the common closure points of these functions are
unbounded; they are closed by continuity of `W`, and at a closure point `β` with `W β` nonempty
the Tarski–Vaught test (Mathlib `FirstOrder.Language.Embedding.isElementary_of_exists`) applies.

Prove the bounded form: for a regular uncountable cardinal `κ` and a monotone continuous family
`W α`, `α < κ.ord`, of sets of cardinality below `κ` with union `W`, the set of `β < κ.ord` with
`W β` an elementary substructure of `W` is closed and unbounded in `Set.Iio κ.ord`.

*Needs:* Mathlib `IsClub`, `FirstOrder.Language.Embedding.isElementary_of_exists`,
`FirstOrder.Language.ElementaryEmbedding`, `Ordinal.bddAbove_of_small`, `Cardinal.IsRegular`;
§0.1.

**Checks.**

- For `W α = α.toZFSet`, with `C` the class of ordinals, `0` is not in the set, since the empty
  structure is not an elementary substructure of a nonempty one, and no successor ordinal is in
  it, since a successor ordinal has a largest element.
- For the discontinuous family `W α = V_ (α + 1)` the set is empty: `V_ (β + 1)` satisfies
  `∃ x, ∀ y, y ⊆ x` and `ZFSet` does not.

### 3.2 Elementary levels of the universe

Prove:

- the set of `β` with `V_ β` an elementary substructure of `ZFSet` is `IsClub` in `Ordinal.{u}`;
  each such `β` is a limit ordinal above `ω` with `V_ β ⊨ Theory.zfc`;
- for an inaccessible cardinal `κ`, the set of `β < κ.ord` with `V_ β` an elementary substructure
  of `V_ κ.ord` is closed and unbounded in `Set.Iio κ.ord`;
- for an inner model `C`, the set of `β` with `V_ β ∩ C` an elementary substructure of `C` is
  `IsClub` in `Ordinal.{u}`.

*Needs:* Mathlib `IsClub`, `ZFSet.vonNeumann_of_isSuccPrelimit`, `ZFSet.iUnion_vonNeumann`;
Tau Ceti `ZFSet.model_zfc`; §§0.3, 1.4, 2.4, 3.1.

**Checks.**

- The least `β` with `V_ β` an elementary substructure of `ZFSet` is above `ω` and has cofinality
  `ω`, so it is not `c.ord` for a regular cardinal `c`, although `V_ β ⊨ Theory.zfc`.

### 3.3 Elementary substructures of `H_θ`

Let `θ` be a regular uncountable cardinal and let `X` be an elementary substructure of `H_θ`.
Prove:

- `ω ⊆ X`, `ω ∈ X`, and every finite subset of `X` is a member of `X`;
- if `x ∈ X` and every ordinal below `(card x).ord` is in `X`, then `x ⊆ X`; in particular every
  countable member of `X` is a subset of `X`;
- the set of countable ordinals in `X` is closed downward;
- for a cardinal `μ` such that every ordinal below `μ.ord` is in `X`, the set of the ordinals
  below `(Order.succ μ).ord` that are in `X` is closed downward.

Prove the existence statements:

- for every subset `A` of `H_θ` there is an elementary substructure `X` of `H_θ` with `A ⊆ X` and
  `#X ≤ max #A ℵ₀` (Mathlib's downward Löwenheim–Skolem theorem);
- for a regular uncountable cardinal `κ < θ` and `a ∈ H_θ`, the set of `α < κ.ord` such that some
  elementary substructure `X` of `H_θ` has `a ∈ X`, cardinality below `κ` and
  `{β | β.toZFSet ∈ X ∧ β < κ.ord} = Set.Iio α` includes a closed unbounded subset of
  `Set.Iio κ.ord`.

*Needs:* Mathlib `FirstOrder.Language.ElementarySubstructure`,
`FirstOrder.Language.exists_elementarySubstructure_card_eq`, `IsClub`, `Cardinal.IsRegular`;
§§0.4, 1.3, 2.3, 3.1.

**Checks.**

- A countable elementary substructure of `H_ℵ₂` has `ℵ₁.ord.toZFSet` as a member and not as a
  subset.

### Dependencies

Layer 3 uses Layers 0–2.

## Layer 4: the transitive collapse

### 4.1 The collapse of a set-like well-founded relation

Let `r` be a relation on a type `X : Type v` that is well-founded and *set-like for `u`*: for
every `x`, the type `{y // r y x}` is `Small.{u}`. Define the **collapsing map**
`collapse r : X → ZFSet.{u}` by well-founded recursion,
`collapse r x = ZFSet.range (fun y : {y // r y x} => collapse r y)`, and prove (Jech, Chapter 6,
the Mostowski collapsing theorem):

- `z ∈ collapse r x ↔ ∃ y, r y x ∧ collapse r y = z`;
- the range of `collapse r` is a transitive class, and it is `(m : Set ZFSet)` for a transitive
  set `m` when `X` is `Small.{u}`;
- uniqueness: a map `g : X → ZFSet.{u}` with `g x = {g y | r y x}` for every `x` is `collapse r`;
- `collapse r x = collapse r x'` exactly when `x` and `x'` are related by the largest relation
  `B` on `X` such that `B x x'` implies that every `r`-predecessor of either is `B`-related to an
  `r`-predecessor of the other;
- if `r` is extensional, meaning that elements with the same `r`-predecessors are equal, then
  `collapse r` is injective and `r y x ↔ collapse r y ∈ collapse r x`, so it is an isomorphism
  of structures of the language of set theory from `(X, r)` onto its range;
- uniqueness of the isomorphism: if `r` is extensional, `C` is a transitive class and
  `e : X → C` is a bijection with `r y x ↔ e y ∈ e x`, then `C` is the range of `collapse r` and
  `e = collapse r`;
- **rigidity**: an isomorphism of structures between two transitive classes is the identity, and
  the two classes are equal;
- the rank: `Ordinal.lift.{v} (rank (collapse r x))` equals `Ordinal.lift.{u}` of the rank of
  `x` in the well-founded relation `r` (Mathlib `WellFounded.rank`).

*Needs:* Mathlib `WellFounded.fix`, `ZFSet.range`, `ZFSet.mem_range`, `Small`,
`WellFounded.rank`, `FirstOrder.Language.Equiv`; §0.1.

**Checks.**

- For `X = Ordinal.{u}` with `<`, which is not `Small.{u}`, the collapsing map is
  `Ordinal.toZFSet` and its range is the class of ordinals.
- The empty relation on `ℕ` is well-founded and set-like and not extensional; its collapsing map
  is constant with value `∅`.
- The relation `r y x ↔ y = x + 1` on `ℕ` is extensional and set-like and not well-founded, and
  no map `g : ℕ → ZFSet` has `g x = {g (x + 1)}` for every `x`.
- For `X = ZFSet.{u}` with membership the collapsing map is the identity.

### 4.2 Collapsing classes of sets

For a class `X`, membership restricted to `X` is well-founded and set-like. Write `π_X` for its
collapsing map `X → ZFSet` and `N_X` for the range of `π_X`. Prove:

- if `T ⊆ X` is a transitive class, then `π_X x = x` for `x ∈ T`;
- if `x ∈ X` and `(x : Set ZFSet) ⊆ X`, then `π_X x = {π_X y | y ∈ x}`;
- if `X ⊆ C` for a transitive class `C` and the inclusion of `X` in `C` is elementary, then
  membership on `X` is extensional, and the inverse of `π_X` is an elementary embedding of the
  transitive class `N_X` into `C`;
- **countable transitive models**: for every countable transitive set `t` there are a countable
  transitive set `N` with `t ∈ N` and an elementary embedding `σ : N ↪ₑ[Language.set] ZFSet` with
  `σ y = y` for every `y ∈ t ∪ {t}`. In particular some countable transitive set satisfies
  `Theory.zfc`.

Prove the coding of sets by relations, for an infinite cardinal `κ`:

- `x ∈ H_(Order.succ κ)` exactly when there are a type `X : Type u` with `#X ≤ κ`, a
  well-founded extensional relation `r` on `X` and a point `t` with `collapse r t = x`;
- `card H_κ = 2 ^< κ` for every infinite cardinal `κ`.

*Needs:* Mathlib `ZFSet.mem_wf`, `Cardinal.powerlt`,
`FirstOrder.Language.ElementarySubstructure`,
`FirstOrder.Language.exists_elementarySubstructure_card_eq`; §§0.1, 0.4, 3.2, 4.1.

**Checks.**

- For `X = {∅, {{∅}}}` neither element has a member in `X`, so membership on `X` is not
  extensional and `π_X` is constant with value `∅`.
- For `X = {∅, {∅, {∅}}}` membership on `X` is extensional, `π_X` sends `{∅, {∅}}` to `{∅}`, and
  `N_X` is the ordinal `2`.
- `card H_ℵ₁ = 2 ^ ℵ₀` and `card H_ℵ₀ = ℵ₀`.

### Dependencies

Layer 4 uses Layers 0 and 3. §4.1 uses §0.1 only.

## Layer 5: elementary embeddings of transitive classes

Throughout this layer `M` and `N` are transitive classes and `j : M → N` is a map; elements of
`M` and `N` are identified with the sets they are.

### 5.1 Preservation

For a `Σ₀`-elementary `j`, prove:

- `j ∅ = ∅`, `j {x, y} = {j x, j y}`, `j (ZFSet.pair x y) = ZFSet.pair (j x) (j y)`,
  `j (x ∪ y) = j x ∪ j y`, `j (⋃₀ x) = ⋃₀ (j x)`, whenever the sets displayed on the left are
  members of `M`;
- `x ∈ M` is an ordinal exactly when `j x` is, and `j` is strictly increasing on the ordinals of
  `M`, so `α ≤ j α`; write `j α` also for the ordinal `β` with `j α.toZFSet = β.toZFSet`;
- if `ω ∈ M` then `j ω = ω` and `j n = n` for every natural number `n`;
- if `f ∈ M` is a function and `x` is in its domain then `j f` is a function and
  `(j f) (j x) = j (f x)`; if the domain `d` and the range `r` of `f` are members of `M`, then
  the domain of `j f` is `j d` and its range is `j r`;
- if `x ∈ M` is finite then `j x = {j y | y ∈ x}`.

For an elementary embedding `j` between transitive classes satisfying ZF, prove
`rank (j x) = j (rank x)`, `j (transitiveClosure x) = transitiveClosure (j x)` and
`j (V_ α ∩ M) = V_ (j α) ∩ N`.

*Needs:* Mathlib `FirstOrder.Language.ElementaryEmbedding`, `ZFSet.IsOrdinal`, `ZFSet.omega`;
§§0.1, 1.2–1.4.

**Checks.**

- The inclusion `j` of `V_ ω` in `ZFSet` is `Σ₀`-elementary and not elementary, and it satisfies
  `rank (j x) = j (rank x)` although `V_ ω` fails Infinity: for the last three equations ZF is
  sufficient and not necessary.

### 5.2 The critical point

An ordinal `κ` is the *critical point* of `j` when `κ.toZFSet ∈ M`, `j κ ≠ κ`, and `j α = α` for
every `α < κ`; it is unique when it exists. Prove (Kanamori, §5; Jech, Chapter 17):

- if `j` is an elementary embedding, `M` satisfies ZF, `N ⊆ M`, and `j x ≠ x` for some `x ∈ M`,
  then `j` has a critical point;
- if `j` is an elementary embedding, `M` satisfies ZFC, and `j x ≠ x` for some `x ∈ M`, then `j`
  has a critical point.

Route for the second item: by induction on membership, if `j` fixes every ordinal of `M` and
every member of `x`, take in `M` a function `f` from an ordinal `α` onto `x` (§2.4); then `j f` is
a function from `α` onto `j x` with `(j f) ξ = j (f ξ) = f ξ`, so `j x = x`.

*Needs:* Mathlib `FirstOrder.Language.ElementaryEmbedding`; Tau Ceti
`FirstOrder.Language.Theory.zfc`; §§1.4, 2.4, 4.2, 5.1.

**Checks.**

- The identity of an inner model has no critical point.
- For the embedding `σ : N ↪ₑ[Language.set] ZFSet` of a countable transitive set of §4.2, the
  critical point is the least ordinal `α ∈ N` such that `N` contains no injection of `α` into
  `ω`, and `σ α = ℵ₁.ord`.

### 5.3 Below and at the critical point

Let `j` be an elementary embedding with critical point `κ`, and let `M` satisfy ZF. Prove:

- `κ > ω`, `κ` is a limit ordinal, `IsRegularIn M κ`, and `j κ > κ`;
- if `A ∈ M` is a set of ordinals below `κ`, then `j A ∩ κ = A`, and `j A = A` when `A` is
  bounded below `κ`;
- if `x ∈ M` is the range of a function in `M` whose domain is an ordinal below `κ`, then
  `j x = {j y | y ∈ x}`;
- **continuity**: if `λ ∈ M` is a limit ordinal and `M` contains a function from an ordinal below
  `κ` to `λ` with unbounded range, then `j λ = sup {j α | α < λ}`.

Assume in addition `N ⊆ M`. Prove (for `M` the universe these are Kanamori–Magidor, §2,
pp. 110–111; the hypothesis `N ⊆ M` is what the argument uses):

- `j x = x` for every `x ∈ M` of rank below `κ`, and `V_ κ ∩ N = V_ κ ∩ M`;
- every `x ∈ M` with `x ⊆ V_ κ` is a member of `N`, and `x = j x ∩ V_ κ`;
- `IsInaccessibleIn M κ`.

Route for the first item, by induction on the rank of `x`: every member of `x` is fixed, so
`x ⊆ j x`. A member `z` of `j x` is in `N`, hence in `M`, and its rank is below
`rank (j x) = j (rank x) = rank x`, so `j z = z` by the induction hypothesis; then `j z ∈ j x`
gives `z ∈ x`.

Route for the last item: an injection in `M` of `κ` into the subsets of `β < κ` gives in `M` a
surjection `g` from those subsets onto `κ`. Every subset `A` of `β` in `N` is in `M` and has
`j A = A`, so `(j g) A = j (g A) = g A < κ`, and `j g` is not onto `j κ`.

*Needs:* §§0.2, 1.3–1.4, 5.1–5.2.

**Checks.**

- For the embedding `σ` of §5.2 the target `ZFSet` is not included in the countable domain. The
  set of the subsets of `ω` lying in the domain has rank `ω + 1`, below the critical point, and
  `σ` sends it to `ZFSet.powerset ω`: the first item of the second list needs `N ⊆ M`.
- The domain of `σ` contains an injection of the critical point of `σ` into the subsets of `ω`,
  so the critical point is not a strong limit in the domain: the last item needs `N ⊆ M`.

### 5.4 Embeddings of the universe

Let `M` be a transitive class and `j : ZFSet ↪ₑ[Language.set] M` an elementary embedding with
`j x ≠ x` for some `x`. Prove (Kanamori–Magidor, §2, pp. 110–111, with the Closure Lemma, and
§17, p. 198, for the critical sequence; Kanamori, §5):

- `M` is an inner model satisfying ZFC, and `j` has a critical point `κ`;
- `κ = c.ord` for an inaccessible cardinal `c`;
- `V_ κ ⊆ M`, `j x = x` for `x ∈ V_ κ`, every subset of `V_ κ` is a member of `M`, so
  `V_ (κ + 1) ⊆ M`, and `X = j X ∩ V_ κ` for `X ⊆ V_ κ`;
- `IsInaccessibleIn M (j κ)`, and the successor cardinal of `c` is the least ordinal above `κ`
  that is a cardinal in `M`;
- the **critical sequence** `κ₀ = κ`, `κ_{n+1} = j κ_n` is strictly increasing, and its supremum
  `λ` satisfies `j λ = λ` and `(j (V_ λ) : Set ZFSet) = (V_ λ : Set ZFSet) ∩ M`;
- for a cardinal `μ`, if every set that is a function on `μ.ord.toZFSet` with values in `M` is a
  member of `M`, then `{j α | α < μ.ord} ∈ M`.

*Needs:* Mathlib `Cardinal.IsInaccessible`, `Order.succ`; §§2.4, 5.1–5.3.

**Checks.**

- The critical point of the embedding `σ` of §5.2, whose target is the universe and whose domain
  is not, is a countable ordinal: inaccessibility of `κ` in the universe uses that the domain is
  the universe.

### 5.5 Direct limits

Prove the first-order form of the elementary chain theorem for Mathlib's direct limits: if every
transition map of a directed system of structures is elementary, then every canonical map
`FirstOrder.Language.DirectLimit.of` is elementary, and a compatible family of elementary
embeddings into a structure `P` induces an elementary embedding of the direct limit into `P`
(Tau Ceti's `FirstOrder.Language.aElementary_directLimit_of` is the analogue for fragments of
infinitary logic).

Let `ι` be a nonempty directed preorder that is `Small.{u}`, `(M_i)` transitive classes, and
`j_{ik} : M_i → M_k` for `i ≤ k` a directed system of elementary embeddings. Prove:

- membership in the direct limit is extensional and set-like for `u`;
- it is well-founded as soon as some compatible family of elementary embeddings maps the system
  into a structure whose membership is well-founded;
- if it is well-founded, its collapse (§4.1) is a transitive class `M_∞`, with elementary
  embeddings `j_{i∞} : M_i → M_∞` such that `j_{k∞} ∘ j_{ik} = j_{i∞}`, and every element of
  `M_∞` is `j_{i∞} x` for some `i` and `x ∈ M_i`;
- the universal property: a compatible family of elementary embeddings `k_i : M_i → P` into a
  transitive class `P` factors uniquely through an elementary embedding `M_∞ → P`;
- every ordinal of `M_∞` is `j_{i∞} α` for some `i` and some ordinal `α` of `M_i`, and
  `j_{i∞} α` is the least ordinal above `j_{k∞} γ` for all `k ≥ i` and `γ < j_{ik} α`.

*Needs:* Mathlib `FirstOrder.Language.DirectLimit`, `FirstOrder.Language.DirectLimit.of`,
`FirstOrder.Language.DirectLimit.lift`, `DirectedSystem`, `Small`; Tau Ceti
`FirstOrder.Language.aElementary_directLimit_of`; §§0.1, 4.1, 5.1.

**Checks.**

- The constant system on an inner model `M` with identity maps has limit `M`.
- For a system indexed by `ℕ` in which every `j_{n,n+1}` has critical point `κ_n` and
  `j_{n,n+1} κ_n = κ_{n+1}`, the ordinal `sup κ_n` is `j_{n∞} κ_n` for every `n` when the limit
  is well-founded.

### Dependencies

Layer 5 uses Layers 0–2 and 4.

## Scope and ownership

This roadmap owns:

- transitive classes of `ZFSet` as structures, the relative notions of cardinal, regular, strong
  limit and inaccessible, the closure properties of the levels `V_λ`, the transitive closure and
  the sets `H_κ` (Layer 0);
- the Lévy hierarchy of `Σ_n` and `Π_n` formulas for every `n`, `Σ_n`-elementary maps, the list of
  absolute notions, and the absoluteness of recursion in transitive models of ZF (Layer 1);
- the characterization of each axiom in a transitive class, the axioms in `V_λ` and `H_κ`, and
  inner models (Layer 2);
- reflection for cumulative hierarchies, the elementary levels of the universe, and elementary
  substructures of `H_θ` (Layer 3);
- the transitive collapse of a set-like well-founded relation on a type of any universe, with its
  uniqueness and rigidity statements, and the collapse of classes of sets (Layer 4);
- elementary embeddings between transitive classes: preservation, critical points, embeddings of
  the universe, and direct limits (Layer 5).

The following belong elsewhere.

- The language of set theory, the ZFC sentences, the structure on a transitive set, bounded
  formulas and their absoluteness for transitive sets belong to Forcing, Layer 4, item 1, and are
  implemented in the Tau Ceti library; they are used here and not stated again. Names, the
  forcing relation and generic extensions belong to Forcing.
- Kripke–Platek set theory, admissible sets, and recursion in theories weaker than ZF are not
  part of this roadmap: §1.4 assumes ZF in the class.
- The constructible hierarchy, Gödel operations, condensation and every statement about `L` are
  not part of this roadmap.
- Ultrafilters, ultrapowers, measurable cardinals and iterated ultrapowers belong to
  MeasurableCardinalsAndUltrapowers, which applies §§4.1 and 5.1–5.5.
- The partition calculus and the Erdős–Rado theorem belong to HanfNumbers §§0.1–0.4.
- Second-order characterizations of the sets `V_κ`, indescribable cardinals, and the model theory
  of ill-founded models of set theory are not part of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/SetTheory/ZFC/Basic.lean`: `ZFSet`, `ZFSet.mem_wf`, `ZFSet.sep`, `ZFSet.powerset`,
  `ZFSet.sUnion`, `ZFSet.range`, `ZFSet.mem_range`, `ZFSet.pair`, `ZFSet.prod`, `ZFSet.funs`,
  `ZFSet.IsFunc`, `ZFSet.omega`, the instance `ZFSet.small_coe`.
- `Mathlib/SetTheory/ZFC/Class.lean`: `ZFClass`.
- `Mathlib/SetTheory/ZFC/Ordinal.lean`: `ZFSet.IsTransitive`, `ZFSet.IsTransitive.sUnion'`,
  `ZFSet.IsOrdinal`, `Ordinal.toZFSet`, `ZFSet.isOrdinal_iff_mem_range_toZFSet`,
  `Ordinal.toZFSet_mem_toZFSet_iff`, `Ordinal.rank_toZFSet`.
- `Mathlib/SetTheory/ZFC/Rank.lean`: `ZFSet.rank`, `ZFSet.rank_pair`, `ZFSet.rank_powerset`,
  `ZFSet.rank_range`.
- `Mathlib/SetTheory/ZFC/VonNeumann.lean`: `ZFSet.vonNeumann`, `ZFSet.mem_vonNeumann`,
  `ZFSet.isTransitive_vonNeumann`, `ZFSet.vonNeumann_of_isSuccPrelimit`,
  `ZFSet.iUnion_vonNeumann`, `ZFSet.card_vonNeumann`.
- `Mathlib/SetTheory/ZFC/Cardinal.lean`: `ZFSet.card`, `ZFSet.card_powerset`.
- `Mathlib/SetTheory/Cardinal/Regular.lean` and `Order.lean`: `Cardinal.IsRegular`,
  `Cardinal.IsStrongLimit`, `Cardinal.IsInaccessible`. `Mathlib/SetTheory/Cardinal/Aleph.lean`:
  `Cardinal.beth_eq_preBeth`. `Mathlib/SetTheory/Cardinal/Basic.lean`: `Cardinal.powerlt`.
- `Mathlib/SetTheory/Cardinal/Cofinality/Club.lean`: `IsClub`.
- `Mathlib/ModelTheory/`: `FirstOrder.Language.BoundedFormula`, `BoundedFormula.ex`,
  `BoundedFormula.toPrenex`, `BoundedFormula.realize_toPrenex`, `Embedding`,
  `ElementaryEmbedding`, `Embedding.isElementary_of_exists`, `ElementarySubstructure`,
  `exists_elementarySubstructure_card_eq`, `Equiv`, `DirectLimit`, `DirectLimit.of`,
  `DirectLimit.lift`. Mathlib has no transitive closure of a `ZFSet`, no `H_κ`, no collapse of a
  well-founded relation into `ZFSet`, and no statement that the canonical maps of a direct limit
  of elementary embeddings are elementary; Layers 0, 4 and 5 supply them.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/ModelTheory/SetTheory.lean`: `FirstOrder.Language.set`, `FirstOrder.Language.mem`.
- `TauCeti/ModelTheory/SetTheory/ZFC.lean`: the axiom sentences `set.extensionality`,
  `set.emptySet`, `set.pairing`, `set.union`, `set.powerSet`, `set.infinity`, `set.foundation`,
  `set.choice`, `set.separation`, `set.replacement`, their realization lemmas `set.realize_*`,
  `Theory.zf`, `Theory.zfc`, `Theory.zf_model_iff`, `Theory.zfc_model_iff`,
  `set.realize_separation_of_model_zf`, `set.realize_replacement_of_model_zf`.
- `TauCeti/ModelTheory/SetTheory/ZFSet.lean`: `ZFSet.instStructureSet`, `ZFSet.model_zfc`,
  `ZFSet.instStructureCoe`, `ZFSet.subtypeEmbedding`, `ZFSet.realize_foundation_coe`,
  `ZFSet.IsTransitive.realize_extensionality`, `ZFSet.IsTransitive.realize_emptySet_iff`,
  `ZFSet.IsTransitive.sep_mem_of_realize_separation`,
  `BoundedFormula.IsDeltaZero.realize_val_comp`.
- `TauCeti/ModelTheory/SetTheory/DeltaZero.lean`: `BoundedFormula.allMem`, `BoundedFormula.exMem`,
  `BoundedFormula.IsDeltaZero`, `BoundedFormula.IsDeltaZero.subst`,
  `BoundedFormula.IsDeltaZero.realize_embedding`.
- `TauCeti/ModelTheory/SetTheory/Pair.lean`, `Function.lean`, `Ordinal.lean`: `set.pairFormula`,
  `set.isFuncFormula`, `set.isInjFuncFormula`, `set.isSurjFuncFormula`, `set.isOrdinalFormula`,
  `ZFSet.IsInjFunc`, `ZFSet.IsSurjFunc`, `ZFSet.exists_isInjFunc_iff_card_le`, and the
  realization lemmas `ZFSet.IsTransitive.realize_*` for transitive sets.
- `TauCeti/ModelTheory/ModelExistence/DirectLimit.lean`:
  `FirstOrder.Language.aElementary_directLimit_of`, the pattern for §5.5.

## References

- T. Jech, *Set Theory*, The Third Millennium Edition, Springer Monographs in Mathematics,
  Springer, 2003: Chapter 6, "The Axiom of Regularity" (the cumulative hierarchy, well-founded
  relations, the Mostowski collapsing theorem); Chapter 12, "Models of Set Theory" (transitive
  models, bounded formulas, reflection, `V_κ` for inaccessible `κ`); Chapter 13, "Constructible
  Sets" (the Lévy hierarchy and absoluteness of recursion); Chapter 17, "Large Cardinals"
  (elementary embeddings and critical points).
- A. Kanamori, *The Higher Infinite*, 2nd ed., Springer Monographs in Mathematics, Springer,
  2009: §0, "Preliminaries"; §1, "Inaccessibility"; §5, "Elementary Embeddings".
- A. Kanamori and M. Magidor, *The evolution of large cardinal axioms in set theory*, in Higher
  Set Theory, Lecture Notes in Mathematics 669, Springer, 1978, pp. 99–275,
  [doi:10.1007/BFb0103104](https://doi.org/10.1007/BFb0103104): §2, "Scott's Work" (the
  ultrapower of the universe, critical points, the Closure Lemma); §17 (the critical sequence).
- R. Schindler, *Set Theory: Exploring Independence and Truth*, Universitext, Springer, 2014:
  Chapter 5, "Constructibility" (Definition 5.1, the `Σ₀` formulas); Chapter 4, "Cardinals"
  (ultrapowers and elementary embeddings of the universe).
