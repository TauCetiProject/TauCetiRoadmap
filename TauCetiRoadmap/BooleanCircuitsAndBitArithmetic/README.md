# Roadmap: Boolean circuits and bit arithmetic

**Summary.** The results this roadmap ultimately serves, each stated given named inputs, are the
statements on the zeros of the L-functions of elliptic curves over ℚ, on their rank and order of
vanishing, and on the finiteness of Tate–Shafarevich groups (ZerosOfEllipticLFunctions,
RankAndOrderOfVanishing and TateShafarevichFiniteness), and those of
DivisorClassesOnSurfacesOverFiniteFields: line-bundle classes span the Frobenius-fixed part of
ℓ-adic H²(1) of a smooth projective scheme of dimension at most 2 over a finite field, and an
abelian variety over a global function field has finite Tate–Shafarevich group and satisfies the
rank and leading-coefficient formula. They are reached through NoPatchRuleByDiagonalization,
ArithmeticTensorProductFormula and ActivationOfProjectedProducts, which are planned to take
circuits, sorting and lookup on binary words from here, those of
DivisorClassesOnSurfacesOverFiniteFields through NoPatchRuleByDiagonalization alone.

In its own right the roadmap is the library's home for Boolean circuits and for the arithmetic of
fixed-width binary words with explicit gate counts. A circuit over a basis Ω of Boolean functions
applies functions of Ω, gate after gate, to inputs, constants and earlier gates, and has several
outputs; its size is its number of gates, its depth the longest chain of gates ending at an output,
and C_Ω(f), D_Ω(f) are the least size and depth of a circuit computing f. Counts are over the
basis B₂ of all functions of one or two bits unless stated. The headline theorems:

- Every f : {0,1}^n → {0,1} with n ≥ 2 has a circuit over B₂ with at most 3·2^(n−2) − 2 gates and
  depth at most 2n − 3; for n ≥ 6 some f has no circuit over B₂ with at most 2^n/(2n) gates.
- The gate equations of a circuit have exactly one solution for each input, and they form a formula
  in conjunctive normal form whose models are exactly the solutions.
- For n ≥ 1, n-bit addition has a circuit over B₂ with at most 5n − 3 gates and depth at most
  2n − 1, comparison one with at most 4n − 3 gates, multiplication one with at most 6n² − 8n + 3
  gates, and division with remainder by a nonzero divisor one with at most 8n² + 3n gates.
- If a circuit with at most k gates and depth at most e computes the strict test of a linear order
  on a set of w-bit codes, every comparator network c becomes a circuit on words with at most
  length(c)·(k + 4w) gates and depth at most depth(c)·(max(e, 1) + 2); the bitonic sorting network
  on 2^h wires sorts every linear order with h(h + 1)·2^h/4 comparators in depth h(h + 1)/2; and a
  memory trace is consistent exactly when, along the stable sort of its addresses, every read finds
  the value of the previous operation at its address, or the initial content when there is none.

The roadmap takes comparator networks, the zero–one principle and the odd–even merge sort from
ComparisonSortingAndSelection, clauses and models from PropositionalSatisfiability, and decision
trees from DecisionTreeComplexity; Lean core supplies bit vectors with their bit-blasting identities,
and Mathlib the sorting of tuples.

Below, Layer 1 defines circuits and their algebra, Layer 2 bounds every function and proves the
counting bound, and Layer 3 treats gate equations. Layer 4 codes integers on words, Layers 5 and 6
give the arithmetic circuits and Layer 7 lookup and the tests of encodings. Layer 8 realises
comparator networks as circuits and builds the bitonic networks, Layer 9 sorts stably, and
Layer 10 treats batched lookup, totals per key and memory traces.

## Conventions

- **Bits and words.** A bit is an element of `Bool`, written 0 and 1 (Mathlib `finTwoEquiv`
  identifies `Fin 2` with `Bool`). A word of length n is a map b : Fin n → Bool, written
  b ∈ {0,1}^n; b_0 is the least significant bit and num(b) = Σ_(i<n) b_i·2^i (`num`). A tuple of
  N words of length w is one word of length N·w, the word j occupying bits j·w to j·w + w − 1
  (`flatten`, through Mathlib `finProdFinEquiv`). Two words x and y side by side are the word
  `Fin.append x y`, x in the low bits.
- **Logarithms and indicators.** ⌈log₂ m⌉ is `Nat.clog 2 m`, so ⌈log₂ 1⌉ = 0. [P] is the
  indicator of P, a bit.
- **Bases.** A basis is a set of Boolean functions of positive arity (1.1). B_r is the basis of
  all Boolean functions of arity 1 to r (`fullBasis`); the standard basis is {∧, ∨, ¬}. Counts are
  over B₂ unless stated.
- **Selectors.** The selector sel(a, u, v) = (a ∧ v) ∨ (¬a ∧ u) takes three gates of B₂ and adds 2
  to the depth. A selector on words of length w is w selectors with the same a.
- **The functions L and Δ.** L(0) = 0, L(1) = 1 and L(n) = 3·2^(n−2) − 2 for n ≥ 2; Δ(0) = 0,
  Δ(1) = 1 and Δ(n) = 2n − 3 for n ≥ 2. They bound size and depth of every function of n bits
  (2.1), and both are monotone.
- **Upper bounds.** Every count is an upper bound: "f has a circuit over Ω with at most N gates and
  depth at most d". The exact number of gates of a construction appears in Checks, and in 8.2,
  where it is stated for the circuit of the route.
- **Partial correctness.** A circuit *computes g on X* if its outputs agree with g at every input
  in X; elsewhere they are unconstrained. Orders on codes, tables and sorted traces use this.
- **Comparator networks** are those of ComparisonSortingAndSelection §4.1, realised in Tau Ceti as
  `TauCeti.ComparatorNetwork`: the comparator (i, j) puts the minimum on wire i and the maximum on
  wire j, and (i, i) does nothing. A network is *standard* if every comparator (i, j) has i < j.
- **Two's complement** is Lean core's `BitVec.toInt`: for a word x of length w ≥ 1,
  toInt x = num(x) − 2^w·x_(w−1). Words and `BitVec w` are identified by 4.1.
- **Sources.** Savage's book is cited by numbered statement and printed page, Batcher's paper by
  printed page. The Lean development OAI26lib is cited by file, below
  lean/OAI/NumberTheory/Transcendence or, for a path beginning HeckeWeil, below
  lean/OAI/NumberTheory, and by declaration, in plain type; it is machine-written and unrefereed
  and locates the form of a statement, never a route. "Proved here" means that no published source
  is cited for the statement or the count; where OAI26lib is cited beside it, that development has a
  form of the statement.

## Layer 1: circuits over a basis

Circuits, their size and depth, the least size and depth of a function, and the operations that
build circuits from circuits.

### 1.1 Bases, circuits, size and depth

A *basis* Ω is a set of Boolean functions ω : {0,1}^m → {0,1}, each with its arity m ≥ 1, of any
arities (`BoolBasis`, whose sets may also hold functions of arity 0: those are constants, never
gates, and a circuit over such a set is one over its functions of positive arity). A *circuit over
Ω with n inputs and p outputs* (`BoolCircuit`) consists of:

- gates G_1, …, G_s, where G_k has an arity m_k ≥ 1, a function ω_k ∈ Ω of that arity, and m_k
  arguments, each a *source*: an input x_i with i < n, a constant 0 or 1, or a gate G_l with l < k;
- p outputs, each a source.

On x ∈ {0,1}^n the gates take their values in order (`BoolCircuit.gateVal`, each source read by
`readSource`), and the circuit *computes* f : {0,1}^n → {0,1}^p, the values of its outputs
(`BoolCircuit.eval`). Its *size* is s (`BoolCircuit.size`), counting every gate whether or not an
output uses it, and its *fan-in* is the largest m_k. Inputs and constants have depth 0
(`sourceDepth`), the gate G_k has depth one more than the largest depth of its arguments
(`BoolCircuit.gateDepth`), and the *depth* of the circuit is the largest depth of an output, 0 when
p = 0 (`BoolCircuit.depth`). For f : {0,1}^n → {0,1}^p, C_Ω(f) and D_Ω(f) are the least size and
the least depth of a circuit over Ω computing f, as elements of ℕ∞, with value ⊤ when no circuit
exists (`circuitSize`, `circuitDepth`); a circuit of least size and one of least depth may differ.
A circuit over a basis of arities at most r has fan-in at most r. (Savage, Definitions 2.2.1–2.2.3,
pp. 38–40: straight-line programs, their circuits, the functions computed, size and depth. There,
steps read inputs or apply an operation; here constants are sources as well and cost nothing.
Savage's depth counts the gates on the longest path through the whole circuit, which exceeds the
depth here only when some gate is used by no output; deleting such gates makes the two agree, so
both notions of depth give the same D_Ω(f). OAI26lib: Tensor/Diagonal/DSL.lean, Makes, whose steps
have arity at most max(4, w) and take constants free.)

- The depth of a circuit is at most its size.
- C_Ω(f) = 0 if and only if D_Ω(f) = 0, if and only if every output of f is constant or equal to a
  coordinate x_i.
- If Ω ⊆ Ω′ then C_Ω′(f) ≤ C_Ω(f) and D_Ω′(f) ≤ D_Ω(f). In particular C_(B_r) ≤ C_(B₂) and
  D_(B_r) ≤ D_(B₂) for r ≥ 2.

*Needs:* Mathlib `ENat`, `finTwoEquiv`.

**Checks.**

- Over the standard basis, x ⊕ y has C = 4 and D = 3: no circuit with three gates and none of
  depth 2 computes it. Over B₂ it is one gate, C = D = 1.
- Over the basis {∧, ∨}, the function x ↦ ¬x on one input has C = D = ⊤: every circuit over
  {∧, ∨}, constants included, computes a monotone function.
- The constant 1 on n inputs has C_Ω = D_Ω = 0 for every Ω, the empty basis included, because
  constants are sources.
- (x ∧ y) ∨ z has C_(B₂) = D_(B₂) = 2: it depends on three variables and a gate of B₂ reads two.

### 1.2 Subfunctions

Let f : {0,1}^n → {0,1}^p. A *subfunction* of f is a map
g(y) = (f(ρ(y))_(π(0)), …, f(ρ(y))_(π(p′−1))) on {0,1}^(n′), where each coordinate of ρ(y) is a
coordinate of y or a constant, and π : Fin p′ → Fin p selects, permutes or repeats outputs. Then
C_Ω(g) ≤ C_Ω(f) and D_Ω(g) ≤ D_Ω(f): the circuit of f with its inputs replaced by the sources ρ and
its outputs selected by π computes g, with the same gates. Fixing inputs to constants, renaming and
identifying inputs, and deleting, permuting and repeating outputs are the special cases. (Savage,
Definition 2.4.2 and Lemma 2.4.1, pp. 46–47. OAI26lib: HeckeWeil/Flats/Wire/Deck.lean,
Makes.input and Makes.output, with their cases Makes.weaken and Makes.restrict: for the derivations
of 1.5 by binary steps, at the same cost, the signals at hand may be replaced by any set that,
with the constants, contains them, and the derived set by any set of derived signals and
constants. These are the forms of the substitution of sources for the inputs and of the selection of
outputs.)

*Needs:* §1.1.

**Checks.**

- Identifying y with x in x ⊕ y gives the constant 0, with C_(B₂) = 0 < 1: a subfunction can be
  strictly cheaper.

### 1.3 Composition

If a circuit over Ω computes f : {0,1}^n → {0,1}^m with s_f gates and depth d_f, and another
computes g : {0,1}^m → {0,1}^p with s_g gates and depth d_g, then the circuit that feeds the
outputs of the first into the inputs of the second computes g ∘ f with exactly s_f + s_g gates and
depth at most d_f + d_g. Hence C_Ω(g ∘ f) ≤ C_Ω(f) + C_Ω(g) and D_Ω(g ∘ f) ≤ D_Ω(f) + D_Ω(g).
Iterating gives Savage's reductions f = p ∘ g ∘ q with C(f) ≤ C(p) + C(g) + C(q) and the same for
depth (Savage, Definition 2.4.1, p. 46).

*Needs:* §1.1.

**Checks.**

- ¬ ∘ ¬ is the identity on one input: C_(B₂) = 0 < 1 + 1, so the composition bound can be strict.

### 1.4 Juxtaposition and parallel composition

If circuits over Ω on the same n inputs compute f and f′ with s and s′ gates and depths d and d′,
then x ↦ (f(x), f′(x)) has a circuit over Ω with exactly s + s′ gates and depth max(d, d′); and if
they have n and n′ inputs, (x, y) ↦ (f(x), f′(y)) has one with the same counts. For the least
values,

- D_Ω(f, f′) = max(D_Ω(f), D_Ω(f′));
- max(C_Ω(f), C_Ω(f′)) ≤ C_Ω(f, f′) ≤ C_Ω(f) + C_Ω(f′).

The lower bounds are 1.2, deleting outputs.

*Needs:* §§1.1 and 1.2.

**Checks.**

- (x ∧ y, x ∧ y) has C_(B₂) = 1 < 1 + 1: two outputs may share a gate.

### 1.5 Derivations

