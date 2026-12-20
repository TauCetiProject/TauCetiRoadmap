# Roadmap: measurable cardinals, ultrapowers of the universe and iterated ultrapowers

**Summary.** An uncountable cardinal `κ` is *measurable* when some ultrafilter on `κ` is closed
under intersections of fewer than `κ` sets and contains no singleton. This roadmap develops such
ultrafilters and the elementary embeddings they produce. Its main objects are complete and normal
ultrafilters, the ultrapower of the universe of sets by an ultrafilter and its transitive collapse,
ultrafilters over a transitive model that need not belong to the model, the iterated ultrapowers
of a model by such an ultrafilter, and the fine ultrafilters that define strongly compact and
supercompact cardinals.

The headline theorems are these.

- **Measurable cardinals.** A measurable cardinal is inaccessible. It carries a *normal*
  ultrafilter: one closed under diagonal intersections. A normal ultrafilter on `κ` contains every
  closed unbounded subset of `κ`, the set of inaccessible cardinals below `κ` and, for every
  colouring of the finite subsets of `κ` by fewer than `κ` colours, a set on which the colour of
  a finite subset depends only on its size (Rowbottom). So a measurable cardinal is a Mahlo
  cardinal and a Ramsey cardinal.
- **The ultrapower of the universe.** The ultrapower of the universe by an ultrafilter `U` is
  well-founded exactly when `U` is closed under countable intersections. Its transitive collapse
  is then an inner model `M_U`, with an elementary embedding `j_U` of the universe into `M_U`.
  If `U` witnesses that `κ` is measurable, then `κ` is the least ordinal moved by `j_U`, `M_U`
  contains every sequence of length `κ` of its elements and every subset of `V_κ`, does not
  contain `U`, and `2^κ < j_U(κ) < (2^κ)⁺` as ordinals.
- **Embeddings and measures.** If `j` is an elementary embedding of the universe into a
  transitive class and `κ` is the least ordinal it moves, then the sets `X ⊆ κ` with `κ ∈ j(X)`
  form a normal ultrafilter witnessing that `κ` is measurable, and `j` factors through the
  ultrapower by it. So a cardinal is measurable exactly when it is the least ordinal moved by
  such an embedding.
- **Iterated ultrapowers.** Let `M` be a transitive model of ZFC and `U` an ultrafilter on the
  subsets of `κ` in `M`, complete for the sequences of `M` and such that `M` can decide
  membership in `U` for each of its sequences of length `κ`. Taking ultrapowers at successor
  steps and direct limits at limit steps gives models `M_α` with embeddings `j_{αβ}`, as long as
  they are well-founded. The images `κ_α` of `κ` form an increasing continuous sequence. If every
  countable subfamily of `U` has nonempty intersection, all the `M_α` are well-founded (Kunen);
  this holds when `M` is the universe and `U` witnesses measurability (Gaifman). All `M_α` are
  well-founded as soon as those with `α` countable are. For normal `U` and a limit ordinal `λ`,
  a set of `M_λ` belongs to the `λ`-th ultrafilter exactly when it contains a tail of
  `{κ_α | α < λ}`, and the `κ_α` are indiscernible in `M_λ` over the range of `j_{0λ}`.
- **Kunen's inconsistency.** No elementary embedding of the universe into itself moves a set.
  More precisely, if `j` is an elementary embedding of the universe into a transitive class `M`,
  `κ` is the least ordinal moved and `λ` is the supremum of `κ, j(κ), j(j(κ)), …`, then the set
  `{j(α) | α < λ}` is not a member of `M`. For no ordinal `δ` does an elementary embedding of
  `V_{δ+2}` into itself move a set.
- **Strong hypotheses.** A cardinal `κ` is `λ`-supercompact exactly when some elementary
  embedding `j` of the universe into a transitive class `M` has `κ` as the least ordinal moved,
  `j(κ) > λ`, and `M` closed under sequences of length `λ`. A supercompact cardinal is strongly
  compact, a strongly compact cardinal is measurable, and a cardinal that is `2^κ`-supercompact
  carries a normal ultrafilter containing the set of measurable cardinals below it.

The TransitiveModelsAndAbsoluteness roadmap supplies transitive classes as structures, inner
models, the transitive collapse of a set-like well-founded relation, critical points of elementary
embeddings, and direct limits of systems of elementary embeddings. Mathlib supplies ultrafilters,
filters closed under intersections of fewer than `κ` sets, ultraproducts of first-order structures
with Łoś's theorem, closed unbounded and stationary sets with Fodor's lemma, and regular and
inaccessible cardinals. The Tau Ceti library, from the HanfNumbers roadmap, supplies homogeneous
sets and the partition relation.

Layer 1 treats complete and normal ultrafilters, measurable cardinals and their combinatorial
consequences. Layer 2 builds the ultrapower of the universe and relates ultrafilters to elementary
embeddings. Layer 3 treats ultrafilters over a transitive model. Layer 4 is the theory of iterated
ultrapowers. Layer 5 proves Kunen's inconsistency theorem. Layer 6 introduces strongly compact and
supercompact cardinals.

## Conventions

- **Sets, classes, language.** Sets are `ZFSet.{u}`, classes are `Set ZFSet.{u}`, and the
  conventions of TransitiveModelsAndAbsoluteness are in force: transitive classes carry the
  structure of its §0.1, inner models are those of its §2.4, critical points those of its §5.2,
  and statements quantify over arbitrary Lean functions and subsets.
- **Subsets of a cardinal.** For a cardinal `κ : Cardinal.{u}`, a subset of `κ` is a
  `Set κ.ord.ToType`, where `κ.ord.ToType : Type u` is Mathlib's well-ordered type of order type
  `κ.ord`. An element `a` of it is read as the ordinal `(a : Ordinal)` below `κ.ord` and as the
  set `(a : Ordinal).toZFSet`. A subset `X` is read as the set `X.toZFSet` of the ordinals of its
  elements, a subset of `κ.ord.toZFSet`.
