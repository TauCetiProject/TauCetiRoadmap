# Roadmap: Interpretations and interpretability of first-order theories

**Summary.** A theory can describe objects by tuples, identify several descriptions of the same
object and give formulas for the operations and relations on these objects. When do these
instructions produce a model of a second theory in *every* model of the first? For example, every
set with at least two elements interprets a set with at least four elements by taking ordered
pairs. The reverse interpretation uses the original set. On a two-element host, using the original
elements with their original equality cannot produce four distinct elements.

Build the theory of uniform, finite-dimensional interpretations on definable quotients, both
without parameters and with a definable set of admissible parameters. Prove truth and consequence
transfer, composition and the interpretability preorders. Recover a cut-free proof from finitely
many host axioms for each transferred consequence.

When do two interpretations undo one another? Require one parameter-free formula on each side
that defines an isomorphism from the round trip to the original model in every host. This is
bi-interpretability. Even recovery on the target side alone makes the corresponding translation
reflect consequence. Prove that the two pure equality theories above are mutually interpretable
but admit no parameter-free bi-interpretation, regardless of the codes used.

Two changes in the order of quantifiers matter. For a target with
**finitely many symbols and finitely many axioms**, if every host model admits some such
presentation of a target model, a single code works in all host models. This holds separately
without parameters and with parameters. In contrast, having a uniform interpretation for each
finite fragment need not give one for the whole target. Already in pure equality, the theory of
sets of size at least two locally interprets the theory of infinite sets but cannot interpret it
globally, even with parameters.

Mathlib's first-order model theory supplies syntax, semantics and compactness.
LogicAndDefinabilityInNumberTheory supplies interpretations of specified structures and their
composition. SequentCalculusAndCutElimination converts semantic consequences to derivations. Layer
0 relates codes to structures, Layer 1 translates formulas, Layer 2 passes to theories and Layer 3
composes witnesses. Layers 4 and 5 treat uniformity across models and variation across finite
fragments, respectively. Layer 6 compares interpretations by uniform definable isomorphisms,
proves the laws of bi-interpretability and separates it from mutual interpretability.

## Conventions

- Work in classical one-sorted first-order logic with logical equality and **nonempty** models. A
  theory is a set of sentences in a specified language. It need not be deductively closed,
  consistent, complete or effectively presented. Allow arbitrary sets of finitary function and
  relation symbols, including arity zero. “Finite signature” means finitely many symbols in total.
  “Finite theory” means a finite set of axioms, with no implicit restriction on the signature.
- Write $U,V,W$ for theories in languages $L,K,H$. In $U \triangleright V$ the **host** is on the
  left. A code $I$ sends $K$-formulas to $L$-formulas, and a model of $U$ with admissible
  parameters produces a model of $V$. Thus this corresponds to an arrow $V\to U$ in [FV, §2.2].
  The unqualified relation has **no parameters**.
- Each code uses one domain of tuples of a fixed positive finite length. Equality can be a
  nontrivial equivalence on the domain. A *direct* interpretation has dimension one, the whole
  carrier as domain and actual equality, in every host model at every admissible tuple [FV, §2.2].
  Keep the three restrictions distinguishable. A full tuple power of dimension two with coordinate
  equality is not direct.
- Parameter slots are ordered and may repeat values. The guard is one host formula in those slots.
  Each host model must have an admissible tuple and **every** admissible tuple must work
  [FV, §2.5]. Different tuples can produce nonisomorphic target models. With zero slots the guard
  must hold in all host models and can be replaced there by truth. The code is chosen before any
  host model or parameter values.
- Use Mathlib's `FirstOrder.Language`, `Term`, `BoundedFormula`, `Formula`, `Sentence`, `Theory`,
  `Structure`, `Theory.ModelType` and semantic consequence $\models$. Keep the languages' symbol
  universes independent. A test on bundled models in the canonical universe must be accompanied by
  the arbitrary-universe theorem in §2.1. A chosen target structure can have a different universe
  from the host. Apply the corresponding test of §6.1 to comparisons.

## Layer 0: Codes and their realizations

### 0.1 Formula data and coordinates

Define a code (`Code`) of dimension $d>0$ with $k$ parameter slots. In addition to the guard
$A(p)$ its data are formulas

$$
 D(p,x),\qquad E(p,x,y),\qquad R_I(p,x_1,\ldots,x_n),\qquad
 G_f(p,x_1,\ldots,x_n,y)
$$

for every $n$-ary relation $R$ and function $f$ of $K$. Every object variable here occupies a
block of $d$ distinct slots. The output of a function has a separate block. A constant uses its
graph with no inputs. A nullary relation has just the parameter slots. See [DM, §2.4] for the code
convention.

Prove that two codes of the same dimensions and languages coincide when their guard, domain,
kernel and all symbol formulas coincide. Index the slots by the disjoint sum of the parameter
slots and the argument index times `Fin d` (`Slots`). Give the evaluation and reindexing lemmas
for `fill`, including noninjective renaming and the zero-slot cases. Prove that reindexing
commutes with identity and composition, preserves realization under the corresponding change of
assignment and allows the addition of unused parameters. Record inverse laws for packing and
unpacking a finite sequence of blocks.

*Needs:* Mathlib `FirstOrder.Language.Formula.relabel`, `Formula.realize_relabel`, `finProdFinEquiv` and `Fin.append`.

**Checks.** Naming one parameter twice has the same effect as identifying the two slots in all the
formulas. A nullary relation has no output block.

### 0.2 Validity and the induced structure

Fix an $L$-structure $M$ and a tuple $p$, independently of the guard. Write $D_p$ for the subset
of $M^d$ defined by $D$. Evaluate the four kinds of formulas as `Code.domain`, `Code.kernel`,
`Code.holds` and `Code.mapsTo`. Require exactly the following for `Code.ValidAt`.

- $D_p$ is nonempty and $E_p$ is an equivalence on $D_p$.
- Each relation and graph is invariant under replacement by equivalent representatives in all
  slots, including the output slot.
- For every function and tuple of legal inputs there is a legal output, unique modulo $E_p$.
  Values of the defining formulas outside legal blocks impose no conditions.

For a supplied map $\pi:D_p\to N$ to a $K$-structure, say that the code *presents* $N$ by $\pi$
(`Code.Presents`) when $\pi$ is onto, its kernel is exactly $E_p$, and the pullbacks of each
relation and function graph agree with the given formulas on legal tuples. The projection
equations, their translation lemmas and their composition make sense even for empty carriers. They
do not include the guard. Prove validity iff there exists such a presentation with **nonempty**
$N$ in the host universe (`Code.validAt_iff`). Construct the canonical one on $D_p/E_p$ using the
invariant-graph quotient. Conversely lift inputs along $\pi$ and use the corresponding operation
of $N$. Prove that two presentations are related by a unique structure isomorphism intertwining
their projections (`Code.unique_iso`). Transport a presentation along an isomorphism. Deduce that
any two presented structures at the same tuple satisfy exactly the same sentences. See
[DM, Definitions 9–11 and Proposition 1] for admissibility.