Let Σ be any set and S a set of *signals*, maps Σ → {0,1}. A *derivation over Ω from S* is a list of
signals g_1, …, g_k with g_j = ω_j ∘ (u_1, …, u_m) for some ω_j ∈ Ω of arity m, where each u_l is a
signal of S, a constant signal or some g_(j′) with j′ < j. A set T of signals is *derivable from S
over Ω in k steps* if some derivation from S of length at most k has every t ∈ T among the signals
of S, the constant signals and g_1, …, g_k. (OAI26lib: Tensor/Diagonal/DSL.lean, Makes, which is
the case Ω = B_max(4,w), with the lemmas weaken, trans and union after it.
HeckeWeil/Flats/Wire/Deck.lean, Op and Makes, the case Ω = B₂ with every step a function of two
signals. A step there may also compose a signal with a map Σ → Σ from a given set of moves, a kind
of step 1.5 does not have, which no derivation uses when that set is empty. In the same file, Cost
and Gates: Gates f k derives the bits of the code of f(a) from those of a in k binary steps, so it
gives a circuit over B₂ with at most k gates that computes f on the codes, by the first bullet
below.)

- *Circuits.* A finite set T = {t_1, …, t_p} is derivable from S over Ω in k steps if and only if
  there are a_1, …, a_n ∈ S and a circuit over Ω with n inputs, p outputs and at most k gates whose
  j-th output o_j satisfies t_j = o_j ∘ (a_1, …, a_n).
- *Coordinates.* For Σ = {0,1}^n and S the n coordinate signals, T = {t_1, …, t_p} is derivable in
  k steps if and only if C_Ω(t_1, …, t_p) ≤ k.
- *Laws.* Derivability is monotone in Ω, in S and in k. If T is derivable from S in k steps and U
  from S ∪ T in k′ steps, then U is derivable from S in k + k′ steps; if T and T′ are derivable from
  S in k and k′ steps, then T ∪ T′ is derivable in k + k′ steps.
- *Pullback.* For φ : Σ′ → Σ, if T is derivable from S in k steps then {t ∘ φ : t ∈ T} is derivable
  from {a ∘ φ : a ∈ S} in k steps. Restriction to a subset of Σ is the case of an inclusion.

*Needs:* §§1.1–1.4.

**Checks.**

- On Σ = {(0,0), (1,1)} ⊆ {0,1}² with S the two coordinate signals, x ⊕ y restricts to the constant
  0 and is derivable in 0 steps, while on all of {0,1}² it needs one step over B₂: derivations see
  only the points of Σ.

### Examples

Exclusive or over the standard basis and over B₂ (1.1); the negation over a monotone basis
(1.1); a double negation (1.3); a shared gate (1.4); a derivation on a two-point set (1.5).

### Dependencies

1.2 needs 1.1. 1.3 needs 1.1. 1.4 needs 1.1 and 1.2. 1.5 needs 1.1, 1.2, 1.3 and 1.4.

## Layer 2: every Boolean function

Upper bounds for every function, change of basis, and the counting bound that some function is
large.

### 2.1 Truth tables

Every f : {0,1}^n → {0,1} has a circuit over B₂ with at most L(n) gates and depth at most Δ(n):
no gate for n = 0, one gate for n = 1 and n = 2, and 3·2^(n−2) − 2 gates and depth 2n − 3 for
n ≥ 2. Over B_r with r ≥ n ≥ 1 one gate suffices. A map {0,1}^n → {0,1}^p has a circuit over B₂
with at most p·L(n) gates and depth at most Δ(n) (1.4). In particular, since L(n) ≤ 3·2^(n−1) − 2
and Δ(n) ≤ 2n − 1 for n ≥ 1, every f : {0,1}^n → {0,1} with n ≥ 1 has a circuit over B₂ with at
most 3·2^(n−1) − 2 gates and depth at most 2n − 1, and for n = 0 one with no gate. (Proved here.
The case n ≥ 2 of the first sentence is `exists_circuit_fullBasis_two`.)

Route: write f = f₀ ⊕ (x_(n−1) ∧ (f₀ ⊕ f₁)), where f₀ and f₁ are the restrictions of f to
x_(n−1) = 0 and x_(n−1) = 1. The functions f₀ and f₀ ⊕ f₁ of n − 1 variables get circuits by
induction, which gives L(n) = 2L(n − 1) + 2 and Δ(n) = Δ(n − 1) + 2 from L(2) = Δ(2) = 1; for
n = 2 the function is one gate of B₂.

*Needs:* §§1.1 and 1.4.

**Checks.**

- L(n) = 0, 1, 1, 4, 10, 22, 46 and Δ(n) = 0, 1, 1, 3, 5, 7, 9 for n = 0, …, 6; L(12) = 3070 and
  Δ(12) = 21 (used in 5.7). Against them, 3·2^(n−1) − 2 = 1, 4, 10, 22 and 2n − 1 = 1, 3, 5, 7 for
  n = 1, …, 4: the two forms agree at n = 1 only.
- The expansion by selectors, f = sel(x_(n−1), f₀, f₁), gives 1, 5 and 13 gates for n = 2, 3 and
  4, against L = 1, 4 and 10: the route through exclusive or is the cheaper one.

### 2.2 Decision trees

For a decision tree t on n variables (DecisionTreeComplexity §1.1, Tau Ceti `TauCeti.DecisionTree`),
let ι(t) be its number of inner nodes: 0 for a leaf and 1 + ι(t₀) + ι(t₁) for a node with
subtrees t₀ and t₁. The output of t has a circuit over B₂ with at most 3·ι(t) gates and depth at
most 2·depth(t). Hence D_(B₂)(f) ≤ 2·D(f), where D(f) is the least depth of a decision tree
computing f (`TauCeti.decisionTreeDepth`). (Proved here.)

Route: a leaf is a constant. The node that queries x_i is the selector sel(x_i, f₀, f₁) applied to
the outputs f₀ and f₁ of its subtrees, which adds three gates and two to the depth (1.4).

*Needs:* §§1.1 and 1.4; DecisionTreeComplexity §1.1; Tau Ceti `TauCeti.DecisionTree.eval`,
`TauCeti.DecisionTree.depth`, `TauCeti.decisionTreeDepth_le_iff`.

**Checks.**

- The tree that queries x₀ and has leaves 0 and 1 computes x₀; the bound gives three gates, while
  C_(B₂)(x₀) = 0. The bound is not attained.

### 2.3 Change of basis

Suppose that every ω ∈ Ω has a circuit over Ω′ with at most c gates and depth at most e. Then for
every f with C_Ω(f) < ⊤ (equivalently, with some circuit over Ω),

- C_Ω′(f) ≤ c·C_Ω(f) and D_Ω′(f) ≤ e·D_Ω(f) (`circuitSize_le_mul_and_circuitDepth_le_mul`).

Route: replace each gate of a circuit over Ω by a circuit over Ω′ for its function (1.2, 1.3); this
is done separately in a circuit of least size and in one of least depth. In particular:

- C_(B₂)(f) ≤ L(r)·C_(B_r)(f) and D_(B₂)(f) ≤ Δ(r)·D_(B_r)(f) for r ≥ 1, by 2.1; hence
  C_(B₂)(f) ≤ (3·2^(r−1) − 2)·C_(B_r)(f) and D_(B₂)(f) ≤ (2r − 1)·D_(B_r)(f) for r ≥ 1 and every f,
  the right sides being ⊤ when f has no circuit over B_r, since all four factors are at least 1;
- over the standard basis, C(f) ≤ 4·C_(B₂)(f) and D(f) ≤ 3·D_(B₂)(f), since every function of at
  most two variables has a circuit over {∧, ∨, ¬} with at most four gates and depth at most three.

(Proved here.)

*Needs:* §§1.2, 1.3 and 2.1.

**Checks.**

- The hypothesis C_Ω(f) < ⊤ is needed: for the empty basis the assumption holds with c = e = 0,
  and C_∅(¬x) = ⊤; without the hypothesis the conclusion would read C_Ω′(¬x) ≤ 0·⊤ = 0, false for
  Ω′ = B₂, where it is 1.
- Exclusive or (1.1) attains both constants of the standard basis: C = 4 = 4·1 and D = 3 = 3·1.
- The majority of three bits is one gate of B₃. The bound L(3)·1 = 4 for its size over B₂ is
  attained by ((a ⊕ b) ∧ (b ⊕ c)) ⊕ b, and no circuit over B₂ with three gates computes it; the
  bound (3·2^2 − 2)·1 = 10 is not attained.

### 2.4 Counting circuits

For n, s ≥ 0, at most 16^s·(n + s + 1)^(2s)·(n + s + 2) functions f : {0,1}^n → {0,1} have
C_(B₂)(f) ≤ s. (Proved here.)

Route: a function with C_(B₂)(f) ≤ s has a circuit with exactly s gates, adding unused gates, in
which every gate is binary, a unary function being a binary one that ignores its second argument.
Such a circuit is fixed by choosing, for each gate, one of 16 functions and two arguments among at
most n + s + 1 sources (n inputs, two constants and at most s − 1 earlier gates), and one output
among n + s + 2 sources.

*Needs:* §1.1; Mathlib `Fintype.card_fun`.

**Checks.**

- For n = 0 and s = 0 the bound is 2, the two constants; for n = 1 and s = 0 it is 3, the
  functions 0, 1 and x₀. Both are attained.
- For n = 0 and s = 1 the bound is 16·4·3 = 192, while only two functions of no input exist.
- The bound counts circuits whose gates are all binary. Counted with their unary gates, the
  circuits over B₂ with n = 0 inputs and exactly s = 1 gate are (16·2² + 4·2)·3 = 216 > 192, so the
  reduction to binary gates in the route is needed.

### 2.5 Functions of large size

For n ≥ 6, some f : {0,1}^n → {0,1} has C_(B₂)(f) > 2^n/(2n), that is, 2^n < 2n·C_(B₂)(f)
(`exists_two_pow_lt_mul_circuitSize`); in particular, for every n ≥ 7 some f : {0,1}^n → {0,1} has
C_(B₂)(f) > 2^n/(2n). (Proved here.)

Route: with s = ⌊2^n/(2n)⌋, the bound of 2.4 is below 2^(2^n), the number of functions. For n ≥ 8,
4(n + s + 1) ≤ 2^(n−1), so the logarithm of the bound is at most 2s(n − 1) + log₂(n + s + 2), which
is less than 2^n; for n = 6 and n = 7 the bound is evaluated. (Proved here. Savage, Theorem 2.12.1,
p. 77, gives the asymptotic form over the standard basis: for 0 < ε < 1 and n beyond an explicit
threshold, all but a fraction 2^(−(ε/2)·2^n) of the functions have size at least (1 − ε)·2^n/n
less a lower-order term.)

*Needs:* §2.4.

**Checks.**

- The logarithm to base 2 of the bound of 2.4 is about 34.34 for n = 5 and s = 3, above 32, so the
  counting says nothing for n = 5; it is about 59.55 < 64 for n = 6, s = 5 and about 113.74 < 128
  for n = 7, s = 9.
- For n = 7 the largest C_(B₂)(f) lies between 2^7/14 ≈ 9.14 (exclusive) and L(7) = 94 (2.1).
- For n = 1 and n = 2, 2^n/(2n) = 1 and every f has C_(B₂)(f) ≤ L(n) = 1 (2.1), so no f exceeds
  the bound: the statement needs its lower bound on n.

### Examples

Truth-table circuits for n ≤ 4 (2.1); the decision tree for one variable (2.2); exclusive or over
the standard basis and the majority of three bits (2.3); circuits with a unary gate (2.4); the
counting bound at n = 5, 6, 7 and its failure at n = 1, 2 (2.5).

### Dependencies

2.1 needs 1.1 and 1.4. 2.2 needs 1.1 and 1.4, and DecisionTreeComplexity §1.1. 2.3 needs 1.2, 1.3
and 2.1. 2.4 needs 1.1. 2.5 needs 2.4.

## Layer 3: gate equations

The equations that say "each gate has the value of its function on its arguments", their unique
solution, their clauses, their pairwise form, and the checking of a layered computation cell by
cell.

Throughout, C is a circuit over Ω with n inputs, gates G_1, …, G_s of fan-in at most r, and p
outputs. Its *gate equations* in the unknowns x ∈ {0,1}^n and v ∈ {0,1}^s are
v_k = ω_k(arguments of G_k, read from x, the constants and v) for k = 1, …, s
(`BoolCircuit.GateEqs`), and Sol(C) is the set of their solutions (x, v). For (x, v) ∈ Sol(C),
out(x, v) ∈ {0,1}^p reads the outputs from x, the constants and v.

### 3.1 The unique solution

For each x ∈ {0,1}^n the gate equations have exactly one solution v, the values of the gates of C
on x (`BoolCircuit.gateEqs_iff`). (Proved here; OAI26lib: Tensor/Diagonal/DSLRealize.lean, WirePlan,
a system of k equations in k unknowns, each applying a function of max(4, w) arguments read among
the constants, the inputs and the unknowns, with no order imposed on the unknowns read, whose field
trace_iff says that at each input the solutions are exactly one assignment, the trace; and
Makes.realize, which builds such a system computing the derived bits from a derivation of k steps
over B_max(4,w), the form of the statement there.)

Route: induction on k, since the argument of G_k reads only v_l with l < k.

*Needs:* §1.1.

**Checks.**

