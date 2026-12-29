# Roadmap: Mostowski, Shoenfield, and Lévy absoluteness and forcing invariance

**Summary.** Bounded (`Δ₀`) formulas of set theory are absolute between transitive classes,
whereas arbitrary formulas about sets can change truth value even when moving to an inner model or
a forcing extension. Between these extremes sit the projective statements about natural numbers
and reals (`ℕ → ℕ`), organized by alternating blocks of real quantifiers into the projective
hierarchy `Σ¹_k`, `Π¹_k`, and the `Σ₁` formulas of set theory over the hereditarily `< κ` sets
`H_κ`. This roadmap develops the classical absoluteness theorems for **transitive classes**
satisfying `ZF` — covering inner models, proper classes, and transitive set models uniformly,
without assuming the Axiom of Choice — and connects them directly to `ω`-models of second-order
arithmetic, effective descriptive set theory, and generic forcing extensions.

The headline theorems are these.

- **Well-foundedness rank functions and tree-branch absoluteness for transitive classes.** In any
  transitive class `C ⊨ ZF`, a binary relation `R ∈ C` on a set `A ∈ C` is well-founded in `V` if
  and only if every nonempty subset `S ∈ C` of `A` has an `R`-minimal element, and if and only if
  `C` contains a strictly order-preserving rank function from `A` onto an ordinal `γ ∈ C`.
  Consequently, for any set `X ∈ C` carrying a well-order `W ∈ C`, a tree `T ∈ C` on `X` has an
  infinite branch in `V` if and only if it has an infinite branch in `C` (witnessed by the
  `W`-leftmost ill-founded branch, requiring no Choice in `C`).
- **Mostowski's absoluteness theorem.** Every `Σ¹₁` and `Π¹₁` formula with real parameters in a
  transitive class `C ⊨ ZF` is absolute between `C` and `V`, and between any nested transitive
  classes `C ⊆ D` of `ZF`. Hence every `Σ¹₂` formula is upward absolute, every `Π¹₂` formula is
  downward absolute, every `Δ¹₂` formula is absolute, and the induced `ω`-model of second-order
  arithmetic is a `β`-model (`Π¹₁`-correct).
- **The Shoenfield tree and `ℵ₁`-Suslin representation.** For every `Σ¹₂` formula (with arbitrary
  real parameters) the Shoenfield tree on `ω × γ` witnesses that every `Σ¹₂` subset of Baire space
  is `ℵ₁`-Suslin — the projection of an explicit tree on `ω × ω₁` belonging to every transitive
  class `C ⊨ ZF` containing the parameters and `ω₁`.
- **Shoenfield's absoluteness theorem.** Every `Σ¹₂` and `Π¹₂` formula with real parameters in a
  transitive class `C ⊨ ZF` is absolute between `C` and `V` whenever `C` contains all countable
  ordinals (automatic for every inner model `C` and for every transitive set `M` with
  `ω₁ ≤ rank M`). In its relative form for nested transitive classes `C ⊆ D` of `ZF`, `Σ¹₂` and
  `Π¹₂` absoluteness holds whenever every ordinal countable in `D` belongs to `C` — and in
  particular for transitive sets `M ⊆ N` whenever `rank N ≤ rank M`, which applies to countable
  transitive models without assuming `ω₁ ⊆ M`.
- **Lévy's `Σ₁`-absoluteness theorem.** For every uncountable cardinal `κ` (regular or singular),
  the inclusion `H_κ ↪ V` is `Σ₁`-elementary (`H_κ ≺_{Σ₁} V`), and in particular
  `H_{ℵ₁} ≺_{Σ₁} V`. This gives a conceptual bridge between Lévy reflection and Shoenfield
  absoluteness via `Σ₁`-definability of countable tree rank over `H_{ℵ₁}`.
- **Forcing invariance and sharpness.** Every `Σ¹₂` and `Π¹₂` formula with ground real parameters
  is absolute between a transitive ground set model `M ⊨ ZF` and any set-forcing generic extension
  `M[G]`, and over a countable ground `M` a condition `p` forces a `Σ¹₂` or `Π¹₂` sentence at check
  names if and only if the sentence already holds in `M`. Non-vacuity and sharpness are witnessed
  over arbitrary countable transitive `M ⊨ ZF` by Cohen forcing (adding a new real while preserving
  all `Σ¹₂`/`Π¹₂` truths), collapse forcing (collapsing an `M`-uncountable set while preserving all
  `Σ¹₂`/`Π¹₂` truths), and upward `Σ¹₃` / downward `Π¹₃` absoluteness at the exact level-3 boundary
  where forcing absoluteness fails.