*Needs:* §0.1; LogicAndDefinabilityInNumberTheory §0.1; Mathlib `Setoid`, `Quotient`, `FirstOrder.Language.Equiv`.

**Checks.** On a two-point domain with universal equivalence, the constant graph containing both
points is valid. With actual equality it violates uniqueness. With universal equivalence, a graph
containing just one point violates invariance.

### 0.3 Comparison with interpretations of structures

Turn a proof of `Code.Presents` into the existing interpretation of $N$ in $M$ with dimension $d$,
parameter list $p$ in order, the same domain and the same projection. For the canonical quotient
use `Interpretation.ofDefinableGraphs`. Intersect the raw kernel and symbol formulas with the
domain conditions on **all** their blocks before asserting definability of the pullbacks. Prove
compatibility with `Interpretation.mapEquiv`.

Prove the converse for a specified structure interpretation of **positive** dimension. Choose
formulas for its domain, kernel and symbol pullbacks over the set of entries of its parameter
list. Turn named constants into slots using `Set.definable_iff_exists_formula_sum` and a choice of
one occurrence of each entry. This gives a code with true guard which presents that structure at
**this tuple in this model**. Recover the given parameter list, domain and map after transport.
When the target universe differs, transfer satisfaction of its theory to the canonical quotient
using §0.2. Prove the zero-parameter specialization. No formula choice in this direction is
required to work uniformly across models.

*Needs:* §0.2; LogicAndDefinabilityInNumberTheory §0.1; Mathlib `Set.Definable` and `Set.definable_iff_exists_formula_sum`.

**Checks.** An interpretation with parameter list $[a,a]$ recovers two slots evaluated at $a$. The
parameter-free case recovers formulas of the original language.

## Layer 1: Translation before choosing a model

### 1.1 Terms as graphs

Construct $T_t(p,x,y)$ uniformly from the code and a $K$-term $t$ in variables indexed by
$\alpha$. Use `Code.termAt` for a choice of slot names and `Code.termGraph` for the canonical
slots. Here $x$ assigns one block per variable. Require $D(p,y)$. For a variable use $E(p,x_i,y)$.
For $f(t_1,\ldots,t_n)$ existentially bind one block for each immediate subterm, conjoin their
term graphs and apply $G_f$ to those blocks and $y$. Give the equations for both constructors and
for constants.

Prove `Code.realize_termGraph` by term induction. For a presentation by $\pi$ and legal input
blocks, $T_t$ holds exactly for legal outputs $y$ with $\pi(y)=t^N(\pi x)$. In particular outputs
exist, are unique modulo the kernel and are invariant under changing any representative. Use
surjectivity at the application step. The formula itself cannot depend on the presentation.
Compare [DM, §2.7].

*Needs:* §0.2; Mathlib `Term.realize`, `Formula.iInf`, `Formula.iExs` and their realization lemmas.

**Checks.** The variable graph contains the whole equivalence class of the input. The graph of a
nullary function tests the output without demanding any input.

### 1.2 Formulas and the uniform truth lemma

Translate native bounded formulas with arbitrary free-variable index and $n$ bound positions in
scope (`Code.boundedAt`). Assign a block to each free and bound position. Existentially bind
outputs of the term graphs at atoms, testing $E$ for equality and $R_I$ for relations. Commute
with falsity and implication. Translate the universal binder by

$$
 (\forall z\,\varphi)^I(p,x) =
 \forall y\,\bigl(D(p,y)\to\varphi^I(p,x,y)\bigr),
$$

where $y$ is a fresh block at the last bound position. Derive the existential clause with
conjunction. Prove by induction, for any presentation and all legal assignments, including those
for the bound positions,

$$
 M\models\varphi^I(p,x)\quad\Longleftrightarrow\quad N\models\varphi(\pi x).
$$

Use lifting along $\pi$ in the quantifier step of `Code.realize_boundedAt`. Specialize
`Code.formulaAt` to canonical free slots (`Code.translate`) and to just parameter slots
(`Code.sentence`), with `Code.realize_translate` and `Code.realize_sentence`. Prove independence
of representatives, preservation of the derived Boolean operations and agreement under renaming.
For simultaneous substitution of terms, prove that evaluating the translated substitution agrees
with evaluating the translation under any legal representatives of the substituted term values.
State these laws on legal assignments, with no restriction that the variable index be finite. This
is the native-syntax version of the translation in [DM, §2.7] and reduction in
[DM, §2.8, Theorem 1].

*Needs:* §1.1; Mathlib `BoundedFormula.Realize`, `Formula.iAlls`, `Formula.realize_iAlls`, `Term.subst`, `BoundedFormula.subst` and their realization lemmas.

**Checks.** On a two-element host with singleton legal domain and actual equality on it, the
translation of “there are at least two elements” is false. With full domain and universal kernel
it is also false. These test relativization and equality separately.

### 1.3 Agreement with structure-level translation

For the interpretation from §0.3 specialize `Code.translate` at the recorded parameters. Prove
agreement on all legal assignments with **any** translation satisfying the conclusion of
`Interpretation.exists_formula`, by comparing both sides with truth in the presented structure.
Give the corresponding term-graph comparison, the sentence comparison and the parameter-free
versions. Include the conversion between the filled slots and `Interpretation.repTuple`. Agreement
is semantic on representatives.

*Needs:* §0.3, §1.2; LogicAndDefinabilityInNumberTheory §0.2.

## Layer 2: Interpreting a theory

### 2.1 First-order obligations and witnesses

Let $I(M,p)\models V$ (`Code.Gives`) mean there is a presentation at $p$ of a model of $V$ in the
host universe. Prove equivalence to validity plus the truth of $\sigma^I(p)$ for every
$\sigma\in V$ (`Code.gives_iff`). Define $I$ to **work** from host $U$ to target $V$
(`Code.Works`) if

$$
 \forall M\models U,\quad
 (\exists p\, A(p))\ \land\
 \forall p\,\bigl(A(p)\to I(M,p)\models V\bigr).
$$

Construct a set $C_I(p)$ of host formulas, independent of the model and its universe, expressing
the validity tests of §0.2 [DM, Definitions 9–11]. Guard every block quantifier by membership in
$D$. Use one formula each for nonemptiness and the equivalence laws, a congruence formula per
relation and congruence, totality and uniqueness formulas per function. Prove realization iff
validity and finiteness for a finite target signature (`Code.exists_conditions`). Write $[A]\psi$
for $\forall p\,(A(p)\to\psi(p))$ (`Code.close`) and use `Code.conclusion` for $[A]\sigma^I$.