- If a gate could read itself, uniqueness would fail in both directions. The equation v = ¬v has
  no solution in {0,1}, since 0 ≠ ¬0 = 1 and 1 ≠ ¬1 = 0, and the equation v = v has the two
  solutions 0 and 1. A circuit of 1.1 has neither equation, because the arguments of G_k are
  among the inputs, the constants and the G_l with l < k.

### 3.2 Solutions and inputs

The map (x, v) ↦ x is a bijection Sol(C) → {0,1}^n, and out(x, v) = C(x) on Sol(C). Hence:

- for every map w from {0,1}^p to an additive commutative monoid,
  Σ_((x,v) ∈ Sol(C)) w(out(x, v)) = Σ_x w(C(x));
- for Y ⊆ {0,1}^p, the solutions with out(x, v) ∈ Y are as many as the x with C(x) ∈ Y.

(Proved here; OAI26lib: HeckeWeil/Flats/Diag/Program.lean, Eqn, Sat and program. From a derivation
of f in k binary steps (1.5) on n input bits it builds one equation of two arguments for each
variable of a finite set V of at least width + n + k elements, where width is the length of the
output code. For every weight w with rational values, the sum of w over the satisfying assignments,
read through a decoder of the outputs, is the sum of w(f(x)) over the inputs: the first bullet over
B₂ with values in ℚ.)

*Needs:* §3.1; Mathlib `Equiv.sum_comp`.

### 3.3 Clauses

For a gate G_k of arity m and each a ∈ {0,1}^m, the clause "some argument j has a value different
from a_j, or v_k = ω_k(a)" holds exactly when the equation of G_k holds at the pattern a; an
argument that is a constant drops out of the clause, and the clause is omitted when the constant
differs from a_j. The clauses of all gates form a formula in conjunctive normal form over the
variables x_0, …, x_(n−1), v_1, …, v_s, in the sense of PropositionalSatisfiability §1.1 (Tau Ceti
`TauCeti.Propositional.CNF`):

- it has at most 2^r·s clauses, each with at most r + 1 literals; over B₂, at most four clauses of
  at most three literals per gate;
- its models are exactly the points of Sol(C);
- in particular, for every circuit of fan-in at most r there is a formula in conjunctive normal
  form over x_0, …, x_(n−1), v_1, …, v_s with at most 2^r·s clauses, each of at most r + 1
  literals, whose models are exactly the points of Sol(C) (`BoolCircuit.exists_cnf_models_iff`);
- for every output o of C, the clause asserting o is the unit clause of o when o is an input or a
  gate. When o is a constant, the literal "o = 1" is treated as a literal on a constant argument
  above: for the constant 1 it is true and nothing is added, and for the constant 0 it is false and
  deleted, which adds the empty clause. The formula with the clause asserting o is satisfiable if
  and only if o is 1 at some x.

(Proved here.) Comparisons, not used: the Tseitin transformation of PropositionalSatisfiability
§2.3 is the case of the circuit of subformulas of a formula, with the clauses of each connective
merged; the proof of Savage, Theorem 3.9.7, p. 133, writes the merged clauses for the standard basis
and proves equisatisfiability, without the uniqueness of 3.1; and Lean core's and-inverter graphs
satisfy `Std.Sat.AIG.toCNF_equisat`, equisatisfiability of their clause form.

*Needs:* §§3.1 and 3.2; PropositionalSatisfiability §1.1; Tau Ceti `TauCeti.Propositional.Clause`,
`TauCeti.Propositional.CNF`, `TauCeti.Propositional.Models`, `TauCeti.Propositional.Satisfiable`.

**Checks.**

- For one gate v = x ∧ y the four clauses are x ∨ y ∨ ¬v, x ∨ ¬y ∨ ¬v, ¬x ∨ y ∨ ¬v and
  ¬x ∨ ¬y ∨ v; they have the same models as the three Tseitin clauses ¬v ∨ x, ¬v ∨ y and
  v ∨ ¬x ∨ ¬y.
- For the circuit with no input, no gate and one output, the gate formula is empty and has one
  model, the assignment of the empty set of variables. With the output the constant 1 nothing is
  added and the formula stays satisfiable; with the constant 0 the empty clause is added and no
  model remains. Both agree with whether the output is 1 at the single input, and a rule that
  asked for a unit clause on the output would have no variable to put in it.

### 3.4 Cell-by-cell checking

The data are finite sets I and Q, integers d ≥ 1 and T ≥ 0, a start A₀ : I → Q, and for t < T and
i ∈ I indices ν_(t,i)(1), …, ν_(t,i)(d) ∈ I and a map δ_(t,i) : Q^d → Q. The *run* is the array A on
{0, …, T} × I with A(0, ·) = A₀ and A(t + 1, i) = δ_(t,i)(A(t, ν_(t,i)(1)), …, A(t, ν_(t,i)(d))).

- An array B on {0, …, T} × I with B(0, ·) = A₀ is the run if and only if every cell (t + 1, i)
  with t < T satisfies its local equation.
- Let e : Q → {0,1}^q be injective, q ≥ 1, and T·#I ≥ 1. Consider the map that sends words
  u_(t,i) ∈ {0,1}^q, for 1 ≤ t ≤ T and i ∈ I, to 1 exactly when every u_(t,i) is a code e(B(t, i))
  and B, with B(0, ·) = A₀, is the run. It has a circuit over B₂ with at most
  T·#I·L((d + 1)q) + T·#I − 1 gates and depth at most Δ((d + 1)q) + ⌈log₂(T·#I)⌉. Since
  (d + 1)q ≥ 2, L((d + 1)q) = 3·2^((d+1)q−2) − 2, so in particular it has a circuit over B₂ with at
  most T·#I·(3·2^((d+1)q−1) − 2) + T·#I − 1 gates.

Route: the check of the cell (t + 1, i) is a function of at most (d + 1)q bits, those of the cell
and of its d arguments, the arguments at time 0 being the constants e(A₀); it fails on a word that
is not a code. Each check has the circuit of 2.1, and a balanced tree of T·#I − 1 conjunctions joins
them (1.4). When T·#I = 0 the map is the constant 1. (Proved here.)

*Needs:* §§1.4 and 2.1; Mathlib `Nat.clog`.

**Checks.**

- Q = {0, 1, 2} coded on q = 2 bits leaves the word 11 unused; an input with u_(1,i) = 11 is
  rejected by the check of the cell (1, i) even when no later cell reads it, since e(δ(…)) ≠ 11.

### 3.5 The pairwise form

Let C have one output and fan-in at most r, and let q ≥ r. For x ∈ {0,1}^n, let h_k(x) ∈ {0,1}^q
list the values on x of the arguments of G_k, padded with zeros. Let 𝒯 be the set of rows
(x, h_1(x), …, h_s(x)) (`BoolCircuit.argRow`) for the x at which the output of C is 1, a table
with n + s columns: n columns of one bit and s columns of q bits. If n + s ≥ 1, a row
(x, y) ∈ {0,1}^n × ({0,1}^q)^s lies in 𝒯 if and only if, for every two columns, equal or
distinct, some row of 𝒯 agrees with (x, y) in both (`RowsAgreeAt`,
`BoolCircuit.mem_acceptedRows_iff`). (Proved here; OAI26lib: Tensor/Diagonal/DSLLift.lean,
JointPairs and lift, a form of the statement with the input bits repeated as words of length q.)

Route: the conditions defining 𝒯 each involve at most two columns: an entry of y_k equals an input
x_i, or a constant, or ω_l(y_l) for an earlier gate; a padding entry is 0; and the output is 1, a
condition on one column. Each holds on every row of 𝒯, so a row that agrees with 𝒯 on every pair of
columns satisfies them all, and induction on k gives y_k = h_k(x). If 𝒯 is empty, no row passes,
because at least one column exists.

*Needs:* §§1.1 and 3.1.

**Checks.**

- Let C have inputs x₀, x₁, one gate x₀ ⊕ x₁, which is its output, and q = 2. Then
  𝒯 = {(1, 0, (1,0)), (0, 1, (0,1))}. The row (1, 1, (1,0)) agrees with a row of 𝒯 in each single
  column but with none in the pair of columns x₁ and y₁, and it is not in 𝒯.
- With n + s = 0, the circuit with no input, no gate and output 0 has 𝒯 empty, and the empty row
  passes the condition vacuously: the hypothesis n + s ≥ 1 is needed.

### Examples

Two self-referential equations (3.1); the clauses of one ∧ gate and the constant outputs (3.3); an
unused code in a checked array (3.4); the table of exclusive or (3.5).

### Dependencies

3.1 needs 1.1. 3.2 needs 3.1. 3.3 needs 3.1 and 3.2, and PropositionalSatisfiability §1.1. 3.4 needs
1.4 and 2.1. 3.5 needs 1.1 and 3.1.

## Layer 4: codes of integers on words

Words as numerals, two's complement, the offset code and signed digits.

### 4.1 Words and numerals

The composite of `finTwoEquiv` on each bit, `finFunctionFinEquiv` and `BitVec.equivFin` is an
equivalence between {0,1}^n and `BitVec n`, the *word equivalence*, under which `BitVec.toNat`
is num and bit i of the vector is b_i. Hence num is a bijection from {0,1}^n onto [0, 2^n), and
b_i is `Nat.testBit` of num(b) at i. Only the equivalence and these two identities are stated
here; the arithmetic of `BitVec` is Lean core's. (Proved here.)

*Needs:* Mathlib `finTwoEquiv`, `finFunctionFinEquiv`, `finFunctionFinEquiv_apply`,
`BitVec.equivFin`; Lean core `BitVec.toNat_ofFin`, `BitVec.getLsbD_ofFin`, `BitVec.testBit_toNat`.

**Checks.**

- The word (b₀, b₁, b₂) = (1, 1, 0) has num 3, not 6: b₀ is the least significant bit.

### 4.2 Two's complement

For a word x of length w ≥ 1, toInt x = num(x) − 2^w·x_(w−1) (`BitVec.toInt_eq_toNat_cond`), with
−2^(w−1) ≤ toInt x < 2^(w−1) (`BitVec.le_toInt`, `BitVec.toInt_lt`); toInt is injective
(`BitVec.toInt_inj`) and is preserved by repeating the top bit (`BitVec.toInt_signExtend`). These
are cited from Lean core. Stated here:

- every z with |z| ≤ 2^n is toInt of a word of length n + 2, and no word of length n + 1 has
  toInt 2^n;
- for w ≥ 1, the word x′ obtained from x by complementing bit w − 1 has
  num(x′) = toInt x + 2^(w−1); hence toInt x < toInt y if and only if num(x′) < num(y′), so the
  signed order is the numeral order of the flipped words.

(Proved here; OAI26lib: Tensor/Diagonal/DSL.lean, Codec.signed, the code of |z| ≤ 2^n by the n + 2
low bits of z.)

*Needs:* §4.1; Lean core `BitVec.toInt_eq_toNat_cond`, `BitVec.le_toInt`, `BitVec.toInt_lt`,
`BitVec.toInt_inj`, `BitVec.toInt_signExtend`, `BitVec.toInt_ofInt_eq_self`.

**Checks.**

- For w = 3, the word (1, 0, 1) has num 5 and toInt −3; flipping its top bit gives (1, 0, 0), with
  num 1 = −3 + 4.
- For n = 0, z = 1 is toInt of the word (1, 0) of length 2, but the words of length 1 have toInt 0
  and −1 only.

### 4.3 The offset code

For m ≥ 0 and w = ⌈log₂(2m + 1)⌉, the map sending z with |z| ≤ m to the word of length w with
num = z + m is injective and order-preserving, and no shorter length admits an injective code of
the 2m + 1 values. (Proved here; OAI26lib: HeckeWeil/Flats/Wire/Int.lean, Signed and Signed.equiv,
the integers z with |z| ≤ m and the bijection z ↦ z + m onto {0, …, 2m}, through which they are
coded: the code of this section, without the statement on its length.)

*Needs:* §4.1; Mathlib `Nat.clog`, `Nat.clog_le_iff_le_pow`, `Nat.le_pow_clog`.

**Checks.**

- For m = 2, w = 3: the values −2, …, 2 get num 0, …, 4, and two bits carry only four values. For
  m = 0, w = 0 and the single value 0 has the empty code.

### 4.4 Signed digits

A *signed-digit string* of length m is d ∈ {−1, 0, 1}^m with value Σ d_j·2^j.

- (i) Every z with |z| ≤ 2^m is Σ_(j≤m) d_j·2^j with d_j ∈ {0, 1} for j < m and
  d_m = ⌊z/2^m⌋ ∈ {−1, 0, 1}.
- (ii) The strings of length m + 1 represent exactly the z with |z| ≤ 2^(m+1) − 1, each uniquely if
  and only if m = 0.
- (iii) *Carry-free addition.* For strings x, y of length m let s_i = x_i + y_i, with
  s_(−1) = s_(−2) = 0. Choose the transfer and the interim digit (t_(i+1), u_i) by: (±1, 0) if
  s_i = ±2 and (0, 0) if s_i = 0; if s_i = 1, (1, −1) when s_(i−1) ≥ 1 and (0, 1) otherwise; if
  s_i = −1, (−1, 1) when s_(i−1) ≤ −1 and (0, −1) otherwise. Put t_0 = 0, z_i = u_i + t_i for i < m
  and z_m = t_m. Then every z_i lies in {−1, 0, 1}, the value of z is the sum of the values of x and
  y, and z_i depends only on the digits of x and y at the positions i, i − 1 and i − 2.

