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
- **Layer 4** constructs coded integers, rationals, and Cauchy reals inside arbitrary models of `RCA₀`, proving the Archimedean ordered field axioms, nested interval completeness, and uncountability of `ℝ`, alongside the Specker counterexample in `REC`. It needs Layers 1 and 2, plus `3.1` for the `REC` counterexample.

## Conventions

1. **Monadic `L₂` over Mathlib's `FirstOrder.Language`.** General monadic second-order formulas `SecondOrder.BoundedFormula L α β n s` (with free-variable specialization `Formula L α β`, parameter-free specialization `BareFormula L n s`, and closed `Sentence L` / `Theory L`) reuse `FirstOrder.Language.Term` (`L.Term` and Mathlib's `&` variable prefix) and extend `L` with equality `='`, membership `t ∈ X`, implication `⟹`, and number/set universal quantifiers `∀ⁿ`, `∀ˢ`, plus standard propositional connectives and existential quantifiers [S, I.2.1]. Arithmetic specializes `L` to `L2` (`0`, `1`, `+`, `·`, `<`), with `L2.numOfNat` interpreting standard numerals in arbitrary `[L2.Structure N]` and bounded number quantifiers `(∀ n < t)` and `(∃ n < t)` (`L2.bAllN`, `L2.bExN`) [S, II.1.1].
2. **Extensional models, `CodedSet`, and Mathlib typeclasses.** A second-order model `SecondOrder.Model N` (independent of `L`) pairs a nonempty carrier `N : Type w` with a nonempty collection `sets : Set (Set N)` (`[S, I.2.2]`), keeping `N` unbundled like Mathlib's `FirstOrder.Language` structures so ω-models have carrier literally `ℕ` (with `L2.CompatibleArith` matching standard arithmetic on `ℕ`). Formula satisfaction (`BoundedFormula.Realize`, `BareFormula.Realize`, `Sentence.Realize` `M ⊨ φ`, and theory satisfaction `M ⊨ T`) takes `M` and internal sets `CodedSet M` (`SetLike` with `x ∈ X` and extensionality) directly, avoiding ambient-subset leakage. Layer 4 packages coded reals `CodedReal M` (with `LE`/`LT` order and `Eq`/`Le`/`Lt`) and coded sequences of reals `CodedRealSeq M`. Inside `M ⊨ RCA₀`, algebraic Mathlib classes apply safely to `N`, coded reals (with field structure on the meta-level quotient by `CodedReal.Eq`), and coded algebraic carriers, whereas standard-`ℕ`/`Finset` Mathlib predicates (`Set.Infinite`, `Archimedean`, `WellFoundedLT`, `Module.Basis`) must NOT be used for internal notions (`CodedSet.Infinite` means unbounded in `N`, distinct from `Set.Infinite`).
3. **No ambient-logic leakage.** All comprehension, induction, and separation axioms quantify strictly over syntactic `L₂`-formulas (allowing number and set parameters from `M`), never over arbitrary Lean predicates `|M| → Prop`. Quantifying over arbitrary `Prop`-valued predicates would collapse every subsystem to full second-order comprehension via Lean's `Classical.choice`.
4. **Semantic consequence and one-sorted translation.** A theory `T` semantically entails `φ` (`Theory.Entails T φ`, `T.Entails φ`) when every extensional `L`-structure (fixed to `Type (max u₃ v₃)` matching Mathlib's `Theory.IsSatisfiable`, sound across universes because `Model` uses Henkin semantics with §0.4 downward Löwenheim–Skolem giving `Entails.realize`) satisfying `T` satisfies `φ`. A faithful translation sends two-sorted `(L2, M)` (or general `L`) to a one-sorted `FirstOrder.Language` with unary sort predicates `Num` and `Set`, importing Mathlib's Compactness and Löwenheim–Skolem theorems without reproving them for two-sorted syntax.
5. **Basic arithmetic axioms.** `RCA₀` uses Simpson's eight basic axioms (`n + 1 ≠ 0`, `m + 1 = n + 1 → m = n`, `m + 0 = m`, `m + (n + 1) = (m + n) + 1`, `m · 0 = 0`, `m · (n + 1) = m · n + m`, `¬(m < 0)`, `m < n + 1 ↔ m < n ∨ m = n`) [S, I.2.4(i)], rather than taking all fourteen ordered-semiring axioms of `PA⁻` [DM, 5.3.2] as primitive; the remaining semiring and order laws are proved from `Σ⁰₀`-induction in Layer 2.
6. **Computability and ω-model carriers.** External computability notions consume Mathlib and `ComputabilityTheory` directly: `Set.oracle`, `Set.join`, `Set.jump`, `Set.Low`, `TuringReducible`, `TuringEquivalent`, `ComputablePred`, `REPred`, `RecursiveIn`, `ComputableIn`, `TauCeti.ArithmeticalHierarchy.IsSigma` / `IsPi` / `IsDelta` / `NormalFormCode`, and `Set.ComputablyInseparable`. Binary trees in `ℕ` use finite binary strings (`List Bool`, coded into `ℕ` where needed).
7. **Internal coding in `RCA₀`.** Inside an arbitrary model `M ⊨ RCA₀`, pairing is the quadratic polynomial `(i, j) = (i + j)² + i` [S, II.2.2] (note that it is injective and `Δ⁰₀`-definable, though not surjective), finite sets are coded via Gödel's `β`-encoding `(k, (m, n))` with `i ∈ X ↔ i < k ∧ m · (i + 1) + 1 ∣ n` [S, II.2.5], finite sequences `Seq` and `2^{<N}` are coded finite sets encoding graphs of partial maps on `{0, …, l - 1}` [S, II.2.6], functions `f : X → Y` are coded by their graphs in `X × Y` [S, II.3.1], and real numbers are fast Cauchy sequences of coded rationals with modulus `|q_k - q_{k+i}| ≤ 2⁻ᵏ` and `Π⁰₁` equivalence `x = y` [S, II.4.4].
8. **Placement and acceptance file.** Implementations live under `TauCeti/SecondOrderArithmetic/` by subject (`Syntax/`, `OmegaModels/`, `Coding/`, `Subsystems/`, `Numbers/`). `Suggested.lean` states the headline definitions and theorems against the pinned Mathlib and Tau Ceti; `README.md` remains the definitive specification.

## Layer 0: Two-sorted L₂, formula hierarchy, RCA₀, ACA₀, and Mathlib bridge

This layer sets up the object language `L₂`, its extensional semantics, the syntactic quantifier hierarchy, the theories `RCA₀` and `ACA₀`, and the bridge to `Mathlib.ModelTheory`.

### 0.1 Syntax and extensional semantics

Define the monadic second-order language over `FirstOrder.Language` (`SecondOrder.BoundedFormula L α β n s`, `Formula L α β`, `BareFormula L n s`, `Sentence L`, `Theory L`, reusing `L.Term` and Mathlib's `&` prefix, with `⊥`, `='`, relations, membership `.mem`/`.bdMem`, implication `⟹`, universal quantifiers `∀ⁿ`, `∀ˢ`, and derived connectives and existential quantifiers `∼`, `⊓`, `⊔`, `⇔`, `∃ⁿ`, `∃ˢ`), embeddings of first-order formulas, sentences, and theories into second-order syntax, and language-homomorphism actions on second-order formulas and theories. Specialize to the language `L2` of arithmetic (`0`, `1`, `+`, `·`, `<`, with finite symbol signature, `L2.numOfNat` for standard numerals, and bounded number quantifiers `L2.bAllN` and `L2.bExN`) [S, I.2.1, II.1.1], and define variable-management combinators (relabeling, free and bound variable substitution `substBoundN`, `substLast`, `substLastShift`, `renameS`, `liftS`, `SecondOrder.Term.lift1` and `SecondOrder.Term.liftEnd`, and universal/existential closures `allsN`, `allsS`, `alls`, etc.) together with structural realization lemmas.

Define universe-polymorphic extensional models `SecondOrder.Model N` (`N : Type w`, `sets : Set (Set N)`) [S, I.2.2], the `SetLike` internal-set wrapper `CodedSet M`, and unified satisfaction over `[L.Structure N]` (`BoundedFormula.Realize`, `BareFormula.Realize`, `Sentence.Realize` `M ⊨ φ`), theory satisfaction (`Theory.Model`, `M ⊨ T`, `[M ⊨ T]`), satisfiability (`Theory.IsSatisfiable`, `Theory.Model.isSatisfiable`), and semantic consequence (`Theory.Entails`, `Theory.EntailsTheory`, `Theory.Entails.realize`), together with `L2.CompatibleArith`, the ω-model constructor `omegaModel S hS` for nonempty `S : Set (Set ℕ)`, and `stdModel := omegaModel Set.univ ⟨∅, Set.mem_univ _⟩`. Prove weakening/substitution/closure lemmas for `Realize`, first-order embedding and language-homomorphism compatibility, and structural set extensionality.

*Needs:* Mathlib `FirstOrder.Language`, `FirstOrder.Language.Term`, `FirstOrder.Language.Structure` (`Mathlib.ModelTheory.Syntax`, `Semantics`), `Set`, `Fin`.

### 0.2 Formula hierarchy and definability combinators

Define syntactic predicates via a general language-polymorphic set-quantifier-free inductive `SecondOrder.BoundedFormula.IsSetQF` (with `IsArithmetical := IsSetQF (L := L2)`), together with a unified polarity-indexed inductive `IsArithLevel (isSigma : Bool) : ℕ → BoundedFormula L2 α β n s → Prop` [S, II.1.2], setting `IsSigma00` (built from atomic formulas and `⊥` using propositional connectives and bounded number quantifiers only, with no set quantifiers), `IsSigma0 k := IsArithLevel true k`, and `IsPi0 k := IsArithLevel false k` (alternating blocks of `k` unbounded number quantifiers over a `Σ⁰₀` matrix, allowing free set variables) [S, I.3.1, III.1.1], so duality and induction proofs share one inductive.

Build a modular definability combinator library so downstream layers never construct raw de Bruijn formulas manually:

- closure of `IsSigma00` under propositional connectives, bounded number quantifiers, and number-term substitution;
- syntactic duality between `IsSigma0 k` and `IsPi0 k` via a negation-pushing map (preserving `IsSigma00` and handling `L2.bAllN`/`L2.bExN` directly rather than naively flipping `.allN ↦ .exN` inside bounded quantifiers), and closure of `IsSigma0 1` under conjunction, disjunction, bounded existential quantifiers, and unbounded existential number quantifiers (contracting pairs in `RCA₀`); because `IsArithLevel` is strictly prenex, closure of `IsSigma0 1` under bounded *universal* quantifiers holds up to equivalence in `RCA₀` and is obtained in `§2.5` after an early `Σ⁰₁`-bounding lemma [S, Ex. II.3.14; DM, Thms. 6.1.2–6.1.3];
- prenex normal form for `IsArithmetical` formulas: every arithmetical formula is semantically equivalent (over every `L₂`-structure, or provably in `RCA₀` when bounded quantifiers require pairing contraction) to a `IsSigma0 k` formula for some `k` [S, III.1.3; DM, 5.2.1].

*Needs:* 0.1.

### 0.3 The formal systems RCA₀ and ACA₀

Define the axiom sets:

- `basicAxioms`: the eight basic axioms of arithmetic (`BasicAxiom`) [S, I.2.4(i)];
- `sigma0kInd k` and `pi0kInd k`: the universal closures of `(φ(0) ∧ ∀ n, φ(n) → φ(n + 1)) → ∀ n, φ(n)` for `φ` in `Σ⁰ₖ` (respectively `Π⁰ₖ`) [S, II.1.3];
- `setInd`: the single second-order induction axiom `(0 ∈ X ∧ ∀ n, n ∈ X → n + 1 ∈ X) → ∀ n, n ∈ X` [S, I.2.4(ii)];
- `delta0kCA k` (generalizing `delta01CA := delta0kCA 1` [S, II.1.4]): the universal closures of `(∀ n, φ(n) ↔ ψ(n)) → ∃ X ∀ n, n ∈ X ↔ φ(n)` for `φ` in `Σ⁰ₖ`, `ψ` in `Π⁰ₖ`, with `X` not free in `φ` or `ψ`;
- `sigma0kBound k` (`BΣ⁰ₖ`): the `Σ⁰ₖ` bounding (collection) scheme `boundInstance` [DM, 6.1.1];
- `sigma01Sep`: the `Σ⁰₁` separation scheme (`sepInstance`) [S, IV.4.4];
- `arithCA` and `sigma0kCA k`: comprehension axioms `∃ X ∀ n, n ∈ X ↔ φ(n)` for arithmetical (respectively `Σ⁰ₖ`) `φ` not containing `X` freely [S, I.3.2, III.1.2].

Define `RCA0 := basicAxioms ∪ sigma0kInd 1 ∪ delta01CA` [S, II.1.5] and `ACA0 := basicAxioms ∪ {setInd} ∪ arithCA` [S, III.1.2], together with the five `CodedSet M`-native semantic characterization theorems (`Model.satisfies_indInstance`, `Model.satisfies_boundInstance`, `Model.satisfies_caInstance`, `Model.satisfies_deltaCAInstance`, `Model.satisfies_sepInstance`) so downstream layers never unpack de Bruijn formulas manually. Prove (keeping semantic subsystem implications as plain theorems rather than typeclass instances):

- every `M ⊨ RCA0` satisfies `sigma0kCA 0`, `sigma0kInd 0`, and `setInd`;
- every `M ⊨ ACA0` satisfies `RCA0` (`models_RCA0_of_models_ACA0`; in particular `sigma0kInd 1` and full arithmetical induction follow from `arithCA` and `setInd`);
- the standard model `stdModel` (`(ℕ, Set.univ)`) satisfies `ACA0` (`stdModel_models_ACA0`) and hence `RCA0`.

**Checks.**
- Every ω-model `omegaModel S hS` satisfies `basicAxioms` and full second-order induction (`setInd` and `sigma0kInd k` for all `k`), regardless of `S` [S, I.2.4].
- Comprehension instances with free number and set parameters are included via universal closure; omitting universal closures (restricting to parameter-free formulas) would fail to yield closure under relative computability and joins.

*Needs:* 0.1, 0.2.

### 0.4 One-sorted translation into Mathlib.ModelTheory

Define a one-sorted `FirstOrder.Language` (generalized to any `L : FirstOrder.Language` and specialized to `L2`, adding unary sort predicates `Num` and `Set` and binary membership alongside `L`'s function/relation symbols). Define a faithful translation sending each extensional `SecondOrder.Model N` with `[L.Structure N]` (on disjoint `N ⊕ M.sets`) to a one-sorted structure, and each `SecondOrder.BoundedFormula L α β n s` to a one-sorted bounded formula (relativizing `∀ⁿ`/`∃ⁿ` to `Num` and `∀ˢ`/`∃ˢ` to `Set`), with the satisfaction correspondence for sentences (and valuation-indexed correspondence on bounded formulas).

Include the sort-partition, nonemptiness, sort-closure, and `Set`-extensionality axioms (every element satisfies `Num x ↔ ¬ Set x`, constants/functions of `L` land in `Num` on `Num`-inputs, `Set` elements agree on `Num` elements iff equal) and prove that from any one-sorted structure `A` satisfying those axioms one extracts an extensional `SecondOrder.Model {x // Num x}` (avoiding artificial restrictions on junk values of `Num`-functions at `Set`-inputs) agreeing with `A` on all translated formulas. Deduce two-sorted **Compactness** (`Theory.IsSatisfiable` of a theory iff every finite subtheory is satisfiable) and **downward Löwenheim–Skolem** directly from Mathlib's `FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable` and `FirstOrder.Language.exists_elementaryEmbedding_card_eq` (using finiteness of `L2`'s symbol signature).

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

Represent trees on any index type `α` cleanly via `List α` using Mathlib's `Descriptive.tree α` (`IsTree (T : Set (List α)) := T ∈ Descriptive.tree α`, downward closure under `List.IsPrefix`), `IsInfiniteTree T` adds `T.Infinite`, `IsFinitelyBranching T` requires finitely many children per node, `IsPath (f : ℕ → α) (T : Set (List α))` (`∀ n, List.ofFn (fun i : Fin n => f i) ∈ T`), and `encodeTree [Encodable α] T := Encodable.encode '' T`, with `Bool` and `ℕ` specializations (`IsBinaryTree`, `IsInfiniteBinaryTree`, `IsNatPath`, `encodeNatTree`).

Define `IsScottSet (S : Set (Set ℕ))`: `S` is a Turing ideal such that every infinite binary tree coded in `S` has a path coded in `S` [S, VIII.2; DM, 4.6.3]. Prove:

- every Scott set is a Turing ideal;
- `Set.univ` is a Scott set (`isScottSet_univ`).

*Needs:* 1.1; Mathlib `Encodable`, `Primcodable`, `List.IsPrefix`, `Descriptive.tree`.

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

Mathlib computability (`ComputablePred`, `TuringReducible`, `Encodable`) and ComputabilityTheory (§2.2, §3.1, §3.2).

---

## Layer 2: Internal arithmetic, coding, and WKL₀ in arbitrary models of RCA₀

This layer develops all internal arithmetic and finite coding inside an arbitrary `M ⊨ RCA0` [S, II.1–II.3], culminating in the statement of `WKL0`. All predicates and sets constructed in `M` must be built via Layer 0's `L₂`-definability combinators and discharged by `delta01CA` and `sigma0kInd 1`.

### 2.1 Elementary arithmetic in RCA₀

In an arbitrary `M ⊨ RCA₀`, prove the commutative ordered semiring with cancellation properties of `(N, +, ·, 0, 1, <)` from [S, II.2.1] (associativity, commutativity, distributivity, identity laws, strict total order, compatibility of `+` and `·` with `<`, cancellation for `+` and nonzero `·`, and bounded subtraction `m < n → ∃ k < n, m + k + 1 = n` plus predecessor `n ≠ 0 → ∃ m < n, m + 1 = n`). Deduce Euclidean division with quotient and remainder (`∀ a b, b ≠ 0 → ∃ q r, a = b · q + r ∧ r < b`, uniquely).

*Needs:* 0.2, 0.3.

### 2.2 Pairing and unique finite-set coding

In any `M ⊨ RCA₀`, define the quadratic pairing map `(i, j) := (i + j)² + i` as an `L₂`-term and prove its monotonicity (`i ≤ (i, j)` and `j ≤ (i, j)`) and injectivity (`(i, j) = (i', j') → i = i' ∧ j = j'`) [S, II.2.2].

Develop divisibility (`m ∣ n`) and relative primality (`m₁` prime relative to `m₂` when `m₁ ≠ 0 ∧ m₂ ≠ 0 ∧ ∀ n, m₂ ∣ m₁ · n → m₂ ∣ n`, requiring both arguments nonzero so `m₁ = 0` or `m₂ = 0` is excluded [S, II.2.3]), proving symmetry [S, II.2.3] and the existence of `m > 0` divisible by `1, …, k` such that `m(i + 1) + 1` and `m(j + 1) + 1` are pairwise relatively prime for `i < j < k` [S, II.2.4]. Define bounded sets (`∃ k ∀ i, i ∈ X → i < k`) and prove Gödel's finite-set coding theorem: every bounded set `X ∈ M.sets` has a unique least code `c = (k, (m, n))` satisfying `∀ i, i ∈ X ↔ i < k ∧ m(i + 1) + 1 ∣ n` (`existsUnique_codesFiniteSet`), and conversely every triple `k, m, n ∈ N` defines a bounded set `{i < k | m(i + 1) + 1 ∣ n}` in `M.sets` represented by `(k, (m, n))` (`L2.BetaMem`, `L2.RepresentsFiniteSet`, `L2.CodesFiniteSet`) [S, II.2.5; DM, 5.5.5–5.5.9].

*Needs:* 2.1.

### 2.3 Finite sequences and coded trees

In any `M ⊨ RCA₀`, define the `Σ⁰₀`-definable predicate `L2.IsSeqCode s l` (`Seq`, `N^{<N}`) of canonical Gödel-`β` codes of finite sequences: canonical finite-set codes of pairs `(i, j)` that are functional on `{0, …, l - 1}` (`L2.SeqAt s i j`, with unique sequence coding `existsUnique_seqCode`) [S, II.2.6]. Define concatenation `s ⌢ t`, single-element extension `s ⌢ ⟨n⟩` (`L2.ExtendsSeq`), strictly increasing sequences (`L2.IsIncSeq`), initial segment `s ⊆ t` (`L2.IsSeqPrefix`: `lh(s) ≤ lh(t) ∧ ∀ i < lh(s), s(i) = t(i)`), and verify that `L2.IsSeqCode`, `L2.SeqAt`, `L2.IsSeqPrefix`, and `s ⌢ ⟨n⟩ = t` are all `Σ⁰₀`-definable in `RCA₀` [S, II.2.6].

Define `2^{<N}` (`L2.IsBinarySeqCode`: `IsSeqCode s l ∧ ∀ i < l, SeqAt s i j → j < 2`), total coded sequences (`CodedSet.IsNatSeq`: total coded functions `N → N`), coded trees `T ⊆ Seq` (`CodedSet.IsNatTree`, downward closed under `⊆`), binary trees `T ⊆ 2^{<N}` (`CodedSet.IsBinaryTree` / `CodedSet.IsInfiniteBinaryTree`), infinite coded trees (`CodedSet.IsInfiniteNatTree`: `∀ k ∃ s ∈ T, lh(s) = k`, noting that equivalence with `∀ k ∃ s ∈ T, s > k` holds for binary or `g`-bounded trees via bounded pigeonhole, fails for infinitely branching trees even in `ℕ` such as `{⟨⟩} ∪ {⟨n⟩ : n ∈ ℕ}`, and for finitely branching trees holds in `ℕ` yet can fail in `RCA₀` without `BΣ⁰₂`), finitely branching coded trees (`CodedSet.IsFinitelyBranchingTree`), and infinite paths (`CodedSet.IsNatPath` / binary `CodedSet.IsPath`: `f : N → N` with `∀ m, f[m] ∈ T`, where `f[m] = ⟨f(0), …, f(m - 1)⟩`) [S, I.6.5, I.10.1, III.7.1].

*Needs:* 2.2.

### 2.4 Coded functions and primitive recursion

In any `M ⊨ RCA₀`, define Cartesian products `X × Y` (`Σ⁰₀`) and coded functions `f : X → Y` (`IsCodedFun`, `IsCodedFun2`) as functional graph sets `⊆ X × Y` (`[S, II.3.1]`), together with `k`-ary sequences `N^k`. Prove closure of `M.sets`-coded functions under:

- composition (`g ∘ f : X → Z` when `f` is coded on `X`, `g` is coded on `Y`, and `Set.MapsTo f X Y`, i.e., `∀ x ∈ X, f x ∈ Y`, since `IsCodedFun M X f` only constrains the graph on `X` [S, II.3.2]) and generalized composition;
- primitive recursion (`exists_primrec`: `h(0, n̄) = f(n̄)` and `h(m + 1, n̄) = g((h(m, n̄), m), n̄)` [S, II.3.4]), obtaining in particular total exponentiation `2^x` and factorial `k!`;
- unbounded minimization for total parameter-witnessed functions (`∀ n̄ ∃ m, f(m, n̄) = 1 → ∃ g, g(n̄) = μm (f(m, n̄) = 1)` [S, II.3.5]).

*Needs:* 2.3.

### 2.5 Induction equivalences, bounded Σ⁰₁ comprehension, and Kleene normal form

In any `M ⊨ RCA₀`, prove:

- strictly increasing enumeration `p_X : N → N` of any infinite set `X ∈ M.sets` [S, II.3.6];
- dichotomy for `Σ⁰₁` formulas `φ(n)`: either `{n | φ(n)}` is a finite set in `M.sets` or it is enumerated by a one-to-one function `f : N → N` in `M.sets` [S, II.3.7];
- **bounded `Σ⁰₁` comprehension** (`exists_bounded_sigma01_set`): for any `Σ⁰₁` formula `φ(i)` and any `n` (or any coded finite set `F`), `{i < n | φ(i)}` exists in `M.sets` [S, II.3.9; DM, 5.5.11];
- early `Σ⁰₁`-bounding lemma (bounding witnesses for a bounded matrix by `Σ⁰₁` induction on initial lengths) and closure of prenex `Σ⁰₁` under bounded universal quantifiers up to equivalence in `RCA₀` [S, Ex. II.3.14; DM, Thms. 6.1.2–6.1.3] (when adapting [DM, Thm. 6.1.3] for `BΠ⁰ₙ → BΣ⁰ₙ₊₁` to our non-surjective quadratic pairing `(y + u)² + y`, add an explicit pair-decoding guard `∃ y, u ≤ v, v = pair y u` in the universal matrix so non-pairs such as `v = 3` do not pass vacuously);
- **`Π⁰₁` induction** (`models_pi01Ind`), **`Σ⁰₁` minimization** (`exists_least_sigma01`), **`Π⁰₁` minimization**, and **`Σ⁰₁` bounding** (`BΣ⁰₁`, `models_sigma01Bound`) [S, Cor. II.3.10, Ex. II.3.14; DM, §§6.1.3, 6.1.5];
- **formalized Kleene normal form theorem**: for any `Σ⁰₁` formula `φ(X)` there is a `Σ⁰₀` formula `θ(s)` such that `RCA₀ ⊨ ∀ X, φ(X) ↔ ∃ m, θ(X[m])` [S, II.2.7].

**Checks.**
- `RCA₀` proves `Σ⁰₁` induction, `Π⁰₁` induction, `Σ⁰₁` minimization, `Π⁰₁` minimization, and `Σ⁰₁` bounding (`BΣ⁰₁`), whereas `Σ⁰₂` bounding (`BΣ⁰₂`) and `Σ⁰₂` induction (`IΣ⁰₂`) are not consequences of `RCA₀` (in fact they are independent even of `WKL₀`).

*Needs:* 2.4.

### 2.6 The formal system WKL₀

Express Weak König's Lemma as a single `L₂`-sentence `WKL` using the polymorphic `Σ⁰₀`-definable (`IsSigma00`) sequence and tree predicates `L2.betaMemFormula`..`L2.isSeqPrefixFormula` of `2.3`: every infinite subtree `T ⊆ 2^{<N}` has an infinite path `f : N → {0, 1}` [S, I.10.1; DM, 5.6.13]. Prove `Model.satisfies_WKL`, define `WKL₀ := RCA₀ ∪ {WKL}` (`WKL0`) (so every model of `WKL₀` satisfies `RCA₀` and `ModelsWKL`), and prove `models_WKL0_of_models_ACA0`. Prove that `ACA₀ ⊨ WKL₀` [S, I.10.2; DM, 5.6.14(1)] by constructing the leftmost infinite path (`{s ∈ T | ∀ k ≥ lh(s), ∃ t ∈ T, lh(t) = k ∧ s ⊆ t}` exists by arithmetical comprehension, and primitive recursion selects the least `0`/`1` extension at each step).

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

- **Definability bridge:** prove the explicit finite computation trace lemma translating `(Code.eval Y.oracle c n).Dom` to a `Σ⁰₁` formula of `L₂` with parameter `Y` (via an existential finite computation trace with bounded local checks including oracle replies to `Y`), and conversely evaluating bounded `L₂` formulas relative to `Y`—valid for any `S` containing `Y` before assuming ideal closure (since `ComputabilityTheory §3.2` puts computable oracle matrices at level `0`, so Post's theorem alone does not supply this syntactic bridge). Deduce that for any `X, Y : Set ℕ` and any `S` containing `Y`, `X` is c.e. in `Y` (`∃ c : TauCeti.Oracle.Single.Code, ∀ n, n ∈ X ↔ (Code.eval Y.oracle c n).Dom`, i.e., `TauCeti.ArithmeticalHierarchy.IsSigma Y 1 (· ∈ X)`) if and only if `X` is definable in `omegaModel S` by a `Σ⁰₁` formula with parameter `Y` [S, II.1.6], and `X ≤_T Y` (`TuringReducible X.oracle Y.oracle`) if and only if `X` is `Δ⁰₁`-definable in `omegaModel S` with parameter `Y` (using `ComputabilityTheory` `L0.2`, `L1.1`, and `L3.2` Post's theorem `isSigma_succ_iff_exists_recursiveIn_domain` / `isDelta_succ_mem_iff_turingReducible_iterate_jump`).
- **`ω`-models of `RCA₀`:** `omegaModel S ⊨ RCA₀ ↔ IsTuringIdeal S`, and `recModel` (`REC`) is the unique minimum ω-model of `RCA₀` [S, II.1.7–II.1.8, VIII.1.4; DM, 5.5.3].
- **`ω`-models of `WKL₀`:** `omegaModel S ⊨ WKL₀ ↔ IsScottSet S` (identifying coded binary trees in `omegaModel S` with `Set (List Bool)` via `2.3` and `1.2`) [DM, Def. 4.6.3, §5.6.2].
- **`ω`-models of `ACA₀`:** `omegaModel S ⊨ ACA₀ ↔ IsJumpIdeal S`, and `ARITH` is the unique minimum ω-model of `ACA₀` [S, VIII.1.11; DM, 5.6.3–5.6.4].

*Needs:* 0.3, 1.1, 1.2, 1.3, 2.3, 2.6; ComputabilityTheory §0.2, §1.1, and §3.2.

### 3.2 Kleene's tree, basis theorems, PA degrees, and low Scott sets

Develop the computability-theoretic tree and basis results needed for semantic separations and cone avoidance:

- **Relativized Kleene's tree:** for any oracle `X : Set ℕ`, construct an infinite `X`-computable binary tree `T ⊆ List Bool` with no `X`-computable infinite path (`exists_infinite_binaryTree_no_computable_path`) [S, I.8.8, VIII.2.15; DM, 2.8.15], for `X = ∅` from `ComputabilityTheory` `L5.1`'s computably inseparable c.e. sets (`TauCeti.diagonalFiber`), and for general `X` via the tree of 2-valued `X`-DNC functions (or relativized inseparable `X`-c.e. sets `{c : TauCeti.Oracle.Single.Code | Code.eval X.oracle c c.encodeCode = Part.some b}`, [DM, 2.8.14]).
- **Relativized Low Basis Theorem (Jockusch–Soare):** for any `X : Set ℕ` and any `X`-computable infinite binary tree `T ⊆ List Bool`, there is an infinite path `f ∈ [T]` whose coded set `Y` satisfies `(Y.join X).jump ≤_T X.jump` (in particular, for `X = ∅`, `Y.Low`) [S, VIII.2.16; DM, 2.8.18].
- **Relativized Simultaneous Cone Avoidance Basis Theorem:** for any `X : Set ℕ` and countable family `C : ℕ → Set ℕ` with `∀ n, ¬ TuringReducible (C n).oracle X.oracle`, every `X`-computable infinite binary tree `T ⊆ List Bool` has an infinite path `f ∈ [T]` with `∀ n, ¬ TuringReducible (C n).oracle ((pathSet f).join X).oracle` (`cone_avoidance_basis_theorem`) [S, Thm. VIII.2.24; cf. DM, Thm. 2.8.23] (using a Scott set containing `X`, `T`, and a path `Y` while omitting every `C n`; `[DM, Thm. 2.8.23]` treats a single cone while `[DM, Def. 2.8.24]` defines PA degree).
- **PA degrees, 2-valued DNC functions, and Scott sets:** define `IsPAOver P X` (`P` computes a path through every infinite `X`-computable binary tree) and 2-valued `X`-DNC functions `IsDNC2 X f`, prove `isPAOver_iff_exists_computableIn_DNC2` and the equivalences to extending 2-valued partial `X`-computable functions and uniformly selecting a true `Π⁰₁(X)` disjunct [DM, Prop. 2.8.14, Thm. 2.8.25], and deduce the characterization of Scott sets via `2`-valued DNC functions / PA degrees relative to members of `S` [DM, 2.8.14, 4.6.3].
- **Low Scott set construction:** by iterating and dovetailing the relativized low basis theorem (`[DM, 4.6.13, 5.6.14(3)]`), construct a Scott set `S` (hence `omegaModel S ⊨ WKL0`) such that every `X ∈ S` is low (`X.Low`) [S, VIII.2.18; DM, 5.6.14(3)].

**Checks.**
- For `f : ℕ → Bool`, `ComputableIn {P.oracle} f ↔ TuringReducible (pathSet f).oracle P.oracle` follows directly from `TauCeti.ArithmeticalHierarchy.isSigma_zero_mem_iff_turingReducible`.

*Needs:* 1.2; ComputabilityTheory §0.1, §0.2, §1.1, §3.1, §3.2, and §5.1.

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
  2. **bounded König's lemma** (`models_WKL0_iff_boundedKonig`): every infinite tree `T ⊆ Seq` bounded by a function `g : N → N` (`∀ σ ∈ T, ∀ m < lh(σ), σ(m) < g(m)`) has a path;
  3. **`Σ⁰₁` separation** (`models_WKL0_iff_sigma01Sep`): for any `Σ⁰₁` formulas `φ₀(n), φ₁(n)` (with parameters, not mentioning `X` freely) satisfying `¬∃ n, φ₀(n) ∧ φ₁(n)`, there exists `X` such that `∀ n, (φ₀(n) → n ∈ X) ∧ (φ₁(n) → n ∉ X)`;
  4. **separation of disjoint injective ranges**: for any one-to-one functions `f, g : N → N` with `∀ m n, f(m) ≠ g(n)`, there exists `X` such that `∀ m, f(m) ∈ X ∧ g(m) ∉ X`.
- **`ACA₀` normal forms:** the following are pairwise equivalent over `RCA₀` [S, III.1.3; DM, Thm. 5.6.2, Thm. 5.7.2]:
  1. `ACA0` (arithmetical comprehension);
  2. **`Σ⁰₁` comprehension** (`models_ACA0_iff_sigma01CA`, `sigma0kCA 1`);
  3. **range of every function** (`∀ f : N → N, ∃ X ∀ n, n ∈ X ↔ ∃ m, f(m) = n`);
  4. **range of every injective function** (`models_ACA0_iff_range`: `∀ f : N → N, injective f → ∃ X ∀ n, n ∈ X ↔ ∃ m, f(m) = n`).

**Checks.**
- Whereas `Σ⁰₁` separation is equivalent to `WKL₀` over `RCA₀`, its dual `Π⁰₁` separation (`¬∃ n, φ₀(n) ∧ φ₁(n) → ∃ X ∀ n, (φ₀(n) → n ∈ X) ∧ (φ₁(n) → n ∉ X)` for `Π⁰₁` formulas `φ₀, φ₁`) is already provable in `RCA₀` [S, Exercise IV.4.8].
- `ACA₀` proves `∀ X, X'` exists, and every ω-model of `ACA₀` is closed under all finite jumps `X⁽ⁿ⁾`, yet `ACA₀` does not prove `∀ X ∀ n, X⁽ⁿ⁾` exists (`ACA₀'`): in a nonstandard model `M` of `PA` whose sets are those arithmetically definable over `M`, `M ⊨ ACA₀` holds while `∅⁽ⁿ⁾` cannot exist in `M` for nonstandard `n ∈ |M|` [DM, 5.6.6].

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

In any `M ⊨ RCA₀`, package a **coded real number** (`CodedReal M`) as a function `x : N → ℚ` (`⟨q_k : k ∈ N⟩`) satisfying the fast-Cauchy modulus `∀ k i, |q_k - q_{k+i}| ≤ 2⁻ᵏ` (using `L2.IsPowTwo`) [S, II.4.3–II.4.4]. Define real equivalence `x =_ℝ y ↔ ∀ k, |q_k - q'_k| ≤ 2⁻ᵏ⁺¹` (`CodedReal.Eq`, `Π⁰₁`), order `x ≤_ℝ y ↔ ∀ k, q_k ≤ q'_k + 2⁻ᵏ⁺¹` (`LE` / `CodedReal.Le`, `Π⁰₁`), strict order `x <_ℝ y ↔ ¬(y ≤_ℝ x)` (`LT` / `CodedReal.Lt`, `Σ⁰₁`), distance bound `|x - y|_ℝ ≤ 1 / p` (`CodedReal.DistLeInv`), embedding `ℚ ↪ ℝ` via constant sequences, addition `⟨q_{k+1} + q'_{k+1}⟩`, negation `⟨-q_k⟩`, multiplication `⟨q_{n+k} · q'_{n+k}⟩` (with `n` least such that `2ⁿ ≥ |q₀| + |q'₀| + 2`), and multiplicative inverses of nonzero reals [S, II.4.4].

Prove that `=_ℝ` is an equivalence relation respected by `<_ℝ` and the field operations, and that `(ℝ, +, -, ·, 0, 1, <_ℝ, =_ℝ)` satisfies all axioms of an **Archimedean ordered field** in `M ⊨ RCA₀` [S, II.4.5].

**Checks.**
- Real equality `=_ℝ` is an equivalence relation on Cauchy sequences, not literal equality of sets in `M.sets` [S, II.4.4, Remark]; selecting canonical representatives or quotienting would exceed `L₂` or require stronger choice axioms.
- `x ≤_ℝ y` and `x =_ℝ y` are `Π⁰₁`, while `x <_ℝ y` and `x ≠_ℝ 0` are `Σ⁰₁` [S, II.4.4].

*Needs:* 2.5, 4.1.

### 4.3 Sequences of reals, Specker counterexample, and nested interval completeness

In any `M ⊨ RCA₀`, package **coded sequences of real numbers** `xs : CodedRealSeq M` as coded functions `N × N → ℚ` whose `n`-th slice `xs.nth n : CodedReal M` is coded via `L2.pair n (L2.pair k q)` for every `n : N` [S, II.4.6], together with boundedness, monotonicity, Cauchyness, coded strictly increasing subsequences, least upper bounds, and sequential convergence `xs.ConvergesTo x` (`∀ p : N, L2.lt L2.zero p → ∃ n : N, ∀ i : N, (xs.nth (L2.add n i)).DistLeInv x p`, i.e., `|x_{n+i} - x| ≤ 1 / p`). Prove:

- **Basic `RCA₀` sequence properties:** every convergent sequence is Cauchy and bounded; subsequences of a convergent sequence converge to the same limit;
- **Nested interval completeness:** for sequences `as`, `bs` in `ℝ` with `a_n ≤ a_{n+1} ≤ b_{n+1} ≤ b_n` and `lim_n |a_n - b_n| = 0`, there exists `x : CodedReal M` with `as.ConvergesTo x` and `bs.ConvergesTo x` [S, II.4.8];
- **Uncountability of `ℝ`:** for every `xs : CodedRealSeq M` there exists `y : CodedReal M` with `∀ n, ¬ (xs.nth n).Eq y` [S, II.4.9];
- **Specker counterexample in `REC`:** using a computable injection `f : ℕ → ℕ` with noncomputable range (e.g., enumerating `∅'`), construct a bounded monotone increasing computable sequence `c_n = ∑_{i ≤ n} 2^{-(f(i) + 1)}` (bounded by `1`, `L2.realOneSet`) whose supremum is not computable, proving that `recModel` does not satisfy sequential completeness of bounded monotone sequences (`RCA₀ ⊭ MCT`) [S, II.4.7].

*Needs:* 1.1, 3.1, 4.2; ComputabilityTheory §1.2, §3.1.

### 4.4 Coded open/closed sets and continuous functions in RCA₀

Inside any `M ⊨ RCA₀`, formalize coded topological and analytic carriers on `ℝ` and `[0, 1]` [S, II.5.6, II.6.1–II.6.5; DM, §10.3]:

- **Coded open and closed sets:** coded open sets `U ⊆ ℝ` as sequences of rational open intervals `(a_n, b_n)` (`x ∈ U` is `Σ⁰₁` via `∃ n, a_n <_ℝ x ∧ x <_ℝ b_n`), coded closed sets as complements of coded open sets (`Π⁰₁`), and coded open coverings of closed intervals `[a, b]` (proving equivalence over `RCA₀` between rational-endpoint and real-endpoint interval coverings `(c_i, d_i)` [S, IV.1.1]);
- **Coded continuous functions `f : [0, 1] → ℝ` (and `ℝ → ℝ`):** via coded rational approximation sets `Φ ⊆ N × ℚ × ℚ⁺ × ℚ × ℚ⁺`, writing `(a, r) Φ (b, s)` for `∃ n, (n, a, r, b, s) ∈ Φ` (intuitively `f(B_r(a)) ⊆ B̄_s(b)`), obeying the three conditions of [S, Def. II.6.1; DM, Def. 10.3.3]:
  1. consistency: `(a, r) Φ (b, s) ∧ (a, r) Φ (b', s') → |b - b'| ≤ s + s'`;
  2. domain refinement: `(a, r) Φ (b, s) ∧ |a' - a| + r' < r → (a', r') Φ (b, s)`;
  3. codomain enlargement: `(a, r) Φ (b, s) ∧ |b - b'| + s < s' → (a, r) Φ (b', s')`.
  A real `x` belongs to `dom(Φ)` iff `∀ ε > 0, ∃ (a, r) Φ (b, s), |x - a| < r ∧ s < ε` (uniquely determining `f(x)` as the real `y` with `|y - b| ≤ s` for every `(a, r) Φ (b, s)` satisfying `|x - a| < r`); a coded continuous function `f : [0, 1] → ℝ` (respectively `ℝ → ℝ`) is required to be totally defined on `[0, 1]` (respectively `ℝ`);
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
- `ComputablePred`, `REPred`, `ManyOneReducible`, `OneOneReducible`, `RecursiveIn`, `ComputableIn`, `TuringReducible`, `TuringEquivalent`, `Encodable`, `Primcodable`, `List.IsPrefix`, `Descriptive.tree` (`Mathlib/Computability/`, `Mathlib/Logic/Encodable/`, `Mathlib/Data/List/Infix.lean`, `Mathlib/SetTheory/Descriptive/Tree.lean`).

### From Tau Ceti (`ComputabilityTheory`)

- `Set.oracle`, `Set.turingReducible_empty_iff`, `Set.oracle_compl_turingEquivalent` (`TauCeti/Computability/TuringDegree.lean`).
- `Set.join`, `Set.mem_join`, `Set.turingReducible_join_left`, `Set.turingReducible_join_right`, `Set.join_turingReducible`, `Set.join_turingReducible_iff` (`TauCeti/Computability/Join.lean`).
- `Set.jump`, `Set.mem_jump`, `Set.turingReducible_jump`, `Set.not_jump_turingReducible`, `Set.turingReducible_jump_jump`, `Set.oneOneReducible_jump_of_recursiveIn` (`TauCeti/Computability/Jump/Basic.lean`, `Jump/Iterate.lean`).
- `Set.Low`, `Set.low_iff_jump_turingReducible`, `Set.Low.of_turingReducible`, `Set.Low.not_jump_empty_turingReducible`, `Set.not_low_jump` (`TauCeti/Computability/Jump/Low.lean`).
- `TauCeti.ArithmeticalHierarchy.IsSigma`, `IsPi`, `IsDelta`, `NormalFormCode`, `isSigma_zero_mem_iff_turingReducible`, `isSigma_succ_iff_exists_recursiveIn_domain`, `isDelta_succ_mem_iff_turingReducible_iterate_jump`, `not_isPi_succ_iterate_jump`, `isClass_iff_exists_normalFormCode` (`TauCeti/Computability/Hierarchy/Basic.lean`, `Hierarchy/Post.lean`, `Hierarchy/NormalForm/Basic.lean`).
- `Set.ComputablyInseparable`, `TauCeti.diagonalFiber`, `TauCeti.computablyInseparable_diagonalFiber`, `TauCeti.exists_computablyInseparable_rePred` (`TauCeti/Computability/Inseparable.lean`).
- `TauCeti.Oracle.Single.Code`, `eval`, `evaln`, `evalStage`, `setAnswers`, `evaln_eq_some_of_eqOn` (`TauCeti/Computability/SingleOracle/`).

## References

- **[S]** S. G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed., Perspectives in Logic, Cambridge University Press, 2009. Material in scope covers Chapters I.2–3, I.6–10, II.1–6, III.1, III.7, IV.1, IV.4, and VIII.1–2.
- **[DM]** D. D. Dzhafarov and C. Mummert, *Reverse Mathematics: Problems, Reductions, and Proofs*, Theory and Applications of Computability, Springer, 2022. Material in scope covers Chapters 2.8, 4.6, 5.1–5.7, 6.1, and 10.1–10.3.
- Independent external Lean 4 prior art (not dependencies): `FormalizedFormalLogic/Foundation` (`FirstOrder.Arithmetic`, `SecondOrder`) and `Mathias-Stout/Many-sorted-model-theory`.
