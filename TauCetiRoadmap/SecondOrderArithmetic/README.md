# Roadmap: second-order arithmetic and its basic subsystems

**Summary.** Second-order arithmetic is the formal setting for reverse mathematics: a two-sorted language with variables for natural numbers and for sets of natural numbers, arithmetic operations, and an order relation. This roadmap builds the syntax and semantics of that language, its quantifier hierarchy, and the first three benchmark subsystems of reverse mathematics—recursive comprehension (`RCA₀`), weak König's lemma (`WKL₀`), and arithmetical comprehension (`ACA₀`)—together with both their ω-model theory and the internal coding of finite sequences, functions, trees, integers, rationals, and real numbers in arbitrary models.

The headline theorems are these.

- *Characterization of ω-models.* An ω-model satisfies `RCA₀` if and only if its second-order part is a Turing ideal (with the computable sets as the unique minimum ω-model); it satisfies `WKL₀` if and only if its second-order part is a Scott set; and it satisfies `ACA₀` if and only if its second-order part is a jump ideal (with the arithmetical sets as the unique minimum ω-model).
- *Strict semantic separations.* Kleene's computable infinite binary tree with no computable path separates `WKL₀` from `RCA₀`, and the relativized low basis theorem yields a Scott set consisting entirely of low sets, separating `ACA₀` from `WKL₀`.
- *Internal coding and subsystem normal forms.* Every model of `RCA₀` supports unique coding of finite sets and finite sequences, primitive recursion, bounded `Σ⁰₁` comprehension, `Π⁰₁` induction, `Σ⁰₁` minimization, and the ordered-field and nested-interval theory of coded reals; over `RCA₀`, `WKL₀` is equivalent to `Σ⁰₁` separation and to bounded König's lemma, and `ACA₀` is equivalent to `Σ⁰₁` comprehension and to the existence of the range of every injective function.

The roadmap builds directly on Mathlib's model theory and computability libraries and on `ComputabilityTheory` (for set oracles, the parity join, the Turing jump and its iterates, low sets, Post's theorem for the arithmetical pointclasses, and computably inseparable c.e. sets). It supplies the formal base theory, internal number systems, and ω-model infrastructure consumed by `ReverseMathematics`.

## How to read the build

Each layer is labelled `Layer 0`, …, `Layer 4`, and its numbered subsections `k.n` are its targets. Each subsection's `*Needs:*` line lists its dependencies item by item.

- **Layer 0** defines the two-sorted language `L₂`, extensional `L₂`-structures, the arithmetical quantifier hierarchy with definability combinators, the theories `RCA₀` and `ACA₀`, and a faithful translation into Mathlib's one-sorted first-order model theory. It needs Mathlib only.
- **Layer 1** develops ω-models externally as collections of subsets of `ℕ`—Turing ideals, Scott sets, and jump ideals—with concrete witnesses (`REC`, `ARITH`, and the full powerset). It needs Mathlib and `ComputabilityTheory` only, and is independent of Layer 0.
- **Layer 2** develops elementary arithmetic, pairing, unique finite-set and sequence coding, primitive recursion, bounded `Σ⁰₁` comprehension, and the formal axiom scheme `WKL₀` inside arbitrary models of `RCA₀`. It needs Layer 0.
- **Layer 3** bridges Layers 0–2 and `ComputabilityTheory`: it proves the ω-model characterization theorems, constructs Kleene's tree and the relativized low basis theorem to separate `RCA₀ < WKL₀ < ACA₀`, and proves the internal normal forms for `WKL₀` and `ACA₀`. It needs Layers 0, 1, and 2.
- **Layer 4** constructs coded integers, rationals, and Cauchy reals inside arbitrary models of `RCA₀`, proving the Archimedean ordered field axioms, nested interval completeness, and uncountability of `ℝ`, alongside the Specker counterexample in `REC`. It needs Layers 1 and 2.

## Conventions