(Proved here; OAI26lib: HeckeWeil/Flats/Stamp/Series.lean, exists_digits, a form of (i): a rational
x satisfying its hypothesis Coeff m x, which makes x an integer with |x| ≤ 2^m, is Σ_(j≤m) d_j·2^j
for some d ∈ {−1, 0, 1}^(m+1), no digit being prescribed.)

*Needs:* Lean core `Int.mul_ediv_add_emod`, `Int.emod_nonneg`, `Int.emod_lt_of_pos`.

**Checks.**

- In (i), z = −2^m gives d_m = ⌊−2^m/2^m⌋ = −1 and the remainder 0, so every other digit is 0;
  z = 2^m gives d_m = 1 and the same zeros. Both ends of the range |z| ≤ 2^m are reached through
  the top digit alone.
- x = (1, 1) and y = (1, 0) (values 3 and 1): s = (2, 1), (t₁, u₀) = (1, 0), (t₂, u₁) = (1, −1),
  so z = (0, 0, 1), of value 4.
- Choosing (0, 1) at s_i = 1 regardless of s_(i−1) would give z₁ = 1 + 1 = 2 on that input: the
  look-back is needed.
- (1, 0) + (0, 1) gives z = (1, −1, 1), of value 3, which is not the binary string (1, 1, 0) of 3.

### Examples

A word and its numeral (4.1); a two's-complement word and its flip (4.2); the offset code for
m = 2 (4.3); the ends of the range of (i) and two carry-free sums (4.4).

### Dependencies

4.2 needs 4.1. 4.3 needs 4.1. 4.4 needs only the libraries.

## Layer 5: linear-size arithmetic

Circuits over B₂ for addition, subtraction, comparison, equality, two's complement and signed
digits. Their correctness reduces to Lean core's identities for `BitVec` through 4.1: what is new is
the circuit and its count. At width zero every output is a constant or an input, so no gate is
needed; the adder with a carry bit c returns c (`BitVec.carry_zero`).

### 5.1 Addition

For n ≥ 1, the map (x, y) ↦ x + y from two words of length n to one of length n + 1 (num of the
output is num x + num y) has a circuit over B₂ with at most 5n − 3 gates and depth at most 2n − 1
(`exists_adder`).
With a carry bit c, (x, y, c) ↦ x + y + c has one with at most 5n gates and depth at most 2n + 1.
Over B_r with r ≥ 3, both have circuits with at most 2n gates and depth at most n. The top bit and
the low n bits of the output are the two components of `BitVec.adc`. (Savage, Theorem 2.7.1,
p. 60: the ripple adder over {∧, ∨, ⊕}, of size 5n − 3, with the depth bound 3n − 2. OAI26lib:
Tensor/Diagonal/DSLArithmetic.lean, Low.add_carry, the n low bits of x + y + c, for integers read
through their bits, in 2n steps over B_max(4,w), a parity and a carry of three bits per position;
HeckeWeil/Flats/Wire/Nat.lean, ALU.add_cost, x + y + c for x, y < 2^n with 16n binary gates.)

Route: the ripple adder; correctness is `BitVec.add_eq_adc` with `BitVec.carry`.

*Needs:* §§1.1, 1.4 and 4.1; Lean core `BitVec.adc`, `BitVec.carry`, `BitVec.add_eq_adc`.

**Checks.**

- For n = 1 the adder is x₀ ⊕ y₀ and x₀ ∧ y₀: 2 = 5·1 − 3 gates, depth 1. For n = 2 it has 7 gates
  and depth 3.
- For n = 4 the ripple adder has exactly 2 + 3·5 = 17 = 5·4 − 3 gates, and its top output, the last
  carry, has depth 7 = 2·4 − 1.

### 5.2 Subtraction with borrow

For n ≥ 1, (x, y) ↦ (x − y mod 2^n, [num x < num y]) has a circuit with at most 5n − 3 gates and
depth at most 2n − 1. Correctness is `BitVec.getLsbD_sub` and `BitVec.ult_eq_not_carry`.
(OAI26lib: Tensor/Diagonal/DSLArithmetic.lean, Low.sub, the n low bits of x − y in 3n steps over
B_max(4,w); HeckeWeil/Flats/Wire/Nat.lean, ALU.sub_cost, the borrow [x < y + c] and the difference
x − (y + c) truncated at 0, for x, y < 2^n, with 16n binary gates.)

*Needs:* §5.1; Lean core `BitVec.getLsbD_sub`, `BitVec.ult_eq_not_carry`, `BitVec.ult_iff_lt`.

**Checks.**

- For n = 4 the subtractor of the route has exactly 17 = 5·4 − 3 gates, and its last borrow
  [num x < num y] has depth 7 = 2·4 − 1.

### 5.3 Comparison

For n ≥ 1, (x, y) ↦ [num x < num y] and (x, y) ↦ [num x ≤ num y] each have a circuit with at most
4n − 3 gates and depth at most 2n − 1 (`exists_comparators`): the borrow chain of 5.2 without the
difference bits.
(OAI26lib: HeckeWeil/Flats/Wire/Nat.lean, Cost.ltN, [x < y] for x, y < 2^n with 16n binary gates
beyond those that give x and y.)

*Needs:* §5.2.

**Checks.**

- For n = 1, [x < y] is the single gate ¬x₀ ∧ y₀.
- For n = 4 the borrow chain has exactly 1 + 4·3 = 13 = 4·4 − 3 gates and depth 7 = 2·4 − 1, for
  [x < y] and for [x ≤ y] alike.

### 5.4 Equality

For n ≥ 1, (x, y) ↦ [x = y] has a circuit with at most 2n − 1 gates and depth at most
1 + ⌈log₂ n⌉: n gates comparing bits and a balanced tree of n − 1 conjunctions.

*Needs:* §§1.1 and 1.4; Mathlib `Nat.clog`.

**Checks.**

- For n = 3: 5 gates and depth 3 = 1 + ⌈log₂ 3⌉.
- For n = 4: 7 = 2·4 − 1 gates and depth 3 = 1 + ⌈log₂ 4⌉.

### 5.5 Two's complement

For w ≥ 1, over B₂:

- negation modulo 2^w (`BitVec.neg`) has a circuit with at most 2w − 3 gates and depth at most
  w − 1 for w ≥ 2, and none for w = 1; in particular it has one with at most 2w − 2 gates for every
  w ≥ 1;
- (x, y) ↦ [toInt x < toInt y] (`BitVec.slt`) has one with at most 4w − 3 gates and depth at most
  2w − 1, the comparison of 5.3 on the flipped words of 4.2;
- addition modulo 2^w (`BitVec.add`) has one with at most 5w − 6 gates and depth at most 2w − 2 for
  w ≥ 2, and one gate for w = 1; toInt of the sum is toInt x + toInt y whenever that lies in
  [−2^(w−1), 2^(w−1)) (`BitVec.toInt_add`).

(Savage, Section 2.8, pp. 61–62: two's-complement codes, and subtraction by complement and
addition.)

*Needs:* §§4.2, 5.1 and 5.3; Lean core `BitVec.neg_eq_not_add`, `BitVec.toNat_neg`,
`BitVec.slt_iff_toInt_lt`, `BitVec.toInt_add`.

**Checks.**

- For w = 3, negation sends (1, 0, 0) (toInt 1) to (1, 1, 1) (toInt −1), with 3 gates.
- For w = 3, toInt 3 + toInt 1 = 4 is out of range and the sum mod 8 is (0, 0, 1), with toInt −4:
  the range hypothesis is needed.

### 5.6 Signed digits to two's complement

For m ≥ 1, a signed-digit string coded by two words p, q of length m, digit p_i − q_i, has value
num p − num q. The map (p, q) ↦ the word of length m + 1 whose toInt is num p − num q has a circuit
with at most 5m − 3 gates and depth at most 2m − 1: it is the subtractor of 5.2, with the borrow as
top bit. (Proved here.)

*Needs:* §§4.2 and 5.2.

### 5.7 Carry-free addition

For m ≥ 1, code each digit of {−1, 0, 1} by two bits (p, q) with value p − q, and the digits of the
sum by (1, 0), (0, 0) and (0, 1). The map sending codes of x, y ∈ {−1, 0, 1}^m to the code of the
string z of 4.4(iii) has a circuit over B₂ with at most 2(m + 1)·L(12) = 2(m + 1)(3·2^10 − 2) gates
and depth at most Δ(12) = 21; in particular, as L(12) ≤ 3·2^11 − 2 and Δ(12) ≤ 23, it has one with
at most 2(m + 1)(3·2^11 − 2) gates and depth at most 23 for every m ≥ 1. (Proved here.)

Route: each z_i depends on the digits at three positions of x and of y, twelve bits (4.4), and each
of its two bits has the circuit of 2.1; juxtapose them (1.4).

*Needs:* §§1.4, 2.1 and 4.4.

### Examples

Adders for n = 1, 2 and 4 (5.1); the subtractor for n = 4 (5.2); the one-gate comparison and the
four-bit borrow chain (5.3); equality for n = 3 and 4 (5.4); negation and an overflowing sum for
w = 3 (5.5).

### Dependencies

5.1 needs 1.1, 1.4 and 4.1. 5.2 needs 5.1. 5.3 needs 5.2. 5.4 needs 1.1 and 1.4. 5.5 needs 4.2, 5.1
and 5.3. 5.6 needs 4.2 and 5.2. 5.7 needs 1.4, 2.1 and 4.4.

## Layer 6: quadratic-size arithmetic

Schoolbook multiplication and restoring division over B₂.

### 6.1 Multiplication

For a, b ≥ 1, the map from a word x of length a and a word y of length b to the word of length
a + b with num = num x·num y has a circuit over B₂ with at most ab + (b − 1)(5a − 3) gates
(`exists_multiplier`). For a = b = n this is 6n² − 8n + 3. (Proved here; OAI26lib:
HeckeWeil/Flats/Wire/Arith.lean, Cost.mulNat, x·y for natural numbers with span(x)·c·(1 + span(x) +
span(y)) binary gates beyond those that give x and y, where span is the bit length of the largest
value and the file writes the constant c as 2048.)

Route: the ab products x_i ∧ y_j, and b − 1 additions of 5.1, each adding a shifted row to the top
a bits of the running sum. Correctness is `BitVec.toNat_mul` after widening, with the shift-and-add
recursion `BitVec.mulRec`.

*Needs:* §§1.3 and 5.1; Lean core `BitVec.toNat_mul`, `BitVec.mulRec`, `BitVec.getLsbD_mul`.

**Checks.**

- 6n² − 8n + 3 = 1, 11, 33, 67 for n = 1, 2, 3, 4; for n = 1 the product is the single gate x₀ ∧ y₀.

### 6.2 Division

For n ≥ 1, the map (x, d) ↦ (q, ρ) on words of length n with num q = ⌊num x/num d⌋ and
num ρ = num x mod num d has a circuit over B₂ that computes it on the inputs with num d ≥ 1, with
at most 8n² + 3n gates (`exists_divider`, the quotient in the first n outputs); on d = 0 this
restoring circuit outputs (2^n − 1, x). With Lean core's
convention x/0 = 0 and x mod 0 = x (`BitVec.udiv_zero`, `BitVec.umod_zero`), the map
(x, d) ↦ (x/d, x mod d) of `BitVec` has a circuit with at most 8n² + 5n − 1 gates on all inputs.
(Proved here; OAI26lib: HeckeWeil/Flats/Wire/Arith.lean, Cost.qrNat, the quotient and remainder of
natural numbers, with the same convention at d = 0, within the bound that 6.1 cites from the same
file, its constant written as 65536 in place of 2048 and span(d) in place of span(y): a form of the
second circuit.)

Route: n restoring steps, each a subtraction with borrow (5.2) and a selector on words; correctness
for d ≠ 0 is `BitVec.udiv_eq_divRec` and `BitVec.umod_eq_divRec`. The second circuit masks q with
[d ≠ 0].

*Needs:* §§1.3, 1.4 and 5.2; Lean core `BitVec.divRec`, `BitVec.udiv_eq_divRec`,
`BitVec.umod_eq_divRec`, `BitVec.udiv_zero`, `BitVec.umod_zero`.

**Checks.**

- For n = 2, x = (0, 1) (num 2) and d = 0 the restoring circuit outputs q = (1, 1) (num 3) and
  ρ = x, while Lean core's convention gives q = 0: the two maps differ exactly on d = 0.
- Each restoring step is a subtraction with borrow on n + 1 bits, 5(n + 1) − 3 gates, one negation
  giving the quotient bit and n selectors, 3n gates: 8n + 3 gates. So the restoring circuit has
  exactly 8n² + 3n = 38, 81 and 140 gates for n = 2, 3 and 4.

### 6.3 Low bits of a product

For w ≥ 1, the w low bits of the product of two words of length w are the `BitVec` product, which
has a circuit with at most 6w² − 8w + 3 gates (6.1, deleting outputs). Its toInt is toInt x·toInt y
whenever that product lies in [−2^(w−1), 2^(w−1)) (`BitVec.toInt_mul`). (Proved here; OAI26lib:
Tensor/Diagonal/DSLArithmetic.lean, Low.mul, the n low bits of x·y, for integers read through their
bits, in 3n² steps over B_max(4,w).)