Collect the following host sentences as `Code.obligations`. Prove that $I$ works iff $U$ entails
each one (`Code.works_iff_entails`).

- $\exists p\,A(p)$.
- $[A]\chi$ for every $\chi\in C_I$.
- $[A]\sigma^I$ for every $\sigma\in V$.

This is also the criterion that $I$ works for the empty theory in the **same** target language and
that the translated axioms hold (`Code.works_iff`). Use the sentence criterion to pass from the
canonical bundled-model universe to every host universe (`Code.on_model`). Package dimension, code
and the proof that it works as `Witness`, indexed by the parameter count. Prove the introduction
and projection lemmas, including extraction of a target model from a host model and any admissible
tuple.

*Needs:* §1.2; Mathlib `Theory.models_sentence_iff`, `Theory.ModelsBoundedFormula.realize_sentence` and `Theory.model_iff`.

**Checks.** A false guard fails for any satisfiable host. In pure equality take two parameter
slots, true guard, actual equality and $D(p,x)$ given by $p_0=p_1$. Every nonempty host has a
successful pair for the empty target theory. The code fails on any two-element host, since unequal
parameters give an empty domain. Replacing the guard by $p_0=p_1$ repairs it.

### 2.2 Consequences, changes of theory and complete hosts

If $I$ works and $V\models\sigma$, prove $U\models[A]\sigma^I$ using a presentation and §1.2
(`Code.transfer`). Thus a satisfiable host yields a satisfiable target (`Code.satisfiable`,
[F, Proposition 1.1]). Show that strengthening the host and weakening the target preserve the same
code whenever $U'$ entails all axioms of $U$ and $V$ entails all axioms of $V'$ (`Code.mono`).
Deduce invariance under replacing either set of axioms by an equivalent one. For a fixed code
working for the empty target theory, the set of sentences whose guarded translations follow from
$U$ is consequence-closed in $K$.

For complete $U$ and any fixed $M\models U$, prove that checking guard existence and the universal
implication of §2.1 in $M$ suffices, with **all** admissible tuples and all target axioms. Apply
completeness of the theory to each host obligation separately. No finiteness assumption is needed
for `Code.works_iff_of_complete`. With $k=0$ the test reduces to the guard and a single
presentation of a model of $V$ in $M$.

*Needs:* §2.1; Mathlib `Theory.IsSatisfiable`, `Theory.Model.isSatisfiable` and `Theory.IsComplete.realize_sentence_iff`.

**Checks.** For inconsistent $U$, every code works. For satisfiable $U$ no code works for a target
containing falsity. If a nonempty admissible set contains tuples producing different models, a
guarded negation need not be the negation of the guarded sentence. Take the empty theory in a
language with one nullary predicate $P$. On a two-element host use the full one-dimensional
domain, actual equality, two parameters and true guard. Interpret $P$ by $p_0=p_1$. Both $[A]P^I$
and $[A](\neg P)^I$ are false.

### 2.3 Consequences as cut-free derivations

For every working $I$ and $V\models\sigma$, produce a finite $\Delta\subseteq U$ and a
cut-rank-zero derivation of $\Delta\Rightarrow[A]\sigma^I$ in the existing sequent calculus
(`Code.transfer_lk`). Conversely recover the sentence obligations of §2.1 from such derivations
for the guard-existence sentence, validity sentences and translated axioms. This gives an
equivalent derivability criterion (`Code.works_iff_lk`), with a possibly different finite set of
premises for each obligation. Apply completeness for theories and its reverse implication. The
result is existence of derivations in the external metatheory.

*Needs:* §2.2; SequentCalculusAndCutElimination §2.4.

## Layer 3: Composition and comparison of theories

### 3.1 Identity and composite codes

Define the parameter-free `Code.identity` by the full one-dimensional domain, actual equality, the
original relations and the graphs of the original functions. Show that it works for every theory
and is direct (`Code.identity_works`), presents each model by evaluation at coordinate zero and
preserves the truth of every formula.

Let $I$ read $K$ in $L$ with dimension $d$ and $k$ parameters, and $J$ read $H$ in $K$ with
dimension $e$ and $\ell$ parameters. Construct `Code.comp` purely on formulas, using dimension
$e d$ and $k+\ell d$ parameter slots. The parameter order and guard are given by

$$
 (p,q_1,\ldots,q_\ell),\qquad
 A_{I.J}= A_I(p)\land\bigwedge_i D_I(p,q_i)\land (A_J)^I(p,q).
$$

Flatten an $e$-tuple of $d$-blocks in the order of `finProdFinEquiv` on `Fin e × Fin d`
(`Code.block`). Pack parameters with `Code.pack` and split them with `Code.first` and `Code.rest`.
Use the same order for parameter representatives. Translate each field of $J$ by $I$
(`Code.pull`), supplying the $q_i$ as representatives of its parameters, and conjoin legality of
all component blocks. Prove the field evaluation equations and that the composite guard at a
presentation by $\pi$ holds exactly when $A_I$ holds, the $q_i$ are legal and $A_J(\pi q)$ holds
(`Code.comp_guard`). Compare [DM, Definition 20 and Lemma 10].

*Needs:* §1.2, §2.1.

**Checks.** For $d=2,k=1,e=3,\ell=2$ there are six coordinates and five parameter slots. A
representative outside $D_I$ fails the guard even if the inner guard is true.

### 3.2 The comparison map and its laws

Suppose $I$ presents $N$ by $\pi$ at $p$ and $J$ presents $P$ by $\rho$ at $\pi q$, with each
$q_i$ legal. Prove that the composite domain consists precisely of arrays $w$ of legal outer
blocks with $(\pi w_i)_i$ in the inner domain. Use `Code.Projects` to express this blockwise image
relation. The map $w\mapsto\rho((\pi w_i)_i)$ presents $P$ (`Code.comp_presents`). Lift first
along $\rho$ and then along $\pi$ for surjectivity. Use §1.2 on the inner kernel, relations and
graphs. Deduce agreement of the one-step and two-step translations on legal assignments.

Prove agreement of the associated structure interpretation with `Interpretation.compWithReps` for
these **specified representatives**, including parameter list, domain and projection after the
coordinate identifications [DM, Lemma 10]. Replacing $q$ by pointwise equivalent blocks preserves legality,
domain and projection. Identify the induced quotient isomorphism by its action on classes.

Prove the unit laws on presentations by deleting the singleton coordinate. Compare the
unit laws up to equivalence of codes in [DM, Lemma 9(1)].