1. **Monadic `L₂` over Mathlib's `FirstOrder.Language`.** General monadic second-order formulas `SecondOrder.BoundedFormula L α β n s` (with free-variable specialization `Formula L α β := BoundedFormula L α β 0 0` and bare specialization `BareFormula L n s := BoundedFormula L Empty Empty n s`, paralleling Mathlib's `FirstOrder.Language.BoundedFormula` via `Fin.snoc` binding at `Fin.last`) reuse `FirstOrder.Language.Term` (`L.Term`, Mathlib `FirstOrder`'s `&` prefix via `open scoped FirstOrder SecondOrder`, and `Term.liftAt`) and extend `L` with equality, membership `t ∈ X`, implication, and number/set universal quantifiers `∀ⁿ`, `∀ˢ`, plus `.toSecondOrder` on `BoundedFormula`, `Formula`, `Sentence`, and `Theory` [S, I.2.1]. Arithmetic specializes `L` to `L2 : FirstOrder.Language` (`0`, `1`, `+`, `·`, `<`, with `Fintype L2.Symbols` and `card_L2 = 5`), equipping `L2.Term` with `Zero`, `One`, `Add`, `Mul`, and `NatCast` instances (giving numerals `≥ 2` via Mathlib's `instOfNatAtLeastTwo`, alongside `L2.numOfNat` for standard numerals in arbitrary `[L2.Structure N]`, avoiding `NatCast` diamonds on `N`, with `@[simp]` realization lemmas for `L2.Term` operations and numerals), scoped connectives `∼`, `⊓`, `⊔`, `⟹`, `⇔`, `∀ⁿ`, `∃ⁿ`, `∀ˢ`, `∃ˢ`, and bounded number quantifiers `(∀ n < t)` and `(∃ n < t)` (`L2.bAllN`, `L2.bExN`) [S, II.1.1].
2. **Extensional models, `CodedSet`, and Mathlib typeclasses.** A second-order model `SecondOrder.Model N` (`@[ext]`, independent of `L`) pairs a nonempty carrier `N : Type w` with a nonempty `sets : Set (Set N)` (`[S, I.2.2]`, keeping `N` unbundled like Mathlib's `FirstOrder.Language` API so `ω`-models have carrier literally `ℕ`, while `scoped instance instCompatibleArithNat : L2.CompatibleArith ℕ` induces `L2.Structure ℕ` without polluting global `FirstOrder.Language.Structure ℕ`). Formula satisfaction is unified directly onto `Model N` and `[L.Structure N]`: `BoundedFormula.Realize` (`φ.Realize M v xs V Xs`), `BareFormula.Realize` (`φ.Realize M xs Xs`), and `Formula.Realize` (`φ.Realize M v V`) all take `M` and `CodedSet M` valuations directly (so language homomorphisms `LHom.onSecondOrder` and `LHom.onSecondOrderTheory` work directly on the same `M` without model reducts). Internal sets `X : CodedSet M` carry a `Nonempty` and `SetLike (CodedSet M) N` instance (`x ∈ X` and `SetLike.ext`), and Layer 4 packages coded reals `CodedReal M` (with `LE`/`LT` instances and `protected` `Eq`/`Le`/`Lt`) and coded sequences of reals `CodedRealSeq M`. Inside `M ⊨ RCA₀`, first-order/algebraic Mathlib classes (`CommSemiring`, `LinearOrder`, `IsStrictOrderedRing` on `N`, built locally via `letI` rather than global `[M ⊨ RCA0]` instances to avoid `M`-inference and `ℕ`-diamond issues; and `Equivalence`/`Setoid` on `CodedReal M`, with `Field`, `LinearOrder`, and `IsStrictOrderedRing` on the meta-level Lean `Quotient` by `CodedReal.Eq`) apply safely to `N` and internal carriers, whereas standard-`ℕ`/`Finset` Mathlib predicates (`Set.Infinite`, `Archimedean`, `WellFoundedLT`, `Module.Basis`) must NOT be used for internal notions (`CodedSet.Infinite` means unbounded in `N`, distinct from `Set.Infinite`).
3. **No ambient-logic leakage.** All comprehension, induction, and separation axioms quantify strictly over syntactic `L₂`-formulas (allowing number and set parameters from `M`), never over arbitrary Lean predicates `|M| → Prop`. Quantifying over arbitrary `Prop`-valued predicates would collapse every subsystem to full second-order comprehension via Lean's `Classical.choice`.
4. **Semantic consequence and one-sorted translation.** A theory `T` semantically entails `φ` (`Theory.Entails T φ`, `T.Entails φ`) when every extensional `L`-structure (fixed to `Type (max u₃ v₃)` matching Mathlib's `Theory.IsSatisfiable`, sound across universes because `Model` uses Henkin semantics with §0.4 downward Löwenheim–Skolem giving `Entails.realize`) satisfying `T` satisfies `φ`. A faithful translation sends two-sorted `(L2, M)` (or general `L`) to a one-sorted `FirstOrder.Language` with unary sort predicates `Num` and `Set`, importing Mathlib's Compactness and Löwenheim–Skolem theorems without reproving them for two-sorted syntax.
5. **Basic arithmetic axioms.** `RCA₀` uses Simpson's eight basic axioms (`n + 1 ≠ 0`, `m + 1 = n + 1 → m = n`, `m + 0 = m`, `m + (n + 1) = (m + n) + 1`, `m · 0 = 0`, `m · (n + 1) = m · n + m`, `¬(m < 0)`, `m < n + 1 ↔ m < n ∨ m = n`) [S, I.2.4(i)], rather than taking all fourteen ordered-semiring axioms of `PA⁻` [DM, 5.3.2] as primitive; the remaining semiring and order laws are proved from `Σ⁰₀`-induction in Layer 2.
6. **Computability and ω-model carriers.** External computability notions consume Mathlib and `ComputabilityTheory` directly: `Set.oracle`, `Set.join`, `Set.jump`, `Set.Low`, `TuringReducible`, `TuringEquivalent`, `ComputablePred`, `REPred`, `RecursiveIn`, `ComputableIn`, `TauCeti.ArithmeticalHierarchy.IsSigma` / `IsPi` / `IsDelta` / `NormalFormCode`, and `Set.ComputablyInseparable`. Binary trees in `ℕ` use finite binary strings (`List Bool`, coded into `ℕ` where needed).
7. **Internal coding in `RCA₀`.** Inside an arbitrary model `M ⊨ RCA₀`, pairing is the quadratic polynomial `(i, j) = (i + j)² + i` [S, II.2.2] (note that it is injective and `Δ⁰₀`-definable, though not surjective), finite sets are coded via Gödel's `β`-encoding `(k, (m, n))` with `i ∈ X ↔ i < k ∧ m · (i + 1) + 1 ∣ n` [S, II.2.5], finite sequences `Seq` and `2^{<N}` are coded finite sets encoding graphs of partial maps on `{0, …, l - 1}` [S, II.2.6], functions `f : X → Y` are coded by their graphs in `X × Y` [S, II.3.1], and real numbers are fast Cauchy sequences of coded rationals with modulus `|q_k - q_{k+i}| ≤ 2⁻ᵏ` and `Π⁰₁` equivalence `x = y` [S, II.4.4].
8. **Placement and acceptance file.** Implementations live under `TauCeti/SecondOrderArithmetic/` by subject (`Syntax/`, `OmegaModels/`, `Coding/`, `Subsystems/`, `Numbers/`). `Suggested.lean` states the headline definitions and theorems against the pinned Mathlib and Tau Ceti; `README.md` remains the definitive specification.

## Layer 0: Two-sorted L₂, formula hierarchy, RCA₀, ACA₀, and Mathlib bridge

This layer sets up the object language `L₂`, its extensional semantics, the syntactic quantifier hierarchy, the theories `RCA₀` and `ACA₀`, and the bridge to `Mathlib.ModelTheory`.

### 0.1 Syntax and extensional semantics

Define the monadic second-order language over `FirstOrder.Language` (`SecondOrder.BoundedFormula L α β n s`, `Formula L α β`, `BareFormula L n s`, `Sentence L`, `Theory L`, and `FirstOrder.Language.{BoundedFormula,Formula,Sentence,Theory}.toSecondOrder` reusing `L.Term` and `&` from `FirstOrder`, with `⊥`, `='`, relations, `.mem`/`.bdMem`, `⟹`, `∀ⁿ`, `∀ˢ`, and scoped `∼`, `⊓`, `⊔`, `⇔`, `∃ⁿ`, `∃ˢ`), specialize to `L2` (`0, 1, +, ·, <`, with `OfNat` numerals, `L2.numOfNat`, `@[simp]` `relabel_*`/`subst_*`/`liftAt_*`/`realize_*` lemmas on `L2.Term`, and bounded number quantifiers `L2.bAllN` and `L2.bExN`) [S, I.2.1, II.1.1], and define Mathlib-parity combinators, simultaneous and last-variable substitution (free-to-bound `BoundedFormula.relabel` with structural `@[simp] relabel_*` lemmas, `Formula.relabel`, `Formula.equivBareFormula : Formula L (Fin n) (Fin s) ≃ BareFormula L n s`, `subst`, `castLE`, `liftAt`, `SecondOrder.Term.{lift1, liftEnd}` with `FirstOrder.Language.Term.realize_liftAt_*`, cross-universe `LHom.onSecondOrder`/`onSecondOrderTheory`, `substBoundN`, `substLast`, `substLastShift`, `renameN`, `renameS`, `liftS`), and universal/existential closure (`allsN`, `allsS`, `alls`, `exsN`, `exsS`, `exs`, with `allsS`/`exsS` closing arbitrary `(n s : ℕ)`).

Define universe-polymorphic extensional models `SecondOrder.Model N` (`@[ext]`, `N : Type w`, `sets : Set (Set N)`) (`[S, I.2.2]`), the `SetLike` internal-set wrapper `CodedSet M` (with `equivSets`, `coe_mem_sets`, `@[simp] carrier_eq_coe`, `Nonempty (CodedSet M)`, and `SetLike` `@[simp]` lemmas), and unified `CodedSet M`-native satisfaction over `[L.Structure N]` (`BoundedFormula.Realize`, `BareFormula.Realize`, `Formula.Realize`, and `Sentence.Realize` `M ⊨ φ`) with `@[simp]` connective/substitution/closure/`toSecondOrder`/`onSecondOrder` lemmas (`{BoundedFormula,Formula,Sentence}.realize_falsum`, `BoundedFormula.realize_*`, `Formula.realize_*`, `Formula.realize_equivBareFormula*`, `Sentence.realize_*`, `L2.realize_*`, `L2.formula_realize_*`, `L2.sentence_realize_*`, `LHom.{id,comp}_onSecondOrder*`, `LHom.realize_onSecondOrder*`, `LHom.model_onSecondOrderTheory_iff`, `Theory.model_toSecondOrder_iff`, `L2.CompatibleArith`), theory satisfaction typeclass (`Theory.Model`, `M ⊨ T`, `[M ⊨ T]`, `Theory.model_iff`), satisfiability (`Theory.IsSatisfiable`, `Theory.Model.isSatisfiable`), and semantic consequence (`Theory.Entails`, `Theory.EntailsTheory`, `Theory.entailsTheory_iff`, `Theory.entails_iff_not_isSatisfiable`, `Theory.Entails.realize`). Supply `scoped instance instCompatibleArithNat : L2.CompatibleArith ℕ` (inducing `L2.Structure ℕ` via `CompatibleArith.toStructure`), the ω-model constructor `omegaModel S hS : SecondOrder.Model ℕ` on `(ℕ, S)` for any nonempty `S : Set (Set ℕ)` (`hS : S.Nonempty`), and `stdModel := omegaModel Set.univ ⟨∅, Set.mem_univ _⟩`. Prove weakening/substitution lemmas for `Realize` and structural set extensionality (`SetLike.ext`).

*Needs:* Mathlib basics (`Set`, `Fin`).

### 0.2 Formula hierarchy and definability combinators

Define syntactic predicates via a general language-polymorphic set-quantifier-free inductive `SecondOrder.BoundedFormula.IsSetQF` (with `IsArithmetical := IsSetQF (L := L2)`), together with a unified polarity-indexed inductive `IsArithLevel (isSigma : Bool) : ℕ → BoundedFormula L2 α β n s → Prop` [S, II.1.2], setting `IsSigma00` (built from atomic formulas and `⊥` using propositional connectives and bounded number quantifiers only, with no set quantifiers), `IsSigma0 k := IsArithLevel true k`, and `IsPi0 k := IsArithLevel false k` (alternating blocks of `k` unbounded number quantifiers over a `Σ⁰₀` matrix, allowing free set variables) [S, I.3.1, III.1.1], so duality and induction proofs share one inductive.

Build a modular definability combinator library so downstream layers never construct raw de Bruijn formulas manually:

- closure of `IsSigma00` under propositional connectives (`bot`, `top`, `not`, `sup`, `inf`, `iff`), bounded number quantifiers, and number-term substitution;
- syntactic duality between `IsSigma0 k` and `IsPi0 k` via a negation-pushing map `negDual` (preserving `IsSigma00` / handling `L2.bAllN`/`L2.bExN` directly rather than naively flipping `.allN ↦ .exN` inside bounded quantifiers), and closure of `IsSigma0 1` under conjunction, disjunction, bounded number quantifiers, and unbounded existential number quantifiers (contracting pairs or preserving `Σ⁰₁` up to equivalence in `RCA₀`);
- prenex normal form for `IsArithmetical` formulas: every arithmetical formula is semantically equivalent (over every `L₂`-structure, or provably in `RCA₀` when bounded quantifiers require pairing contraction) to a `IsSigma0 k` formula for some `k` [S, III.1.3; DM, 5.2.1].

*Needs:* 0.1.

### 0.3 The formal systems RCA₀ and ACA₀

Define the axiom sets:

- `basicAxioms`: the eight basic axioms of arithmetic (`BasicAxiom`, carrying `Fintype` and `@[simp] card_basicAxiom`) [S, I.2.4(i)];
- `sigma0kInd k` and `pi0kInd k`: the universal closures of `(φ(0) ∧ ∀ n, φ(n) → φ(n + 1)) → ∀ n, φ(n)` for `φ` in `Σ⁰ₖ` (respectively `Π⁰ₖ`) [S, II.1.3];
- `setInd`: the single second-order induction axiom `(0 ∈ X ∧ ∀ n, n ∈ X → n + 1 ∈ X) → ∀ n, n ∈ X` [S, I.2.4(ii)];
- `delta0kCA k` (especially `delta01CA := delta0kCA 1`): the universal closures of `(∀ n, φ(n) ↔ ψ(n)) → ∃ X ∀ n, n ∈ X ↔ φ(n)` for `φ` in `Σ⁰ₖ`, `ψ` in `Π⁰ₖ`, with `X` not free in `φ` or `ψ` [S, II.1.4];
- `sigma0kBound k` (`BΣ⁰ₖ`): the `Σ⁰ₖ` bounding (collection) scheme `boundInstance` [DM, 6.1.1];
- `sigma01Sep`: the `Σ⁰₁` separation scheme (`sepInstance`) [S, IV.4.4];
- `arithCA` and `sigma0kCA k`: comprehension axioms `∃ X ∀ n, n ∈ X ↔ φ(n)` for arithmetical (respectively `Σ⁰ₖ`) `φ` not containing `X` freely [S, I.3.2, III.1.2].

Define `RCA0 := basicAxioms ∪ sigma0kInd 1 ∪ delta01CA` [S, II.1.5] and `ACA0 := basicAxioms ∪ {setInd} ∪ arithCA` [S, III.1.2], together with the five `CodedSet M`-native semantic characterization theorems (`Model.satisfies_indInstance`, `Model.satisfies_boundInstance`, `Model.satisfies_caInstance`, `Model.satisfies_deltaCAInstance`, `Model.satisfies_sepInstance`) so downstream layers never unpack de Bruijn formulas manually. Prove (keeping semantic subsystem implications (`ACA0 → RCA0`, `ACA0 → WKL0`) as plain `theorem`s rather than typeclass `instance`s to avoid multi-path typeclass search and cross-layer coupling between `RCA0`, `WKL0`, and `ACA0`, while registering `instance [M ⊨ WKL0] : M ⊨ RCA0` for the definitional inclusion `WKL0 := RCA0 ∪ {WKL}`):

- every `M ⊨ RCA0` satisfies `sigma0kCA 0`, `sigma0kInd 0`, and `setInd`;
- every `M ⊨ ACA0` satisfies `RCA0` (explicit `(hM : M ⊨ ACA0)` in `models_RCA0_of_models_ACA0`, and similarly `models_RCA0_of_models_WKL0`, `models_WKL0_of_models_ACA0`; in particular `sigma0kInd 1` and `arithInd` follow from `arithCA` and `setInd`);
- the standard model `(ℕ, Set.univ)` satisfies `ACA0` and hence `RCA0`.

**Checks.**
- Every ω-model `omegaModel S hS` satisfies `basicAxioms` and full second-order induction (`setInd` and `sigma0kInd k` for all `k`), regardless of `S` [S, I.2.4].
- Comprehension instances with free number and set parameters are included via universal closure; omitting universal closures (restricting to parameter-free formulas) would fail to yield closure under relative computability and joins.

*Needs:* 0.1, 0.2.

### 0.4 One-sorted translation into Mathlib.ModelTheory

Define a one-sorted `FirstOrder.Language` `L.OneSorted` (generalized to any `L : FirstOrder.Language` and specialized to `L2`, adding unary sort predicates `Num` and `Set` and binary membership `mem` alongside `L`'s function/relation symbols). Define a faithful translation sending each extensional `SecondOrder.Model N` with `[L.Structure N]` (on disjoint `N ⊕ M.sets`) to an `L.OneSorted`-structure `M.toFirstOrder`, and each general `SecondOrder.BoundedFormula L α β n s` to an `L.OneSorted.BoundedFormula` `φ.toFirstOrder` (relativizing `∀ⁿ`/`∃ⁿ` to `Num` and `∀ˢ`/`∃ˢ` to `Set`), with the satisfaction correspondence `M.toFirstOrder ⊨ φ.toFirstOrder ↔ M ⊨ φ` for sentences (and valuation-indexed correspondence on `BoundedFormula`).

Include the sort-partition, nonemptiness, sort-closure, and `Set`-extensionality axioms (every element satisfies `Num x ↔ ¬ Set x`, constants/functions of `L` land in `Num` on `Num`-inputs, `Set` elements agree on `Num` elements iff equal) and prove that from any `L.OneSorted`-structure `A` satisfying those axioms one extracts an extensional `SecondOrder.Model {x // Num x}` (`A.toSecondOrder`, avoiding artificial restrictions on junk values of `Num`-functions at `Set`-inputs) satisfying `A.toSecondOrder ⊨ φ ↔ A ⊨ φ.toFirstOrder`. Deduce two-sorted **Compactness** and **downward Löwenheim–Skolem** directly from Mathlib's `FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable` and Löwenheim–Skolem theorems (using `Fintype L2.Symbols` and `card_L2`).

*Needs:* 0.1; Mathlib `Mathlib.ModelTheory.Syntax`, `Mathlib.ModelTheory.Semantics`, `Mathlib.ModelTheory.Satisfiability`, `Mathlib.ModelTheory.Skolem`.

### Examples

- The standard model `(ℕ, Set.univ) ⊨ ACA0`.
- The singleton ω-structure `(ℕ, {∅})` satisfies `basicAxioms` and `setInd` but fails `delta01CA` (it lacks `ℕ` itself, or `{2 * n | n ∈ ℕ}`).

### Dependencies

Mathlib first-order model theory (`Syntax`, `Semantics`, `Satisfiability`, `Skolem`).

---

## Layer 1: ω-models as Turing ideals, Scott sets, and jump ideals

This layer develops the external computability-theoretic theory of ω-models on `Set (Set ℕ)` without touching `L₂` syntax.

### 1.1 Turing ideals and REC

Define `IsTuringIdeal (S : Set (Set ℕ))` [S, II.1.7; DM, 4.6.1]: `S` is nonempty, closed under parity join (`X ∈ S → Y ∈ S → X.join Y ∈ S`), and closed downward under Turing reducibility (`Y ∈ S → TuringReducible X.oracle Y.oracle → X ∈ S`). Prove:

- every Turing ideal contains `∅` and every computable set `X` with `ComputablePred (· ∈ X)`;
- every Turing ideal is closed under finite joins, complements, unions, intersections, and finite modifications;
- for any `A : Set ℕ`, the principal ideal `{Y | TuringReducible Y.oracle A.oracle}` is a Turing ideal [DM, 4.6.5(2)];
- for any countable sequence `A : ℕ → Set ℕ` with `TuringReducible (A i).oracle (A (i + 1)).oracle`, the union `{Y | ∃ i, TuringReducible Y.oracle (A i).oracle}` is a Turing ideal [DM, 4.6.5(3)];
- the intersection of any nonempty family of Turing ideals is a Turing ideal;
- `REC := {X : Set ℕ | ComputablePred (· ∈ X)}` is a Turing ideal and is contained in every Turing ideal (hence is the unique minimum Turing ideal) [S, II.1.8; DM, 4.6.6].

*Needs:* Mathlib `ComputablePred`, `TuringReducible`; ComputabilityTheory §2.2 (`Set.oracle`, `Set.join`, `Set.join_turingReducible`, `Set.turingReducible_empty_iff`, `Set.oracle_compl_turingEquivalent`).

### 1.2 Binary trees and Scott sets

Represent trees on any index type `α` cleanly via `List α`: `IsTree (T : Set (List α))` means downward closure under `List.IsPrefix` (`τ <+: σ → σ ∈ T → τ ∈ T`), `IsInfiniteTree T` adds `T.Infinite`, `IsFinitelyBranching T` requires finitely many children per node, `IsPath (f : ℕ → α) (T : Set (List α))` (`∀ n, List.ofFn (fun i : Fin n => f i) ∈ T`), and `encodeTree [Encodable α] T := Encodable.encode '' T`, with `Bool` and `ℕ` specializations (`IsBinaryTree`, `IsInfiniteBinaryTree`, `IsNatTree`, `IsNatPath`, `encodeNatTree`).

Define `IsScottSet (S : Set (Set ℕ))`: `S` is a Turing ideal such that every infinite binary tree coded in `S` has a path coded in `S` (equivalently, every `A ∈ S` has a `PA`-degree relative to `A` in `S`, i.e., a `2`-valued DNC function relative to `A` or a separating set for `A`-c.e. disjoint sets) [S, VIII.2; DM, 4.6.3]. Prove:

- every Scott set is a Turing ideal;
- `Set.univ` is a Scott set;
- the characterization of Scott sets via `2`-valued DNC functions / PA degrees relative to members of `S` [DM, 2.8.14, 4.6.3].

*Needs:* 1.1; Mathlib `Encodable`, `Primcodable`, `List.IsPrefix`, `RecursiveIn`, `ComputableIn`; ComputabilityTheory §1.1.

### 1.3 Jump ideals and ARITH

Define `IsJumpIdeal (S : Set (Set ℕ))`: `S` is a Turing ideal closed under the Turing jump (`X ∈ S → X.jump ∈ S`) [S, VIII.1; DM, 5.6.3]. Prove:

- every jump ideal is a Scott set (using Kleene's basis theorem relative to `X`: an infinite `X`-computable binary tree has an `X'`-computable leftmost path [DM, 2.8.17]);
- every jump ideal is closed under all finite iterated jumps `Set.jump^[n] X`;
- the intersection of any nonempty family of jump ideals is a jump ideal;
- `ARITH := {X : Set ℕ | ∃ n, TuringReducible X.oracle (Set.jump^[n] ∅).oracle}` equals `{X : Set ℕ | ∃ n, TauCeti.ArithmeticalHierarchy.IsSigma ∅ n (· ∈ X)}` (by Post's theorem) and is the unique minimum jump ideal [S, III.1, VIII.1.11; DM, 5.6.4];
- `Set.univ` is a jump ideal.

**Checks.**
- `ARITH` contains `∅⁽ⁿ⁾` for every `n : ℕ`, yet the ω-jump `{⟨n, x⟩ | x ∈ ∅⁽ⁿ⁾}` is not in `ARITH` [DM, 5.6.9].
- For `X` noncomputable, the principal ideal `{Y | Y ≤_T X}` is a Turing ideal that is not a jump ideal (since `X' ≰_T X`).

*Needs:* 1.1, 1.2; ComputabilityTheory §3.1 (`Set.jump`, `Set.not_jump_turingReducible`) and §3.2 (`TauCeti.ArithmeticalHierarchy.isSigma_succ_iff_exists_recursiveIn_domain`, `TauCeti.ArithmeticalHierarchy.isDelta_succ_mem_iff_turingReducible_iterate_jump`).

### Examples

- `REC`, `{Y | Y ≤_T ∅'}` (a topped Turing ideal that is not a jump ideal and not a Scott set, since `∅'` computes an infinite binary tree with no `∅'`-computable path), `ARITH`, and `Set.univ`.

### Dependencies

Mathlib computability (`ComputablePred`, `TuringReducible`, `Encodable`) and ComputabilityTheory (§1.1, §2.2, §3.1, §3.2).

---

## Layer 2: Internal arithmetic, coding, and WKL₀ in arbitrary models of RCA₀

This layer develops all internal arithmetic and finite coding inside an arbitrary `M ⊨ RCA0` [S, II.1–II.3], culminating in the statement of `WKL0`. All predicates and sets constructed in `M` must be built via Layer 0's `L₂`-definability combinators and discharged by `delta01CA` and `sigma0kInd 1`.

### 2.1 Elementary arithmetic in RCA₀

In an arbitrary `M ⊨ RCA₀`, prove all twenty-five commutative ordered semiring with cancellation properties of `(N, +, ·, 0, 1, <)` from [S, II.2.1] (associativity, commutativity, distributivity, identity laws, strict total order, compatibility of `+` and `·` with `<`, cancellation for `+` and nonzero `·`, and bounded subtraction `m < n → ∃ k < n, m + k + 1 = n` plus predecessor `n ≠ 0 → ∃ m < n, m + 1 = n`). Deduce Euclidean division with quotient and remainder (`∀ a b, b ≠ 0 → ∃ q r, a = b · q + r ∧ r < b`, uniquely).

*Needs:* 0.2, 0.3.

### 2.2 Pairing and unique finite-set coding

In any `M ⊨ RCA₀`, define the quadratic pairing map `(i, j) := (i + j)² + i` as an `L₂`-term and prove its monotonicity (`i ≤ (i, j)` and `j ≤ (i, j)`) and injectivity (`(i, j) = (i', j') → i = i' ∧ j = j'`) [S, II.2.2].

Develop divisibility (`m ∣ n`) and relative primality (`m₁` prime relative to `m₂` when `∀ n, m₂ ∣ m₁ · n → m₂ ∣ n`), proving symmetry [S, II.2.3] and the existence of `m > 0` divisible by `1, …, k` such that `m(i + 1) + 1` and `m(j + 1) + 1` are pairwise relatively prime for `i < j < k` [S, II.2.4]. Define bounded sets (`∃ k ∀ i, i ∈ X → i < k`) and prove Gödel's finite-set coding theorem: every bounded set `X ∈ M.sets` has a unique least code `c = (k, (m, n))` satisfying `∀ i, i ∈ X ↔ i < k ∧ m(i + 1) + 1 ∣ n`, and conversely every `c ∈ N` decodes to a bounded set in `M.sets` (`L2.BetaMem`, `L2.RepresentsFiniteSet`, `L2.CodesFiniteSet`) [S, II.2.5; DM, 5.5.5–5.5.9].

*Needs:* 2.1.

### 2.3 Finite sequences and coded trees

In any `M ⊨ RCA₀`, define the `Σ⁰₀`-definable predicate `L2.IsSeqCode s l` (`Seq`, `N^{<N}`) of canonical Gödel-`β` codes of finite sequences: canonical finite-set codes of pairs `(i, j)` that are functional on `{0, …, l - 1}` (`L2.SeqAt s i j`) [S, II.2.6]. Define concatenation `s ⌢ t`, single-element extension `s ⌢ ⟨n⟩` (`L2.ExtendsSeq`), strictly increasing sequences (`L2.IsIncSeq`), initial segment `s ⊆ t` (`L2.IsSeqPrefix`: `lh(s) ≤ lh(t) ∧ ∀ i < lh(s), s(i) = t(i)`), and verify that `L2.IsSeqCode`, `L2.SeqAt`, `L2.IsSeqPrefix`, and `s ⌢ ⟨n⟩ = t` are all `Σ⁰₀`-definable in `RCA₀` [S, II.2.6].

Define `2^{<N}` (`L2.IsBinarySeqCode`: `IsSeqCode s l ∧ ∀ i < l, SeqAt s i j → j < 2`), total coded sequences (`CodedSet.IsNatSeq`: total coded functions `N → N`), coded trees `T ⊆ Seq` (`CodedSet.IsNatTree`, downward closed under `⊆`), binary trees `T ⊆ 2^{<N}` (`CodedSet.IsBinaryTree` / `IsInfiniteBinaryTree`, with `IsBinaryTree.isNatTree` and `IsInfiniteBinaryTree.isInfiniteNatTree`), infinite coded trees (`CodedSet.IsInfiniteNatTree`: `∀ k ∃ s ∈ T, lh(s) = k`, noting that equivalence with `∀ k ∃ s ∈ T, s > k` holds for binary or `g`-bounded trees via bounded pigeonhole, fails for infinitely branching trees even in `ℕ` such as `{⟨⟩} ∪ {⟨n⟩ : n ∈ ℕ}`, and for finitely branching trees holds in `ℕ` yet can fail in `RCA₀` without `BΣ⁰₂`), finitely branching coded trees (`CodedSet.IsFinitelyBranchingTree`), and infinite paths (`CodedSet.IsNatPath` / binary `CodedSet.IsPath`: `f : N → N` with `∀ m, f[m] ∈ T`, where `f[m] = ⟨f(0), …, f(m - 1)⟩`) [S, I.6.5, I.10.1].

*Needs:* 2.2.

### 2.4 Coded functions and primitive recursion

In any `M ⊨ RCA₀`, define Cartesian products `X × Y` (`Σ⁰₀`) and coded functions `f : X → Y` (`IsCodedFun`, `IsCodedFun2`) as functional graph sets `⊆ X × Y` (`[S, II.3.1]`), together with `k`-ary sequences `N^k`. Prove closure of `M.sets`-coded functions under:

- composition (`g ∘ f : X → Z` [S, II.3.2]) and generalized composition;
- primitive recursion (`h(0, n̄) = f(n̄)` and `h(m + 1, n̄) = g(h(m, n̄), m, n̄)` [S, II.3.4]), obtaining in particular total exponentiation `2^x` and factorial `k!`;
- unbounded minimization for total parameter-witnessed functions (`∀ n̄ ∃ m, f(m, n̄) = 1 → ∃ g, g(n̄) = μm (f(m, n̄) = 1)` [S, II.3.5]).

*Needs:* 2.3.

### 2.5 Induction equivalences, bounded Σ⁰₁ comprehension, and Kleene normal form

In any `M ⊨ RCA₀`, prove:

- strictly increasing enumeration `p_X : N → N` of any infinite set `X ∈ M.sets` [S, II.3.6];
- dichotomy for `Σ⁰₁` formulas `φ(n)`: either `{n | φ(n)}` is a finite set in `M.sets` or it is enumerated by a one-to-one function `f : N → N` in `M.sets` [S, II.3.7];
- **bounded `Σ⁰₁` comprehension**: for any `Σ⁰₁` formula `φ(i)` and any `n` (or any coded finite set `F`), `{i < n | φ(i)}` exists in `M.sets` [S, II.3.9; DM, 5.5.11];
- **`Π⁰₁` induction**, **`Σ⁰₁` minimization**, **`Π⁰₁` minimization**, and **`Σ⁰₁` bounding** (`BΣ⁰₁`) [S, II.3.10; DM, 6.1.3, 6.1.5];
- **formalized Kleene normal form theorem**: for any `Σ⁰₁` formula `φ(X)` there is a `Σ⁰₀` formula `θ(s)` such that `RCA₀ ⊨ ∀ X, φ(X) ↔ ∃ m, θ(X[m])` [S, II.2.7].

**Checks.**
- `RCA₀` proves `Σ⁰₁` induction, `Π⁰₁` induction, `Σ⁰₁` minimization, `Π⁰₁` minimization, and `Σ⁰₁` bounding (`BΣ⁰₁`), whereas `Σ⁰₂` bounding (`BΣ⁰₂`) and `Σ⁰₂` induction (`IΣ⁰₂`) are not consequences of `RCA₀` (in fact they are independent even of `WKL₀`).

*Needs:* 2.4.

### 2.6 The formal system WKL₀

Express Weak König's Lemma as a single `L₂`-sentence `WKL` using the polymorphic `Σ⁰₀`-definable (`IsSigma00`) sequence and tree predicates `L2.betaMemFormula`..`L2.isSeqPrefixFormula` of `2.3`: every infinite subtree `T ⊆ 2^{<N}` has an infinite path `f : N → {0, 1}` [S, I.10.1; DM, 5.6.13]. Prove `Model.satisfies_WKL` and `Model.models_WKL0_iff`, define `WKL₀ := RCA₀ ∪ {WKL}`, and prove `models_RCA0_of_models_WKL0` and `models_WKL0_of_models_ACA0` (keeping `models_WKL0_of_models_ACA0` as a plain `theorem` taking explicit `(hM : M ⊨ ACA0)`, while `models_RCA0_of_models_WKL0` also registers a typeclass `instance [M ⊨ WKL0] : M ⊨ RCA0` for the syntactic inclusion `RCA₀ ⊆ WKL₀`). Prove that `ACA₀ ⊨ WKL₀` [S, I.10.2; DM, 5.6.14(1)] by constructing the leftmost infinite path (`{s ∈ T | ∀ k ∃ t ∈ T, lh(t) = k ∧ s ⊆ t}` exists by arithmetical comprehension, and primitive recursion selects the least `0`/`1` extension at each step).

*Needs:* 0.3, 2.3, 2.4.

### Examples

- The finite-set code of `{0, …, n - 1}` exists in every `M ⊨ RCA₀`.
- The exponential function `m ↦ 2^m` is total in every `M ⊨ RCA₀` (distinguishing `RCA₀` from bounded arithmetic without exponentiation).

### Dependencies

Layer 0 (`0.2`, `0.3`).

---

## Layer 3: ω-model bridge, basis theorems, separations, and normal forms

This layer connects the syntactic theories of Layers 0 and 2 with the ω-models of Layer 1, establishes the strict hierarchy `RCA₀ < WKL₀ < ACA₀` via computability-theoretic basis theorems, and proves the internal normal forms for `WKL₀` and `ACA₀`.

### 3.1 ω-model characterizations of RCA₀, WKL₀, and ACA₀

Prove the exact correspondence between ω-structures and Layer 1's ideals:

- **Definability bridge:** for any `X, Y : Set ℕ` and any `S` containing `Y`, `X` is c.e. in `Y` (`∃ c : TauCeti.Oracle.Single.Code, ∀ n, n ∈ X ↔ (Code.eval Y.oracle c n).Dom`, i.e., `TauCeti.ArithmeticalHierarchy.IsSigma Y 1 (· ∈ X)`) if and only if `X` is definable in `omegaModel S` by a `Σ⁰₁` formula with parameter `Y` [S, II.1.6], and `X ≤_T Y` (`TuringReducible X.oracle Y.oracle`) if and only if `X` is `Δ⁰₁`-definable in `omegaModel S` with parameter `Y` (using `ComputabilityTheory` `L0.2`, `L1.1`, and `L3.2` Post's theorem `isSigma_succ_iff_exists_recursiveIn_domain` / `isDelta_succ_mem_iff_turingReducible_iterate_jump`).
- **`ω`-models of `RCA₀`:** `omegaModel S ⊨ RCA₀ ↔ IsTuringIdeal S`, and `recModel` (`REC`) is the unique minimum ω-model of `RCA₀` [S, II.1.7–II.1.8, VIII.1.4; DM, 5.5.3].
- **`ω`-models of `WKL₀`:** `omegaModel S ⊨ WKL₀ ↔ IsScottSet S` (identifying coded binary trees in `omegaModel S` with `Set (List Bool)` via `2.3` and `1.2`) [DM, 4.6.3, 5.6.2].
- **`ω`-models of `ACA₀`:** `omegaModel S ⊨ ACA₀ ↔ IsJumpIdeal S`, and `ARITH` is the unique minimum ω-model of `ACA₀` [S, VIII.1.11; DM, 5.6.3–5.6.4].

*Needs:* 0.3, 1.1, 1.2, 1.3, 2.3, 2.6; ComputabilityTheory §0.2, §1.1, and §3.2.

### 3.2 Kleene's tree, basis theorems, PA degrees, and low Scott sets

Develop the computability-theoretic tree and basis results needed for semantic separations and cone avoidance:

- **Relativized Kleene's tree:** for any oracle `X : Set ℕ`, construct an infinite `X`-computable binary tree `T ⊆ List Bool` with no `X`-computable infinite path (`exists_infinite_binaryTree_no_computable_path`) [S, I.8.8, VIII.2.15; DM, 2.8.15], either from `ComputabilityTheory` `L5.1`'s computably inseparable c.e. sets (`TauCeti.diagonalFiber`) or via 2-valued `X`-DNC functions (`[DM, 2.8.14]`).
- **Relativized Low Basis Theorem (Jockusch–Soare):** for any `X : Set ℕ` and any `X`-computable infinite binary tree `T ⊆ List Bool`, there is an infinite path `f ∈ [T]` whose coded set `Y` satisfies `(Y.join X).jump ≤_T X.jump` (in particular, for `X = ∅`, `Y.Low`) [S, VIII.2.16; DM, 2.8.18].
- **Relativized Simultaneous Cone Avoidance Basis Theorem:** for any `X : Set ℕ` and countable family `C : ℕ → Set ℕ` with `∀ n, ¬ TuringReducible (C n).oracle X.oracle`, every `X`-computable infinite binary tree `T ⊆ List Bool` has an infinite path `f ∈ [T]` with `∀ n, ¬ TuringReducible (C n).oracle ((pathSet f).join X).oracle` (`cone_avoidance_basis_theorem`) [DM, Thm. 2.8.23, Cor. 2.8.24].
- **PA degrees and 2-valued DNC functions:** define `IsPAOver P X` (`P` computes a path through every infinite `X`-computable binary tree) and 2-valued `X`-DNC functions `IsDNC2 X f`, and prove `computableIn_iff_turingReducible_pathSet` together with `isPAOver_iff_exists_computableIn_DNC2` and the equivalences to extending 2-valued partial `X`-computable functions and uniformly selecting a true `Π⁰₁(X)` disjunct [DM, Prop. 2.8.14, Thm. 2.8.25].
- **Low Scott set construction:** by iterating and dovetailing the relativized low basis theorem (`[DM, 4.6.13, 5.6.14(3)]`), construct a Scott set `S` (hence `omegaModel S ⊨ WKL0`) such that every `X ∈ S` is low (`X.Low`) [S, VIII.2.18; DM, 5.6.14(3)].

*Needs:* 1.2, 1.3; ComputabilityTheory §0.1, §0.2, §1.1, §3.1, §3.2, and §5.1.

### 3.3 Strict separations of RCA₀, WKL₀, and ACA₀

Deduce the semantic independence results [S, I.10.2; DM, 5.6.14]:

- `RCA0 ⊭ WKL`: `recModel ⊨ RCA0` while `¬ (recModel ⊨ WKL0)` via Kleene's tree (`3.2`).
- `WKL0 ⊭ ACA0`: the low Scott set `S` from `3.2` satisfies `omegaModel S hS ⊨ WKL0`, while `(∅ : Set ℕ).jump ∉ S` (since no jump is low by `Set.not_low_jump`), so `¬ (omegaModel S hS ⊨ ACA0)`.
- Combined with `0.3` and `2.6`, establish the strict hierarchy `RCA₀ < WKL₀ < ACA₀` under semantic entailment.

*Needs:* 2.6, 3.1, 3.2; ComputabilityTheory §3.1 (`Set.not_low_jump`).

### 3.4 Internal normal forms for WKL₀ and ACA₀

Over an arbitrary `M ⊨ RCA₀`, prove the internal equivalences used throughout `ReverseMathematics`:

- **`WKL₀` normal forms:** the following are pairwise equivalent over `RCA₀` [S, IV.1.3–IV.1.4, IV.4.4]:
  1. `WKL`;
  2. **bounded König's lemma**: every infinite tree `T ⊆ Seq` bounded by a function `g : N → N` (`∀ σ ∈ T, ∀ m < lh(σ), σ(m) < g(m)`) has a path;
  3. **`Σ⁰₁` separation**: for any `Σ⁰₁` formulas `φ₀(n), φ₁(n)` (with parameters, not mentioning `X` freely) satisfying `¬∃ n, φ₀(n) ∧ φ₁(n)`, there exists `X` such that `∀ n, (φ₀(n) → n ∈ X) ∧ (φ₁(n) → n ∉ X)`;
  4. **separation of disjoint injective ranges**: for any one-to-one functions `f, g : N → N` with `∀ m n, f(m) ≠ g(n)`, there exists `X` such that `∀ m, f(m) ∈ X ∧ g(m) ∉ X`.
- **`ACA₀` normal forms:** the following are pairwise equivalent over `RCA₀` [S, III.1.3; DM, 5.6.2, 5.7.2]:
  1. `ACA0` (arithmetical comprehension);
  2. **`Σ⁰₁` comprehension** (`sigma0kCA 1`);
  3. **range of every function** (`∀ f : N → N, ∃ X ∀ n, n ∈ X ↔ ∃ m, f(m) = n`);
  4. **range of every injective function** (`∀ f : N → N, injective f → ∃ X ∀ n, n ∈ X ↔ ∃ m, f(m) = n`).

**Checks.**
- Whereas `Σ⁰₁` separation is equivalent to `WKL₀` over `RCA₀`, its dual `Π⁰₁` separation (`¬∃ n, φ₀(n) ∧ φ₁(n) → ∃ X ∀ n, (φ₀(n) → n ∈ X) ∧ (φ₁(n) → n ∉ X)` for `Π⁰₁` formulas `φ₀, φ₁`) is already provable in `RCA₀` [S, Exercise IV.4.8].
- `ACA₀` proves `∀ X, X'` exists, and every ω-model of `ACA₀` is closed under all finite jumps `X⁽ⁿ⁾`, yet `ACA₀` does not prove `∀ X ∀ n, X⁽ⁿ⁾` exists (`ACA₀'`): in a nonstandard model `M` whose sets are those arithmetically definable over `M`, `M ⊨ ACA₀` holds while `∅⁽ⁿ⁾` cannot exist in `M` for nonstandard `n ∈ |M|` [DM, 5.6.6].

*Needs:* 0.2, 0.3, 2.5, 2.6.

### Examples

- `recModel` (`omegaModel REC`) satisfies `RCA₀` and fails `WKL₀`.
- The low Scott set `S` constructed in `3.2` (by iterating and dovetailing the relativized low basis theorem—necessarily without a top Turing degree, since no principal Turing ideal `{Y | Y ≤_T D}` is ever a Scott set, as Kleene's `D`-computable tree has no `D`-computable path) satisfies `WKL₀` and fails `ACA₀`.

### Dependencies

Layers 0, 1, and 2; ComputabilityTheory (§0.1, §0.2, §1.1, §3.1, §3.2, §5.1).

---

## Layer 4: Coded integers, rationals, real numbers, and continuous functions in RCA₀

This layer develops the coded number systems `ℤ`, `ℚ`, `ℝ` and the basic `RCA₀` infrastructure for sequences of reals, open/closed sets, and continuous functions inside any `M ⊨ RCA₀` [S, II.4–II.6; DM, §10.1–10.3], providing the foundation for reverse mathematics of analysis in `ReverseMathematics`.

### 4.1 Coded integers and rationals

In any `M ⊨ RCA₀`:

- Define the equivalence relation `(m, n) =_ℤ (p, q) ↔ m + q = n + p` on `N × N`, and define `ℤ` (`Σ⁰₀`) as the set of `(m, n) ∈ N × N` that are least in their `=_ℤ`-equivalence class under the ordering of `N` [S, II.4.1]. Define `+`, `-`, `·`, `0`, `1`, `<` on `ℤ` and prove that `(ℤ, +, -, ·, 0, 1, <)` is a discrete ordered Euclidean integral domain [S, II.4.1].
- Define `=ℚ` on signed integer/fraction triples `(a, b, d)` with `d > 0` representing `(a - b) / d` (`L2.RatRep`, `L2.RatEq`, equivalent to `ℤ × ℤ⁺` [S, II.4.2]), and define `ℚ` (`Σ⁰₀`, `L2.IsCodedRat`) as the set of least elements of their `=_ℚ`-equivalence classes. Define `+`, `-`, `·`, `/`, `0`, `1`, `<`, `|·|` on `ℚ`, embed `ℤ ↪ ℚ`, and prove that `(ℚ, +, -, ·, 0, 1, <)` is an ordered field [S, II.4.2].

*Needs:* 2.2, 2.4.

### 4.2 Coded real numbers and Archimedean ordered field axioms

In any `M ⊨ RCA₀`, package a **coded real number** (`CodedReal M`, `@[ext]`) as a function `x : N → ℚ` (`⟨q_k : k ∈ N⟩`) satisfying the fast-Cauchy modulus `∀ k i, |q_k - q_{k+i}| ≤ 2⁻ᵏ` (using `L2.IsPowTwo`) [S, II.4.3–II.4.4]. Define real equivalence `x =_ℝ y ↔ ∀ k, |q_k - q'_k| ≤ 2⁻ᵏ⁺¹` (`CodedReal.Eq`, `Π⁰₁`), order `x ≤_ℝ y ↔ ∀ k, q_k ≤ q'_k + 2⁻ᵏ⁺¹` (`LE` / `CodedReal.Le`, `Π⁰₁`), strict order `x <_ℝ y ↔ ¬(y ≤_ℝ x)` (`LT` / `CodedReal.Lt`, `Σ⁰₁`), distance bound `|x - y|_ℝ ≤ 1 / p` (`CodedReal.DistLeInv`), embedding `ℚ ↪ ℝ` via constant sequences, addition `⟨q_{k+1} + q'_{k+1}⟩`, negation `⟨-q_k⟩`, multiplication `⟨q_{n+k} · q'_{n+k}⟩` (with `n` least such that `2ⁿ ≥ |q₀| + |q'₀| + 2`), and multiplicative inverses of nonzero reals [S, II.4.4].

Prove that `=_ℝ` is an equivalence relation respected by `<_ℝ` and the field operations, and that `(ℝ, +, -, ·, 0, 1, <_ℝ, =_ℝ)` satisfies all axioms of an **Archimedean ordered field** in `M ⊨ RCA₀` [S, II.4.5].

**Checks.**
- Real equality `=_ℝ` is an equivalence relation on Cauchy sequences, not literal equality of sets in `M.sets` [S, II.4.4, Remark]; selecting canonical representatives or quotienting would exceed `L₂` or require stronger choice axioms.
- `x ≤_ℝ y` and `x =_ℝ y` are `Π⁰₁`, while `x <_ℝ y` and `x ≠_ℝ 0` are `Σ⁰₁` [S, II.4.4].

*Needs:* 2.5, 4.1.

### 4.3 Sequences of reals, Specker counterexample, and nested interval completeness

In any `M ⊨ RCA₀`, package **coded sequences of real numbers** `xs : CodedRealSeq M` as coded functions `N × N → ℚ` (adding a Layer 4.3 deliverable smart constructor `CodedRealSeq.ofCodedSet` under `[M ⊨ RCA0]` that derives `slice_mem` and `slice_mem_pair` automatically from `Δ⁰₁`-comprehension and `L2.pair` injectivity so downstream callers only supply `toCodedSet`, `mem_pair`, `slice_unique`, and `slice_cauchy`) whose `n`-th slice `xs.nth n : CodedReal M` is coded via `L2.pair n (L2.pair k q)` (`CodedRealSeq.mem_nth_toCodedSet`) for every `n : N` [S, II.4.6], together with boundedness, monotonicity, Cauchyness, coded strictly increasing subsequences, least upper bounds (`IsLub`), and sequential convergence `xs.ConvergesTo x` (`∀ p : N, L2.lt L2.zero p → ∃ n : N, ∀ i : N, (xs.nth (L2.add n i)).DistLeInv x p`, i.e., `|x_{n+i} - x| ≤ 1 / p`). Prove:

- **Basic `RCA₀` sequence properties:** every convergent sequence is Cauchy and bounded; subsequences of a convergent sequence converge to the same limit;
- **Nested interval completeness:** for sequences `as`, `bs` in `ℝ` with `a_n ≤ a_{n+1} ≤ b_{n+1} ≤ b_n` and `lim_n |a_n - b_n| = 0`, there exists `x : CodedReal M` with `as.ConvergesTo x` and `bs.ConvergesTo x` [S, II.4.8];
- **Uncountability of `ℝ`:** for every `xs : CodedRealSeq M` there exists `y : CodedReal M` with `∀ n, ¬ (xs.nth n).Eq y` [S, II.4.9];
- **Specker counterexample in `REC`:** using a computable injection `f : ℕ → ℕ` with noncomputable range (e.g., enumerating `∅'`), construct a bounded monotone increasing computable sequence `c_n = ∑_{i ≤ n} 2^{-(f(i) + 1)}` (bounded by `1`, `L2.realOneSet`) whose supremum is not computable, proving that `recModel` does not satisfy sequential completeness of bounded monotone sequences (`RCA₀ ⊭ MCT`) [S, II.4.7].

*Needs:* 3.1, 4.2.

### 4.4 Coded open/closed sets and continuous functions in RCA₀

Inside any `M ⊨ RCA₀`, formalize coded topological and analytic carriers on `ℝ` and `[0, 1]` [S, II.5.6, II.6.1–II.6.5; DM, §10.3]:

- **Coded open and closed sets:** coded open sets `U ⊆ ℝ` as sequences of rational open intervals `(a_n, b_n)` (`x ∈ U` is `Σ⁰₁` via `∃ n, a_n <_ℝ x ∧ x <_ℝ b_n`), coded closed sets as complements of coded open sets (`Π⁰₁`), and coded open coverings of closed intervals `[a, b]` (proving equivalence over `RCA₀` between rational-endpoint and real-endpoint interval coverings `(c_i, d_i)` [S, IV.1.1]);
- **Coded continuous functions `f : [0, 1] → ℝ` (and `ℝ → ℝ`):** via coded rational approximation relations `Φ(a, b, c, d)` representing `[a, b] ⊆ f⁻¹((c, d))` obeying consistency, openness, and local modulus conditions [S, Def. II.6.1; DM, §10.3.2];
- **Basic `RCA₀` closure lemmas:** finite intersections and countable unions of coded open sets, `Σ⁰₁`-definability of `{x | f(x) > y}` (and `Π⁰₁`-definability of `{x | f(x) ≤ y}`), pointwise evaluation, algebraic combinations (`+`, `·`, `-`), and composition of coded continuous functions [S, II.5–II.6; DM, Lemmas 10.3.2, 10.3.7].

*Needs:* 4.2, 4.3.

### Examples

- Every computable rational sequence with computable fast-Cauchy modulus represents a `CodedReal recModel`.
- The Specker sequence `c_n` converges in `omegaModel ARITH` (and in every `M ⊨ ACA₀`) but not in `recModel`.

### Dependencies

Layers 1 (`1.1`) and 2 (`2.2`, `2.4`, `2.5`), plus `3.1` for the `REC` counterexample.

---

## Scope and ownership

**This roadmap owns** the material of Layers 0–4 above: monadic second-order syntax `SecondOrder.BoundedFormula L` (`Formula L`, `BareFormula L`) and extensional `SecondOrder.Model N` over Mathlib's `FirstOrder.Language` specialized to `L2` (`CodedSet`, `CodedReal`, `CodedRealSeq`), syntactic formula classes and definability combinators, the theories `RCA₀`, `WKL₀`, and `ACA₀`, the faithful translation into `Mathlib.ModelTheory.FirstOrder` with Compactness and Löwenheim–Skolem transport, the external ω-model theory of Turing ideals, Scott sets, and jump ideals (`REC`, `ARITH`, `Set.univ`), internal arithmetic, pairing, unique finite-set, function (`IsCodedFun`, `IsCodedFun2`), sequence (`L2.IsSeqCode`, `L2.SeqAt`, `L2.ExtendsSeq`, `L2.IsIncSeq`, `L2.IsSeqPrefix`), and coded tree (`CodedSet.{IsNatTree, IsInfiniteNatTree, IsFinitelyBranchingTree, IsNatPath, IsBinaryTree, IsInfiniteBinaryTree, IsPath}`) coding, primitive recursion, bounded `Σ⁰₁` comprehension, `Π⁰₁` induction, `Σ⁰₁` minimization, `Σ⁰₁` bounding (`BΣ⁰ₖ`), the ω-model characterization theorems, relativized Kleene's tree, the relativized Low Basis Theorem, Simultaneous Cone Avoidance Basis Theorem, PA/`DNC₂` equivalence, and low Scott set construction, the strict semantic separations `RCA₀ < WKL₀ < ACA₀`, internal normal forms for `WKL₀` (`Σ⁰₁` separation, bounded König's lemma) and `ACA₀` (`Σ⁰₁` comprehension, ranges of functions/injections), and the coded number systems `ℤ`, `ℚ`, and `ℝ` with sequence API, nested interval completeness, uncountability of `ℝ`, Specker counterexample, and coded open/closed sets and continuous functions in `RCA₀` (`4.4`).

**Mathlib** owns `FirstOrder.Language`, `Syntax`, `Semantics`, `Satisfiability` (Compactness), `Skolem` (Löwenheim–Skolem), and base `Computability` (`Primrec`, `Partrec`, `ComputablePred`, `REPred`, `RecursiveIn`, `TuringReducible`, `TuringDegree`).

**`ComputabilityTheory`** owns single-oracle programs with use and adequacy (`L0`), relative c.e. and computable predicates (`L1.1`), Turing joins and degrees (`L2.2`), the Turing jump, iterates, and low sets (`L3.1`), the arithmetical pointclasses and Post's theorem (`L3.2`), the Limit Lemma (`L4.3`), and computably inseparable c.e. sets (`L5.1`).

**`ReverseMathematics`** (downstream roadmap) owns instance–solution problems and problem reducibilities (`≤_ω`, `≤_c`, `≤_W`), mathematical reversals and separations across combinatorics (König's lemma, Ramsey's theorem, `RT²₂`, `SRT²₂`, `COH`, `BΣ⁰₂`), logic and countable algebra (propositional/Gödel completeness, prime/maximal ideals, vector space bases), and analysis (consuming `4.1–4.4`'s coded reals, sequences, open sets, and continuous functions for `IVT`, monotone convergence / `LUB` / Bolzano–Weierstrass, Heine–Borel, uniform continuity, and the Extreme Value Theorem).

**Not in scope:** stronger subsystems (`ATR₀`, `Π¹₁-CA₀`, `ACA₀⁺`, `ACA₀'`), `β`-models and `ω`-model reflection, a syntactic deduction calculus `⊢` for `L₂` and the syntactic Gödel completeness theorem linking `⊢` to `⊨`, first-order conservation theorems (Harrington's theorem, Friedman's conservation theorem, Parsons's theorem, Kirby–Paris hierarchy beyond `BΣ⁰₁`/`IΣ⁰₁`), general coded complete separable metric spaces, and mathematical reversals from `ReverseMathematics`. No external repository (such as `FormalizedFormalLogic/Foundation` or `Many-sorted-model-theory`) is a dependency of the delivered library.

## Exact supplier contracts

### From Mathlib

- `FirstOrder.Language`, `FirstOrder.Language.Term`, `FirstOrder.Language.BoundedFormula`, `FirstOrder.Language.Formula`, `FirstOrder.Language.Structure`, `FirstOrder.Language.Theory`, `FirstOrder.Language.Theory.Model`, `FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable`, `FirstOrder.Language.exists_elementaryEmbedding_card_eq` (`Mathlib/ModelTheory/Syntax.lean`, `Semantics.lean`, `Satisfiability.lean`, `Skolem.lean`).
- `ComputablePred`, `REPred`, `ManyOneReducible`, `OneOneReducible`, `RecursiveIn`, `ComputableIn`, `TuringReducible`, `TuringEquivalent`, `Encodable`, `Primcodable`, `List.IsPrefix` (`Mathlib/Computability/`, `Mathlib/Logic/Encodable/`, `Mathlib/Data/List/Infix.lean`).

### From Tau Ceti (`ComputabilityTheory`)

- `Set.oracle`, `Set.turingReducible_empty_iff`, `Set.oracle_compl_turingEquivalent` (`TauCeti/Computability/TuringDegree.lean`).
- `Set.join`, `Set.mem_join`, `Set.turingReducible_join_left`, `Set.turingReducible_join_right`, `Set.join_turingReducible`, `Set.join_turingReducible_iff` (`TauCeti/Computability/Join.lean`).
- `Set.jump`, `Set.mem_jump`, `Set.turingReducible_jump`, `Set.not_jump_turingReducible`, `Set.turingReducible_jump_jump`, `Set.oneOneReducible_jump_of_recursiveIn` (`TauCeti/Computability/Jump/Basic.lean`, `Jump/Iterate.lean`).
- `Set.Low`, `Set.low_iff_jump_turingReducible`, `Set.Low.of_turingReducible`, `Set.Low.not_jump_empty_turingReducible`, `Set.not_low_jump` (`TauCeti/Computability/Jump/Low.lean`).
- `TauCeti.ArithmeticalHierarchy.IsSigma`, `IsPi`, `IsDelta`, `NormalFormCode`, `isSigma_succ_iff_exists_recursiveIn_domain`, `isDelta_succ_mem_iff_turingReducible_iterate_jump`, `not_isPi_succ_iterate_jump`, `isClass_iff_exists_normalFormCode` (`TauCeti/Computability/Hierarchy/Basic.lean`, `Hierarchy/Post.lean`, `Hierarchy/NormalForm/Basic.lean`, on `TauCeti` `main` / `ComputabilityTheory §3.2`, ahead of the repository's current `lake-manifest.json` pin `2fd255d9`; at that pin, `SecondOrderArithmetic/Suggested.lean` states relativized tree computability directly via `TuringReducible (encodeTree T).oracle X.oracle`).
- `Set.ComputablyInseparable`, `TauCeti.diagonalFiber`, `TauCeti.computablyInseparable_diagonalFiber`, `TauCeti.exists_computablyInseparable_rePred` (`TauCeti/Computability/Inseparable.lean`).
- `TauCeti.Oracle.Single.Code`, `eval`, `evaln`, `evalStage`, `setAnswers`, `use_principle` / `evaln_eq_some_of_eqOn` (`TauCeti/Computability/SingleOracle/`).

## References

- **[S]** S. G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed., Perspectives in Logic, Cambridge University Press, 2009. Material in scope covers Chapters I.2–3, I.7–10, II.1–6, III.1, IV.1, IV.4, and VIII.1–2.
- **[DM]** D. D. Dzhafarov and C. Mummert, *Reverse Mathematics: Problems, Reductions, and Proofs*, Theory and Applications of Computability, Springer, 2022. Material in scope covers Chapters 2.8, 4.6, 5.1–5.7, 6.1, and 10.1–10.3.
- Independent external Lean 4 prior art (not dependencies): `FormalizedFormalLogic/Foundation` (`FirstOrder.Arithmetic`, `SecondOrder`) and `Mathias-Stout/Many-sorted-model-theory`.