*Needs:* §§1.2, 4.2 and 6.1; Lean core `BitVec.toInt_mul`.

**Checks.**

- For w = 2: (1, 1)·(1, 1) gives (1, 0), and (−1)·(−1) = 1; (0, 1)·(0, 1) gives (0, 0), while
  (−2)·(−2) = 4 is out of range.

### Examples

The products for n ≤ 4 (6.1); division by zero under the two conventions and the restoring circuits
for n = 2, 3 and 4 (6.2); an overflowing signed product (6.3).

### Dependencies

6.1 needs 1.3 and 5.1. 6.2 needs 1.3, 1.4 and 5.2. 6.3 needs 1.2, 4.2 and 6.1.

## Layer 7: lookup and fixed-width encodings

Table lookup and the validity tests of encodings, over B₂.

### 7.1 Lookup

For n ≥ 0 and w ≥ 0, the map (z_0, …, z_(2^n−1), a) ↦ z_(num a), with z_i ∈ {0,1}^w and a ∈ {0,1}^n,
has a circuit with at most 3w(2^n − 1) gates and depth at most 2n: a tree of selectors on words.
(Proved here.)

*Needs:* §§1.3, 1.4 and 4.1.

**Checks.**

- For n = 1 and w = 1 it is one selector, 3 gates and depth 2.
- For n = 2 and 3 and w = 1 the tree has 3 and 7 selectors: 9 and 21 gates, depth 4 and 6.

### 7.2 Encodings and validity tests

An *encoding* of a set Y on w bits is an injective e : Y → {0,1}^w, and its *validity test* is the
indicator of e(Y) on {0,1}^w.

- For 1 ≤ N ≤ 2^w, the test [num u < N] of the numeral encoding of {0, …, N − 1} has a circuit with
  at most w gates, with at most w − 1 when w = ⌈log₂ N⌉ and N < 2^w, and with none when N = 2^w.
  In particular, for N ≥ 2 and w = ⌈log₂ N⌉ the test [num u ≤ N − 1] has a circuit with at most
  4w − 3 gates.
- The offset code of 4.3 has the test [num u < 2m + 1], with at most w − 1 gates for m ≥ 1.
- The two's-complement encoding of [−2^(w−1), 2^(w−1)) on w ≥ 1 bits (4.2) uses every word: its
  test is the constant 1, with no gate.
- The two's-complement encoding of {z : |z| ≤ 2^n} on n + 2 bits (4.2) has a test with at most
  n + 3 gates for n ≥ 1 and one gate for n = 0; in particular one with at most 8n + 11 gates for
  every n ≥ 0.

(Proved here; OAI26lib: Tensor/Diagonal/DSL.lean, Codec, an injective presentation by bits, and
Fast, a presentation whose validity test is cheap; HeckeWeil/Flats/Wire/Bus.lean, Valid, the
validity of a code, and Ready, codes on w bits whose validity test has at most 1024·w binary
gates.)

*Needs:* §§1.1, 4.2 and 4.3.

**Checks.**

- For N = 5 and w = 3, [num u < 5] is ¬u₂ ∨ (¬u₁ ∧ ¬u₀), two gates, against 4w − 3 = 9; for
  n = 1 the signed test needs at most 4 gates, against 8n + 11 = 19.
- For n = 0 the valid words of length 2 are those with toInt −1, 0, 1, and the test rejects only
  (0, 1), of toInt −2: the single gate ¬(u₁ ∧ ¬u₀).
- For N = 0, w = ⌈log₂ 0⌉ = 0 and N < 2^w, so the second clause would allow w − 1 = −1 gates: the
  hypothesis N ≥ 1 is needed. For N = 3 and w = 2 it allows one gate, and [num u < 3] is
  ¬(u₁ ∧ u₀).

### 7.3 Products, options and disjoint unions

Let e and e′ encode Y and Y′ on w and w′ bits with tests of c and c′ gates.

- Y × Y′, coded by concatenation, has a test with at most c + c′ + 1 gates, and Y^k, for k ≥ 1, one
  with at most k·c + k − 1.
- For w ≥ 1, the *option code* of Y ∪ {⊥} on 1 + w bits, a flag followed by w payload bits, codes
  y by (1, e(y)) and ⊥ by (0, 0^w). Its test is (flag ∧ test of e) ∨ (¬flag ∧ every payload bit
  is 0), with at most c + w + 2 gates. The code with the flag complemented, y ↦ (0, e(y)) and
  ⊥ ↦ (1, 0^w), has a test with at most c + w + 2 gates as well.
- For w, w′ ≥ 1, the *disjoint-union code* of Y ⊔ Y′ on w + w′ + 2 bits is the pair of the two
  option codes with exactly one flag set: y ↦ ((1, e(y)), (0, 0^(w′))) and
  y′ ↦ ((0, 0^w), (1, e′(y′))). The flags tell the two parts apart, so it is injective, and its
  test, the conjunction of the two option tests and [the flags differ], has at most
  c + c′ + w + w′ + 7 gates. The code of Y ⊔ Y′ on 1 + max(w, w′) bits by a tag bit and the code
  padded with zeros has a test with at most c + c′ + w + w′ + 7 gates as well.

Route: the option test is an ∨-tree over the payload (w − 1 gates), the gate flag ∧ test, the
gate ¬flag ∧ ¬(the ∨-tree) of B₂ and their disjunction; the union test is the two option tests,
one exclusive or of the flags and two conjunctions, (c + w + 2) + (c′ + w′ + 2) + 3 gates.

(Proved here; OAI26lib: Tensor/Diagonal/DSL.lean, the constructions Codec.prod, Codec.option and
Codec.sum: Codec.option is the option code, with flag 1 on the elements of Y and 0 at ⊥, and
Codec.sum restricts the product of the two option codes to the pairs with exactly one flag set, on
2 + w + w′ bits, the disjoint-union code. HeckeWeil/Flats/Wire/Bus.lean has the instances of Ready
for products and for Option, whose code also has flag 1 on the elements of Y and the zero word at
⊥: a form of the first two bullets, with the bound 1024 times the length of the code.)

*Needs:* §§1.3 and 1.4.

**Checks.**

- For Y = Y′ = {0, 1} coded by the identity on one bit (c = c′ = 0, the test the constant 1), the
  option code accepts the words (flag, payload) = (0, 0), (1, 0) and (1, 1) and rejects (0, 1),
  while the code with the flag complemented rejects (1, 1) instead. The disjoint-union code accepts
  4 of the 16 words on 4 bits, (1, 0, 0, 0), (1, 1, 0, 0), (0, 0, 1, 0) and (0, 0, 1, 1), while
  the tag code accepts all 4 words on 2 bits.

### 7.4 Fixed-point numbers and rationals

- *Fixed point.* For a, b ≥ 0 and W = a + b + 1, the numbers of 2^(−b)ℤ ∩ [−2^a, 2^a) are coded by
  the two's-complement word of 2^b·x on W bits. Every word is a valid code, the order has a circuit
  with at most 4W − 3 gates (5.5), and the sum modulo 2^W has one with at most 5W − 6 gates for
  W ≥ 2; it is the sum of the numbers whenever that lies in the range.
- *Rationals.* For a ≥ 0 and b ≥ 1, the rationals p/r in lowest terms with |p| < 2^a and
  1 ≤ r < 2^b are coded by the two's-complement word of p on a + 1 bits and the word of r on b bits.
  The code is injective (`Rat.div_int_inj`), and the order p/r < p′/r′, which is p·r′ < p′·r, has a
  circuit with at most 2(W·b + (b − 1)(5W − 3)) + 4W − 3 gates, where W = a + b + 1: the products
  p·r′ and p′·r by 6.1, each of a numerator's word repeated in its top bit to W bits by a
  denominator's word (lengths W and b), of which the W low bits are kept, and a signed comparison of
  5.5. Since |p·r′| and |p′·r| are below 2^(W−1), those W bits are the two's-complement words of the
  two products.

(Proved here.)

*Needs:* §§1.2, 1.3, 1.4, 4.2, 5.5 and 6.1; Mathlib `Rat.div_int_inj`.

**Checks.**

- For a = b = 1, W = 3 and all eight words are valid, coding −2, −3/2, …, 3/2.
- The pairs (1, 2) and (2, 4) give the same rational; only (1, 2) is in lowest terms, which is what
  makes the code injective.
- For b = 0 no rational has 1 ≤ r < 1, and the bound for the order would read −6a − 3, below
  zero: the hypothesis b ≥ 1 is needed, as it is for the length of the second factor in 6.1.
- For (a, b) = (1, 1), (1, 2), (2, 1) and (2, 2), so W = 3, 4, 4 and 5, the bound for the order is
  15, 63, 21 and 81 gates, the exact size of the circuit of the route. The sets coded have 3, 7, 7
  and 15 elements, and on every pair of their codes the output is the order of the two rationals.

### Examples

The one-selector lookup and the trees for n = 2 and 3 (7.1); the tests for N = 5 and for n = 0
(7.2); the option and disjoint-union codes of one-bit sets (7.3); fixed point with a = b = 1, the
two codes of one half, and the order of rationals for 1 ≤ a, b ≤ 2 (7.4).

### Dependencies

7.1 needs 1.3, 1.4 and 4.1. 7.2 needs 1.1, 4.2 and 4.3. 7.3 needs 1.3 and 1.4. 7.4 needs 1.2, 1.3,
1.4, 4.2, 5.5 and 6.1.

## Layer 8: comparator networks on words and the bitonic networks

Throughout, T is a circuit over B₂ on 2w bits with one output, at most k gates and depth at most
e, and Y is a set with a linear order ≺, coded on w bits by a map Y → {0,1}^w through which it is
read as a set of words, such that T computes the strict test (u, v) ↦ [u ≺ v], read on the codes,
on Y × Y. The circuits of 8.1, 8.2 and 8.5 are built from T, w and the network alone: one circuit
serves every such Y on which T computes the strict test, whatever T computes on other pairs of
words. Such a test
makes the code injective: two elements with the same code would each precede the other or be
equal. A test of depth 0 is a constant or one bit of u or of v (1.1), and it exists only when Y
has at most one element: irreflexivity makes its value 0 at every (y, y) with y ∈ Y, so a constant,
or a bit of one argument, is 0 on all of Y × Y, while two distinct elements give the value 1 at one
of their two ordered pairs. When Y has at most one element the constant 0 is a test with no gate
and depth 0. So e ≥ 1 whenever Y has two elements.

### 8.1 Compare–exchange

There is a circuit over B₂, built from T alone, with at most k + 4w gates and depth at most
max(e, 1) + 2, that computes the map (u, v) ↦ (min(u, v), max(u, v)) for ≺ on Y × Y for every
coded linearly ordered set Y on which T computes the strict test; in particular, for each such Y
the map has a circuit with these counts. For w ≥ 1 and e ≥ 1 the depth bound is e + 2. For w ≥ 1
and the numeral order on all of {0,1}^w (5.3) this is at most 8w − 3 gates and depth at most
2w + 1. (Proved here.)

Route: with a = [v ≺ u], each bit is u_i ⊕ (a ∧ (u_i ⊕ v_i)) for the minimum and
v_i ⊕ (a ∧ (u_i ⊕ v_i)) for the maximum.

*Needs:* §§1.3, 1.4 and 5.3.

**Checks.**

- For w = 1 and the numeral order the bound is 5 gates, while (u ∧ v, u ∨ v) has 2: the general
  construction is not optimal on one bit.
- For the numeral order and w = 1, …, 5 the circuit of the route has exactly 8w − 3 = 5, 13, 21,
  29 and 37 gates and depth 2w + 1 = 3, 5, 7, 9 and 11.
- For the numeral order and w = 1, [u < v] takes the values 0, 1, 0, 0 at (u, v) = (0, 0), (0, 1),
  (1, 0), (1, 1): it is neither constant nor equal to u or to v, so no test of depth 0 exists on
  this set of two elements, as the opening of this layer says; the one gate ¬u ∧ v computes it, and
  k = e = 1.

### 8.2 Networks realised as circuits

For a network c on N wires (Tau Ceti `TauCeti.ComparatorNetwork N`) there is a circuit over B₂,
built from T and c alone, with at most length(c)·(k + 4w) gates and depth at most
depth(c)·(max(e, 1) + 2), which is depth(c)·(e + 2) for w ≥ 1 and e ≥ 1, that computes the map
y ↦ `TauCeti.ComparatorNetwork.apply` c y on Y^N, a word of N·w bits, for every coded linearly
ordered set Y on which T computes the strict test (`exists_circuit_network_apply`); in
particular, for each such Y the map has a circuit over B₂ with these counts. If no comparator of
c joins a wire to itself, the circuit of the route, built from the test padded to exactly k gates,
has exactly length(c)·(k + 4w) gates. If c sorts `Bool`, its output on Y^N is sorted for ≺
(`TauCeti.ComparatorNetwork.sorts_of_sorts_bool`, ComparisonSortingAndSelection §4.2).
(Proved here; OAI26lib: HeckeWeil/Flats/Sort/Reorder.lean, act_cost, a form of the statement for
the networks of HeckeWeil/Flats/Sort/Pass.lean, lists of layers on 2^h wires, run with a
comparison of k gates, with a gate bound of another form: 2^h·1024·(1 + k + width) per layer,
where width is the number of bits of a record, and no bound on the depth.)