Also prove associativity on presentations. For three composable presentations and chosen
parameter representatives, use the same array of triply nested blocks for both parenthesizations.
Reassociate the parameter list by levels, with all indices of the innermost parameters expanded
into outer blocks. Prove equality of legal arrays and of their images under the iterated
projections. For both the unit and associativity laws, deduce the induced quotient isomorphisms
and equality of truth values, without equating formula syntax.

*Needs:* §1.3, §3.1; LogicAndDefinabilityInNumberTheory §0.2.

### 3.3 Witnesses, preorders and mutual interpretability

Given witnesses for $U$ interpreting $V$ and $V$ interpreting $W$, show that their composite works
(`Code.comp_works`). To produce parameters first apply the outer existence clause, then the inner
one in the presented model and lift its parameters. For **any** tuple satisfying the composite
guard, apply the two universal clauses and §3.2. Prove closure of `Code.Direct` witnesses under
composition (`Code.comp_direct`). Express fullness of the domain and agreement of the kernel with
actual equality as guarded sentences. Deduce that directness, like validity, passes to all host
universes.

Define $U\triangleright V$ (`Interprets`) by existence of a witness with zero parameter slots, and
$U\triangleright_{\rm par}V$ (`InterpretsWithParams`) by existence with some finite number of
slots. Prove `Interprets.refl` and the implication from the former relation to the latter. Give
both transitivity laws (`Interprets.trans` and `InterpretsWithParams.trans`). Prove that
`MutuallyInterpretable`, the conjunction of the two directed parameter-free relations, is an
equivalence relation, including `MutuallyInterpretable.trans`, and implies equisatisfiability.
These laws must allow three different languages. See [FV, §§2.2–2.5] and [F, §1].

*Needs:* §2.2, §3.2.

**Checks.** In pure equality let $T_n$ assert at least $n$ elements. Exhibit mutual
interpretability of $T_2$ and $T_4$ by the square and by identity. Give the square the full domain
and coordinate equality. No direct interpretation of $T_4$ in $T_2$ exists, even allowing
parameters, by the two-element host (`mutual_not_direct`).

## Layer 4: Finite presentations and uniformity across models

### 4.1 Success formulas and finite support in the host

Assume $K$ has finitely many symbols and $V$ finitely many axioms. For any code construct a
formula $B_I(p)$ saying that $A_I(p)$ holds and that the code at $p$ presents a model of $V$
(`Code.exists_success`). Conjoin the guard, the conditions of §2.1 and the translations of the
axioms. The finite signature makes the admissibility test a single formula
[DM, Proposition 1 and Remark 7]. The separate bound on the number of axioms makes their
translations a finite conjunction. Prove both directions in every nonempty structure,
also for the empty signature and the empty set of axioms. Replacing the guard by $B_I$
makes every admissible tuple successful and changes no other formula.

Prove that if $I$ works over $U$, it already works over a finite subset of $U$ with the
**same original guard** (`Code.finite_support`). Indeed the finitely many closed obligations of
§2.1 each use finitely many host axioms, so take their union. Distinguish the single sentence
$\exists p\,B_I(p)$, which suffices for the strengthened guard, from the criterion for the
original guard. This is the finite-requirements step of [F, §1].

*Needs:* §2.1; Mathlib `Formula.iInf` and `Theory.models_iff_finset_models`.

**Checks.** In the example of §2.1 the success formula reduces to $p_0=p_1$. Existence of a
successful pair does not certify the original true guard.

### 4.2 Finite covers by sentences

For any set-indexed family of host sentences $(s_i)$ such that every model of $U$ satisfies at
least one $s_i$, extract a finite subfamily with the same property (`finite_cover`). Use
compactness on $U$ together with all $\neg s_i$, keeping track of the finite indices used. State
the arbitrary-universe consequence of a finite cover by means of its disjunction. No countability
of the family or the languages is needed. This is the compactness step of [F, Theorem 1.3],
using ordinary first-order compactness [H, Chapter 6].

*Needs:* Mathlib `Theory.isSatisfiable_iff_isFinitelySatisfiable`, `Theory.models_sentence_iff` and `Sentence.realize_not`.

**Checks.** The empty family covers exactly the unsatisfiable hosts.

### 4.3 Padding and definition by cases

Prove the following construction for arbitrary target theory and signature. Given a code working
over $U$, pad it to any larger dimension and any larger parameter length. Keep the initial
coordinates of each block and ignore the others everywhere, including in equality. Prove the
pullback description of the padded domain, kernel, symbol graphs and guard. The projected
presentation is onto because a host is nonempty. In particular the quotient does not increase in
size.

Given a finite sentential cover of $U$ and codes working over $U\cup\{s_i\}$, pad them to **any**
common positive dimension and parameter length bounding the respective sizes. Choose a linear
order on the indices. Replace each test by its conjunction with the negations of all
earlier tests. Use the same branch for the guard and every field. Prove the resulting code
works over $U$, by the evaluation lemma for the selected case (`merge_cases`). Include the empty
family, using arbitrary raw formulas of the required arities and vacuity. This gives the finite
definition by cases used in [F, Theorem 1.3] for a single tuple domain.

*Needs:* §0.1, §2.1, §4.2; Mathlib `Formula.relabel`, `Formula.iSup` and `Formula.iInf`.

**Checks.** Padding the identity on a two-point set from one coordinate to two gives four
representatives and two classes. For a target axiom $P\leftrightarrow Q$ with two nullary
predicates, one branch can make both true and another both false. On an overlap, reading $P$ from
the first and $Q$ from the second violates the axiom.

### 4.4 Uniformization for finite targets

Assume $K$ has finitely many symbols and $V$ finitely many axioms. Prove two uniformization
theorems.

- For each fixed $k$, `uniform_fixed` gives a single witness with $k$ slots over $U$ iff in every
  model of $U$ some positive-dimensional code with $k$ slots succeeds at some admissible tuple.
- Prove `uniform_withParams`, the corresponding equivalence when the number of slots on the right
  may also depend on the host model. The conclusion then has one fixed finite number of slots. The
  case $k=0$ of the first statement gives parameter-free uniformity.

In each case index the cover by candidate codes, including their dimensions. Use the sentences
$\exists p\,B_I(p)$. Pass to a finite subcover, strengthen each guard as in §4.1, and apply §4.3
with a common dimension at least one. In the first case leave the parameter count at $k$. In the
second take a common bound on the finitely many counts, using zero for the empty cover. The
reverse implication is evaluation of a witness.

Use §0.3 to replace the right sides by **structure interpretations** of some model of $V$ in each
host model, of positive dimension with list length $k$ or arbitrary finite length respectively.
The target model may vary. State both the bundled-model and unrestricted-host versions. This
adapts [F, Theorem 1.3, pp. 3–4], which allows bounded mixed lengths and existential choices of
parameters. Here both sides use one tuple length per code. The success formula supplies a guard on
which **all** admissible tuples work, as required by [FV, §2.5]. Compare [V, slide 4] for
the distinction between model interpretability and uniform interpretability. The two statements
here specify how the parameter count is quantified. Their proofs use the separate steps
of §§4.1–4.3.