- **Ultrafilters.** Ultrafilters are Mathlib's `Ultrafilter`. *`κ`-complete* is Mathlib's
  [`CardinalInterFilter (U : Filter I) κ`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Order/Filter/CardinalInter.html#CardinalInterFilter):
  closed under intersections of families of fewer than `κ` sets. *Countably complete* is
  `CountableInterFilter`, which is `ℵ₁`-completeness. *Nonprincipal* means `U ≠ pure a` for every
  `a`. An *ultrafilter on `κ`* is an `Ultrafilter κ.ord.ToType`, and a *measure on `κ`* is a
  nonprincipal `κ`-complete ultrafilter on `κ`.
- **Diagonal intersections.** For a family `f : α → Set α` on a linear order, the diagonal
  intersection is `{a | ∀ b < a, a ∈ f b}`, as in Mathlib's `IsClub.diag`. A function `g` is
  *regressive* on a set `S` when `g a < a` for `a ∈ S`.
- **Ultrapowers.** The ultrapower of the universe by an ultrafilter `U` on a type `I` is Mathlib's
  ultraproduct `(U : Filter I).Product fun _ => ZFSet.{u}`, with its structure for the language
  of set theory. The index type satisfies `Small.{u} I`. `[f]` denotes the class of
  `f : I → ZFSet` in the ultrapower, and after collapse the set `U.mk f` of §2.2.
- **Embeddings.** An elementary embedding of the universe is a
  `ZFSet.{u} ↪ₑ[Language.set] M` for a transitive class `M`. For an ordinal `α`, `j α` denotes
  the ordinal whose set is `j α.toZFSet`.
- **Homes.** `TauCeti/SetTheory/Cardinal/Measurable/` for Layer 1,
  `TauCeti/SetTheory/ZFC/Ultrapower/` for Layers 2 to 4,
  `TauCeti/SetTheory/ZFC/Embedding/Kunen.lean` for Layer 5 and
  `TauCeti/SetTheory/Cardinal/Supercompact/` for Layer 6.

## Layer 1: complete and normal ultrafilters

### 1.1 Complete ultrafilters

Let `U` be an ultrafilter on a type `I : Type u` and `κ` an infinite cardinal. Prove:

- `U` is `κ`-complete exactly when, for every family of fewer than `κ` subsets of `I` whose union
  is in `U`, one of them is in `U`; exactly when every partition of `I` into fewer than `κ`
  pieces has exactly one piece in `U`;
- a nonprincipal `κ`-complete ultrafilter contains no set of cardinality below `κ`;
- `Ultrafilter.map f U` is `κ`-complete when `U` is, and is nonprincipal exactly when `f` is
  constant on no set of `U`.

For a nonprincipal `U` define its **completeness** `U.completeness`, the least cardinal `μ` such
that some family of `μ` sets of `U` has intersection outside `U`. Prove:

- `U` is `U.completeness`-complete and is not `μ`-complete for any `μ > U.completeness`;
  `ℵ₀ ≤ U.completeness ≤ #I`;
- there is `f : I → U.completeness.ord.ToType` such that `Ultrafilter.map f U` is nonprincipal
  and `U.completeness`-complete;
- hence, if `U` is nonprincipal and countably complete, `ℵ₀ < U.completeness` and
  `U.completeness.ord.ToType` carries a nonprincipal `U.completeness`-complete ultrafilter.

*Needs:* Mathlib `Ultrafilter`, `Ultrafilter.map`, `CardinalInterFilter`,
`Filter.cardinal_sInter_mem`, `CountableInterFilter`,
`Filter.cardinalInterFilter_aleph_one_iff`, `Filter.cardinalInterFilter_aleph0`,
`Ordinal.ToType`.

**Checks.**

- Every ultrafilter is `ℵ₀`-complete, and a principal ultrafilter is `κ`-complete for every `κ`:
  nonprincipality is needed in the second item.
- A nonprincipal ultrafilter on `ℕ` has completeness `ℵ₀` and is not countably complete.

### 1.2 Measurable cardinals

Define `Cardinal.IsMeasurable κ`: `ℵ₀ < κ` and some ultrafilter on `κ.ord.ToType` is `κ`-complete
and nonprincipal. Prove (Kanamori–Magidor, §1, pp. 108–109; Jech, Chapter 10; Kanamori, §2):

- `κ` is measurable exactly when `ℵ₀ < κ` and some type `I : Type u` with `#I = κ` carries a
  nonprincipal `κ`-complete ultrafilter; exactly when `ℵ₀ < κ` and some type `I : Type u` carries
  a nonprincipal ultrafilter of completeness `κ`;
- a measure on `κ` contains every final segment `Set.Ioi a` and every set whose complement has
  cardinality below `κ`;
- **a measurable cardinal is inaccessible**: `κ.IsMeasurable → κ.IsInaccessible`;
- if some type carries a nonprincipal countably complete ultrafilter, then a measurable cardinal
  exists, and the least cardinal of a type carrying one is measurable.

*Needs:* Mathlib `Cardinal.IsInaccessible`, `Cardinal.IsRegular`, `Cardinal.IsStrongLimit`,
`Ordinal.ToType`; §1.1.

**Checks.**

- `ℵ₀` is excluded by the definition although a nonprincipal ultrafilter on `ℕ` is
  `ℵ₀`-complete.
- `(2 ^ ℵ₀ : Cardinal)` is not measurable, since it is not a strong limit.

### 1.3 Normal ultrafilters

Let `κ` be a regular uncountable cardinal and `α = κ.ord.ToType`. Supply the instance
`IsRegularCardinalOrder α`, which Mathlib states for `ℕ`, `Ordinal` and `Cardinal` only, so that
Mathlib's theory of closed unbounded and stationary subsets of `α` and Fodor's lemma apply.

An ultrafilter `U` on `α` is **normal** when it contains every final segment `Set.Ioi a` and the
diagonal intersection of every family `f : α → Set α` with all `f b ∈ U`. Prove
(Kanamori–Magidor, §2, pp. 111–112, where the two forms of normality are conditions (a) and (b);
Jech, Chapter 10; Kanamori, §5):

- a normal ultrafilter is nonprincipal and `κ`-complete;
- a measure `U` on `κ` is normal exactly when every function `g : α → α` regressive on a set of
  `U` is constant on a set of `U`;
- a normal ultrafilter contains every closed unbounded subset of `α`, so each of its sets is
  stationary;
- **existence**: if `U` is a measure on `κ`, then for some `g : α → α` the ultrafilter
  `Ultrafilter.map g U` is normal. Here `g` is a function that is constant on no set of `U` and
  least with that property in the ordering `g₁ < g₂ ↔ {a | g₁ a < g₂ a} ∈ U`, which is a
  well-order of the functions modulo `U` by countable completeness;
- for a normal ultrafilter `U`: the set of `a` whose ordinal is `c.ord` for a regular cardinal
  `c` is in `U`, and so is the set of `a` whose ordinal is `c.ord` for an inaccessible `c`.

Define `Cardinal.IsMahlo κ`: `κ` is inaccessible and the set of `a : κ.ord.ToType` whose ordinal
is `c.ord` for a regular cardinal `c` is stationary. Prove: a Mahlo cardinal has a stationary set
of inaccessible cardinals below it, and the set of inaccessible cardinals below it has
cardinality `κ`; a measurable cardinal is Mahlo.

*Needs:* Mathlib `IsRegularCardinalOrder`, `IsClub`, `IsClub.diag`, `IsStationary`,
`exists_isStationary_preimage_singleton`, `Ultrafilter.map`, `Cardinal.IsInaccessible`; §§1.1–1.2.

**Checks.**

- No ultrafilter on `(ℵ₀ : Cardinal).ord.ToType`, that is on `ℕ`, contains every final segment
  and is closed under diagonal intersections: the diagonal intersection of `f b = Set.Ioi (b + 1)`
  is `{0}`.
- A principal ultrafilter is closed under diagonal intersections and does not contain the final
  segment above its point: the first clause of the definition does not follow from the second.
- If `U` is normal and `g a` is the successor of `a` in `α`, then `Ultrafilter.map g U` is a
  measure that is not normal: the function sending the successor of `a` to `a` is regressive on
  one of its sets and constant on none.

### 1.4 Rowbottom's theorem and Ramsey cardinals

Let `U` be a normal ultrafilter on `κ` (so `κ` is measurable). Prove **Rowbottom's theorem**
(Kanamori–Magidor, §6, pp. 125–126; Jech, Chapter 10; Kanamori, §7):

- for every `n`, every type `D` with `#D < κ` and every colouring
  `c : (Fin n ↪o κ.ord.ToType) → D`, some `H ∈ U` is homogeneous for `c` (Tau Ceti's
  `TauCeti.IsHomogeneousOn c H`);
- for every sequence of colourings `c n : (Fin n ↪o κ.ord.ToType) → D` with `#D < κ`, some
  `H ∈ U` is homogeneous for every `c n`.

Write `κ → (κ)^{<ω}_2` for the statement: for every linear order `J : Type u` with `#J = κ` and
every sequence of colourings `c n : (Fin n ↪o J) → Bool`, some `H : Set J` with `#H = κ` is
homogeneous for every `c n`. Define `Cardinal.IsRamsey κ`: `ℵ₀ ≤ κ` and `κ → (κ)^{<ω}_2`. The
clause `ℵ₀ ≤ κ` excludes exactly the cardinals `0` and `1`, for which the partition statement
holds for trivial reasons. Prove:

- the partition statement does not depend on the linear order: it holds for one linear order of
  cardinality `κ` exactly when it holds for all;
- the partition statement holds for `κ = 0` and `κ = 1` and fails for `2 ≤ κ ≤ ℵ₀`; hence a
  Ramsey cardinal is uncountable;
- a Ramsey cardinal satisfies the same statement for colourings into any type `D` with `#D < κ`
  (Kanamori–Magidor, §6, p. 127), and satisfies
  `Cardinal.PartitionRel κ κ n μ` for every `n` and every `μ < κ`;
- a Ramsey cardinal is inaccessible;
- a measurable cardinal is Ramsey, and a normal ultrafilter on it contains the set of the `a`
  whose ordinal is `c.ord` for a Ramsey cardinal `c` (Kanamori–Magidor, §6, p. 126).

*Needs:* Mathlib `Fin`, `OrderEmbedding`; Tau Ceti `TauCeti.IsHomogeneousOn`,
`TauCeti.IsHomogeneousOn.mono`, `Cardinal.PartitionRel`, `Cardinal.partitionRel_iff_of_mk_eq`;
§§1.1–1.3.

**Checks.**

- On `ℕ`, the colourings `c n s = decide (n ≤ s 0)`, for `n ≥ 1`, have no infinite set
  homogeneous for all of them: an infinite `H` with least element `m` has an increasing
  `(m + 1)`-tuple starting at `m`, of colour `false`, and one starting above `m`, of colour
  `true`.
- At `n = 1` Rowbottom's theorem is `κ`-completeness of `U`: a colouring of points by fewer than
  `κ` colours is constant on a set of `U`.
- For a finite `κ ≥ 2` and a linear order `J` with `κ` elements and least element `m`, the
  colouring `c 1 s = decide (s 0 = m)` has no homogeneous set of cardinality `κ`. For `κ = 1`
  every colouring is constant on `Set.univ`, and for `κ = 0` the empty set is homogeneous:
  without the clause `ℵ₀ ≤ κ` the cardinals `0` and `1` would be Ramsey.

### Dependencies

Layer 1 uses Mathlib and the Tau Ceti library only.

## Layer 2: the ultrapower of the universe

### 2.1 The ultrapower and Łoś's theorem

Let `U` be an ultrafilter on a type `I` with `Small.{u} I`, and let `Ult` be the ultrapower
`(U : Filter I).Product fun _ => ZFSet.{u}`. Prove (Kanamori–Magidor, §2, p. 110; Jech,
Chapter 12 for ultraproducts and Chapter 17 for the ultrapower of the universe; Schindler,
Chapter 4):

- membership: `[f] ∈ [g]` in `Ult` exactly when `∀ᶠ i in U, f i ∈ g i` (Mathlib's Łoś theorem,
  `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`);
- the diagonal map `x ↦ [fun _ => x]` is an elementary embedding of `ZFSet` into `Ult`, so
  `Ult ⊨ Theory.zfc`;
- membership in `Ult` is extensional and set-like for `u`: every member of `[g]` is the class of
  a function `f` with `f i ∈ insert ∅ (g i)` for all `i`, and these functions form a `Small.{u}`
  type;
- **well-foundedness**: membership in `Ult` is well-founded exactly when `U` is countably
  complete.

Route for the last item. If `U` is countably complete, a descending sequence `[f (n + 1)] ∈ [f n]`
gives sets `{i | f (n + 1) i ∈ f n i} ∈ U` with a common element `i`, and `f n i` is a descending
sequence in `ZFSet`. If `U` is not countably complete, there are sets `Y n ∈ U`, decreasing, with
empty intersection and `Y 0 = I`; for `i ∈ Y n \ Y (n + 1)` put `f k i = n - k` (as a von Neumann
natural number, truncated subtraction); then `[f (k + 1)] ∈ [f k]` for every `k`.

*Needs:* Mathlib `Ultrafilter`, `Filter.Product`,
`FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`,
`FirstOrder.Language.Ultraproduct.sentence_realize`, `CountableInterFilter`, `Small`; Tau Ceti
`ZFSet.instStructureSet`, `ZFSet.model_zfc`; TransitiveModelsAndAbsoluteness §4.1.

**Checks.**

- For a principal ultrafilter `pure a`, `[f] = [g]` exactly when `f a = g a`, and the diagonal
  map is a bijection.
- For a nonprincipal ultrafilter on `ℕ`, the class of `n ↦ n` is a member of the image of `ω`
  under the diagonal map and differs from the image of every natural number, and membership in
  `Ult` is not well-founded.

### 2.2 The collapsed ultrapower

Let `U` be a countably complete ultrafilter on `I` with `Small.{u} I`. Define, by the collapse of
TransitiveModelsAndAbsoluteness §4.1 applied to membership in `Ult`:

- `U.mk f : ZFSet.{u}`, the collapse of `[f]`, for `f : I → ZFSet.{u}`;
- `U.ultrapowerClass`, written `M_U`, the range of `U.mk`;
- `U.embedding`, written `j_U`, the elementary embedding `ZFSet ↪ₑ[Language.set] M_U` sending
  `x` to `U.mk fun _ => x`.

Prove:

- `U.mk f = U.mk g ↔ ∀ᶠ i in U, f i = g i`, and `U.mk f ∈ U.mk g ↔ ∀ᶠ i in U, f i ∈ g i`;
- **Łoś's theorem, collapsed form**: for every formula `φ` and functions `f₁, …, f_n`,
  `M_U ⊨ φ(U.mk f₁, …, U.mk f_n) ↔ ∀ᶠ i in U, ZFSet ⊨ φ(f₁ i, …, f_n i)`;
- `M_U` is an inner model satisfying ZFC;
- `U.mk f` is an ordinal exactly when `f i` is an ordinal for `U`-almost all `i`, and
  `j_U α ≥ α` for every ordinal `α`;
- **seeds**: for an injective `e : I → ZFSet.{u}` and `X : Set I`,
  `X ∈ U ↔ U.mk e ∈ j_U (ZFSet.range fun i : X => e i)`; and every element of `M_U` is the value
  at `U.mk e` of the function `j_U F` for some set `F` that is a function with domain
  `ZFSet.range e`;
- **change of index**: for `h : I → J` with `Small.{u} J`, the map
  `(U.map h).mk f ↦ U.mk (f ∘ h)` is a well-defined elementary embedding `k` of `M_{U.map h}`
  into `M_U` with `k ∘ j_{U.map h} = j_U`;
- `j_U` moves no set exactly when `U` is principal; in that case `M_U = Set.univ`.

*Needs:* Mathlib `ZFSet.range`, `Ultrafilter.map`, `Filter.Eventually`; TransitiveModelsAndAbsoluteness
§§2.4, 4.1, 5.1; §2.1.

**Checks.**

- For `U = pure a`: `U.mk f = f a` and `j_U x = x`.
- If `U` is nonprincipal and countably complete with completeness `κ`, then `j_U α = α` for
  `α < κ.ord` and `j_U κ.ord > κ.ord` (the first because `U` is `κ`-complete, as in §2.3; the
  second from §2.3 for the image of `U` under the map of §1.1, by the change of index).

### 2.3 The ultrapower by a measure

Let `κ` be measurable, `U` a measure on `κ`, and `d = U.mk fun a => (a : Ordinal).toZFSet` the
class of the identity. Prove (Kanamori–Magidor: §2, pp. 110–111, for the critical point, the
class of the identity, normality and the Closure Lemma; Lemma 8.7 for the size of `j_U κ` and for
`U ∉ M_U`; the Generalized Closure Lemma of §14, p. 183, for the missing set of ordinals;
Theorem 8.9 (iii) and (iv) for continuity and fixed points. Also Jech, Chapter 17; Kanamori, §5;
Schindler, Chapter 4):

- `κ.ord` is the critical point of `j_U`, and `κ.ord ≤ d < j_U κ.ord` as ordinals;
- `U` is normal exactly when `d = κ.ord.toZFSet`;
- `X ∈ U ↔ d ∈ j_U X.toZFSet` for `X : Set κ.ord.ToType`; when `U` is normal, for every formula
  `φ`, `M_U ⊨ φ(κ, j_U x₁, …, j_U x_n) ↔ {a | ZFSet ⊨ φ(a, x₁, …, x_n)} ∈ U`;
- **closure**: for every `g : κ.ord.ToType → ZFSet` with values in `M_U`, the set
  `{ZFSet.pair (a : Ordinal).toZFSet (g a) | a}` is a member of `M_U`;
- `V_ (κ.ord + 1) ⊆ M_U`, and no ordinal strictly between `κ.ord` and `(Order.succ κ).ord` is a
  cardinal in `M_U`;
- **`U ∉ M_U`**: the set `{X.toZFSet | X ∈ U}` is not a member of `M_U`;
- `(j_U κ.ord).card = 2 ^ κ`, and `(2 ^ κ).ord < j_U κ.ord < (Order.succ (2 ^ κ)).ord`; in
  particular `j_U κ.ord` is not `c.ord` for a cardinal `c`;
- the set `{j_U α | α < (Order.succ κ).ord}` is not a member of `M_U`, so `M_U` is not closed
  under sequences of length `κ⁺` and `M_U ≠ Set.univ`;
- for a strong limit cardinal `μ > κ` whose cofinality is not `κ`, `j_U μ.ord = μ.ord`. For
  cofinality above `κ` this is Kanamori–Magidor, Theorem 8.9 (iv). For cofinality below `κ`:
  `j_U μ.ord` is the supremum of `j_U α` for `α < μ.ord` by the continuity statement of
  TransitiveModelsAndAbsoluteness §5.3, and `(j_U α).card ≤ α.card ^ κ < μ`;
- if `U` is normal and `2 ^ κ > Order.succ κ`, then
  `{a | 2 ^ (a : Ordinal).card > Order.succ (a : Ordinal).card} ∈ U`.

*Needs:* Mathlib `Cardinal.IsStrongLimit`, `Ordinal.cof`, `Order.succ`;
TransitiveModelsAndAbsoluteness §§0.2–0.3, 1.3–1.4, 5.2–5.4; §§1.2–1.3, 2.2.

**Checks.**

- For the image `W = Ultrafilter.map g U` of a normal `U` under an injective `g` with `g a > a`
  on a set of `U`, `M_W = M_U`, and the class of the identity of `W` is the value at `κ` of
  `j_U` applied to the set function of `g`, an ordinal above `κ`.
- The closure statement at a constant sequence `g a = x` gives the function with domain `κ` and
  value `x`, which is in `M_U` because `κ, x ∈ M_U`; at `g a = j_U a` it gives `j_U` restricted
  to `κ`, the identity.

### 2.4 From embeddings to ultrafilters

Let `M` be a transitive class and `j : ZFSet ↪ₑ[Language.set] M` an elementary embedding with
critical point `κ.ord`, which by TransitiveModelsAndAbsoluteness §5.4 is the form of the critical
point of every such embedding that moves a set. Prove (Kanamori–Magidor, §2, p. 110, for the
derived ultrafilter on `κ`; Jech, Chapter 17; Kanamori, §5):

- the **derived ultrafilter** `{X : Set κ.ord.ToType | κ.ord.toZFSet ∈ j X.toZFSet}` is a normal
  ultrafilter on `κ`; hence `κ` is measurable;
- the **factor embedding**: for the derived ultrafilter `U`, the map
  `U.mk f ↦ (j F) κ`, where `F` is the set function with graph `f`, is a well-defined elementary
  embedding `k` of `M_U` into `M` with `k ∘ j_U = j` and `k κ = κ`;
- more generally, for a set `a` with `a ∈ j b`, the family of the subsets `X` of `b` with
  `a ∈ j X` is a countably complete ultrafilter on the members of `b`, and the corresponding map
  `U.mk f ↦ (j F) a` is an elementary embedding of its collapsed ultrapower into `M` commuting
  with the embeddings from the universe;
- **characterization**: `κ.IsMeasurable` exactly when there are a transitive class `M` and an
  elementary embedding `ZFSet ↪ₑ[Language.set] M` with critical point `κ.ord`.

*Needs:* TransitiveModelsAndAbsoluteness §§5.1–5.4; §§1.2–1.3, 2.2–2.3.

**Checks.**

- The ultrafilter derived from `j_U`, for a normal `U`, is `U`, and its factor embedding is the
  identity.
- For a measure `U` on `κ` that is not normal, the ultrafilter derived from `j_U` is normal, so
  it differs from `U`.

### Dependencies

Layer 2 uses Layer 1 and TransitiveModelsAndAbsoluteness.

## Layer 3: ultrafilters over a model

### 3.1 Model ultrafilters and their ultrapowers

Let `M` be a transitive class satisfying ZFC and `κ` an ordinal with `κ.toZFSet ∈ M`. Write
`P_M(κ)` for the set of the subsets of `κ.toZFSet` that are members of `M`. An
**`M`-ultrafilter on `κ`** is a set `U ⊆ P_M(κ)` such that:

- `κ.toZFSet ∈ U`; `X ∩ Y ∈ U` for `X, Y ∈ U`; if `X ∈ U`, `X ⊆ Y` and `Y ∈ P_M(κ)` then
  `Y ∈ U`; and for every `X ∈ P_M(κ)` exactly one of `X` and `κ.toZFSet \ X` is in `U`;
- no singleton is in `U`;
- **`M`-completeness**: for every `γ < κ` and every function `s ∈ M` from `γ.toZFSet` to `U`,
  the intersection of the values of `s` is in `U`.

It is **normal** when for every function `s ∈ M` from `κ.toZFSet` to `U` the diagonal
intersection `{α < κ | ∀ β < α, α ∈ s β}` is in `U`, and **weakly amenable** when for every
function `s ∈ M` from `κ.toZFSet` to `P_M(κ)` the set `{α < κ | s α ∈ U}` is a member of `M`. It
is **countably complete** when every countable subfamily of `U` has nonempty intersection. No
condition says that `U` is a member of `M`.

Define the ultrapower `Ult(M, U)`: the quotient of the functions `f ∈ M` with domain `κ.toZFSet`
by the relation `{α | f α = g α} ∈ U`, with membership `{α | f α ∈ g α} ∈ U`. Prove (Kunen
(1970) for ultrafilters that need not belong to the model; Kanamori–Magidor, §8, p. 143 and
Definitions 8.3, for the case `U ∈ M`; Kanamori, §19):

- **Łoś's theorem**: `Ult(M, U) ⊨ φ([f₁], …, [f_n]) ↔ {α < κ | M ⊨ φ(f₁ α, …, f_n α)} ∈ U`; the
  set on the right is a member of `M` by Separation in `M`, and the proof of the existential step
  uses Choice and Replacement in `M`;
- the diagonal map is an elementary embedding of `M` into `Ult(M, U)`; membership in `Ult(M, U)`
  is extensional and set-like for `u`;
- if `U` is countably complete, membership in `Ult(M, U)` is well-founded.

When `Ult(M, U)` is well-founded, write `M'` for its collapse, `[f]` for the collapsed classes
and `j : M ↪ₑ[Language.set] M'` for the embedding. Prove:

- `κ` is the critical point of `j`, `IsRegularIn M κ`, and every member of `P_M(κ)` is a member
  of `M'`;
- `U` is normal exactly when the class of the identity function is `κ`;
- **characterization of the ultrapower**: if `N` is a transitive class, `e : M ↪ₑ[Language.set] N`
  is an elementary embedding and `s ∈ e κ` is such that `X ∈ U ↔ s ∈ e X` for every
  `X ∈ P_M(κ)` and every element of `N` is `(e f) s` for some function `f ∈ M` with domain
  `κ.toZFSet`, then `Ult(M, U)` is well-founded, `N = M'`, `e = j`, and `s` is the class of the
  identity function;
- if `U` is weakly amenable, `IsInaccessibleIn M κ`;
- if `U` is weakly amenable, the subsets of `κ.toZFSet` in `M'` are exactly those in `M`, and
  `U' = {[f] | {α < κ | f α ∈ U} ∈ U}` is a weakly amenable `M'`-ultrafilter on `j κ`, which is
  normal when `U` is and satisfies `j X ∈ U' ↔ X ∈ U`.

Route for inaccessibility. Regularity holds without weak amenability. If `M` contained an
injection `g` of `κ` into the subsets of some `γ < κ`, put `s ξ = {α < κ | ξ ∈ g α}` for
`ξ < γ`. By weak amenability `A = {ξ < γ | s ξ ∈ U}` is in `M`, so the sequence that takes `ξ` to
`s ξ` for `ξ ∈ A` and to the complement of `s ξ` otherwise is in `M` and has values in `U`. By
`M`-completeness its intersection `{α < κ | g α = A}` is in `U`, and it has at most one element.

Prove the comparison with Layer 2: if `M = Set.univ` and `U₀` is a measure on a measurable
cardinal `c`, then `U = {X.toZFSet | X ∈ U₀}` is a weakly amenable countably complete
`M`-ultrafilter on `c.ord`, its ultrapower collapses to `M_{U₀}` with the embedding `j_{U₀}`, and
`U' = j_{U₀} U`.

*Needs:* Mathlib `ZFSet.IsFunc`, `Quotient`; Tau Ceti `FirstOrder.Language.Theory.zfc`,
`FirstOrder.Language.set.realize_separation_of_model_zf`,
`FirstOrder.Language.set.realize_replacement_of_model_zf`; TransitiveModelsAndAbsoluteness
§§0.1–0.2, 2.1, 4.1, 5.1–5.3; §§2.2–2.3.

**Checks.**

- For a countable transitive `M` satisfying ZFC, `κ` is a countable ordinal, and the final
  segments of `κ`, which belong to every `M`-ultrafilter on `κ`, are countably many sets with
  empty intersection: no `M`-ultrafilter on `κ` is countably complete.
- If `U ∈ M` then `U` is weakly amenable, by Separation in `M`.

### 3.2 Iterable structures

A **measured model** is a triple `(M, κ, U)` with `M` a transitive class satisfying ZFC and `U` a
weakly amenable `M`-ultrafilter on `κ`. Its **successor** is `(M', j κ, U')` of §3.1, defined when
`Ult(M, U)` is well-founded; by elementarity `M'` satisfies ZFC, so the successor is a measured
model.

For an ordinal `θ`, an **iteration of length `θ`** of `(M, κ, U)` is a family of measured models
`(M_α, κ_α, U_α)`, `α < θ`, with elementary embeddings `j_{αβ} : M_α ↪ₑ[Language.set] M_β` for
`α ≤ β < θ`, such that:

- `(M_0, κ_0, U_0) = (M, κ, U)`, `j_{αα}` is the identity and `j_{βγ} ∘ j_{αβ} = j_{αγ}`;
- `(M_{α+1}, κ_{α+1}, U_{α+1})` is the successor of `(M_α, κ_α, U_α)` and `j_{α,α+1}` is its
  ultrapower embedding;
- for a limit ordinal `λ < θ`, `M_λ` with the maps `j_{αλ}` is the direct limit of the system
  `(M_α, j_{αβ})_{α ≤ β < λ}` in the sense of TransitiveModelsAndAbsoluteness §5.5,
  `κ_λ = j_{αλ} κ_α`, and `U_λ = {j_{αλ} X | α < λ, X ∈ U_α}`.

Prove:

- an iteration of length `θ` is unique, and its restriction to `θ' ≤ θ` is an iteration;
- at a limit `λ` the triple `(M_λ, κ_λ, U_λ)` defined by the last clause is a measured model
  whenever the direct limit is well-founded, and `U_λ` is normal when `U` is;
- an iteration of length `1` exists; for a limit `θ`, an iteration of length `θ` exists exactly
  when one of each smaller length does; an iteration of length `θ + 1` with `θ > 0` exists
  exactly when one of length `θ` exists and, for `θ` a successor, the ultrapower of its last
  model is well-founded, and for `θ` a limit, its direct limit is well-founded.

Define: `(M, κ, U)` is **`θ`-iterable** when it has an iteration of length `θ`, and **iterable**
when it is `θ`-iterable for every ordinal `θ : Ordinal.{u}`.

*Needs:* TransitiveModelsAndAbsoluteness §§4.1, 5.5; §3.1.

**Checks.**

- Every measured model is `1`-iterable, and is `2`-iterable exactly when `Ult(M, U)` is
  well-founded.

### Dependencies

Layer 3 uses Layer 2 and TransitiveModelsAndAbsoluteness.

## Layer 4: iterated ultrapowers

Throughout, `(M_α, κ_α, U_α)` with `j_{αβ}` is an iteration of length `θ` of a measured model
`(M, κ, U)`.

### 4.1 The critical sequence

Prove, for `α ≤ β < θ` (Kanamori–Magidor, Lemma 8.4 and Theorem 8.8 (i), (ii), (iii) and (vi),
for the case `U ∈ M`; Kunen (1970) for weakly amenable `U`; Kanamori, §19; Jech, Chapter 19;
Schindler, §10.1):

- `κ_α` is the critical point of `j_{αβ}` when `α < β`, and `j_{αβ} κ_α = κ_β`;
- `α ↦ κ_α` is strictly increasing and continuous: `κ_λ = sup {κ_α | α < λ}` for limit `λ`;
- `j_{αβ} x = x` for `x ∈ M_α` of rank below `κ_α`, and the subsets of `κ_α` in `M_β` are those
  in `M_α`;
- `j_{αβ} X ∩ κ_α = X` for `X ∈ P_{M_α}(κ_α)`, and `j_{αβ} X ∈ U_β ↔ X ∈ U_α`;
- `IsInaccessibleIn M_α κ_α` when `1 < θ`, and `M_β` and `M_α` have the same members of rank at
  most `κ_α`;
- if `U ∈ M` and `α < β`, then `M_β ≠ M_α` and `U_α ∉ M_β`; if moreover `γ.toZFSet ∈ M` for every
  ordinal `γ`, then `M_β ⊆ M_α` (Kanamori–Magidor, Theorem 8.8 (iv) and (v)).

Route for the third item at `β = α + 1`, from which the general case follows by induction with
the limit clause. Let `x ∈ M_α` have rank below `κ_α`. As `κ_α` is inaccessible in `M_α` (§3.1),
`M_α` contains a bijection of `x` with an ordinal below `κ_α`. So every function `f ∈ M_α` from
`κ_α` to `x` is constant on a set of `U_α` by `M_α`-completeness, and every member of
`j_{α,α+1} x` is `j_{α,α+1} y` for some `y ∈ x`. Induction on rank gives `j_{α,α+1} x = x`.

*Needs:* TransitiveModelsAndAbsoluteness §§5.2–5.3, 5.5; §§3.1–3.2.

**Checks.**

- For `θ = ω + 1`, `κ_ω = sup κ_n`, an ordinal of cofinality `ω` that is regular in `M_ω`.

### 4.2 Representation and the filter of tails

Assume `U` is normal. Prove (Kanamori–Magidor, §8, Definitions 8.2 and 8.3, for the
representation by functions of finite support, and §9, the Lemma on p. 148, for the filter of
tails, both for `U ∈ M`; Kunen (1970); Kanamori, §19; Jech, Chapter 19):

- **representation**: for `β < θ`, every element of `M_β` is `(j_{0β} f)(κ_{α₁}, …, κ_{α_n})`
  for some `n`, some `α₁ < … < α_n < β` and some function `f ∈ M` on the increasing `n`-tuples of
  ordinals below `κ`;
- **the filter of tails**: for a limit `λ < θ` and `X ∈ P_{M_λ}(κ_λ)`,
  `X ∈ U_λ ↔ ∃ α < λ, ∀ β, α ≤ β → β < λ → κ_β ∈ X`;
- **indiscernibility**: for a limit `λ < θ`, a formula `φ`, elements `x₁, …, x_m ∈ M` and two
  increasing `n`-tuples `α₁ < … < α_n < λ` and `β₁ < … < β_n < λ`,
  `M_λ ⊨ φ(κ_{α₁}, …, κ_{α_n}, j_{0λ} x₁, …, j_{0λ} x_m)` exactly when the same holds with
  `κ_{β₁}, …, κ_{β_n}`;
- for `α < β < θ` and `X ∈ P_{M_α}(κ_α)`: `X ∈ U_α ↔ κ_α ∈ j_{αβ} X`.

Prove the representation also when `U` is not normal: for `β < θ`, every element of `M_β` is
`(j_{0β} f)(d_{α₁}, …, d_{α_n})` for some `n`, some `α₁ < … < α_n < β` and some function `f ∈ M` on
the increasing `n`-tuples of ordinals below `κ`, where `d_α` is the class of the identity function
in the ultrapower of `M_α` by `U_α`, an ordinal with `κ_α ≤ d_α < κ_{α+1}` that `j_{α+1,β}` fixes.
For normal `U` this is the first item, since then `d_α = κ_α`.

Route for this form, by induction on `β`. By Łoś's theorem (§3.1) an element of `M_{β+1}` is
`(j_{β,β+1} g)(d_β)` for a function `g ∈ M_β` with domain `κ_β`, and an element of `M_λ` at a
limit `λ` is `j_{βλ} y` for some `β < λ` and `y ∈ M_β` (§3.2). Write `g` or `y` by the induction
hypothesis and use that `j_{β,β+1}` and `j_{βλ}` fix each `d_{α_i}`, an ordinal below
`κ_{α_i+1} ≤ κ_β` (§4.1); in the successor case `d_β` is the last argument, as
`d_{α_n} < κ_β ≤ d_β`. Further `κ_α ≤ d_α` because `U_α` contains no bounded subset of `κ_α`,
and `d_α < j_{α,α+1} κ_α = κ_{α+1}`.

*Needs:* §§3.1–3.2, 4.1.

**Checks.**

- At `β = 0` only `n = 0` occurs and the representation says that every element of `M` is
  itself; at `β = 1` it says that every element of the ultrapower is `(j_{01} f) κ`, the value
  at the class of the identity.

### 4.3 Well-foundedness

Prove (Kunen (1970); Kanamori, §19; Jech, Chapter 19; Schindler, §10.1):

- **Kunen**: a measured model whose ultrafilter is countably complete is iterable;
- **Gaifman**: for a measure `U₀` on a measurable cardinal `c`, the measured model
  `(Set.univ, c.ord, {X.toZFSet | X ∈ U₀})` is iterable (Kanamori–Magidor, Lemma 8.6, which
  proves it for an inner model `M` and an ultrafilter `U ∈ M` that is countably complete in `M`);
- a measured model is iterable as soon as it is `θ`-iterable for every countable ordinal `θ`;
- if `(M, κ, U)` is a measured model, `σ : M ↪ₑ[Language.set] N` is an elementary embedding into
  a transitive class and `(N, σ κ, W)` is an iterable measured model such that
  `X ∈ U ↔ σ X ∈ W` for `X ∈ P_M(κ)` and
  `σ {α < κ | s α ∈ U} = {α < σ κ | (σ s) α ∈ W}` for every function `s ∈ M` from `κ.toZFSet`
  to `P_M(κ)`, then `(M, κ, U)` is iterable.

Route for the last item. The map `[f] ↦ [σ f]` is an elementary embedding of `Ult(M, U)` into
`Ult(N, W)` commuting with `σ` and the ultrapower embeddings. The first hypothesis makes it
well-defined and the second carries both hypotheses to the successor models, where `U'` and `W'`
are computed from the sets `{α < κ | s α ∈ U}`. Direct limits carry them through limit steps. So
every model of the iteration of `(M, κ, U)` embeds into the corresponding model of the iteration
of `(N, σ κ, W)`, and is well-founded. The first hypothesis alone does not determine `σ` on the
sets `{α < κ | s α ∈ U}`, which the successor ultrafilter uses.

Prove the size statements for the iteration of the universe by a measure `U₀` on `c`
(Kanamori–Magidor, Theorem 8.9, and the Strong Filters Theorem of §9, p. 149, for the last):

- `(j_{0α} γ).card ≤ max (γ.card ^ c) α.card` for all ordinals `α` and `γ ≥ 2`; in particular
  `(κ_α).card ≤ max (2 ^ c) α.card`;
- for a cardinal `μ > 2 ^ c`: `κ_{μ.ord} = μ.ord`;
- for an ordinal `δ` of cofinality above `c`: `j_{0α} δ = sup {j_{0α} ξ | ξ < δ}`;
- for a strong limit cardinal `ν` of cofinality above `c` and `α < ν.ord`:
  `j_{0α} ν.ord = ν.ord`;
- for normal `U₀` and a regular cardinal `μ > 2 ^ c`: a subset of `μ.ord` lying in `M_{μ.ord}`
  belongs to `U_{μ.ord}` exactly when it includes a closed unbounded subset of `μ.ord`.

*Needs:* Mathlib `IsClub`, `Cardinal.IsRegular`, `Cardinal.IsStrongLimit`;
TransitiveModelsAndAbsoluteness §§3.3, 4.2, 5.5; §§2.3, 3.1–3.2, 4.1–4.2.

**Checks.**

- The ultrafilter of a countable measured model is not countably complete (§3.1, Checks), so
  Kunen's theorem does not apply to it; the model is iterable when the last item of the first
  list applies.
- For the iteration of the universe, `κ_{μ.ord} = μ.ord` fails at `μ = c`: `κ_{c.ord} > c.ord`.

### Dependencies

Layer 4 uses Layer 3 and TransitiveModelsAndAbsoluteness.

## Layer 5: Kunen's inconsistency

### 5.1 `ω`-Jónsson functions

For a type `A`, let `[A]^ω` be the type `{s : Set A // s.Countable ∧ s.Infinite}`. Prove the
**Erdős–Hajnal theorem** (Kanamori–Magidor, §17, p. 201, stated there for functions on
`ω`-sequences; Kanamori, §23): for every infinite type `A` there is a function
`F : [A]^ω → A` such that for every `B : Set A` with `#B = #A` and every `a : A` some countably
infinite `s ⊆ B` has `F s = a`.

*Needs:* Mathlib `Set.Countable`, `Set.Infinite`, `Cardinal.mk`.

**Checks.**

- For a nonempty finite type `A` the type `[A]^ω` is empty and the conclusion fails at `B = A`:
  the type must be infinite.
- For `A = ℕ` the function `F s = sInf s` is not a witness: on the set `B` of even numbers it
  never takes an odd value.

### 5.2 Kunen's theorem

Let `M` be a transitive class, `j : ZFSet ↪ₑ[Language.set] M` an elementary embedding with
critical point `κ`, and `λ` the supremum of the critical sequence `κ_0 = κ`, `κ_{n+1} = j κ_n`
(TransitiveModelsAndAbsoluteness §5.4). Prove (Kanamori–Magidor, §17, pp. 201–202; Kunen
(1971); Kanamori, §23; Jech, Chapter 17):

- the set `{j α | α < λ}` is not a member of `M`;
- some subset of `λ.toZFSet` is not a member of `M`, so `V_ (λ + 1)` is not included in `M` and
  `M ≠ Set.univ`;
- **Kunen's inconsistency**: every elementary embedding `ZFSet.{u} ↪ₑ[Language.set] ZFSet.{u}` is
  the identity;
- for every ordinal `δ`, every elementary embedding of `V_ (δ + 2)` into itself is the identity.

Route for the first item. Let `F` be the function of §5.1 for the ordinals below `λ`. Then `j F`
has the same property in `M` for `j λ = λ`. If `B = {j α | α < λ}` were in `M`, then, as `B` has
cardinality `λ` in `M`, some countably infinite `s ⊆ B` in `M` would have `(j F) s = κ`. Such an
`s` is `j t` for `t = {α | j α ∈ s}`, since `j t = {j α | α ∈ t}` for countable `t`, so
`κ = (j F)(j t) = j (F t)`, and `κ` is not in the range of `j`.

Route for the last item. `V_ (δ + 2)` fails Pairing, so the statements of
TransitiveModelsAndAbsoluteness §§5.2–5.4, which assume ZF in the domain or take the universe as
domain, do not apply to it; the following is proved directly from §5.1 of that roadmap. Write
`δ + 2 = ν + n` with `ν` zero or a limit ordinal and `n` finite. For `k ≤ n`, `V_ (ν + k)` is the
set of the `x` for which `V_ (δ + 2)` has a chain `x ∈ y₁ ∈ … ∈ y_{n-k}`, so an elementary
embedding `j` of `V_ (δ + 2)` into itself maps `V_ (ν + k)` into itself. The rank of `x ∈ V_ ν`
is defined in `V_ (δ + 2)` by the existence of a rank function on a transitive set containing
`x`, and such a function lies in `V_ ν`; so `rank (j x) = j (rank x)` for `x ∈ V_ ν`. If `j` fixes
every ordinal, induction on rank gives `j x = x` for `x ∈ V_ ν`, and then for
`x ∈ V_ (ν + k + 1)` by induction on `k`, because every member of `j x` lies in `V_ (ν + k)`. So a
nontrivial `j` has a critical point `κ`, a limit ordinal because `j 0 = 0` and
`j (β + 1) = j β + 1`. As `j` is increasing on the ordinals, maps limit ordinals to limit ordinals
and fixes `δ + 1`, every term of the critical sequence is a limit ordinal below `δ`. Its supremum
`λ ≤ δ` satisfies `j λ = λ`, because the sequence is a member of `V_ (λ + 1)` and `j` maps it to
its tail. A function
`F` as in §5.1 for the ordinals below `λ` is coded by a subset of `V_ (λ + 1)`, so it is a member
of `V_ (λ + 2) ⊆ V_ (δ + 2)`, and `{j α | α < λ}` is a member of `V_ (λ + 1)`. The argument for
the first item applies inside `V_ (δ + 2)`.

**Arbitrary functions.** In these statements `j` is an arbitrary Lean function, with no
hypothesis that it is definable. The textbook theorem is a schema about definable `j`, or a
theorem of a class theory in which Replacement and Separation hold for formulas mentioning `j`;
the proof uses `j` beyond its elementarity in exactly the following places, and Lean supplies
each of them for arbitrary functions.

- *Least ordinal moved.* The critical point is the least element of `{α | j α ≠ α}`. This is
  well-foundedness of `Ordinal` applied to a predicate mentioning `j` (Lean: `WellFounded.min`
  for an arbitrary `Set Ordinal`). That a moved set gives a moved ordinal is induction on rank
  for the predicate `j x = x`, again for an arbitrary predicate.
- *The critical sequence and its supremum.* `n ↦ κ_n` is defined by recursion on `ℕ` using `j`,
  and `λ` is `⨆ n, κ_n`, which exists in `Ordinal.{u}` because `ℕ` is `u`-small. In set theory
  this is Replacement for a formula mentioning `j`.
- *Images under `j`.* The set `{j α | α < λ}`, and the set `{j α | α ∈ t}` for countable `t`, are
  `ZFSet.range` of a Lean function on a `u`-small type. This is again Replacement for `j`.
  `j λ = λ` uses the image of the sequence `n ↦ κ_n` in the same way.
- *Choice.* The function `F` of §5.1 is obtained in the universe from Lean's choice principle,
  through `ZFSet.model_zfc`; it is a set, so `j F` is defined.

Elementarity of `j` is applied to finitely many formulas of `Language.set`, with `F`, `λ` and the
sets above as parameters: that `j F` is a function with the property of §5.1 for `λ` in `M`, and
that `j t = {j α | α ∈ t}` for countable `t`. No formula mentions `j`. In short, `ZFSet.{u}`
together with all Lean subsets and functions is a model of second-order ZFC, where Kunen's
argument is available for every `j`; this agrees with the reading of `ZFSet.{u}` as `V_ θ` for
an inaccessible `θ` of a larger universe, in which every such `j` is a set (see the Checks).

*Needs:* Mathlib `ZFSet.vonNeumann`; TransitiveModelsAndAbsoluteness §§5.1–5.4; §5.1.

**Checks.**

- For the ultrapower embedding `j_U` of §2.3, `{j_U α | α < κ⁺}` is already missing from `M_U`,
  and `κ⁺ < j_U κ ≤ λ`: the first item is the form of that statement which holds for every
  embedding.
- For an inaccessible cardinal `θ`, every elementary embedding of `V_ θ.ord` into itself is the
  identity. Otherwise its critical sequence would have a supremum `λ < θ.ord`, since `θ` is
  regular and uncountable, and its restriction to `V_ (λ + 2)` would be a nontrivial elementary
  embedding of `V_ (λ + 2)` into itself, against the last item. This is the third item read in a
  larger universe, and it uses no definability of the embedding.
- The last item does not extend to `V_ λ` or `V_ (λ + 1)` by this argument: the function `F` of
  §5.1 for `λ` is not a member of `V_ (λ + 1)`.

### Dependencies

Layer 5 uses TransitiveModelsAndAbsoluteness. §5.2 uses §5.1.

## Layer 6: strongly compact and supercompact cardinals

### 6.1 Fine and normal ultrafilters

For a cardinal `κ` and a type `A : Type u`, let `P_κ(A)` be the type `{s : Set A // #s < κ}`.
An ultrafilter `U` on `P_κ(A)` is **fine** when `{s | a ∈ s} ∈ U` for every `a : A`, and
**normal** when it is fine and every `g : P_κ(A) → A` with `{s | g s ∈ s} ∈ U` is constant on a
set of `U`. Prove (Kanamori–Magidor, §14, p. 185, and §15, p. 189, for the definitions; Jech,
Chapter 20; Kanamori, §22):

- a fine ultrafilter on `P_κ(A)` with `κ ≤ #A` is nonprincipal;
- a fine `κ`-complete ultrafilter `U` on `P_κ(A)` is normal exactly when it contains
  `{s | ∀ a ∈ s, s ∈ f a}` for every `f : A → Set (P_κ(A))` with all `f a ∈ U`;
- for an injection `e : A → B`, the map `s ↦ e ⁻¹' s` carries fine, `κ`-complete and normal
  ultrafilters on `P_κ(B)` to fine, `κ`-complete and normal ultrafilters on `P_κ(A)`;
- if `ℵ₀ < κ ≤ #A` and `P_κ(A)` carries a fine `κ`-complete ultrafilter, then `κ` is measurable.

Define, for cardinals `κ ≤ μ` with `ℵ₀ < κ`: `κ` is **`μ`-strongly compact** when
`P_κ(μ.ord.ToType)` carries a fine `κ`-complete ultrafilter, and **`μ`-supercompact** when it
carries a normal `κ`-complete one; **strongly compact** and **supercompact** when this holds for
every `μ ≥ κ`. Prove: both notions are independent of the type of cardinality `μ` and pass from
`μ` to every `ν` with `κ ≤ ν ≤ μ`; `μ`-supercompact implies `μ`-strongly compact; and `κ` is
`κ`-strongly compact exactly when it is `κ`-supercompact, exactly when it is measurable.

*Needs:* Mathlib `Ultrafilter`, `CardinalInterFilter`, `Cardinal.mk`, `Ordinal.ToType`;
§§1.1–1.3.

**Checks.**

- For `#A < κ` the point `Set.univ` is in `P_κ(A)` and its principal ultrafilter is fine and
  normal: the hypothesis `κ ≤ #A` is needed in the first item.
- A fine ultrafilter on `P_κ(A)` is not `(#A)⁺`-complete when `κ ≤ #A`: the sets `{s | a ∈ s}`
  have empty intersection.

### 6.2 Supercompact embeddings

Let `ℵ₀ < κ ≤ μ`, `A = μ.ord.ToType`, and let `U` be a normal `κ`-complete ultrafilter on
`P_κ(A)`. With `j_U` and `M_U` of §2.2, prove (Kanamori–Magidor, §14, pp. 184–185; Jech,
Chapter 20; Kanamori, §22):

- the class of `s ↦ {(a : Ordinal).toZFSet | a ∈ s}` is `{j_U α | α < μ.ord}`;
- `κ.ord` is the critical point of `j_U` and `j_U κ.ord > μ.ord`;
- `M_U` is closed under sequences of length `μ`: for every `g : A → ZFSet` with values in `M_U`,
  the set `{ZFSet.pair (a : Ordinal).toZFSet (g a) | a}` is a member of `M_U`.

Prove the converse and the characterization:

- if `j : ZFSet ↪ₑ[Language.set] M` is an elementary embedding into a transitive class with
  critical point `κ.ord`, `j κ.ord > μ.ord` and `{j α | α < μ.ord} ∈ M`, then
  `{X | {j α | α < μ.ord} ∈ j X}` is a normal `κ`-complete ultrafilter on `P_κ(A)`, where a set
  `X` of elements of `P_κ(A)` is read as a set of subsets of `μ.ord.toZFSet`;
- `κ` is `μ`-supercompact exactly when there are a transitive class `M` and an elementary
  embedding `j : ZFSet ↪ₑ[Language.set] M` with critical point `κ.ord`, `j κ.ord > μ.ord`, and
  `M` closed under sequences of length `μ`;
- if `κ` is `2 ^ κ`-supercompact, then some normal ultrafilter on `κ` contains the set of the
  `a : κ.ord.ToType` whose ordinal is `c.ord` for a measurable cardinal `c`.

*Needs:* TransitiveModelsAndAbsoluteness §§5.2–5.4; §§1.2–1.3, 2.2–2.4, 6.1.

**Checks.**

- At `μ = κ` the embedding is that of a normal ultrafilter on `κ` (§2.3), `j κ > κ`, and the
  closure is that of §2.3.

### 6.3 Strongly compact cardinals

Let `κ` be a regular uncountable cardinal and `μ ≥ κ`. Prove that the following are equivalent
(Kanamori–Magidor, §15, the Theorem on p. 189; Jech, Chapter 20; Kanamori, §§4 and 22):

- `κ` is `μ`-strongly compact;
- there are a transitive class `M` and an elementary embedding `j : ZFSet ↪ₑ[Language.set] M`
  with critical point `κ.ord` such that every set `X ⊆ M` with `card X ≤ μ` is included in some
  `D ∈ M` for which `M` contains an injection of `D` into an ordinal below `j κ`;
- there are such `M` and `j` for which some `D ∈ M` includes `{j α | α < μ.ord}` and `M` contains
  an injection of `D` into an ordinal below `j κ`;
- for every type `I : Type u` and every family `g` of at most `μ` subsets of `I`: if the
  `κ`-complete filter generated by `g` (Mathlib's `Filter.cardinalGenerate`) is proper
  (`Filter.NeBot`), then it is included in a `κ`-complete ultrafilter on `I`.

Prove the consequences:

- `κ` is strongly compact exactly when every proper `κ`-complete filter on every type
  `I : Type u` is included in a `κ`-complete ultrafilter on `I`;
- a strongly compact cardinal is measurable.

*Needs:* Mathlib `Filter`, `CardinalInterFilter`, `Ultrafilter`; TransitiveModelsAndAbsoluteness
§§5.2–5.4; §§2.2–2.4, 6.1.

**Checks.**

- For `κ = ℵ₀` every proper filter is included in an ultrafilter, and every ultrafilter is
  `ℵ₀`-complete: the filter-extension property holds at `ℵ₀`, which the definition excludes.
- The third condition is the second at `X = {j α | α < μ.ord}`, which is a subset of `M` of
  cardinality `μ`.

### Dependencies

Layer 6 uses Layers 1 and 2 and TransitiveModelsAndAbsoluteness.

## Scope and ownership

This roadmap owns:

- `κ`-complete ultrafilters and their completeness, measurable cardinals, normal ultrafilters,
  Mahlo cardinals as far as stated in §1.3, Rowbottom's theorem and Ramsey cardinals (Layer 1);
- the ultrapower of the universe by an ultrafilter, its collapse, the embedding `j_U`, and the
  correspondence between measures and elementary embeddings of the universe (Layer 2);
- ultrafilters over a transitive model of ZFC, weak amenability, and measured models (Layer 3);
- iterated ultrapowers of a measured model: the critical sequence, representation, the filter of
  tails, indiscernibility, and the well-foundedness theorems of Gaifman and Kunen (Layer 4);
- the Erdős–Hajnal theorem on `ω`-Jónsson functions and Kunen's inconsistency (Layer 5);
- fine and normal ultrafilters on `P_κ(A)`, strongly compact and supercompact cardinals with the
  embedding characterizations (Layer 6).

The following belong elsewhere.

- Transitive classes, inner models, the transitive collapse, critical points and direct limits
  of elementary embeddings belong to TransitiveModelsAndAbsoluteness (§§0.1, 2.4, 4.1, 5.1–5.5).
- Homogeneous sets, the partition relation and the Erdős–Rado theorem belong to HanfNumbers
  §§0.1–0.4. Weakly compact cardinals, the tree property, indescribable cardinals, Erdős
  cardinals and negative partition relations are not part of this roadmap.
- Every statement about the constructible universe is outside this roadmap: that a measurable
  cardinal implies `V ≠ L`, the model `L[U]` with its uniqueness and its generalized continuum
  hypothesis, and `0#`.
- Ultrapowers of structures that satisfy less than ZFC, and fine-structural ultrapowers, are not
  part of this roadmap: Layer 3 assumes ZFC in the model.
- Extenders, strong and Woodin cardinals, iteration trees and determinacy are not part of this
  roadmap. Real-valued measurable cardinals, saturated ideals and precipitous ideals are not part
  of this roadmap.
- Forcing over models with measurable cardinals, Prikry forcing, and consistency results are not
  part of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Order/Filter/Ultrafilter/`: `Ultrafilter`, `Ultrafilter.map`, `pure`.
- `Mathlib/Order/Filter/CardinalInter.lean`: `CardinalInterFilter`, `Filter.cardinal_sInter_mem`,
  `Filter.cardinalInterFilter_aleph0`, `Filter.cardinalInterFilter_aleph_one_iff`.
  `Mathlib/Order/Filter/CountableInter.lean`: `CountableInterFilter`.
- `Mathlib/ModelTheory/Ultraproducts.lean`: `Filter.Product` with its structure,
  `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`,
  `FirstOrder.Language.Ultraproduct.realize_formula_cast`,
  `FirstOrder.Language.Ultraproduct.sentence_realize`.
- `Mathlib/SetTheory/Cardinal/Cofinality/Club.lean`: `IsClub`, `IsClub.diag`, `IsStationary`,
  `exists_isStationary_preimage_singleton` (Fodor's lemma).
  `Mathlib/SetTheory/Cardinal/Cofinality/Enum.lean`: `IsRegularCardinalOrder`, with instances for
  `ℕ`, `Ordinal` and `Cardinal` only; §1.3 supplies the instance for `κ.ord.ToType`.
- `Mathlib/SetTheory/Cardinal/Regular.lean` and `Order.lean`: `Cardinal.IsRegular`,
  `Cardinal.IsStrongLimit`, `Cardinal.IsInaccessible`.
- `Mathlib/SetTheory/Ordinal/Basic.lean`: `Ordinal.ToType`, `Ordinal.ToType.mk`, the coercion of
  `o.ToType` to `Ordinal`.
- `Mathlib/SetTheory/ZFC/`: `ZFSet`, `ZFSet.range`, `ZFSet.pair`, `ZFSet.IsFunc`,
  `ZFSet.vonNeumann`, `Ordinal.toZFSet`.
- Mathlib has no measurable cardinal, no normal ultrafilter, no ultrapower of `ZFSet` as a class,
  and no `ω`-Jónsson function.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/SetTheory/Cardinal/Partition/Basic.lean`: `TauCeti.IsHomogeneousOn`,
  `TauCeti.IsHomogeneousOn.mono`, `Cardinal.PartitionRel`, `Cardinal.partitionRel_iff_of_mk_eq`.
- `TauCeti/ModelTheory/SetTheory.lean`, `SetTheory/ZFC.lean`, `SetTheory/ZFSet.lean`:
  `FirstOrder.Language.set`, `Theory.zf`, `Theory.zfc`, `ZFSet.instStructureSet`,
  `ZFSet.model_zfc`, `set.realize_separation_of_model_zf`, `set.realize_replacement_of_model_zf`.

### From TransitiveModelsAndAbsoluteness

- §0.1: transitive classes and their structure. §0.2: `IsCardinalIn`, `IsRegularIn`,
  `IsInaccessibleIn`. §0.3: closure properties of `V_λ`.
- §§1.3–1.4: realization of the formulas for cardinals and power sets, and absoluteness of the
  rank and of `V_α` for transitive models of ZF. §2.1: the axioms in a transitive class.
  §2.4: inner models.
- §3.3: elementary substructures of `H_θ`. §4.1: the collapse of a set-like well-founded
  relation, used for the ultrapower of the universe, whose carrier is not small. §4.2: collapses
  of classes of sets.
- §§5.1–5.3: preservation, critical points, and the behaviour of an embedding below and at its
  critical point. §5.4: embeddings of the universe and the critical sequence. §5.5: direct limits.

## References

- T. Jech, *Set Theory*, The Third Millennium Edition, Springer Monographs in Mathematics,
  Springer, 2003: Chapter 10, "Measurable Cardinals"; Chapter 12, "Models of Set Theory"
  (ultraproducts); Chapter 17, "Large Cardinals" (ultrapowers of the universe, elementary
  embeddings, Kunen's theorem); Chapter 19, "Iterated Ultrapowers and `L[U]`"; Chapter 20, "Very
  Large Cardinals" (strongly compact and supercompact cardinals).
- A. Kanamori, *The Higher Infinite*, 2nd ed., Springer Monographs in Mathematics, Springer,
  2009: §2, "Measurability"; §4, "Compactness"; §5, "Elementary Embeddings"; §7, "Partitions and
  Trees"; §19, "Iterated Ultrapowers"; §22, "Supercompactness"; §23, "Extendibility to
  Inconsistency".
- R. Schindler, *Set Theory: Exploring Independence and Truth*, Universitext, Springer, 2014:
  Chapter 4, "Cardinals" (measurable cardinals and ultrapowers); Chapter 10, "Measurable
  Cardinals", §10.1, "Iterations of `V`".
- A. Kanamori and M. Magidor, *The evolution of large cardinal axioms in set theory*, in Higher
  Set Theory, Lecture Notes in Mathematics 669, Springer, 1978, pp. 99–275,
  [doi:10.1007/BFb0103104](https://doi.org/10.1007/BFb0103104): §1, "Beginnings"; §2, "Scott's
  Work"; §6 (Rowbottom's theorem and Ramsey cardinals); §8, "Iterated Ultrapowers"; §9, "Inner
  Models of Measurability"; §14, "Supercompactness"; §15, "Strong Compactness and the GCH"; §17
  (Kunen's inconsistency). Page numbers above refer to this volume.
- P. Erdős and A. Hajnal, *On a problem of B. Jónsson*, Bull. Acad. Polon. Sci. Sér. Sci. Math.
  Astronom. Phys., 1966; the theorem of §5.1 is proved in Kanamori–Magidor, §17, and in
  Kanamori, §23.
- K. Kunen, *Some applications of iterated ultrapowers in set theory*, Ann. Math. Logic 1 (1970),
  179–227, [doi:10.1016/0003-4843(70)90013-6](https://doi.org/10.1016/0003-4843(70)90013-6).
- K. Kunen, *Elementary embeddings and infinitary combinatorics*, J. Symbolic Logic 36 (1971),
  407–413, [doi:10.2307/2269948](https://doi.org/10.2307/2269948).