Route: one compare–exchange of 8.1 per comparator (i, j) with i ≠ j, none for (i, i), composed in
the order of the list (`TauCeti.ComparatorNetwork.apply_append`); along every wire the depth grows
by at most max(e, 1) + 2 per comparator counted by `TauCeti.ComparatorNetwork.wireDepth`. The
outputs of a compare–exchange on Y × Y lie in Y, and every compare–exchange is built from T, so
the circuit does not depend on Y. A test with fewer than k gates is first padded to exactly k by
unused gates, which read constants and change neither the function computed nor the
depth (1.1); the compare–exchange of 8.1 then has exactly k + 4w gates: the test and four gates per
bit.

*Needs:* §§1.3, 1.4 and 8.1; ComparisonSortingAndSelection §§4.1 and 4.2; Tau Ceti
`TauCeti.ComparatorNetwork`, `TauCeti.comparator`, `TauCeti.ComparatorNetwork.apply`,
`TauCeti.ComparatorNetwork.apply_append`, `TauCeti.ComparatorNetwork.Sorts`,
`TauCeti.ComparatorNetwork.sorts_of_sorts_bool`, `TauCeti.ComparatorNetwork.wireDepth`,
`TauCeti.ComparatorNetwork.depth`.

**Checks.**

- For the numeral order on w = 1 bit (k = 1, e = 1) and the network (0, 1), (1, 2), (0, 1) on three
  wires, the circuit of the route has exactly 3·5 = 15 gates and depth at most 3·3 = 9; adding the
  comparator (1, 1) adds no gate, while length(c)·(k + 4w) becomes 20.

### 8.3 The bitonic merge

For h ≥ 0 the *bitonic merge* on 2^h wires (`bitonicMerge`) has stages j = h − 1, …, 0
(`bitonicMergeStage`), and stage j consists of the comparators (i, i + 2^j) for the i < 2^h whose
bit j is 0; for h = 0 it is the empty network on one wire. In the comparator of stage j, the
partner of i is the index i with bit j complemented (`bitPartner`). An input x on N wires is
*bitonic* (`IsBitonic`) when some cyclic rotation of x is nondecreasing on the wires below some k
and nonincreasing on the others, that is, when x is a cyclic rotation of a
nondecreasing-then-nonincreasing sequence.

- The bitonic merge is standard, has h·2^(h−1) comparators and depth h
  (`bitonicMerge_length_depth`).
- It sorts every bitonic input over every linear order (`monotone_bitonicMerge_apply`); in
  particular it sorts every input that is monotone on the first half of the wires and antitone on
  the second half.

This section and 8.4 belong in ComparisonSortingAndSelection Layer 4, as a section on the bitonic
merge and sort after ComparisonSortingAndSelection §4.5; they are stated here, in sections of their
own, for the networks of ComparisonSortingAndSelection §4.1 on every linear order. (Batcher,
p. 309: a sequence is bitonic if it joins an ascending and a descending sequence, and remains so
under every cyclic rotation; the bitonic sorter has p·2^(p−1) elements in p levels. OAI26lib:
Shared/Batcher.lean, merge, pulse and sort_bits.)

Route: the class of rotations of nondecreasing-then-nonincreasing inputs is closed under monotone
maps, so by `TauCeti.ComparatorNetwork.apply_comp_of_monotone` and the threshold maps of
ComparisonSortingAndSelection §4.2 it suffices to sort inputs of zeros and ones whose ones occupy a
cyclic interval. Stage h − 1 sends such an input to two halves, each again of this form, one of
them constant, with every value of the first half at most every value of the second; induct on h.

*Needs:* ComparisonSortingAndSelection §§4.1 and 4.2; Tau Ceti
`TauCeti.ComparatorNetwork.apply_comp_of_monotone`, `TauCeti.ComparatorNetwork.depth`.

**Checks.**

- On four wires, (1, 0, 0, 1), a rotation of (0, 0, 1, 1), is sorted, while (1, 0, 1, 0), which is
  not such a rotation, goes to (0, 1, 0, 1).

### 8.4 The bitonic sorting network

For h ≥ 0 the *bitonic sorting network* on 2^h wires (`bitonicSort`) runs, for m = 1, …, h,
phase m: the merge of 8.3 on every aligned block of 2^m wires, its comparator between i and its
partner directed by bit m of i, putting the minimum on the smaller index when that bit is 0 and on
the larger one otherwise (stage j of phase m is `bitonicSortStage`); bit h of an index below 2^h is
0, so the last phase sorts upwards.
In its *mirror form*, the first stage of phase m pairs b·2^m + i with b·2^m + 2^m − 1 − i for
i < 2^(m−1), the later stages are those of 8.3, and every comparator is standard.

- Both forms sort every linear order, with h(h + 1)·2^h/4 comparators and depth h(h + 1)/2
  (for the directed form, `bitonicSort_sorts` and `bitonicSort_length_depth`).
- On 2^h = 2^g·2^(h−g) wires indexed i = 2^g·σ + ρ with ρ < 2^g, the partner of i at a stage j of
  the directed form or of the merge changes ρ and keeps σ if j < g, and keeps ρ and changes bit
  j − g of σ alone if j ≥ g.

(Batcher, pp. 309–310: sorting 2^p items with (p² + p)·2^(p−2) elements in p(p + 1)/2 levels.
Savage, Section 6.8, Theorem 6.8.2, gives Batcher's bitonic merging network in another form, a
network that merges two sorted sequences by merging the even-indexed entries of one with the
odd-indexed entries of the other, with the comparator count and depth of 8.3 on the same number of
wires, and builds the bitonic sorting network from it (Theorem 6.8.3). OAI26lib:
Shared/Batcher.lean, sort, sort_map, sort_monotone, partner, partner_local, partner_cross,
phaseDirection and Layer.minSel; HeckeWeil/Flats/Sort/Pass.lean,
Pass, network, length_network and sorted, the mirror form as a list of layers, each given by an
XOR mask, the partner of i being i XOR mask, and by one index bit, of length at most h², whose
output is sorted for every key with values in a linear order.)

Route: by `TauCeti.ComparatorNetwork.sorts_of_sorts_bool` it suffices to sort zeros and ones. In
the directed form, after phase m the aligned blocks of 2^m wires are sorted alternately upwards and
downwards, so every aligned block of 2^(m+1) wires is nondecreasing then nonincreasing, and 8.3
applies to phase m + 1. In the mirror form every block is sorted upwards; the first stage of a phase
acts on the lower half followed by the reversed upper half as the first stage of 8.3 does, with the
upper output reversed, and a reversed input of 8.3 is again one.

*Needs:* §8.3; ComparisonSortingAndSelection §§4.1 and 4.2; Tau Ceti
`TauCeti.ComparatorNetwork.sorts_of_sorts_bool`, `TauCeti.ComparatorNetwork.Sorts`.

**Checks.**

- For h = 0, …, 4 both forms sort every input of zeros and ones, with 0, 1, 6, 24, 80 comparators
  and depth 0, 1, 3, 6, 10.
- For h = 3, g = 1 and i = 5 = 2·2 + 1: the partner at stage 0 is 4 (ρ goes from 1 to 0), at stage
  1 it is 7 (σ goes from 2 to 3), and at stage 2 it is 1 (σ goes from 2 to 0).

### 8.5 Counts on words

For N = 2^h with h ≥ 2, sorting Y^N under ≺ has circuits over B₂, built from T alone as in 8.2,
that compute it on Y^N with at most

- ((h² − h + 4)·2^(h−2) − 1)·(k + 4w) gates, from the odd–even merge sorting network of
  ComparisonSortingAndSelection §4.5;
- (h² + h)·2^(h−2)·(k + 4w) gates, from the bitonic network of 8.4;

both with depth at most h(h + 1)(max(e, 1) + 2)/2, which is h(h + 1)(e + 2)/2 for w ≥ 1 and e ≥ 1.
(Batcher, pp. 308–310, states the counts of elements and levels.)

*Needs:* §§8.2 and 8.4; ComparisonSortingAndSelection §4.5.

**Checks.**

- For h = 2, 3 and 4 the odd–even network has 5, 19 and 63 comparators and the bitonic one 6, 24
  and 80, both of depth 3, 6 and 10; for h = 10 they have 24,063 and 28,160 comparators, both in
  55 levels, as Batcher states.

### Examples

The strict test on one bit, and compare–exchange on one bit and for w ≤ 5 (8.1); an exact count
and a self-comparator (8.2); the merge on four wires (8.3); the bitonic network for h ≤ 4
and its partner coordinates (8.4); the two networks for h = 2, 3, 4 and Batcher's counts at 1024
inputs (8.5).

### Dependencies

8.1 needs 1.3, 1.4 and 5.3. 8.2 needs 1.3, 1.4 and 8.1, and ComparisonSortingAndSelection §§4.1 and
4.2. 8.3 needs only ComparisonSortingAndSelection §§4.1 and 4.2. 8.4 needs 8.3, and
ComparisonSortingAndSelection §§4.1 and 4.2. 8.5 needs 8.2 and 8.4, and
ComparisonSortingAndSelection §4.5.

## Layer 9: stable sorting

Sorting records by key with the position as last key, for any linear order whose test has a
circuit. In 9.2 and 9.3, N ≥ 1, h = ⌈log₂ N⌉, the keys κ_0, …, κ_(N−1) lie in a set Y of w_k-bit
codes with a linear order ≺ whose strict test has a circuit with at most k gates on Y × Y, the
data δ_0, …, δ_(N−1) lie in {0,1}^(w_d), and σ = `Tuple.sort` κ for ≺. S is the number of
comparators of a fixed network on 2^h wires that sorts `Bool`. For the odd–even merge sorting
network of ComparisonSortingAndSelection §4.5, S = S(h), where S(0) = 0, S(1) = 1 and
S(h) = (h² − h + 4)·2^(h−2) − 1 for h ≥ 2.

### 9.1 The key fact

Let Y and D be linearly ordered sets, κ_0, …, κ_(N−1) ∈ Y keys, δ_0, …, δ_(N−1) ∈ D data,
σ = `Tuple.sort` κ, and M ≥ N. Pad to M records r_i = (0, κ_i, i, δ_i) for i < N and
r_i = (1, y₀, i, d₀) for N ≤ i < M, with y₀ ∈ Y and d₀ ∈ D fixed (`paddedRecords`), and order
records lexicographically by flag, key, position and data. Every network on M wires that sorts
`Bool` puts (0, κ_(σ(i)), σ(i), δ_(σ(i))) at each position i < N (`apply_paddedRecords`). The
positions are distinct, so the data never decide a comparison, and any linear order on the data
serves, the numeral order on {0,1}^(w_d) for instance. In particular:

- for N ≥ 1, h = ⌈log₂ N⌉, keys in {0,1}^(w_k) compared as numerals, data in {0,1}^(w_d), the
  2^h records r_i = (0, κ_i, i, δ_i) for i < N and r_i = (1, 0, i, 0) for N ≤ i < 2^h, and records
  compared by flag, then key, then position, every network on 2^h wires that sorts `Bool` puts
  (0, κ_(σ(i)), σ(i), δ_(σ(i))) at each position i < N;
- the same holds for keys in a set Y of codes with a linear order ≺, σ = `Tuple.sort` κ for ≺, the
  padding records (1, κ_0, i, 0) and records compared by flag, then key for ≺, then position.

These are the forms 9.2 and 9.3 use (M = 2^h, d₀ = 0). (Proved here; OAI26lib:
HeckeWeil/Flats/Sort/Reorder.lean, packet, key and route_data, a form of the statement for the
bitonic network of that development, padded with copies of a record.)

Route: by the zero–one principle the network sorts the records for their order. The records are
distinct, so their sorted arrangement is unique; the first N are the real ones, in the order of
(key, position), and that order is `Tuple.sort` κ by `Tuple.eq_sort_iff` and `Tuple.isStable_sort`.

*Needs:* ComparisonSortingAndSelection §§4.1 and 4.2; Mathlib `Tuple.sort`, `Tuple.monotone_sort`,
`Tuple.eq_sort_iff`, `Tuple.isStable_sort`, `IsStable`; Tau Ceti
`TauCeti.ComparatorNetwork.sorts_of_sorts_bool`.

**Checks.**

- Keys (1, 0, 1) with data (a, b, c): σ = (1, 0, 2) and the data come out as (b, a, c). The order
  (1, 2, 0) also makes the keys nondecreasing but is not stable, and is not `Tuple.sort`.

### 9.2 The general bound

The map (κ, δ) ↦ (κ_(σ(i)), δ_(σ(i)), σ(i))_(i<N), with σ(i) written on h bits, has a circuit over
B₂ that computes it on the inputs with every κ_i ∈ Y, with at most
S·(k + 2w_k + 4h + 2 + 4(L + w_d)) gates, where L = 1 + w_k + h. The map
(κ, δ) ↦ ((δ_(σ(i)))_(i<N), σ) of the data and the positions alone is a subfunction (1.2) and has
the same bound. With the odd–even merge sorting network of ComparisonSortingAndSelection §4.5,
S = S(h), and these maps have circuits with at most
S(h)·(k + 2w_k + 4h + 2 + 4(L + w_d)) gates. (Proved here; OAI26lib:
HeckeWeil/Flats/Sort/Reorder.lean, reorder, the data composed with `Tuple.sort` of the keys, and
Gates.reorder_wire, a gate bound of another form for it.)