*Needs:* §0.3, §2.1, §3.3, §4.1, §4.2, §4.3.

**Checks.** Let the host have exactly two or exactly four elements and require exactly four target
elements in pure equality. The square works in the first case and identity in the second. A single
full power with actual tuple equality cannot work because $2^d=4$ and $4^d=4$ require different
$d$. The padded, case-defined quotient works.

## Layer 5: Local interpretability

### 5.1 Finite fragments and single consequences

Define $U\triangleright_{\rm loc} V$ (`LocallyInterprets`) by $U\triangleright\Gamma$ for every
finite $\Gamma\subseteq V$. Keep the full language $K$ even for the empty fragment. The code and
its dimension may depend on the fragment and must be uniform over all host models for that
fragment.

Prove `locallyInterprets_iff_single`, equivalence to $U\triangleright\{\sigma\}$ for every
$K$-sentence $\sigma$ with $V\models\sigma$, the single-theorem formulation of
[M, opening paragraph] with the interpretation convention fixed here. One direction uses finite
support for a single consequence by compactness. The other takes the conjunction of a finite
fragment, including truth for the empty conjunction. Use weakening of the target in both
directions. Deduce invariance under equivalent axiomatizations and that global implies local, with
equivalence when the target admits a finite axiomatization in the same language
(`locallyInterprets_iff_of_finite_basis`).

*Needs:* §2.2, §3.3; Mathlib `Theory.models_iff_finset_models` and `Formula.iInf`.

**Checks.** Even when $V$ has no axioms the code must interpret the constants and functions of
$K$. With $P$ nullary, the axioms $P$ and $\neg P$ separately admit interpretations over a
satisfiable host by taking $P$ constantly true or constantly false. The two-axiom fragment admits
none.

### 5.2 Transfer and transitivity for local interpretations

Prove `LocallyInterprets.satisfiable`. A model of the host gives satisfiability of every finite
target fragment by §2.2. Apply compactness to the target. Prove reflexivity. For
$U\triangleright_{\rm loc}V$ and $V\triangleright_{\rm loc}W$ prove $U\triangleright_{\rm loc}W$
when the language of **$W$** is finite (`LocallyInterprets.trans`). Indeed a witness for a finite
fragment of $W$ already works over a finite fragment of $V$ by §4.1. Interpret that fragment in
$U$ and compose. In particular obtain the local preorder on theories in finite signatures.

*Needs:* §3.3, §4.1, §5.1; Mathlib `Theory.isSatisfiable_iff_isFinitelySatisfiable`.

### 5.3 A local interpretation with no global witness

Prove the finite-host obstruction. For a nonempty finite model $M$ of $U$, every presentation of
dimension $d$ has at most $|M|^d$ elements, by surjectivity from a subset of a finite power. Hence
$U$ cannot interpret the theory of infinite structures in any target language, even with
parameters (`no_infinite_target`).

In the empty language, prove that $T_2$ of §3.3 locally interprets `Language.empty.infiniteTheory`
but admits no such global interpretation (`local_not_global`). For each finite fragment bound its
cardinality requirements by $b$, using $b=0$ for the empty fragment. Use the full power of
dimension $b+1$ with coordinate equality, expressed by a finite conjunction. Given two distinct
elements, marking one position by the first and filling the others by the second embeds each
required finite set in this power. The elements witness the estimate, so the code remains
parameter-free. For the obstruction take a two-element model. This derives the separation directly
for the conventions of §5.1.

*Needs:* §3.3, §5.1; Mathlib `Sentence.cardGe`, `Sentence.realize_cardGe`, `Language.infiniteTheory`, `model_infiniteTheory_iff` and `Finite.of_surjective`.

**Checks.** On the two-element host a fragment demanding at least nine elements excludes every
code of dimension at most three, regardless of the domain and kernel.

## Layer 6: Parameter-free comparisons and bi-interpretability

All codes here have zero parameter slots. All comparison formulas are in the host language
without extra constants. Write $I;J$ for `I.comp J`, so $(I;J)(A)$ presents $J(I(A))$.
This layer branches from Layer 3. It uses neither compactness for uniformization nor a
finiteness assumption on the languages or theories.

### 6.1 Uniform definable isomorphisms