This roadmap builds directly on Tau Ceti's set-theoretic model theory, transitive-class
infrastructure, coded ordinals and rank recursion, and material forcing extensions, consuming
TransitiveModelsAndAbsoluteness (Lévy hierarchy, `H_κ`, reflection, and Mostowski collapse) and
Forcing (coded preorders, generic extensions, the Truth Lemma, preservation of `ZF` in `M[G]`, and
finite partial function forcings). It complements HigherRecursionTheory (lightface `Σ¹₁`/`Π¹₁` and
Kleene's `O`) and SecondOrderArithmetic (`ω`-models of `L₂`).

Layer 0 establishes `ω`-arithmetic, well-foundedness rank functions, and tree-branch absoluteness
inside transitive classes satisfying `ZF`. Layer 1 defines the uniform inductive projective
hierarchy `Σ¹_k` / `Π¹_k` over Baire space, Kleene trees, the parameter-free syntactic embedding
into the language of set theory, and the bridges to HigherRecursionTheory and
SecondOrderArithmetic. Layer 2 proves Mostowski's absoluteness theorem, constructs the Shoenfield
tree and `ℵ₁`-Suslin representation, proves Shoenfield's absoluteness theorem in class, relative,
and same-rank forms, and proves Lévy's `Σ₁`-absoluteness theorem `H_κ ≺_{Σ₁} V`. Layer 3 connects
these results to generic forcing extensions and proves non-vacuity and sharpness via Cohen forcing,
collapse forcing, and the `Σ¹₃`/`Π¹₃` boundary.

## Conventions

- **Transitive classes and set models of `ZF`.** Primary theorems in Layers 0–2 are stated for
  arbitrary transitive classes `C : ZFClass.{u}` satisfying `ZFClass.IsTransitive C` and
  `[C ⊨ Theory.zf]` (TransitiveModelsAndAbsoluteness §0.1). Every transitive set model
  `M : ZFSet.{u}` is immediately a transitive class `(M : Set ZFSet.{u})` with a canonical
  structure isomorphism `M ≃[Language.set] (M : Set ZFSet.{u})` (TransitiveModelsAndAbsoluteness
  §0.1). The Axiom of Choice is **never** assumed in `C`, `D`, `M`, or `N` (except in Lévy's `Σ₁`-absoluteness in
  the ambient universe `V`, where `ZFSet` carries Mathlib's full ZFC); every rank, Skolem witness,
  leftmost-branch, and Shoenfield-tree construction runs in pure `ZF` via well-ordering of `ω` and
  ordinals.
- **Natural numbers and reals in `ZFSet`.** Natural numbers enter `ZFSet.{u}` via
  `natToZF n = (n : Ordinal.{u}).toZFSet`, with `natToZF n ∈ ZFSet.omega`. A real is a Baire-space
  function `f : ℕ → ℕ`, encoded in `ZFSet.{u}` by its graph
  `realGraph f = {ZFSet.pair (natToZF n) (natToZF (f n)) | n ∈ ℕ} ⊆ ZFSet.prod ZFSet.omega ZFSet.omega`.
  A real belongs to a class `C : ZFClass.{u}` when `MemReal C f : Prop := realGraph f ∈ C` (for a
  set `M`, `MemReal (M : Set ZFSet.{u}) f` is `realGraph f ∈ M`). Sets `S ⊆ ℕ` correspond to
  `{0, 1}`-valued indicator reals `S.indicator 1 : ℕ → ℕ`, matching HigherRecursionTheory's
  Baire-space convention.
- **Trees in `ZFSet`.** Finite sequences of length `n` in `X : ZFSet.{u}` are functions
  `s : ZFSet.{u}` with `ZFSet.IsFunc (natToZF n) X s`. A `ZFSet`-tree on `X` (`IsZFTree X T`) is a
  set `T` of finite sequences in `X` closed under restriction to initial segments `m ≤ n`. An
  infinite branch (`HasBranch X T`) is a function `f : ℕ → ZFSet.{u}` with `∀ n, f n ∈ X` whose
  every length-`n` prefix graph lies in `T`; `HasBranchIn C X T` requires in addition that the
  graph of `f` (as a function `ω → X`) belongs to `C`.
- **Uniform projective hierarchy.** Formulas are indexed by polarity `pol : Polarity` (`sigma` or
  `pi`), projective level `k : ℕ`, number `r` of free real variables, and number `n` of free
  natural-number variables:
  - `Term r n`: arithmetic terms built from `0`, `1`, variables `Fin n`, `+`, `*`, Cantor pairing
    `Nat.pair` / `Nat.unpair`, and real-variable evaluation `app i t` (`i : Fin r`);
  - `ArithFormula r n` (`Δ¹₀`): first-order arithmetic formulas over `Term r n` (`=`, `<`, `¬`,
    `∧`, `∨`, `→`, `∀ : ℕ`, `∃ : ℕ`);
  - `ProjectiveFormula pol k r n`, inductively defined by:
    - level `0`: `arith pol φ` (`φ : ArithFormula r n`);
    - level `k + 1`, `sigma`: `exReal ψ` (`ψ : ProjectiveFormula .pi k (r + 1) n`), representing
      `∃ x : ℕ → ℕ, ψ(x, a, env)`;
    - level `k + 1`, `pi`: `allReal φ` (`φ : ProjectiveFormula .sigma k (r + 1) n`), representing
      `∀ x : ℕ → ℕ, φ(x, a, env)`.
  Abbreviations `Sigma1 k r n := ProjectiveFormula .sigma k r n`,
  `Pi1 k r n := ProjectiveFormula .pi k r n`, and `Sigma11`, `Pi11`, `Sigma12`, `Pi12`, `Sigma13`,
  `Pi13` give every classical level uniformly. Every formula carries external semantics
  `RealizeV a env` (real quantifiers over `ℕ → ℕ`), class-relativized semantics `RealizeC C a env`
  (real quantifiers over `{x : ℕ → ℕ | MemReal C x}`), set-model specialization
  `RealizeM M := RealizeC (M : Set ZFSet.{u})`, syntactic negation duality
  `.neg : ProjectiveFormula pol k r n → ProjectiveFormula pol.flip k r n`, and a parameter-free
  syntactic translation `.toSetFormula : Language.set.Formula (Fin r ⊕ Fin n)`.
- **Homes.** `TauCeti/ModelTheory/SetTheory/Absoluteness/` for Layers 0–2 and
  `TauCeti/SetTheory/Forcing/Absoluteness/` for Layer 3.

---

## Layer 0: `ω`-arithmetic, well-foundedness, and tree-branch absoluteness

### 0.1 Natural-number arithmetic and real graphs inside transitive classes `C ⊨ ZF`

Define `natToZF` (`natToZF (n : ℕ) : ZFSet.{u} := (n : Ordinal.{u}).toZFSet`), `realGraph`
(`realGraph (f : ℕ → ℕ) : ZFSet.{u}`), `MemReal`
(`MemReal (C : ZFClass.{u}) (f : ℕ → ℕ) : Prop := realGraph f ∈ C`), and finite sequence predicates
`IsFinSeqOfLen` (`IsFinSeqOfLen X n s`, i.e., `ZFSet.IsFunc (natToZF n) X s`) and `IsFinSeq X s`
(`∃ n : ℕ, IsFinSeqOfLen X n s`).
Consuming `ZFSet.omega ∈ C` and transitive-class structure from TransitiveModelsAndAbsoluteness
§§0.1, 2.1, prove for every transitive class `C : ZFClass.{u}` satisfying `Theory.zf`:

- `natToZF n ∈ C`, and `natToZF` is a bijection from `ℕ` onto `ZFSet.omega` preserving `<`;
- the set `finSeqs X` of all finite sequences in `X` belongs to `C` whenever `X ∈ C`;
- finite prefix graphs `prefixGraph` (`prefixGraph f n`) belong to `C` whenever `∀ k < n, f k ∈ C`, and
  `MemReal C f` implies `∀ n, prefixGraph (natToZF ∘ f) n ∈ C`;
- `MemReal C` is closed under constant functions, `id`, pointwise `+`, `*`, Cantor `Nat.pair`,
  `Nat.unpair`, finite modification, and composition;
- the graphs of addition, multiplication, and Cantor pairing on `ZFSet.omega` belong to `C` and are
  first-order definable over `(C, ∈)` without parameters (via recursion on `ω` inside `C`).

*Needs:* Mathlib `ZFSet`, `ZFClass`, `ZFSet.omega`, `ZFSet.pair`, `ZFSet.prod`, `ZFSet.IsFunc`,
`Nat.pair`, `Nat.unpair`; Tau Ceti `FirstOrder.Language.Theory.zf`,
`TauCeti.ModelTheory.SetTheory.Ordinal`; TransitiveModelsAndAbsoluteness §§0.1, 1.4, 2.1.

**Checks.**

- `realGraph (fun _ => 0) ∈ C` for every transitive class `C ⊨ ZF`, whereas for a countable
  transitive set `M ⊨ ZF` there exists `f : ℕ → ℕ` with `¬ MemReal (M : Set ZFSet) f` (since
  `ℕ → ℕ` is uncountable).
- For `C = Set.univ`, `MemReal Set.univ f` holds for every `f : ℕ → ℕ`.
- `prefixGraph f 0 = ∅` and `IsFinSeqOfLen X 0 ∅` holds for every `X`, including `X = ∅`.

### 0.2 Rank-function characterization and surjective ranks for well-founded relations

For `C : ZFClass.{u}` and `A, R : ZFSet.{u}`, define:

- `IsWellFoundedIn` (`IsWellFoundedIn C A R`): every nonempty `S ∈ C` with `S ⊆ A` has an element `m ∈ S` such that
  no `x ∈ S` satisfies `ZFSet.pair x m ∈ R`;
- `IsRankFunc` (`IsRankFunc A R o ρ`): `ZFSet.IsFunc A o ρ` and whenever `x, y ∈ A` with `ZFSet.pair x y ∈ R`,
  their `ρ`-values satisfy `ρ(x) ∈ ρ(y)`.

Building on bare absoluteness of well-foundedness from TransitiveModelsAndAbsoluteness §1.4, prove
for every transitive class `C ⊨ ZF` and `A, R ∈ C` (Jech, Chapter 25, before Theorem 25.4; Kunen
1980, Chapter IV, §5):

- **carrier-indexed well-foundedness and rank-function equivalence (`wellFounded_iff_internal`,
  `wellFounded_iff_exists_mem_rankFunc`):** the relation
  `fun x y : A => ZFSet.pair (x : ZFSet.{u}) y ∈ R` is well-founded in `V` if and only if
  `IsWellFoundedIn C A R`, if and only if there exist an ordinal `o : Ordinal.{u}` with
  `o.toZFSet ∈ C` and a rank function `ρ ∈ C` satisfying `IsRankFunc A R o.toZFSet ρ`;
- **exact surjective rank function (`exists_exact_rank_surj`):** when `IsWellFoundedIn C A R`,
  there exist an ordinal `γ : Ordinal.{u}` with `γ.toZFSet ∈ C` and `ρ ∈ C` satisfying both
  `ZFSet.IsSurjFunc A γ.toZFSet ρ` and `IsRankFunc A R γ.toZFSet ρ`. In particular, if `A` is
  countable in `C` (`∃ f ∈ C, ZFSet.IsSurjFunc ZFSet.omega A f`), then `γ` is countable in `C`,
  using zero Choice in `C`.

Route. Build the transfinite well-founded-part stages `W_α ∈ C` inside `C` by Replacement and
Separation (`W_{α+1} = W_α ∪ {y ∈ A | ∀ x ∈ A, pair x y ∈ R → x ∈ W_α}`), bound the entry stages
by Replacement on `A` (mapping each `x ∈ A` with an entry stage to the least `α` with
`x ∈ W_{α+1}`, or by Hartogs on `P(A) ∩ C` via the injection `α ↦ W_α`) to obtain a stabilization
ordinal `γ ∈ C`, and check that `A \ W_γ` has no `R`-minimal element in `C`; hence
`IsWellFoundedIn C A R` forces `W_γ = A`, and the stage-of-entry map `x ↦ least α with x ∈ W_{α+1}`
is an exact surjective rank function `A → γ` in `C`.

*Needs:* Mathlib `WellFounded`, `Ordinal.toZFSet`, `ZFSet.IsFunc`; Tau Ceti `ZFSet.IsSurjFunc`,
`TauCeti.ModelTheory.SetTheory.Ordinal`; TransitiveModelsAndAbsoluteness §1.4; §0.1.

**Checks.**

- For `A = ZFSet.omega` and `R = {(n, n + 1) | n ∈ ω}` (`pair n (n + 1) ∈ R`), the exact surjective
  rank function has range `γ = ω` (rank `n` for `n`).
- For `A = ZFSet.omega` and the reversed relation `R = {(n + 1, n) | n ∈ ω}`, `A` itself is a
  nonempty member of `C` with no `R`-minimal element, so both `WellFounded` and `IsWellFoundedIn C`
  fail.

### 0.3 Absoluteness of tree branches on well-ordered carriers

Define `IsZFTree` (`IsZFTree X T`), `HasBranch` (`HasBranch X T`), `HasBranchIn` (`HasBranchIn C X T`),
`IsWellOrderOn` (`IsWellOrderOn X W`, a strict linear well-order `W ⊆ X × X` on `X`), and the tree child relation `treeChildRel X T` (`pair t s ∈ treeChildRel X T`
when `s, t ∈ T` and `t` is a one-step proper extension of `s`, so an infinite branch is a descending
sequence in `treeChildRel X T`). Prove, for every transitive class `C ⊨ ZF`:

- `treeChildRel X T ∈ C` whenever `X, T ∈ C`;
- whenever `IsZFTree X T`,
  `HasBranch X T ↔ ¬ WellFounded (fun t s : T => ZFSet.pair (t : ZFSet.{u}) s ∈ treeChildRel X T)`
  (prefix-closure ensures any infinite descending sequence in `treeChildRel X T` extends back to
  length `0`);
- **tree-branch absoluteness (`tree_hasBranch_iff_hasBranchIn`):** if `X, W, T ∈ C`,
  `IsWellOrderOn X W`, and `IsZFTree X T`, then `HasBranch X T ↔ HasBranchIn C X T`.

Route. Forward: if `HasBranch X T`, then `treeChildRel X T` is ill-founded in `V`, so by §0.2
`IsWellFoundedIn C T (treeChildRel X T)` fails; the nonempty set `I ∈ C` of nodes of `T` from which
`treeChildRel X T` is ill-founded is nonempty (`∅ ∈ I`) and every node `s ∈ I` has a one-step
extension `s ^ ⟨x⟩ ∈ I`. Using `W ∈ C`, pick at each step the `W`-least `x ∈ X` keeping `s ^ ⟨x⟩ ∈ I`;
`ω`-recursion inside `C` produces an infinite branch belonging to `C` with zero Choice.

- Record the canonical well-order instances inside `C`: `ZFSet.omega` (by `∈`), any ordinal
  `γ.toZFSet ∈ C` (by `∈`), and the lexicographic product `ZFSet.prod ZFSet.omega γ.toZFSet`.

*Needs:* §§0.1–0.2.

**Checks.**

- For the empty tree `T = ∅` and for the one-node tree `T = {∅}`, both `HasBranch` and `HasBranchIn`
  are false.
- On `X = ZFSet.omega`, the tree of strictly decreasing finite sequences in `ℕ` is well-founded
  (root rank `ω`, exact surjective rank range `ω + 1`), so `HasBranch` and `HasBranchIn` both fail
  in every transitive class `C ⊨ ZF`.

---

## Layer 1: Uniform projective hierarchy, Kleene trees, and bridges

### 1.1 Syntax and semantics of the projective hierarchy `Σ¹_k` / `Π¹_k`

Define the inductive syntax `Term` (`Term r n`, with evaluation `Term.eval`), `ArithFormula`
(`ArithFormula r n`, with satisfaction `ArithFormula.Realize`), `Polarity` (with involution
`Polarity.flip`), and `ProjectiveFormula` (`ProjectiveFormula pol k r n`, as in the Conventions),
with abbreviations `Sigma1` (`Sigma1 k r n`), `Pi1` (`Pi1 k r n`), `Sigma11`, `Pi11`, `Sigma12`,
`Pi12`, `Sigma13`, `Pi13`, together with external semantics `ProjectiveFormula.RealizeV`,
class-relativized semantics `ProjectiveFormula.RealizeC`, and set-model specialization
`ProjectiveFormula.RealizeM`. Prove:

- uniform negation duality `ProjectiveFormula.neg` (`: ProjectiveFormula pol k r n → ProjectiveFormula pol.flip k r n`)
  satisfying `(φ.neg).RealizeV a env ↔ ¬ φ.RealizeV a env` and
  `(φ.neg).RealizeC C a env ↔ ¬ φ.RealizeC C a env` for all `k` and all `C`;
- `RealizeC Set.univ` coincides identically with `RealizeV`;
- **internal definability of `Δ¹₀` (`definable_arithFormula`):** for every `φ : ArithFormula r n`
  and parameters `a` with `∀ i, MemReal C (a i)`, the relation `env ↦ φ.Realize a env` (which
  agrees identically with `(ProjectiveFormula.arith pol φ).RealizeC C a env`) is first-order
  definable on `ω^n` inside `(C, ∈)`;
- **quantifier-contraction and closure properties:** `Σ¹_k` (`k ≥ 1`) is closed under existential
  real quantification (via interleaving two reals `x, y` into `n ↦ if n % 2 = 0 then x (n/2) else y (n/2)`),
  number quantification (`∀ n`, `∃ n`), `∧`, and `∨`; dually for `Π¹_k`;
- **prenex normal form and least-witness Skolemization (`toPrenex`, `skolemQF`, `skolemWitness`):**
  every `ArithFormula r n` is equivalent (in both `V` and `C`) to a prenex formula, and every
  prenex formula `φ(a, env)` is equivalent to `∃ w : ℕ → ℕ, ∀ k : ℕ, ψ(w, a, env, k)` for a
  quantifier-free `ψ`, where the canonical witness `skolemWitness` chooses least natural-number
  witnesses via `Nat.find` and satisfies `MemReal C (skolemWitness ...)` whenever
  `∀ i, MemReal C (a i)` (requiring zero Choice in `C`).

*Needs:* Mathlib `Nat.find`, `Nat.pair`, `Nat.unpair`; §0.1.

**Checks.**

- Every quantifier-free formula `ψ` with `k` encoded via `Nat.unpair` gives a computable witness
  predicate; `∀ x : ℕ, ∃ y : ℕ, x < y` Skolemizes to the canonical witness `w(x) = x + 1`, which
  lies in every transitive class `C ⊨ ZF`.
- For every `φ : ProjectiveFormula pol k r n`, `φ.neg.neg` is semantically equivalent to `φ` in
  both `V` and every class `C`.

### 1.2 Kleene tree representation of `Σ¹₁` and `Σ¹₂` formulas

For any quantifier-free formula `ψ : ArithFormula (r + 2) (n + 1)` (representing a relation on two
reals `y, w`, parameters `a`, and a finite-prefix check index `k`), construct the Kleene tree
`kleeneTree2 ψ a env : ZFSet.{u}` on `ZFSet.prod ZFSet.omega ZFSet.omega` (whose nodes of length `m`
are finite sequences `((s₀, t₀), …, (s_{m - 1}, t_{m - 1}))` of length `m` in `ω × ω` such that
every `k < m` whose evaluation reads only indices `< m` satisfies `ψ`) and its section tree `sectionTree T y : ZFSet.{u}` on `ZFSet.omega`
for a real `y : ℕ → ℕ`. Prove, for every transitive class `C ⊨ ZF` and `∀ i, MemReal C (a i)`:

- `kleeneTree2 ψ a env ∈ C` and `IsZFTree (ZFSet.prod ZFSet.omega ZFSet.omega) (kleeneTree2 ψ a env)`;
- `sectionTree T y ∈ C` and `IsZFTree ZFSet.omega (sectionTree T y)` whenever `T ∈ C` and `MemReal C y`;
- **Kleene normal form for `Σ¹₁` (`sigma11_realizeV_iff_hasBranch`, `sigma11_realizeC_iff_hasBranchIn`):**
  every `φ : Sigma11 r n` yields a `ZFSet`-tree `sigma11Tree φ a env ∈ C` on `ZFSet.omega` such that
  `φ.RealizeV a env ↔ HasBranch ZFSet.omega (sigma11Tree φ a env)` and
  `φ.RealizeC C a env ↔ HasBranchIn C ZFSet.omega (sigma11Tree φ a env)`;
- **Kleene tree reduction for `Σ¹₂`:** every `φ : Sigma12 r n` yields a `ZFSet`-tree
  `sigma12Tree φ a env ∈ C` on `ZFSet.prod ZFSet.omega ZFSet.omega` such that:
  - `φ.RealizeV a env ↔ ∃ y : ℕ → ℕ, ¬ HasBranch ZFSet.omega (sectionTree (sigma12Tree φ a env) y)`,
  - `φ.RealizeC C a env ↔ ∃ y : ℕ → ℕ, MemReal C y ∧ ¬ HasBranchIn C ZFSet.omega (sectionTree (sigma12Tree φ a env) y)`.

*Needs:* §§0.1, 0.3, 1.1.

**Checks.**

- For the tautologically true `Σ¹₁` formula `∃ x, 0 = 0`, `sigma11Tree` is the full tree on `ω` and
  has the constant-zero branch in every transitive class `C ⊨ ZF`.
- For the unsatisfiable `Σ¹₁` formula `∃ x, 0 = 1`, `sigma11Tree` contains no node of length `1`, so
  both `HasBranch` and `HasBranchIn` fail.

### 1.3 Parameter-free embedding into `FirstOrder.Language.set.Formula`

Construct a **parameter-free, model-independent** syntactic translation from the full projective
hierarchy into first-order formulas of set theory:

- `Term.toSetFormula : Term r n → Language.set.Formula ((Fin r ⊕ Fin n) ⊕ Unit)`;
- `ArithFormula.toSetFormula : ArithFormula r n → Language.set.Formula (Fin r ⊕ Fin n)`;
- `ProjectiveFormula.toSetFormula : ProjectiveFormula pol k r n → Language.set.Formula (Fin r ⊕ Fin n)`,
  uniformly for every level `k : ℕ` and polarity `pol`.

Define the canonical assignments `setAssignV` (`setAssignV a env : Fin r ⊕ Fin n → ZFSet.{u}`,
sending `inl i` to `realGraph (a i)` and `inr j` to `natToZF (env j)`), `setAssignC`
(`setAssignC ha henv : Fin r ⊕ Fin n → C`, with wrapper `setAssignC_of_model hC ha env` deriving
`henv` from `[C ⊨ Theory.zf]`), and the
set-model specialization `setAssignM hM ha env : Fin r ⊕ Fin n → M`. Prove, for every transitive
class `C ⊨ ZF`, every `pol`, every `k : ℕ`, and `∀ i, MemReal C (a i)`:

- exact realization equivalence in `V` and in `(C, ∈)` for all projective levels `k`:
  `φ.toSetFormula.Realize (setAssignV a env) ↔ φ.RealizeV a env` and
  `φ.toSetFormula.Realize (setAssignC_of_model hC ha env) ↔ φ.RealizeC C a env`;
- as an immediate corollary, `arithFormula_toSetFormula_absoluteness`: every `ArithFormula` translated
  to `Language.set.Formula` is absolute between `(C, ∈)` and `V`.

*Needs:* Mathlib `FirstOrder.Language.Formula`; Tau Ceti `FirstOrder.Language.set`,
`ZFSet.instStructureSet`, `TauCeti.ModelTheory.SetTheory.Pair`,
`TauCeti.ModelTheory.SetTheory.Function`, `TauCeti.ModelTheory.SetTheory.Ordinal`;
TransitiveModelsAndAbsoluteness §§0.1, 1.3; §§0.1, 1.1.

**Checks.**

- The translated formula `φ.toSetFormula` does not depend on `C`: the same `Language.set.Formula`
  is realized in `C`, in any extension `D ⊇ C`, in `M[G]`, and in `V`.
- For `φ : Sigma11 0 0` asserting `∃ x, x(0) = 1`, `φ.toSetFormula` is a sentence of `Language.set`
  satisfied in every transitive class `C ⊨ ZF` and in `V`.

### 1.4 Bridges to `HigherRecursionTheory` and `SecondOrderArithmetic`

Connect the projective syntax of §1.1 to Tau Ceti's descriptive-set-theoretic and second-order
arithmetic frameworks:

- **Boldface `Σ¹₁` equals analytic sets (`sigma11_realizeV_iff_analyticSet`):** a subset
  `A ⊆ ℕ → ℕ` is Mathlib's `MeasureTheory.AnalyticSet` if and only if there exist `r : ℕ`, a
  `φ : Sigma11 (r + 1) 0`, and real parameters `a : Fin r → ℕ → ℕ` such that
  `∀ x : ℕ → ℕ, x ∈ A ↔ φ.RealizeV (Fin.cons x a) Fin.elim0`;
- **Lightface `Σ¹₁` / `Π¹₁` agreement (`sigma11_lightface_iff_higherRecursionTheory`):** a predicate
  `p : ℕ → Prop` is lightface `Σ¹₁` in HigherRecursionTheory (`IsSigma11`, its §1.2) if and only if
  there exists a parameter-free `φ : Sigma11 0 1` with `∀ n, p n ↔ φ.RealizeV Fin.elim0 ![n]`, and
  dually for `Π¹₁`;
- **Induced `ω`-model of second-order arithmetic (`omegaModelOfClass`):** for any transitive class
  `C ⊨ ZF`, define `omegaModelOfClass C : SecondOrder.Model ℕ` via
  `omegaModel {S : Set ℕ | MemReal C (S.indicator 1)} _` (from SecondOrderArithmetic §0.1; nonempty
  since `∅.indicator 1 = fun _ => 0` belongs to `C`), prove `omegaModelOfClass Set.univ = stdModel`,
  and prove that every prenex projective `L₂`-formula translates faithfully into
  `ProjectiveFormula` with matching satisfaction in `omegaModelOfClass C` and `RealizeC C`.

*Needs:* Mathlib `MeasureTheory.AnalyticSet`; HigherRecursionTheory §§1.2–1.3;
SecondOrderArithmetic §0.1 (`omegaModel`, `stdModel`, `L2`); §§0.1, 1.1–1.2.

**Checks.**

- `omegaModelOfClass Set.univ` has second-order domain `Set.univ : Set (Set ℕ)`, matching
  `SecondOrderArithmetic.stdModel`.
- For any countable transitive `M ⊨ ZF`, `omegaModelOfClass (M : Set ZFSet)` is a countable
  `ω`-model satisfying full second-order comprehension (in particular `ACA₀`, and a `β`-model by
  §2.1).

---

## Layer 2: Mostowski, Shoenfield, and Lévy absoluteness

### 2.1 Mostowski's absoluteness theorem

Prove, for every transitive class `C ⊨ ZF` and `∀ i, MemReal C (a i)` (Mostowski 1949; Jech,
Theorem 25.4):

- **`mostowski_sigma11_absoluteness`:** for every `φ : Sigma11 r n`,
  `φ.RealizeC C a env ↔ φ.RealizeV a env`;
- **`mostowski_pi11_absoluteness`:** for every `φ : Pi11 r n`,
  `φ.RealizeC C a env ↔ φ.RealizeV a env`;
- **relative Mostowski absoluteness:** for transitive classes `C ⊆ D` both satisfying `ZF`,
  `φ.RealizeC C a env ↔ φ.RealizeC D a env` for all `Σ¹₁` and `Π¹₁` formulas with parameters in
  `C`;
- **one-way level-2 absoluteness and `Δ¹₂` absoluteness:** every `Σ¹₂` formula is upward absolute
  (`RealizeC C → RealizeV` and `RealizeC C → RealizeC D`), every `Π¹₂` formula is downward absolute
  (`RealizeV → RealizeC C` and `RealizeC D → RealizeC C`), and any relation equivalent in both
  classes to both a `Σ¹₂` and a `Π¹₂` formula is absolute;
- **`β`-model corollary:** for every transitive class `C ⊨ ZF`, `omegaModelOfClass C` is a
  `β`-model of second-order arithmetic (every `Σ¹₁` and `Π¹₁` formula with parameters in `C` is
  absolute between `omegaModelOfClass C` and `stdModel`);
- **`Language.set.Formula.Realize` restatements** (`mostowski_sigma11_setFormula`,
  `mostowski_pi11_setFormula`, `sigma12_upward_setFormula`, `pi12_downward_setFormula`) via §1.3.

Route. Combine §1.2 (`sigma11_realizeV_iff_hasBranch` and `sigma11_realizeC_iff_hasBranchIn`) with
§0.3 (`tree_hasBranch_iff_hasBranchIn` for `X = ZFSet.omega`).

*Needs:* §§0.3, 1.2–1.4.

**Checks.**

- Mostowski absoluteness requires no ordinal bound on `C`: it holds for every transitive class
  `C ⊨ ZF`, including countable transitive sets `M` with `rank M < ω₁`.
- Upward `Σ¹₂` absoluteness does not reverse without an ordinal hypothesis: if `M` is a countable
  transitive model of `ZF` missing an ordinal needed to witness the rank of a well-founded section
  tree, a `Σ¹₂` statement can hold in `V` and fail in `M`.

### 2.2 The Shoenfield tree and `ℵ₁`-Suslin representation

Given a `ZFSet`-tree `T` on `ZFSet.prod ZFSet.omega ZFSet.omega` and an ordinal `γ : Ordinal.{u}`,
fix a canonical computable bijection `e : ℕ ≃ FinSeq_ℕ` (enumerating `ℕ^{<ω}` so every sequence
`u` precedes every proper extension `u ^ ⟨k⟩`) and define the **Shoenfield tree**
`shoenfieldTree T γ : ZFSet.{u}` on `ZFSet.prod ZFSet.omega γ.toZFSet`: a finite sequence
`((y₀, α₀), …, (y_{m-1}, α_{m-1}))` of length `m` lies in `shoenfieldTree T γ` when for every
`i, j < m` whose coded finite sequences `u_i, u_j ∈ ℕ^{<ω}` have length `≤ m` and lie in the
section of `T` determined by `(y₀, …, y_{m-1})`, if `u_j` is a one-step extension of `u_i` then
`α_j < α_i` (Shoenfield 1961; Jech, Theorem 25.20; Kanamori, §13).

For a cardinal `κ : Cardinal.{u}`, define `IsKappaSuslin` (`IsKappaSuslin κ (A : Set (ℕ → ℕ))`): there exists a
`ZFSet`-tree `S` on `ZFSet.prod ZFSet.omega κ.ord.toZFSet` whose first-coordinate branch projection
equals `A` (`x ∈ A ↔ ∃ g : ℕ → Ordinal.{u}, (∀ n, g n < κ.ord) ∧ ∀ n, prefixGraph (fun k ↦ ZFSet.pair (natToZF (x k)) (g k).toZFSet) n ∈ S`).

Prove, for every transitive class `C ⊨ ZF`, every `ZFSet`-tree `T ∈ C` on `ω × ω`, and every ordinal
`γ` with `γ.toZFSet ∈ C`:

- `IsZFTree (ZFSet.prod ZFSet.omega γ.toZFSet) (shoenfieldTree T γ)` and `shoenfieldTree T γ ∈ C`;
- **completeness (`shoenfieldTree_hasBranch_of_rank`):** if `0 < γ`, `y : ℕ → ℕ`, and `ρ` is a
  rank function for `(sectionTree T y, treeChildRel ZFSet.omega (sectionTree T y))` into
  `γ.toZFSet`, then `HasBranch (ZFSet.prod ZFSet.omega γ.toZFSet) (shoenfieldTree T γ)` (with first
  coordinate `y`);
- **soundness (`not_hasBranch_of_shoenfieldTree_branch`):** if
  `HasBranch (ZFSet.prod ZFSet.omega γ.toZFSet) (shoenfieldTree T γ)`, then its first-coordinate
  projection is a real `y : ℕ → ℕ` (with `MemReal C y` if the branch lies in `C`) such that
  `¬ HasBranch ZFSet.omega (sectionTree T y)`;
- **Shoenfield `ℵ₁`-Suslin theorem (`sigma12_isAlephOneSuslin`):** for every `φ : Sigma12 (r + 1) 0`
  and real parameters `a : Fin r → ℕ → ℕ`, the set `{x : ℕ → ℕ | φ.RealizeV (Fin.cons x a) Fin.elim0}`
  is `ℵ₁`-Suslin (`IsKappaSuslin (Cardinal.aleph 1)`), witnessed by a tree on `ω × ω₁` (built from
  the Kleene tree on `ω × ω × ω` by encoding each pair `(y_k, α_k) ∈ ω × ω₁` into `ω₁` via ordinal
  pairing `ω · α_k + y_k`) belonging to every transitive class `C ⊨ ZF` containing `(a i)` and
  `(Cardinal.aleph 1).ord.toZFSet`.

*Needs:* Mathlib `Cardinal.aleph`; §§0.1–0.3, 1.2.

**Checks.**

- If `sectionTree T y` is ill-founded for every `y`, then `shoenfieldTree T γ` has no infinite branch
  for any ordinal `γ`.
- If `sectionTree T y = ∅` or `{∅}`, `shoenfieldTree T 0` has no infinite branch (since
  `0.toZFSet = ∅`), whereas `shoenfieldTree T 1` already has an infinite branch, showing `0 < γ`
  is required in `shoenfieldTree_hasBranch_of_rank`.
- Every `Σ¹₁` (analytic) subset of `ℕ → ℕ` is `ℵ₀`-Suslin (hence `ℵ₁`-Suslin); `Σ¹₂` sets require
  `ℵ₁`-Suslin trees in general.

### 2.3 Shoenfield's absoluteness theorem

Prove Shoenfield's absoluteness theorem (Shoenfield 1961; Jech, Theorem 25.20; Kanamori, §13)
in its class-vs.-`V`, inner-model, relative-class `C ⊆ D`, same-rank set-model, and
`Language.set.Formula.Realize` forms, with zero Choice assumed in `C`, `D`, `M`, or `N`:

- **`shoenfield_tree_absoluteness`:** for a transitive class `C ⊨ ZF`, a `ZFSet`-tree `T ∈ C` on
  `ω × ω`, and `∀ γ : Ordinal.{u}, γ < (Cardinal.aleph 1).ord → γ.toZFSet ∈ C`,
  `(∃ y : ℕ → ℕ, ¬ HasBranch ω (sectionTree T y)) ↔ (∃ y : ℕ → ℕ, MemReal C y ∧ ¬ HasBranchIn C ω (sectionTree T y))`;
- **`shoenfield_sigma12_absoluteness` & `shoenfield_pi12_absoluteness`:** for a transitive class
  `C ⊨ ZF` containing all countable ordinals (`∀ γ < (Cardinal.aleph 1).ord, γ.toZFSet ∈ C`) — in
  particular for every inner model `C` (`TransitiveModelsAndAbsoluteness §2.4`) and every transitive
  set `M ⊨ ZF` with `(Cardinal.aleph 1).ord ≤ ZFSet.rank M` — every `φ : Sigma12 r n` and every
  `ψ : Pi12 r n` with parameters `a` in `C` satisfies `φ.RealizeC C a env ↔ φ.RealizeV a env` and
  `ψ.RealizeC C a env ↔ ψ.RealizeV a env`;
- **relative Shoenfield absoluteness (`shoenfield_sigma12_rel`, `shoenfield_pi12_rel`):** for
  transitive classes `C ⊆ D` both satisfying `ZF`, if every ordinal `γ` that is countable in `D`
  (`γ.toZFSet ∈ D ∧ ∃ f ∈ D, ZFSet.IsSurjFunc ZFSet.omega γ.toZFSet f`) belongs to `C`, then every
  `Σ¹₂` and `Π¹₂` formula with real parameters in `C` has the same truth value in `C` and `D`;
- **same-rank transitive set models (`shoenfield_same_rank_models`):** for transitive sets `M ⊆ N`
  both satisfying `ZF` with `ZFSet.rank N ≤ ZFSet.rank M`, every ordinal of `N` already belongs to
  `M`, so every `Σ¹₂` and `Π¹₂` formula with real parameters in `M` is absolute between `M` and `N`
  — with **no** requirement that `ω₁ ⊆ M` (hence applicable to countable transitive models);
- **internal `Language.set.Formula.Realize` forms** (`shoenfield_sigma12_setFormula`,
  `shoenfield_pi12_setFormula`, `shoenfield_sigma12_setFormula_rel`,
  `shoenfield_pi12_setFormula_rel`, `shoenfield_same_rank_setFormula`).

Route. For `C ⊆ D`: if `φ : Sigma12 r n` holds in `D`, pick `y ∈ D` with `sectionTree T y`
well-founded in `D`. By §0.2 (`exists_exact_rank_surj`), `D` contains a rank function mapping the
`D`-countable set `sectionTree T y` surjectively onto an ordinal `γ ∈ D`, so `γ` is either `0` or
admits a surjection from `ω` in `D`. Setting `γ' = max γ 1` gives a positive ordinal admitting a
surjection from `ω` in `D` (since `1.toZFSet = {∅}` is the image of the constant-`∅` map on `ω`),
hence `γ'.toZFSet ∈ C` by hypothesis. By §2.2, `shoenfieldTree T γ' ∈ C` has an infinite branch in
`D` (hence in `V`). By §0.3 (`tree_hasBranch_iff_hasBranchIn` on the well-ordered carrier
`ω × γ'`), `shoenfieldTree T γ'` has an infinite branch in `C`, whose first coordinate is a real
`y' ∈ C` witnessing `φ` in `C`. The `C`-vs.-`V` case is the specialization `D = Set.univ`, where
every `V`-countable ordinal satisfies `γ' < ω₁` and hence `γ'.toZFSet ∈ C`.

*Needs:* Mathlib `Cardinal.aleph`, `ZFSet.rank`; TransitiveModelsAndAbsoluteness §§1.4, 2.4;
§§0.2, 0.3, 1.2, 1.3, 2.1, 2.2.

**Checks.**

- Every inner model `C` (`TransitiveModelsAndAbsoluteness §2.4`, e.g., Gödel's `L`) contains every
  ordinal `γ.toZFSet`, so `shoenfield_sigma12_absoluteness` applies with zero extra ordinal
  assumptions.
- Every ordinal `γ < rank M` belongs to `M` when `M` is transitive and `M ⊨ ZF`
  (TransitiveModelsAndAbsoluteness §1.4), so `(Cardinal.aleph 1).ord ≤ ZFSet.rank M` implies
  `∀ γ < (Cardinal.aleph 1).ord, γ.toZFSet ∈ (M : Set ZFSet)`.
- Relative Shoenfield absoluteness applies to countable transitive sets `M ⊆ N` with the same
  ordinals (`ZFSet.rank N ≤ ZFSet.rank M`), where `ω₁` is not in `M` or `N`.

### 2.4 Lévy's `Σ₁`-absoluteness theorem (`H_κ ≺_{Σ₁} V`)

For any uncountable cardinal `κ : Cardinal.{u}` (`ℵ₀ < κ`, regular or singular), let
`H_κ = hereditarilyLT κ` (TransitiveModelsAndAbsoluteness §0.4). Prove (Lévy 1965; Jech, Chapter 25,
Lemma 25.25; Kanamori, §13):

- **Lévy's `Σ₁`-absoluteness theorem (`levy_sigma1_absoluteness`):** for every uncountable cardinal
  `κ` (`ℵ₀ < κ`), every `Δ₀` formula `φ : Language.set.Formula (Fin k ⊕ Fin m)` (`φ.IsDeltaZero`),
  and every finite parameter tuple `v : Fin k → H_κ`,
  `(∃ w : Fin m → ZFSet.{u}, φ.Realize (Sum.elim (Subtype.val ∘ v) w)) ↔ (∃ w : Fin m → H_κ, φ.Realize (Sum.elim v w))`;
  equivalently, in the vocabulary of TransitiveModelsAndAbsoluteness §§1.1–1.2, the inclusion
  `H_κ ↪[Language.set] ZFSet` is **`Σ₁`-elementary** (`H_κ ≺_{Σ₁} V`);
- **countable-hereditary specialization (`levy_sigma1_hereditarilyCountable`):** `H_{ℵ₁} ≺_{Σ₁} V`;
- **connection to Shoenfield absoluteness (`sigma12_iff_sigma1_hereditarilyCountable`):** every
  `Σ¹₂` statement `φ.RealizeV a env` is equivalent in `V` to a `Σ₁` statement (with parameters
  `realGraph (a i) ∈ H_{ℵ₁}` and `natToZF (env j) ∈ H_{ℵ₁}`) asserting the existence of `ω`, the
  finite-sequence container `finSeqs ω` and recursive graphs of `+`, `*`, `Nat.pair` on `ω`, a real
  `y`, an ordinal `γ`, and a rank function `ρ` from `sectionTree (sigma12Tree φ a env) y` into `γ`
  (all lying in `H_{ℵ₁}`, making the matrix `Δ₀`); hence `φ` holds in `V` if and only if that `Σ₁`
  formula holds in `H_{ℵ₁}`.

Route for Lévy's theorem. The backward direction follows immediately from `Δ₀`-absoluteness for the
transitive set `H_κ`. For the forward direction, suppose `w : Fin m → ZFSet.{u}` witnesses
`φ(v, w)` in `V`. By reflection (TransitiveModelsAndAbsoluteness §3.2), pick a limit ordinal `θ`
with `H_κ ⊆ V_θ`, `∀ j, w j ∈ V_θ`, and `V_θ ≺ V`. Let
`A = (⋃ i : Fin k, transitiveClosure (v i) ∪ {v i}) ∪ {w j | j : Fin m}`; since `v` is a finite
tuple in `H_κ`, `A` is a finite union of sets of cardinality `< κ`, so `card A < κ` for every
infinite `κ` (without needing regularity). By Mathlib's downward Löwenheim–Skolem theorem
(`FirstOrder.Language.exists_elementarySubstructure_card_eq`) on `V_θ`, take an elementary
substructure `X ≺ V_θ` with `A ⊆ X` and `card X ≤ max (card A) ℵ₀ < κ` (using `ℵ₀ < κ`). Apply
Mostowski's transitive collapse `π : X ≃ N` (TransitiveModelsAndAbsoluteness §§4.1–4.2): since
`⋃ i, transitiveClosure (v i) ∪ {v i}` is transitive and contained in `X`, `π (v i) = v i`; since
`N` is transitive with `card N = card X < κ`, `N ∈ H_κ` (by `mem_hereditarilyLT`, again needing no
regularity) and hence `N ⊆ H_κ` (so `π (w j) ∈ H_κ`); elementarity of `π` and `Δ₀`-absoluteness
yield `φ(v, π ∘ w)` in `H_κ`.

*Needs:* Mathlib `Cardinal.aleph`, `FirstOrder.Language.exists_elementarySubstructure_card_eq`;
Tau Ceti `FirstOrder.Language.BoundedFormula.IsDeltaZero`; TransitiveModelsAndAbsoluteness
§§0.4, 1.1–1.2, 3.2, 4.1–4.2; §§1.2–1.3, 2.3.

**Checks.**

- Uncountability (`ℵ₀ < κ`) is sharp: at `κ = ℵ₀` (`H_{ℵ₀} = V_ω`), the `Σ₁` sentence
  "`∃ x`, `∅ ∈ x ∧ ∀ y ∈ x, y ∪ {y} ∈ x`" holds in `V` (witnessed by `ω`) and fails in `H_{ℵ₀}`.
- Regularity is **not** needed: `H_{ℵ_ω} ≺_{Σ₁} V` holds even though `H_{ℵ_ω}` fails Collection.
- `Σ₁`-elementarity of `H_{ℵ₁} ↪ V` does not upgrade to `Σ₂`-elementarity: the `Π₂` sentence
  "`∀ x, x` is countable" (where "`x` is countable" is `Σ₁`) holds in `H_{ℵ₁}` and fails in `V`.

---

## Layer 3: Forcing invariance and sharpness at the `Σ¹₃` / `Π¹₃` boundary

### 3.1 Shoenfield absoluteness for generic forcing extensions

Let `M : ZFSet.{u}` be a transitive set model of `ZF`, `P : CodedPreorder M` a forcing preorder
coded in `M`, `G : Order.PFilter P.Cond` a filter generic over `M`
(`G.IsGeneric P.codedDenseSets`), and `o : P.Cond` a condition with `o ∈ G`, consuming Tau Ceti's
material forcing extension `PName.extension P.groundNames G` (Forcing §§4.6, 5.1, 5.6).

Define:

- `extensionZFSet : ZFSet.{u}` packaging the carrier of `PName.extension P.groundNames G` as a
  `ZFSet.{u}` with the exact same members;
- `checkAssign hM o ha env : Fin r ⊕ Fin n → P.groundNames` assigning ground check names
  `checkCode o` to the real and natural-number parameters `(a, env)`.

Prove:

- `extensionZFSet` is transitive, `M ⊆ extensionZFSet`, `ZFSet.rank extensionZFSet ≤ ZFSet.rank M`,
  and `extensionEquiv : PName.extension P.groundNames G ≃[Language.set] extensionZFSet` is an
  isomorphism of `Language.set`-structures;
- **Shoenfield forcing absoluteness (`exists_projective_toSetFormula_forcing_invariant`,
  `shoenfield_forcing_extension_absoluteness`):** for every
  `φ : Sigma12 r n` and `ψ : Pi12 r n`, `o ∈ G`, and parameters `a` with
  `∀ i, MemReal (M : Set ZFSet) (a i)`,
  `φ.toSetFormula.Realize (setAssignM hM ha env) ↔ φ.toSetFormula.Realize (PName.toExtension G ∘ checkAssign hM o ha env)`
  (and likewise for `ψ`), using preservation of `ZF` in `PName.extension P.groundNames G` (Forcing
  §§5.1–5.6) and `shoenfield_same_rank_setFormula` (zero Choice required in `M`);
- **Truth-lemma form (`shoenfield_forcing_truth_iff_ground`):**
  `φ.toSetFormula.Realize (setAssignM hM ha env) ↔ ∃ p ∈ G, PName.Forces P.groundNames φ.toSetFormula (checkAssign hM o ha env) Fin.elim0 p`
  (and likewise for `ψ`);
- **Forcing-relation invariance over countable grounds (`shoenfield_forcing_forces_iff_ground`):**
  when `[Countable M]`, for every condition `p : P.Cond`,
  `PName.Forces P.groundNames φ.toSetFormula (checkAssign hM p ha env) Fin.elim0 p ↔ φ.toSetFormula.Realize (setAssignM hM ha env)`
  (and likewise for `ψ`).

*Needs:* Tau Ceti `TauCeti.Forcing.CodedPreorder`, `TauCeti.Forcing.CodedPreorder.codedDenseSets`,
`TauCeti.Forcing.CodedPreorder.exists_mem_isGeneric_codedDenseSets`,
`TauCeti.Forcing.CodedPreorder.groundNames`, `TauCeti.Forcing.checkCode`,
`TauCeti.Forcing.PName.extension`, `TauCeti.Forcing.PName.toExtension`,
`TauCeti.Forcing.PName.Forces`; Forcing §§4.6–4.7, 5.1–5.6; §§1.3, 2.3.

**Checks.**

- For the trivial one-element preorder, `extensionZFSet = M` and all three equivalences reduce to
  reflexivity.
- No condition of any coded preorder over a countable transitive `M ⊨ ZF` can force a `Σ¹₂` or
  `Π¹₂` sentence with ground real parameters to take a truth value different from its truth value
  in `M`.

### 3.2 Non-vacuity and sharpness: Cohen forcing, collapse forcing, and `Σ¹₃` / `Π¹₃`

Prove that §3.1 is genuinely non-vacuous and sharp at level 2 of the projective hierarchy, working
over an arbitrary countable transitive set model `M ⊨ ZF` (zero Choice in `M`):

- **ground-coded finite partial function forcing in pure `ZF` (`codedFinitePartialFunction`):**
  for any `X ∈ M`, construct the ground-coded preorder `Fn(ω, X) : CodedPreorder M` whose
  conditions are the finite functional subsets of `ZFSet.prod ZFSet.omega X` (cut out of
  `ZFSet.powerset (ZFSet.prod ZFSet.omega X) ∩ M` by Separation in pure `ZF`, ordered by reverse
  inclusion `q ⊆ p`), together with its order isomorphism to `TauCeti.Forcing.FinitePartialFunction`
  on `ℕ → X`;
- **Cohen forcing adds a real while preserving `Σ¹₂`/`Π¹₂`
  (`exists_cohen_extension_adding_real_preserving_sigma12`):** instantiating `Fn(ω, X)` at
  `X = natToZF 2`, construct a generic extension `N = M[G] ⊨ ZF` with `M ⊆ N`,
  `ZFSet.rank N ≤ ZFSet.rank M`, and a binary real `c : ℕ → ℕ` (`∀ n, c n < 2`) such that
  `MemReal N c` and `¬ MemReal M c`, while every `Σ¹₂` and `Π¹₂` formula with real parameters in
  `M` has the exact same truth value in `M` and `N`;
- **Collapse forcing flips uncountability while preserving `Σ¹₂`/`Π¹₂`
  (`exists_collapse_extension_flipping_uncountability_preserving_sigma12`):** for any nonempty
  `κ ∈ M` that is uncountable in `M` (`¬ ∃ f ∈ M, ZFSet.IsSurjFunc ZFSet.omega κ f`), instantiating
  `Fn(ω, X)` at `X = κ`, construct a generic extension `N = M[G] ⊨ ZF` with `M ⊆ N`,
  `ZFSet.rank N ≤ ZFSet.rank M`, and `∃ f ∈ N, ZFSet.IsSurjFunc ZFSet.omega κ f`, while every
  `Σ¹₂` and `Π¹₂` formula with real parameters in `M` remains invariant;
- **One-way level-3 absoluteness and the `Σ¹₃` / `Π¹₃` boundary
  (`sigma13_upward_and_pi13_downward_same_rank`, `sigma13_upward_same_rank`,
  `pi13_downward_same_rank`):** for same-rank transitive models `M ⊆ N` of `ZF` (and hence between
  a ground `M` and any generic extension `M[G]`), every `Σ¹₃` formula with parameters in `M` is
  upward absolute (`RealizeM M → RealizeM N`) and every `Π¹₃` formula is downward absolute
  (`RealizeM N → RealizeM M`). Conversely, whenever a `Σ¹₂` predicate `P(z)` holds of every real in
  `M` and fails of a newly added Cohen real `c ∈ M[G] \ M` (for example, `z ∈ L` over a countable
  transitive model `M ⊨ ZF + V = L`), the `Π¹₃` sentence `∀ z, P(z)` flips from true in `M` to
  false in `M[G]`.

*Needs:* Tau Ceti `TauCeti.Forcing.FinitePartialFunction`; Forcing §§1.3–1.4, 4.7; §§1.1, 2.3, 3.1.

**Checks.**

- In the Cohen extension of a countable transitive `M ⊨ ZF`, `M ⊊ M[G]` strictly (witnessed by `c`),
  while `ZFSet.rank M[G] = ZFSet.rank M`.
- Any concrete `Σ⁰₁`/`Π⁰₁` halting problem (such as a fixed Turing machine or Collatz-like integer
  recurrence) encodes directly as a parameter-free `Σ¹₁`/`Π¹₁` sentence and is invariant across
  every transitive class `C ⊨ ZF` and every forcing extension `M[G]`.

---

## Scope and ownership

This roadmap owns:

- `ω`-arithmetic, real graphs, carrier-indexed well-foundedness rank functions with exact
  surjective ranks (extending bare well-foundedness absoluteness from
  TransitiveModelsAndAbsoluteness §1.4), and tree-branch absoluteness inside transitive classes
  `C ⊨ ZF` (Layer 0);
- the uniform inductive projective hierarchy `Σ¹_k` / `Π¹_k` over Baire space, least-witness
  Skolemization, Kleene trees, the parameter-free syntactic embedding into
  `FirstOrder.Language.set.Formula`, and the bridges to HigherRecursionTheory and
  SecondOrderArithmetic (Layer 1);
- Mostowski's absoluteness theorem, the Shoenfield tree and `ℵ₁`-Suslin representation of `Σ¹₂`
  sets, Shoenfield's absoluteness theorem in transitive-class, relative, and same-rank forms, and
  Lévy's `Σ₁`-absoluteness theorem `H_κ ≺_{Σ₁} V` for uncountable `κ` (Layer 2);
- Shoenfield forcing invariance over Tau Ceti's material generic extensions, Cohen/collapse
  non-vacuity, and level-3 (`Σ¹₃`/`Π¹₃`) one-way absoluteness and sharpness boundary (Layer 3).

The following belong elsewhere:

- General transitive-class infrastructure, the Lévy hierarchy `Σ_n`/`Π_n`, `V_λ`, `H_κ`,
  reflection, bare absoluteness of well-foundedness, Mostowski collapse, and elementary embeddings
  belong to TransitiveModelsAndAbsoluteness; this roadmap consumes them to prove Lévy
  `Σ₁`-absoluteness and projective absoluteness.
- Generic extensions, the Truth Lemma, `M[G] ⊨ ZF`/`ZFC`, and the chain-condition/automorphism
  theory of Cohen, collapse, and random forcing belong to Forcing; this roadmap consumes them.
- Subsystems of second-order arithmetic (`RCA₀`, `WKL₀`, `ACA₀`) and reversals belong to
  SecondOrderArithmetic and ReverseMathematics.
- Lightface `Σ¹₁`/`Π¹₁` recursion theory, Kleene's `O`, hyperarithmetic sets, and Gandy–Harrington
  forcing belong to HigherRecursionTheory.
- Gödel's constructible universe `L`, condensation, `L ⊨ ZFC + GCH`, and the concrete `V = L`
  witness showing `z ∈ L` is `Σ¹₂` lie outside this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/SetTheory/ZFC/Basic.lean`, `Ordinal.lean`, `Rank.lean`, `Class.lean`: `ZFSet`,
  `ZFClass`, `ZFSet.IsTransitive`, `ZFSet.omega`, `ZFSet.pair`, `ZFSet.prod`, `ZFSet.IsFunc`,
  `ZFSet.rank`, `Ordinal.toZFSet`.
- `Mathlib/SetTheory/Cardinal/Aleph.lean`: `Cardinal.aleph`.
- `Mathlib/Data/Nat/Pairing.lean`, `Mathlib/Data/Nat/Find.lean`, `Mathlib/Order/WellFounded.lean`:
  `Nat.pair`, `Nat.unpair`, `Nat.find`, `WellFounded`.
- `Mathlib/MeasureTheory/Constructions/Polish/Basic.lean`: `MeasureTheory.AnalyticSet`.
- `Mathlib/ModelTheory/Basic.lean`, `Syntax.lean`, `Semantics.lean`, `Skolem.lean`:
  `FirstOrder.Language.Equiv`, `FirstOrder.Language.Formula`,
  `FirstOrder.Language.Formula.Realize`,
  `FirstOrder.Language.exists_elementarySubstructure_card_eq`.

### From Tau Ceti

- `TauCeti/ModelTheory/SetTheory.lean`: `FirstOrder.Language.set`.
- `TauCeti/ModelTheory/SetTheory/ZFC.lean`, `ZFSet.lean`, `DeltaZero.lean`: `Theory.zf`,
  `ZFSet.instStructureSet`, `ZFSet.instStructureCoe`,
  `FirstOrder.Language.BoundedFormula.IsDeltaZero`.
- `TauCeti/ModelTheory/SetTheory/Pair.lean`, `Function.lean`, `Ordinal.lean`: `ZFSet.IsSurjFunc`,
  `ZFSet.IsInjFunc`, ordinal and pairing definability.
- `TauCeti/SetTheory/Forcing/CodedPreorder.lean`, `CodedPreorder/Generic.lean`,
  `CodedPreorder/Name.lean`, `FinitePartialFunction.lean`, `PName/Extension.lean`,
  `PName/Forces.lean`: `CodedPreorder`, `CodedPreorder.codedDenseSets`,
  `CodedPreorder.exists_mem_isGeneric_codedDenseSets`, `CodedPreorder.groundNames`, `checkCode`,
  `FinitePartialFunction`, `PName.extension`, `PName.Forces`, `PName.toExtension`.

### From TauCetiRoadmap.TransitiveModelsAndAbsoluteness

- §§0.1, 0.4, 1.1–1.4, 2.1, 2.4, 3.2, 4.1–4.2 (`ZFClass.IsTransitive`, `instStructureClass`,
  `hereditarilyLT`, Lévy hierarchy, `Σ_n`-elementary maps, recursion and bare well-foundedness
  absoluteness, inner models, reflection, and Mostowski `collapse`).

### From TauCetiRoadmap.Forcing

- §§1.3–1.4, 4.6–4.7, 5.1–5.6 (finite partial functions, material generic extensions, Truth Lemma,
  and preservation of `ZF` in `M[G]`).

### From TauCetiRoadmap.HigherRecursionTheory

- §§1.2–1.3 (lightface `Σ¹₁`/`Π¹₁` predicates and Kleene halting trees).

### From TauCetiRoadmap.SecondOrderArithmetic

- §0.1 (`L₂` syntax and semantics, bridged to `omegaModelOfClass` in §1.4).

## References

- J. R. Shoenfield, "The problem of predicativity", in *Essays on the Foundations of Mathematics*,
  Magnes Press, Hebrew University, Jerusalem (1961), pp. 132–139.
- A. Mostowski, "An undecidable arithmetical statement", *Fundamenta Mathematicae* **36** (1949),
  143–164.
- A. Lévy, *A Hierarchy of Formulas in Set Theory*, Memoirs of the American Mathematical Society
  **57** (1965).
- T. Jech, *Set Theory*, 3rd Millennium Edition, Springer Monographs in Mathematics (2003):
  Chapter 25, "Descriptive Set Theory" (Theorem 25.4, Mostowski absoluteness; Theorem 25.20,
  Shoenfield's absoluteness theorem; Lemma 25.25, coding of `H(ω₁)` and `Σ₁`-absoluteness).
- K. Kunen, *Set Theory: An Introduction to Independence Proofs*, North-Holland (1980):
  Chapter IV, §5 (absoluteness of well-foundedness) and Chapter VII (forcing extensions).
- A. Kanamori, *The Higher Infinite*, 2nd ed., Springer (2009): §13, "Projective Sets and
  Absoluteness" (Lévy `Σ₁`-absoluteness and Shoenfield's absoluteness theorem via the `ℵ₁`-Suslin
  Shoenfield tree).