Route: 9.1 with 8.2 on records of L + w_d bits, for the circuit of the record test by flag, key
and position, which reads no datum and, for h ≥ 1 and w_k ≥ 1, has k + 2w_k + 4h + 2 gates: the
key test (k), an equality of keys (5.4, 2w_k − 1 gates), a comparison of positions (5.3, 4h − 3
gates), one gate for each of the two flag tests [f < f′] and [f = f′], and four gates to combine
the five signals. For w_k = 0 and h ≥ 1 the equality of keys is the constant 1 and one combining
gate is not needed, which leaves k + 4h + 2 gates. For N = 1, h = 0: every comparator of a network
on one wire is (0, 0), so 8.2 uses no gate and no test is needed. The 2^h records of one input
have distinct positions, so on them this circuit computes the strict test of the record order of
9.1; the circuit of 8.2, built from it and the network alone, therefore sorts the records of every
input. The padding records are sources and cost no gate.

*Needs:* §§1.2, 5.3, 5.4, 8.2 and 9.1; ComparisonSortingAndSelection §4.5.

**Checks.**

- For N = 2 and w_k = w_d = 1 (h = 1), the records (flag, key, position, datum) = (0, 0, 0, 0)
  and (0, 0, 0, 1) are distinct words on which the record test of the route is 0 in both orders,
  so on the set of all records it is the strict test of no linear order. With the keys κ = (0, 0),
  the first is the record at position 0 for the data δ = (0, 0), the second for δ = (1, 0), and the
  record at position 1 is (0, 0, 1, 0) for both; on the records of each of these
  inputs the test is the strict test of the record order, and the one circuit of 8.2 built from it
  sorts both.

### 9.3 The numeral instance

When Y is all of {0,1}^(w_k) with the numeral order, the record order is the numeral order of
(position, key, flag) read as one word of L bits, and the bound becomes S·(8L + 4w_d − 3): the
record test is then the numeral comparison (5.3) of these L bits of two records, with 4L − 3
gates, and 8.2 applies to it on the records of each input as in 9.2, each comparator costing
(4L − 3) + 4(L + w_d) gates. With the
bitonic network, S = h(h + 1)·2^h/4 (8.4). With the odd–even merge sorting network of
ComparisonSortingAndSelection §4.5, S = S(h); then, with the padding records (1, 0, j, 0), the map
(κ, δ) ↦ ((δ_(σ(i)))_(i<N), σ) has a circuit over B₂ with at most S(h)·(8L + 4w_d − 3) gates.
(Proved here.)

*Needs:* §§1.2, 5.3, 8.1, 8.2, 8.4 and 9.2; ComparisonSortingAndSelection §4.5.

**Checks.**

- For w_k ≥ 1 and k = 4w_k − 3 (5.3), the bound of 9.2 exceeds that of 9.3 by S·(2w_k − 2), so
  they agree for w_k = 1: for N = 4 and w_d = 1 (h = 2, L = 4) both give 6·33 = 198 gates with
  the bitonic network, and 5·33 = 165 with the odd–even merge sorting network.

### Examples

A stable order and an unstable one (9.1); two inputs whose records one circuit sorts (9.2); the
numeral instance on four records (9.3).

### Dependencies

9.1 needs only ComparisonSortingAndSelection §§4.1 and 4.2 and the libraries. 9.2 needs 1.2, 5.3,
5.4, 8.2 and 9.1, and ComparisonSortingAndSelection §4.5. 9.3 needs 1.2, 5.3, 8.1, 8.2, 8.4 and
9.2, and ComparisonSortingAndSelection §4.5.

## Layer 10: batched lookup, totals per key and memory traces

Applications of stable sorting: answering many lookups at once, summing values per key, and
checking memory traces and lookups by a sorted order and a scan of adjacent pairs.

### 10.1 Batched lookup

Let A be coded on w_a bits, α_0, …, α_(M−1) ∈ A, d : A → {0,1}^w, and queries q_0, …, q_(Q−1) ∈ A,
each equal to some α_j. The map from the table (α_j, d(α_j))_(j<M) and the queries to
(d(q_i))_(i<Q) has a circuit over B₂ that computes it on such inputs with at most
Z₁ + Z₂ + 3w(M + Q) gates, where, with h = ⌈log₂(M + Q)⌉ and S the comparator count of a
network on 2^h wires that sorts `Bool`, Z₁ = S·(8(w_a + h + 1) + 4(w + 1) − 3) and
Z₂ = S·(8(2h + 1) + 4w − 3). In particular, for w_a ≥ 1, w ≥ 1, M ≥ 1, α : {0, …, M − 1} → A onto
A and any queries in A, the map has a circuit over B₂ with at most Z₁ + Z₂ + 3w(M + Q) gates, where
Z₁ and Z₂ are the bounds S(h)·(8L + 4w_d − 3) of 9.3, for the odd–even merge sorting network, for
M + Q records with (w_k, w_d) = (w_a, 1 + w) and with (w_k, w_d) = (h, w). (Proved here; OAI26lib:
HeckeWeil/Flats/Sort/Batch.lean, fill, deliver and deliver_batch, a form of the statement, and
Gates.batch_wire, a gate bound of another form.)

Route: put the table records (α_j, 1, d(α_j)) at the positions j < M and the query records
(q_i, 0, 0^w) at the positions M + i; sort them stably by address alone (9.3), carrying the flag
with the value as data; since every table record precedes every query in the original order, the
table records of each address come before its queries. A forward fill of w selectors per record
keeps the value of a record with flag 1 and passes on the previous value at a record with flag 0
(0^w before the first record), so each query receives the value of the last table record before
it, which has its address. A sort back by original position (9.3) delivers d(q_0), …, d(q_(Q−1)).
(Batcher, p. 311, Figure 9, uses sorting, merging and transfer between adjacent words in a
switching network with conflict resolution.)

*Needs:* §§1.3 and 9.3.

**Checks.**

- For M = Q = 2, w_a = w = 1 and the odd–even merge sorting network (h = 2, S = 5): Z₁ = 5·37 = 185,
  Z₂ = 5·41 = 205 and 3w(M + Q) = 12, at most 402 gates. Keying the first sort by the address and a
  tag of the table, with the flag outside the data, would give Z₁ = 5·41 = 205 and 422 gates.
- Table addresses (1, 0) and query addresses (0, 1): the stable sort by address arranges the
  records of the original positions (1, 2, 0, 3), the fill gives each query the value of the table
  record just before it, and the sort back returns d(0) and d(1) in the order of the queries.

### 10.2 Totals per key

Let κ_0 ≤ … ≤ κ_(N−1) be keys in a linear order and z_0, …, z_(N−1) in an additive commutative
monoid. The recurrence S_j = z_j + [j ≥ 1 and κ_(j−1) = κ_j]·S_(j−1) has the unique solution
S_j = Σ (z_i : i ≤ j, κ_i = κ_j). Hence, for every predicate P on keys and values, P holds at
(κ_j, S_j) for every j that is the last position of its run of equal keys if and only if P holds at
(y, Σ (z_i : κ_i = y)) for every key y that occurs. In particular, for integers z_j and limits
ℓ(y) ∈ ℤ, the conditions S_j ≤ ℓ(κ_j) at the last position j of each run hold if and only if
Σ (z_i : κ_i = y) ≤ ℓ(y) for every key y that occurs. (Proved here; OAI26lib:
Tensor/Diagonal/HostCargo.lean, Step and steps_iff, a form of the statement on a sorted array of
integer amounts addressed to keys: the recurrence, restarted at the first position of each run,
and the test at the last position of each run, made at the position after it (for the last run, at
the first position), hold everywhere if and only if the accumulators are the running sums and the
total of every key is at most its limit.)

*Needs:* Mathlib `Finset.sum`.

**Checks.**

- For the unsorted keys (0, 1, 0) and z = (1, 1, 1) the recurrence gives S = (1, 1, 1), while the
  total of key 0 is 2: the order of the keys is needed.
- Keys (0, 0, 1), values (2, 3, 7) and limits ℓ(0) = 5, ℓ(1) = 7: S = (2, 5, 7), the runs end at
  j = 1 and j = 2 with S = 5 ≤ 5 and 7 ≤ 7, and the totals are 5 and 7. For keys (0, 0), values
  (3, −1) and ℓ(0) = 2, S = (3, 2): the condition at the run's end holds and so does the total
  2 ≤ 2, while S₀ = 3 > 2, so the conditions belong at the ends of the runs only.

### 10.3 Memory traces

Fix a linear order ≤ on the set A of addresses; for addresses coded on w_a bits it is the numeral
order of the codes. Let μ₀ : A → V, and let a *trace* be a list of operations (α_t, ρ_t, v_t),
t < T, with α_t ∈ A, ρ_t ∈ {read, write} and v_t ∈ V (`MemOp`). The contents before operation t
are μ₀ changed by the writes before t, each setting the value at its address (`memoryBefore`), and
the trace is *consistent* if each read finds its value there (`IsConsistent`).

- The trace is consistent if and only if, along π = `Tuple.sort` α for ≤, every read has the value
  of the operation just before it when that operation has the same address, and μ₀ of its address
  otherwise (`SortedReadsAgree`, `isConsistent_iff_sortedReadsAgree`). The operations at one
  address are consecutive along π, in the order of time, so the operation just before a read at
  its address is the previous operation at that address.
- For V = {0,1}^w, A coded on w_a bits and μ₀ = 0, the test of the second condition on a trace
  listed in the order π, which compares each operation only with the previous one, has a circuit
  over B₂ with at most (T − 1)(2w_a + 3w) + w gates for T ≥ 1; in particular one with at most
  (T − 1)(2w_a + 3w + 2) + w gates. The circuit compares addresses only for equality, so it serves
  every linear order on A.

(Proved here.) Route for the count: if w = 0, every value is the empty word, so the test is
constant true and needs no gate. If w ≥ 1 and w_a = 0, all addresses agree, so at j ≥ 1 test
that the operation is a write or v_j = v_(j−1), using 2w − 1 gates by 5.4 and one gate combining
the equality with ρ_j. The first condition costs w gates and joining the T conditions costs
T − 1 gates, giving (T − 1)(2w + 1) + w ≤ (T − 1)3w + w.
For w ≥ 1 and w_a ≥ 1, at a position j ≥ 1 of the sorted trace the condition says
that the operation is a write or that every bit of v_j is the conjunction of
[α_(j−1) = α_j] with the same bit of v_(j−1). That takes 2w_a − 1 gates for the equality of
addresses (5.4), 2w gates for the bits, w − 1 for the disjunction of the mismatches and one with
ρ_j; at j = 0 the condition is that the operation is a write or v_0 = 0, w gates; and T − 1
conjunctions join the T conditions.

*Needs:* §§1.4 and 5.4; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`.

**Checks.**

- For w = 0 every trace is consistent and the test is constant true with zero gates, including
  when w_a = 0. For w_a = 0, w = 1 and T = 2, the route uses 1 + 2 + 1 = 4 gates, equal to the
  bound: write(a, 1), read(a, 1) passes, while write(a, 1), read(a, 0) fails.
- With μ₀ = 0, the trace write(a, 1), write(b, 2), read(a, 1) is consistent. The order that sorts
  the addresses but places read(a, 1) before write(a, 1) is not stable, and along it the read sees
  μ₀(a) = 0: stability is needed.
- The trace write(a, 0), write(b, 0) is consistent from μ₀ = 0, and π = (0, 1) if a < b while
  π = (1, 0) if b < a: π depends on the order fixed on A, not on α alone, and the equivalence holds
  for each choice.

### 10.4 Checking lookups by a permutation

Let A carry the linear order ≤ fixed in 10.3 (the numeral order for addresses coded on w_a bits).
Let M writes (α_j, d(α_j)), j < M, be followed by Q reads (q_i, v_i), i < Q, with every q_i equal to
some α_j, and key the record t by its address and its tag (0 for a write, 1 for a read). A
permutation π of the M + Q records passes the *order test* if consecutive records along π increase
lexicographically in (address, tag, position), addresses compared by ≤, and the *value test* if
each read along π has the value of the record just before it. Both tests pass if and only if
π = `Tuple.sort` of the keys, for the lexicographic order on (address, tag) given by ≤ and 0 < 1,
and v_i = d(q_i) for every i. (Proved here; OAI26lib: HeckeWeil/Flats/Deploy/LoadTag.lean,
ordered_iff and verify_iff, a form of the statement without the tag, in which the value test asks
equal values at equal addresses.)

- *Initial memory.* The trace of the M writes followed by the Q reads is consistent (10.3) from
  every initial content μ₀ if and only if v_i = d(q_i) for every i: after the writes the value at
  each α_j is d(α_j), whatever μ₀ is.
- *Without the tag.* Since every write precedes every read, consecutive records increase in
  (address, tag, position) exactly when they increase in (address, position), and `Tuple.sort` of
  the keys is `Tuple.sort` of the addresses a_0, …, a_(M+Q−1) for ≤. Along such a π every read has
  an earlier record at its address, so the value test is the adjacent condition of 10.3. Hence π
  and v pass the order test in (address, position), addresses compared by ≤, and the adjacent
  condition of 10.3 along π if and only if π = `Tuple.sort` a for ≤ and v_i = d(q_i) for every i.

*Needs:* §10.3; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`, `IsStable`.