Let $I,I'$ interpret $V$ in $U$ with dimensions $d,e$. A comparison $I\simeq_U I'$ consists
of **one** $L$-formula $F(x,y)$ on the two blocks and the following guarantee
(`UniformIso`, [FV, §2.3.2]). For every $A\models U$ and presentations
$\pi:D_I(A)\to B$, $\rho:D_{I'}(A)\to C$ of models of $V$, there is a $K$-isomorphism
$f:B\to C$ with
$$
  A\models F(x,y) \quad\Longleftrightarrow\quad f(\pi x)=\rho y
  \qquad(x\in D_I(A),\ y\in D_{I'}(A)).
$$
The graph has no obligations off the legal domains. Prove uniqueness for the specified graph
and presentations, and transport along changes of presentation. Quantifying over presentations
permits different copies of the interpreted structure. An arbitrary choice of an isomorphism
in each host does not supply $F$ [FV, §2.3.3].

Give and prove an equivalent first-order test. On the two domains require invariance under
both kernels and a partner for every representative on either side. For two matched pairs,
require equivalence of the two kernel equations. On matched inputs require equivalence of
the two relation tests, and on matched inputs and matched outputs require equivalence of
the two function-graph tests. Include arity zero. Prove necessity and sufficiency by descent
to the two quotients and by lifting tuples along the projections. Give one universal closure
for each test, with an existential block for a partner where required. This family may be
infinite. Deduce that testing in the canonical host universe suffices for arbitrary universes
of the host and both presentations (`UniformIso.on_model`). Prove agreement of translated
formulas on matched assignments, in particular of translated sentences.

For the graph conditions compare [FV, Appendix A, pp. 985–986]. Theorem A.1 there fixes
two interpretations and uniformizes the comparison between them for a finite interpreted
signature. In this section the graph is given and the signature can be infinite.
In §4.4 the choice to be made uniformly is the interpretation itself.

*Needs:* §0.2, §1.2, §2.1; Mathlib `Theory.models_formula_iff` and `StrongHomClass.realize_formula`.

**Checks.** Compare identity with the full two-coordinate code whose kernel, relations and
function graphs read only the first coordinate. The graph $x=y_1$ works. Demanding a unique
output tuple for each input fails on a two-element model. A domain bijection that reverses a
two-element linear order fails the relation test.

### 6.2 Composition of comparisons

Use the kernel for the identity comparison (`UniformIso.refl`). Interchange the blocks for
the inverse (`UniformIso.symm`). For $F:I\simeq_U I'$ and $G:I'\simeq_U I''$ use
$$
  \exists y\,(D_{I'}(y)\land F(x,y)\land G(y,z)).
$$
Prove its realization law (`isoComposite`, `isoComposite_iff`) and the existence of the
composite comparison (`UniformIso.trans`). Identify the induced isomorphisms. Check the
unit, inverse and associativity laws by agreement on legal pairs.

For composable $I,I'$ interpreting $V$ in $U$ and $J,J'$ interpreting $W$ in $V$, prove
$I;J\simeq_U I';J'$ from $I\simeq_U I'$ and $J\simeq_V J'$ (`UniformIso.comp`). Give
both constructions separately.

- With $I$ fixed, translate the graph comparing $J,J'$ along $I$, distributing the free
  variables over the two arrays of outer representatives. The truth lemma applies on the
  legal blocks and §6.1 applies in the intermediate model.
- With $J$ fixed, match the outer representatives coordinatewise by the graph comparing
  $I,I'$. Saturate the result under the final quotient by binding a legal array
  on the right existentially. Match it coordinatewise to the left input. Require equivalence
  to the right input under the kernel of $I';J$. Use surjectivity to lift the tuple and
  preservation of the formulas of $J$ to show legality. Identify the induced map by its
  value on classes.

Give uniform graph formulas for the unit and reassociation maps of §3.2, matching the
reindexed coordinates modulo the final kernel. Deduce that composition respects comparison
classes and the unit and associativity laws hold on them [FV, §2.3.2].

*Needs:* §1.2, §3.2, §3.3, §6.1; Mathlib `Formula.iExs` and `Formula.relabel`.

**Checks.** In the two-coordinate example of §6.1, take both outer codes to be identity with
the equality comparison. The arrays $(a,b)$ and $(a,c)$ for $b\ne c$ must be related by the
induced identity comparison. Coordinatewise matching alone rejects them.

### 6.3 One-sided recovery and reflection of consequence

Fix $I$ interpreting $V$ in $U$ and $J$ interpreting $U$ in $V$. Say that this pair recovers
the $V$ side when $J;I\simeq_V\mathrm{id}_V$. In the terminology of [E, Definition 1.3(e)],
$V$ is a retract of $U$ via these interpretations. Use the block version of the comparison,
oriented from the copy back to the original. Keep the graph available to applications.

Prove that a comparison with identity gives a presentation on the original carrier in every
host universe (`UniformIso.to_identity`). For each $B\models V$ and each presentation of
$J(B)$ on $A$, construct a presentation of $I(A)$ on $B$. On a legal array its projected
value is the unique original element matched by the comparison, independently of lifts.
Use §3.2 to compare the composite projection with this presentation.

For every $K$-sentence $\sigma$ prove the reflection criterion (`Witness.entails_iff_of_recovery`)
$$
   V\models\sigma \quad\Longleftrightarrow\quad U\models\sigma^I.
$$
Here $\sigma^I$ denotes the closed guarded conclusion of §2.1. For reflection, transfer
truth to $I(J(B))$ and use the comparison with $B$. This step only needs the resulting
isomorphism at each model. Prove also that translating a sentence of $V$ along $I$ and then
$J$ gives a sentence equivalent to the original modulo $V$.

*Needs:* §2.2, §3.2, §3.3, §6.1; Mathlib `StrongHomClass.realize_sentence`.

**Checks.** For the theories of §3.3 let $I$ read $T_2$ in $T_4$ by identity. The translation
of “at least four elements” follows from $T_4$, while the sentence fails in the two-element
model of $T_2$ (`mutual_nonfaithful`). This rules out recovery of $T_2$ for this $I$.

### 6.4 Bi-interpretability of theories

A `BiWitness` is **one pair** $I,J$ as in §6.3 together with both comparisons
$I;J\simeq_U\mathrm{id}_U$ and $J;I\simeq_V\mathrm{id}_V$. Define `BiInterpretable`
by existence of this data [FV, §2.3.2; E, Definition 1.3(f)]. Two retractions obtained
from unrelated pairs do not constitute this data. Impose no further coherence condition
on the two chosen graphs. Expose the reverse witness (`BiWitness.symm`), both instances of
`BiWitness.entails_iff` and the implication `BiInterpretable.mutual`.

Prove `BiInterpretable.refl`, `BiInterpretable.symm` and `BiInterpretable.trans` across
different languages. For a second pair $S,R$ between $V,W$ use $I;S$ and $R;J$. On the $U$
side reassociate to $I;(S;R);J$, use the $V$-side comparison of the second pair inside
the composite, and finish with the first pair's $U$-side graph. Give the reverse calculation
on $W$. Prove the one-sided composition result with just the two comparisons used for that
side. The intermediate coordinates can be existentially bound in the composite graph.
No definable choice of representatives is required.

*Needs:* §6.2, §6.3.

**Checks.** For identity in both directions the comparison reads the sole coordinate of the
sole block. The graph must work for arbitrary presentations, including a change of the
underlying carrier by an isomorphism.

### 6.5 Automorphisms and separation from mutual interpretability

For a parameter-free code $I$ interpreting $V$ in $U$ and $A\models U$, act on a
representative by applying $s\in\mathrm{Aut}(A)$ to each entry (`Code.act`). Prove domain
and kernel invariance (`Code.act_kernel`), descend to a structure automorphism and show
preservation of identity and composition. Prove compatibility with changes of presentation,
with §3.2 and with every comparison graph. If $I;J$ recovers the $U$ side, two host
automorphisms inducing the same action on $I(A)$ coincide (`Witness.detects_aut`).
Indeed they then agree on $J(I(A))$ and the comparison commutes with both actions.
This is the injectivity argument behind the automorphism invariant in [FV, pp. 972, 983].

Prove that the pure equality theories $T_2$ and $T_4$ of §3.3 are mutually interpretable
but admit **no** parameter-free bi-interpretation (`mutual_not_bi`). For an arbitrary alleged
pair take a two-element $A$ and put $B=I(A)$. The first comparison makes $J(B)$ a two-element
set. The second forces all permutations of $B$ to act faithfully on this set. Pick four
distinct elements of $B$ and swap the first with each in turn, including itself. These four
permutations are distinguished by their value on the first element, whereas permutations
of a two-element set have only two possible values on a chosen point and are determined by
that value. This argument eliminates every pair, strengthening the fixed-code check of §6.3.

*Needs:* §3.3, §6.4; Mathlib `StrongHomClass.realize_formula`, `Equiv.swap`, `Fintype.card_le_of_injective` and `Sentence.realize_cardGe`.

## Downstream consumers

For Robinson arithmetic $Q$ and adjunctive set theory $\mathsf{AS}$, [BB, §1] traces
the two directions of interpretability. Take the two axioms of [BB, Figure 2] for
$\mathsf{AS}$ (empty set and adjunction, without extensionality). A development of this
example can fix the presentation of $Q$, supply two codes and verify §2.1 in each
direction. An application needing a direct interpretation must additionally verify the full
domain and identity clauses. Keeping the codes lets a client inspect the translated sentences
and compose the actual witnesses. Mutual interpretability alone supplies no definable
comparison of a round trip with the identity.

A client with two alternative encodings can compare them by §6.1 and reuse that comparison inside
longer translations by §6.2. To reflect a theorem back along a fixed encoding, §6.3 needs only
the target-side recovery graph. To disprove recovery, §6.5 gives a test using automorphisms of a
single model.

For a concrete use of both recovery graphs, [KW, §§3, 5–6] gives inverse interpretations
of Peano arithmetic and a specific finite set theory. Their set theory negates Infinity
and adds transitive containment. A formalization could use the two translations for §3.3,
then use the inverse identities to build the comparisons of §6.4. Simply deleting Infinity
would change the example.

## Scope and ownership

The named theories under Downstream consumers illustrate uses of the interfaces. The
pure equality examples and the other checks in this roadmap are test cases for the
definitions. In particular, §§3.3, 5.3 and 6.5 give direct arguments for the separations
with these conventions and make no claim of priority.

This roadmap owns uniform one-sorted formula data, their realization in models, the resulting
theory relations and uniform parameter-free comparison graphs. In §6.1 the two interpreted
models may have different carriers. The graph is fixed before the host is chosen. For comparison,
a homotopy of two presentations onto the same specified structure tests equality of the two
images under the supplied projections. Identifying the two targets by a chosen isomorphism
changes that test. No automatic homotopy for preassigned projections is claimed.

- LogicAndDefinabilityInNumberTheory §§0.1–0.2 owns interpretations of specified structures, their
  semantic translations and their composition. Its §§0.3–0.5 and §4.18 cover fraction fields,
  arithmetic semantics, homotopy and bi-interpretability of structures, and effective Diophantine
  transfer. AxKochenErshov §0.2 owns the effective translations for residue fields and value
  groups.
- LogicAndDefinabilityInNumberTheoryPartII Layer 7 owns its applications of bi-interpretability to
  specific structures, including finitely generated fields.
- SequentCalculusAndCutElimination owns derivations and completeness. The application here gives
  external existence of proofs. No effective transformation of proof codes or formalized internal
  consistency implication is asserted.
- Bi-interpretability with parameters, definitional equivalence, many-sorted and mixed-domain
  interpretations, modal interpretability logic and comparisons of particular axiom systems are
  outside this scope.

## Exact supplier contracts

### From Mathlib

- `Mathlib/ModelTheory/Basic.lean`, `Syntax.lean` and `Semantics.lean` supply the native carriers,
  `Language.Symbols`, graph inputs of type `Fin n → M`, relabeling, substitution, indexed finite
  connectives and quantifiers, their realization rules, structure equivalences,
  `Theory.model_iff`, `Sentence.cardGe` and `model_infiniteTheory_iff`. Use `Language.empty` with
  `Language.emptyStructure` in the pure equality examples. Layer 6 uses `Language.Equiv.comp`,
  `StrongHomClass.realize_formula` and `StrongHomClass.realize_sentence` for the action on
  representatives, graph invariance and preservation of sentences. The finite obstruction uses
  `Equiv.swap`, `Equiv.swap_apply_left` and `Fintype.card_le_of_injective`.
- `Mathlib/ModelTheory/Definability.lean` supplies `Set.Definable`,
  `Set.definable_iff_exists_formula_sum`, reindexing by `Definable.preimage_comp` and finite
  intersections. Use Mathlib's setoids and quotients. A graph single-valued modulo a kernel need
  not have a unique output on representatives.
- `Mathlib/ModelTheory/Satisfiability.lean` supplies `Theory.IsSatisfiable`,
  `Theory.Model.isSatisfiable`, `Theory.ModelsBoundedFormula.realize_sentence`,
  `Theory.models_formula_iff`, `Theory.models_sentence_iff`, `Theory.models_iff_finset_models`,
  `Theory.isSatisfiable_iff_isFinitelySatisfiable` and `Theory.IsComplete.realize_sentence_iff`.

### From Tau Ceti

The quotient and interpretation API names below refer to
[Tau Ceti at `301569e5`](https://github.com/TauCetiProject/TauCeti/tree/301569e5a4701de7424ab19826b61b2d1971270b/TauCeti/ModelTheory).
The [Roadmap dependency at `9843f4fa`](https://github.com/TauCetiProject/TauCeti/tree/9843f4fa61c9aac863f258e8f4542716b8e7bc39/TauCeti/ModelTheory)
predates these modules.

- For §0.2, the quotient construction of LogicAndDefinabilityInNumberTheory §0.1 uses
  the native setoid quotient. In `TauCeti.ModelTheory.Quotients`,
  `Setoid.structureOfInvariantGraphs` puts a structure on the quotient from invariant
  relations and invariant, total, single-valued-modulo-equivalence function graphs.
  `Setoid.relMap_structureOfInvariantGraphs_mk` evaluates a relation on classes and
  `Setoid.funMap_structureOfInvariantGraphs_mk_iff` characterizes the output class of a
  function by its graph on representatives.

### From LogicAndDefinabilityInNumberTheory

- §0.1 supplies the structure interpretation and quotient map. In
  `TauCeti.ModelTheory.Interpretation.Basic`, `TauCeti.ModelTheory.Interpretation` records a
  definable domain of tuples and a surjective projection onto the specified structure.
  `ofDefinableGraphs` constructs the interpretation from definable graphs and `mapEquiv`
  transports it along an isomorphism of the target. The lemmas `definable_domain`,
  `definable_kernelSet`, `definable_relGraph` and `definable_funGraph` give definability of
  the domain, projection kernel and pulled-back relation and function graphs, respectively.
- §0.2 supplies semantic comparison and composition. In
  `TauCeti.ModelTheory.Interpretation.Semantics`, `repTuple` expands an assignment into
  representative coordinates. `exists_formula_term` defines the term graph there.
  `exists_formula` and `exists_sentence` give translations with the same truth values on
  representatives, and `exists_formula_of_params_nil` gives the parameter-free version.
  `compWithReps` composes using the specified representatives of the inner parameters.
  Its projection first maps the blocks, then applies the inner projection.

### From SequentCalculusAndCutElimination

Use §2.4, `TauCeti.SequentCalculus.models_iff_exists_cutRank_eq_zero` in
`TauCeti.ModelTheory.SequentCalculus.Completeness`, with sentences read as formulas by
`Formula.relabel Empty.elim`. The conclusion uses the existing `LKDerivation` and `cutRank`.

## References

**Mathematical sources.**

- [FV] H. Friedman and A. Visser,
  [*When Bi-interpretability Implies Synonymy*](https://doi.org/10.1017/S1755020325100920),
  *The Review of Symbolic Logic* 18(4) (2025), 971–990. Use §§2.2–2.5 for directness,
  comparison and parameter domains, in particular §2.3.2 for i-isomorphism and composition
  modulo comparison, and §§2.3.3–2.3.4 for weaker tests. See p. 972 for the model criterion,
  p. 983 for the automorphism invariant and [Appendix A, pp. 985–986](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/00B8CAF9978904070D017C303308F414/S1755020325100920a.pdf/when_biinterpretability_implies_synonymy.pdf#page=15)
  for the graph conditions, Theorem A.1 and parameters. Here functions use their graphs.
- [E] A. Enayat, *Variations on a Visserian Theme*, in *Liber Amicorum Alberti. A Tribute
  to Albert Visser*, College Publications, 2016, 99–110. See
  [Definition 1.3(e)–(f) in the author's text](https://arxiv.org/pdf/1702.07093v2#page=2)
  for retractions and bi-interpretability. The exposition assumes relational languages and
  definable pairing for convenience. Here each variable is a block of coordinates, each
  comparison is a formula on two blocks, and §6.1 handles functions by their graphs. No
  pairing assumption or result about solidity is used. The reflection criterion in §6.3
  follows from recovery and the truth lemma.
- [DM] E. Daniyarova and A. Myasnikov,
  [*Theory of Interpretations I. Foundations*](https://doi.org/10.1142/S0218196726400047),
  *International Journal of Algebra and Computation*, published online 10 December 2026.
  The following locators refer to [arXiv v2, §2.4](https://arxiv.org/pdf/2511.13810v2#page=16)
  on codes, [Definitions 9–11 and Proposition 1](https://arxiv.org/pdf/2511.13810v2#page=27),
  [Remark 7](https://arxiv.org/pdf/2511.13810v2#page=28) on finite admissibility,
  [Theorem 1](https://arxiv.org/pdf/2511.13810v2#page=32) on reduction, and
  [Definition 20 and Lemmas 9–10](https://arxiv.org/pdf/2511.13810v2#page=44) on composition.
  The theory condition here requires models of the same axioms, with no fixed isomorphism type.
- [H] W. Hodges, *Model Theory*, Cambridge University Press, 1993,
  [Chapter 6, *The first-order case: compactness*](https://doi.org/10.1017/CBO9780511551574.008),
  264–322. For §4.2, apply compactness to the host axioms and the negations of the cover.
- [F] H. M. Friedman,
  [*Interpretations, According to Tarski*](https://cpb-us-w2.wpmucdn.com/u.osu.edu/dist/1/1952/files/2014/01/Tarski1052407-13do0b2.pdf#page=3),
  notes for the [first 2007 Tarski lecture at Berkeley](https://math.berkeley.edu/node/1045),
  delivered April 9 and expanded May 24, 2007. See §1, Proposition 1.1 (p. 1) and Theorem 1.3
  (pp. 3–4). The latter supplies the finite-cover and case-split argument.
  Section 4.4 states the changes in the domain and parameter conventions.
- [V] A. Visser, [*Peano Downstairs*](https://www.impan.pl/~kz/KR/slides/Visser_PeanoDownstairs.pdf#page=9),
  Kotlarski–Ratajczyk Conference, 2012, slide 4, “Reduction Relations”. The slide records
  the coincidence of model and uniform interpretability for finitely axiomatized targets.
  It does not specify the two parameter-count variants in §4.4.
- [M] J. Mycielski,
  [*A lattice of interpretability types of theories*](https://doi.org/10.2307/2272134), *Journal
  of Symbolic Logic* 42 (1977), 297–305, p. 297, first paragraph. The local results in Layer 5
  follow from the stated convention and compactness. They do not use the lattice theorem.

**Applications.**

- [BB] J. Murwanashyaka, [*A weak theory of building blocks*](https://doi.org/10.1002/malq.202300015),
  *Mathematical Logic Quarterly* 70 (2024), 233–254. Section 1 and Figure 2 specify the
  two-axiom set theory and point to the respective constructions in the literature.
- [KW] R. Kaye and T. L. Wong, [*On Interpretations of Arithmetic and Set Theory*](https://doi.org/10.1305/ndjfl/1193667707),
  *Notre Dame Journal of Formal Logic* 48 (2007), 497–510. See §§3 and 5 for the axioms
  and [§6, Theorem 20 in the authors' text](https://bpb-us-w2.wpmucdn.com/blog.nus.edu.sg/dist/4/10956/files/2019/01/finitesettheory-1i2tx5t.pdf#page=7)
  for the inverse interpretations.

**Related Lean work.** These works provide points of comparison.

- PaperLib has
  [one-dimensional formula data](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/ModelTheory/Interpretation/SyntacticInterpretation.lean#L66-L80),
  [theory obligations](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/ModelTheory/SequentialTheory/TheoryR.lean#L1298-L1329),
  [multidimensional data](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/ModelTheory/Interpretation/InterpretationComposition.lean#L368-L396)
  and
  [piecewise composition](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/ModelTheory/Interpretation/PiecewiseTheory.lean#L809-L846).
  A sentential case split here selects one presentation for a whole model. Each resulting code
  still has a single domain of fixed-length tuples.
- Foundation's
  [`DirectTranslation`](https://github.com/FormalizedFormalLogic/Foundation/blob/9a1b8963da1e9669ce60034a7fa761ea9593bc2c/Foundation/FirstOrder/LK/Interpretation.lean#L15-L26)
  allows a relativizing domain and requires actual equality there. The directness convention of
  [FV] additionally uses the whole carrier.
- The following Mathlib design discussions provide context for the interfaces above. See
  [syntax to definability](https://github.com/leanprover-community/mathlib4/pull/38231),
  [transitivity of definability](https://github.com/leanprover-community/mathlib4/pull/28700),
  [theory-level functional formulas](https://github.com/leanprover-community/mathlib4/pull/46313),
  [nonempty theories](https://github.com/leanprover-community/mathlib4/pull/42513) and
  [bundling empty models](https://github.com/leanprover-community/mathlib4/pull/42515).
  No section depends on any of these PRs landing. Use the library bridges for definability.
  Unique output tuples apply directly in the full-domain, actual-equality case. Retain
  nonempty carriers explicitly if the bundled model type allows empty ones.