**Checks.**

- One write of 1 at an address followed by a read of 1 there is consistent from either initial
  value 0 or 1; a read of 0 instead is consistent from neither.

### Examples

The odd–even count and a small instance of batched lookup (10.1); totals over unsorted keys and
against limits (10.2); a three-operation trace, an unstable order and the two orders of two
addresses (10.3); a write and a read from either initial value (10.4).

### Dependencies

10.1 needs 1.3 and 9.3. 10.2 needs only the libraries. 10.3 needs 1.4 and 5.4. 10.4 needs 10.3.

## Downstream consumers

Each entry names a roadmap planned on this one and the use it plans to make of this one;
these are planned uses, and nothing is stated here about the contents of those roadmaps.

- NoPatchRuleByDiagonalization, Part I: derivations (1.5) over B_max(4,w), and the encodings of
  7.2–7.4.
- NoPatchRuleByDiagonalizationPartIV: derivations, composition, gate equations, codes, linear and
  quadratic arithmetic, lookup and encodings (Layers 1 and 3–7), and the pairwise form 3.5.
- NoPatchRuleByDiagonalizationPartV: cell-by-cell checking (3.4), two's complement (4.2), the
  bitonic networks (8.3, 8.4), stable sorting (Layer 9) and Layer 10.
- ArithmeticTensorProductFormulaPartIV: Layers 1, 2 and 4–10, including the merge on cyclic
  rotations (8.3), the mirror form and the partner coordinates (8.4).
- ArithmeticTensorProductFormulaPartVIII: Layers 1 and 2.
- LocalCertificationOfGraphProperties: the unique solution 3.1.
- Roadmaps that meet these objects without citing this one: ArithmeticTensorPricesPartII, whose
  derivability with width w and cost k (ArithmeticTensorPricesPartII §8.1) is 1.5 over
  B_max(4,w), and SatisfiabilityComplexity, whose tableau of a machine run
  (SatisfiabilityComplexity §5.2) is checked cell by cell as in 3.4; both are compared under
  Scope and ownership below. NEXPNotSubsetPPoly builds Boolean circuits of its own in its Layer 1,
  for its circuit families and P/poly; they are the circuits of 1.1 with one output, as said under
  Scope and ownership below.

## Scope and ownership

This roadmap owns circuits over an arbitrary basis with several outputs and free constants, their
size and depth and the least values C_Ω and D_Ω (1.1), subfunctions, composition and juxtaposition
(1.2–1.4), derivations from signals on an arbitrary set (1.5), the bounds for every function, change
of basis and counting (Layer 2), gate equations with their clauses and pairwise form and
cell-by-cell checking (Layer 3), the codes of integers that Lean core lacks (Layer 4), the circuits
and counts of Layers 5–7, comparator networks realised as circuits and the bitonic networks
(Layer 8; the bitonic networks of 8.3–8.4 belong in ComparisonSortingAndSelection, as said below),
stable sorting (Layer 9), and batched lookup, totals per key and memory traces
(Layer 10).

It leaves:

- comparator networks, their application, depth and the zero–one principle to
  ComparisonSortingAndSelection §§4.1–4.2, and the odd–even merge sort to
  ComparisonSortingAndSelection §4.5. The bitonic merge and sorting networks belong in
  ComparisonSortingAndSelection Layer 4, after ComparisonSortingAndSelection §4.5; the scope of
  that roadmap places bitonic sorters outside, and 8.3–8.4 state them in sections of their own, for
  its networks on every linear order;
- clauses, formulas in conjunctive normal form and models to PropositionalSatisfiability §1.1, and
  the Tseitin transformation of formulas to PropositionalSatisfiability §2.3;
- decision trees and their least depth to DecisionTreeComplexity §1.1;
- `BitVec`, its values `BitVec.toNat` and `BitVec.toInt`, and its bit-blasting identities to Lean
  core; Layer 4 states only the word equivalence and what Lean core lacks.

The Boolean circuit, its evaluation and its size are owned here (1.1). NEXPNotSubsetPPoly constructs
circuits of its own in its Layer 1, with its language slices, circuit families and P/poly. Its
circuits, finite and acyclic with one designated output and size the number of gates, are the
circuits of 1.1 with one output; over a basis containing negation they
satisfy the Checks on circuits of that layer (the identity needs no gate, negation needs one,
constants are available on zero inputs, gates may be shared, and a gate reads only earlier gates).
Its README fixes no basis, and its Lean file has gates applying any binary operation, which is B₂
with each unary function written as a binary one that ignores an argument, at the same sizes.
Polynomial size bounds do not depend on the basis: if Ω and Ω′ are
finite and every Boolean function has a circuit over each, then 2.3, with c the largest C_Ω′(ω) for
ω ∈ Ω, gives C_Ω′(f) ≤ c·C_Ω(f) for every f.

Comparisons, stated in prose and not imported:

- the derivability with width w and cost k of ArithmeticTensorPricesPartII §8.1, in which a step
  adds a Boolean function of at most max(4, w) bits at hand and constants are free, is 1.5 over
  B_max(4,w); the bridge belongs to the roadmap that uses both;
- the and-inverter graphs of Lean core (`Std.Sat.AIG`) are circuits over B₂ whose gates are
  conjunctions of two possibly negated arguments, and `Std.Sat.AIG.toCNF_equisat` is the
  equisatisfiability that 3.3 sharpens to equality of models;
- the Cook–Levin theorem of SatisfiabilityComplexity §5.2 builds the tableau of a machine run, with
  clauses for the initial and final configurations and for each step, each involving a bounded
  number of cells; it is a machine-specific application of the principle of 3.4 that a prescribed
  finite layered run is checked cell by cell. Neither section uses the other.

Outside the scope: parallel prefix and carry-lookahead adders; multiplication faster than
schoolbook and division by Newton iteration; symmetric functions, depth lower bounds and formula
size; sorting networks of logarithmic depth; uniform circuit families, P/poly and circuit classes
(NEXPNotSubsetPPoly); decision-tree complexity (DecisionTreeComplexity) and the Fourier analysis of
Boolean functions (BooleanFunctionAnalysis); arithmetic circuits over semirings
(AlgebraicCircuitsAndValiantsClasses §1.1, where inputs count as gates and a circuit stands for a
polynomial, so that x·x and x differ; here a circuit stands for a function on {0,1}^n and only gates
count).

## Exact supplier contracts

### From Mathlib

- `Tuple.sort`, `Tuple.monotone_sort`, `Tuple.eq_sort_iff` (σ = `Tuple.sort` f if and only if
  f ∘ σ is monotone and σ is stable for f), `Tuple.isStable_sort`, `IsStable` (9.1, 10.3, 10.4).
- `finTwoEquiv`, `finFunctionFinEquiv`, `finFunctionFinEquiv_apply` (the value Σ f(i)·m^i),
  `BitVec.equivFin`, `finProdFinEquiv` (Conventions, 4.1).
- `Nat.clog`, `Nat.clog_le_iff_le_pow`, `Nat.le_pow_clog` (3.4, 4.3, 5.4).
- `Rat.div_int_inj` (7.4), `Fintype.card_fun` (2.4), `Equiv.sum_comp` (3.2), `Finset.sum` (10.2),
  `ENat` (1.1).
- `Fin.append`, `Fin.castAdd`, `Fin.natAdd` (two words side by side, Conventions and 5.1–6.2);
  `Nat.testBit` (the bits of an index, 8.3, 8.4); `finRotate` (the rotation i ↦ i + 1 of `Fin N`,
  modulo N), `MonotoneOn`, `AntitoneOn` (bitonic inputs, 8.3); `toLex` and the lexicographic order
  of a product (records, 9.1); `Function.update` (the contents after a write, 10.3).
- Lean core, through Mathlib, at the toolchain of the pin:
  - `BitVec.toNat_ofFin`, `BitVec.getLsbD_ofFin`, `BitVec.testBit_toNat` (4.1);
  - `BitVec.toInt_eq_toNat_cond`, `BitVec.le_toInt`, `BitVec.toInt_lt`, `BitVec.toInt_inj`,
    `BitVec.toInt_signExtend`, `BitVec.toInt_ofInt_eq_self` (4.2);
  - `BitVec.adc`, `BitVec.carry`, `BitVec.add_eq_adc` (5.1), `BitVec.carry_zero` (Layer 5, width
    zero); `BitVec.getLsbD_sub`, `BitVec.ult_eq_not_carry`, `BitVec.ult_iff_lt` (5.2);
    `BitVec.neg_eq_not_add`, `BitVec.toNat_neg`, `BitVec.slt_iff_toInt_lt`, `BitVec.toInt_add` (5.5);
  - `BitVec.mulRec`, `BitVec.getLsbD_mul`, `BitVec.toNat_mul`, `BitVec.toInt_mul` (6.1, 6.3);
    `BitVec.divRec`, `BitVec.udiv_eq_divRec` and `BitVec.umod_eq_divRec` (both for a nonzero
    divisor), `BitVec.udiv_zero`, `BitVec.umod_zero` (6.2);
  - `Int.mul_ediv_add_emod`, `Int.emod_nonneg`, `Int.emod_lt_of_pos` (4.4);
  - `Std.Sat.AIG` and `Std.Sat.AIG.toCNF_equisat`, for the comparison of the scope only.

### From Tau Ceti

- `TauCeti.ComparatorNetwork` (lists of pairs of wires), `TauCeti.comparator`,
  `TauCeti.ComparatorNetwork.apply`, `TauCeti.ComparatorNetwork.apply_append`,
  `TauCeti.ComparatorNetwork.Sorts`, `TauCeti.ComparatorNetwork.sorts_of_sorts_bool` (the zero–one
  principle), `TauCeti.ComparatorNetwork.apply_comp_of_monotone`,
  `TauCeti.ComparatorNetwork.wireDepth`, `TauCeti.ComparatorNetwork.depth` (8.2–8.4, 9.1).
- `TauCeti.DecisionTree` (a node continues in its first subtree on false),
  `TauCeti.DecisionTree.eval`, `TauCeti.DecisionTree.depth`, `TauCeti.decisionTreeDepth`,
  `TauCeti.decisionTreeDepth_le_iff` (2.2).
- `TauCeti.Propositional.Clause` (finite sets of `Std.Sat.Literal`, a literal (v, true) being
  positive), `TauCeti.Propositional.CNF`, `TauCeti.Propositional.Models`,
  `TauCeti.Propositional.Satisfiable` (3.3).

### From TauCetiRoadmap.ComparisonSortingAndSelection

- §4.1: networks, their application, depth and standard networks (Conventions, 8.2–8.4).
- §4.2: monotone maps commute with networks, and the zero–one principle (8.2–8.4).
- §4.5: the odd–even merge sorting network on 2^h wires, standard, sorting `Bool`, with
  (h² − h + 4)·2^(h−2) − 1 comparators for h ≥ 2, 0 for h = 0 and 1 for h = 1, and depth
  h(h + 1)/2 (8.5, 9.2, 9.3, 10.1).

### From TauCetiRoadmap.PropositionalSatisfiability

- §1.1: clauses, formulas in conjunctive normal form, models and satisfiability (3.3).
- §2.3: the Tseitin transformation, for the comparison of 3.3 only.

### From TauCetiRoadmap.DecisionTreeComplexity

- §1.1: decision trees, their output and depth, and the least depth D(f) (2.2).

## References

- [Savage] J. E. Savage, *Models of Computation: Exploring the Power of Computing*,
  Addison-Wesley, 1998; electronic version released by the author. Definitions 2.2.1–2.2.3
  (pp. 38–40), 2.4.1–2.4.2 (p. 46); Lemma 2.4.1 (p. 47); Theorem 2.7.1 (p. 60); Section 2.8
  (pp. 61–62); Theorem 2.12.1 (p. 77); Theorem 3.9.7 and its proof (p. 133); Section 6.8.
- [Batcher] K. E. Batcher, *Sorting networks and their applications*, AFIPS Conference
  Proceedings 32 (1968 Spring Joint Computer Conference), pp. 307–314. Pages 308–311.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  `openai/math`, folder lean/OAI (Lean 4 with Mathlib); machine-written, unrefereed, consulted as
  text. Cited by file below lean/OAI/NumberTheory/Transcendence and declaration:
  Tensor/Diagonal/DSL.lean, Tensor/Diagonal/DSLLift.lean, Tensor/Diagonal/DSLRealize.lean,
  Tensor/Diagonal/DSLArithmetic.lean, Tensor/Diagonal/HostCargo.lean, Shared/Batcher.lean; and below
  lean/OAI/NumberTheory: HeckeWeil/Flats/Wire/Deck.lean, HeckeWeil/Flats/Wire/Int.lean,
  HeckeWeil/Flats/Wire/Nat.lean, HeckeWeil/Flats/Wire/Arith.lean, HeckeWeil/Flats/Wire/Bus.lean,
  HeckeWeil/Flats/Stamp/Series.lean, HeckeWeil/Flats/Diag/Program.lean,
  HeckeWeil/Flats/Sort/Pass.lean, HeckeWeil/Flats/Sort/Reorder.lean,
  HeckeWeil/Flats/Sort/Batch.lean, HeckeWeil/Flats/Deploy/LoadTag.lean.
