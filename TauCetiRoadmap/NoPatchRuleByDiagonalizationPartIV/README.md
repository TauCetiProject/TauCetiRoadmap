# Roadmap: no patch rule by diagonalization, part IV: the bit language, emissions, slabs and pairwise lifting

**Summary.** The end goals this roadmap serves are statements made given named inputs: the two that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make (for smooth projective schemes of dimension at most 2 over finite fields, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds), and those on zeros, rank and Ш of the planned roadmaps ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They are reached through the failure of the patch rule, proved by the diagonal argument of NoPatchRuleByDiagonalization: modulo a prime through the planar input of PlanarPricesInPositiveCharacteristic, and dyadically through ArithmeticTensorProductFormula. This roadmap, the fourth of the ten parts planned for that argument, gives the later parts the calculus of its bit language, the slab theorem and pairwise lifting.

The diagonal argument measures locality by the number of steps that derive a bit, a code or a sparse vector of charges from given bits on a set Σ of situations, each step a Boolean function of at most r = max(4, w) bits at hand, w being the width: a Boolean circuit over the basis of all Boolean functions of at most r arguments. This roadmap writes the calculus of these derivations with explicit costs, and three constructions that turn them into the local objects of the argument; every statement holds for every width and every Σ, and none depends on the reading, dyadic or modulo an integer m ≥ 2, in which NoPatchRuleByDiagonalization measures values.

The headline theorems are these.

- *Derivations are equations.* If bits on {0, 1}^I are derivable from the coordinates in k steps, they are the value of a system of k equations in k unknowns, each unknown equal to a Boolean function of r unknowns, inputs or constants, which has exactly one solution at every input.
- *The slab theorem.* If a presentation of α by words of bits is fast with width w and cost k, and every bit of λ : α → {0, 1}^b and the function γ : α → ℤ, with |γ| ≤ 1, are derivable with width w and cost k from the code bits, then some slab with b terminals, at most (b + k + 6)⁴ vertices and local rules small at width w + 10 has value Σ_(a : λ(a) = x) γ(a) at every x ∈ {0, 1}^b.
- *Pairwise lifting.* Let a predicate R on a presented set Ξ be derivable in k steps from the code bits, with q ≥ r and at least one code bit or one step. Then there are helper words H(x) ∈ ({0, 1}^q)^k such that a row made of the code of x ∈ Ξ and words y agrees, in every pair of its columns, with some row (code of t, H(t)) with R(t), if and only if R(x) holds and y = H(x). For k ≥ 1 a single table of permissions on words of length ⌈log₂((ℓ + k)²)⌉ + 2q, ℓ being the length of the codes, decides this, one address per pair of columns.
- *The order of monomials.* For natural numbers h < T with T^h ≤ B and B^h ≤ N, e·T^t·B^b·N^n < e′·T^(t′)·B^(b′)·N^(n′) whenever e′ ≥ 1 and either e = 0, or the first of the entries n, b, t, e at which (n, b, t, e) and (n′, b′, t′, e′) differ is smaller in the first, its later exponents being below h and its coefficient at most h (no bound is asked when the first difference is in the coefficient). At every scale this holds with h = 10^5000, B = 2^T and the scale's N.

NoPatchRuleByDiagonalization defines the objects used here (scales, derivability, presentations, emissions, panels, local rules, slabs); NoPatchRuleByDiagonalizationPartII shows that rectangular grids are panels, the maps on which the slabs here are built; BooleanCircuitsAndBitArithmetic supplies circuits, gate equations and their pairwise form, two's complement and the adder; ArithmeticTensorPricesPartII fixes fast soups; the later parts of NoPatchRuleByDiagonalization are to apply this calculus to hosts, separators, soups and phases.

Below, Layers 1–4 give the rules of derivation, presentations and their tests, arithmetic on two's-complement digits, and emissions and fast soups; Layer 5 derivations as equation systems; Layer 6 grid realisations, their installation on grids and the slab theorem; Layer 7 pairwise lifting and permissions; Layer 8 the order of monomials.

## Conventions

- **Situations and bits.** Σ is any set (of situations); a bit on Σ is a map Σ → {0, 1}; A, A′, E, F are sets of bits; the two constant bits are always at hand. A width is w ∈ ℕ and r = max(4, w). A ⊢ₖ E says that E is derivable from A with width w and cost k (NoPatchRuleByDiagonalization §1.4, after ArithmeticTensorPricesPartII §8.1): at most k steps, each adding a Boolean function of at most r bits at hand (those of A, the constants and the bits added before), bring every bit of E to hand. The width is fixed in each statement unless the statement changes it. The same notation is used for one bit, for a predicate (its indicator) and for an integer-valued function, which is derivable when each of its two's-complement digits is, each by its own derivation. "x costs k" means A ⊢ₖ x for the A in question.
- **Digits.** The digits of z ∈ ℤ are z_i = ⌊z/2^i⌋ mod 2 for i ≥ 0 (Batteries' `Int.testBit`). A ⊢ₖ z|n says that one derivation of cost k gives z_0, …, z_(n−1) together. Witness: −6 has the digits 0, 1, 0, 1, 1, 1, …, every digit z_i with i ≥ 3 being 1, while 5 = −(−6) − 1 has the complementary digits 1, 0, 1, 0, 0, 0, …; a sign-and-magnitude reading would give −6 the digits 0, 1, 1 and a sign. Words are written least significant digit first: the word 10 is the numeral 1 and 01 is 2.
- **Presentations.** A presentation c of a set Y is an injective map Y → {0, 1}^I for a finite set I (NoPatchRuleByDiagonalization §1.4); len c = #I, the code bits of c are the bits y ↦ c(y)_i on Y, and "from the code bits of c" means with Σ = Y and A the code bits. The coordinate bits of {0, 1}^I are the bits u ↦ u_i. A map g : Σ → Y is easy at cost k (also: g costs k) when every bit σ ↦ c(g(σ))_i costs k. The presentation c is fast with width w and cost k when len c ≤ k and the indicator of c(Y), its *test*, costs k from the coordinate bits. A presentation forces Y to be finite.
- **Logarithms.** ⌈log₂ m⌉ is Mathlib's `Nat.clog` 2 m, which is 0 for m ≤ 1; witness: ⌈log₂ 5⌉ = 3 and ⌈log₂ 1⌉ = 0.
- **Costs.** Every cost is an upper bound, and the value stated is the one the formal library proves; a sharper bound may stand beside a stated one, never in its place.
- **Numbering.** A section is cited by the id of its heading (1.3, 6.4, 8.2), and no heading carries a letter. The lettered numbering of the plan of the ten parts is keyed to these ids: its §N(x), x being the m-th letter, is section N.m here, so §1(c) is 1.3, §6(d) is 6.4 and §8(b) is 8.2.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0; D is its folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. It is machine-written and unrefereed, read as text and cited by file and declaration. "Proved in OAI26lib at …" says that the statement of the section is proved there, at the declarations named, and "Defined in OAI26lib at …" names the declarations that define the object of a section that is a definition; "Route detail: in full" says that the route written in the section is complete from Mathlib, the cited roadmaps and earlier sections. The formal library calls grid realisations "looms"; they are not the looms of NoPatchRuleByDiagonalization §3.5, and the name is used here only inside locators.
- **Formal statements.** `Suggested.lean` states the headline theorems 5.2, 6.4, 7.2, 7.3, 8.1(a) and 8.1(b) against the pinned Mathlib, in the namespace of this roadmap, with the definitions they need. A roadmap file imports no other, so the objects of NoPatchRuleByDiagonalization that these statements use are restated there as its §§1.3, 1.4, 2.1, 3.2 and 3.4 define them: derivability `Derivable`; integer-valued functions derivable digit by digit, `IntDerivable`; presentations `Presentation`, with the code bits `Presentation.bitSet` and fastness `Presentation.Fast`; port maps `PortMap`, with `PortMap.Connected`, the flows `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, disks `PortMap.IsDisk` and panels `PortMap.IsPanel`; local rules `LocalRule` with `LocalRule.Small`; slabs `Slab` with `Slab.value` and `Slab.Within` (within a size and a width); scales `Scale` with `Scale.B` and `Scale.N`. Each section below names its own declarations in a sentence "Lean: …". The rules of Layers 1–4, the constructions 5.3, 6.1–6.3 and 7.4, the grade arithmetic 8.2 and the Checks are not stated there.

## Layer 1: Rules of derivation

Throughout, Σ is a set, w a width and r = max(4, w). The rules below are the derivation laws of BooleanCircuitsAndBitArithmetic §1.5 over the basis B_r, read with the costs of the language, together with the rules that law has no counterpart for: one gate, quantifiers, composition with easy maps, promises, case analysis and lookup.

### 1.1 Derivations as circuits, and weakening

Prove:

- (a) *Circuit reading.* A ⊢ₖ E holds if and only if E is derivable from A in k steps over the basis B_r of all Boolean functions of 1 to r arguments, in the sense of BooleanCircuitsAndBitArithmetic §1.5. In particular, for a finite set E, A ⊢ₖ E holds if and only if there are bits a_1, …, a_n of A and a circuit over B_r with n inputs and at most k gates whose outputs, composed with (a_1, …, a_n), are the bits of E.
- (b) *Weakening.* If A ⊢ₖ E, then A′ derives E′ with width w′ and cost k′ whenever w ≤ w′, k ≤ k′, every bit of A is constant or in A′, and every bit of E′ is in E, in A′ or constant.

The case A ⊆ A′ and E′ ⊆ E of (b), and the fact that the constants and the bits of A cost 0, are NoPatchRuleByDiagonalization §1.4. (b) is proved in OAI26lib at D/DSL.lean (Makes, Makes.weaken, Makes.mono, Makes.widen, Makes.more, Makes.sub, Makes.keep, Bit.const, Bit.input), whose steps may have no argument; (a) is written here.

*Needs:* NoPatchRuleByDiagonalization §1.4; BooleanCircuitsAndBitArithmetic §1.5.

Route: (a) A step of the language with no argument adds a constant bit, which is at hand anyway: deleting it and reading its later uses as that constant gives a derivation with fewer steps. A step with 1 ≤ n ≤ r arguments is a step ω∘(u_1, …, u_n) with ω ∈ B_r, and conversely. The finite form is the circuit bullet of BooleanCircuitsAndBitArithmetic §1.5. (b) The same steps: each has at most r ≤ max(4, w′) arguments, the bits of A are at hand from A′, and every bit of E′ is at hand at the end. Route detail: in full.

**Checks.**

- *Cost 0 and one gate.* On Σ = {0, 1}² with A the two coordinates x, y, the bits of cost 0 are exactly x, y and the two constants, and x ∧ y costs 1 and not 0.
- *The width.* At width w = 0, r = 4: on {0, 1}⁵ with A the coordinates, the parity of four coordinates costs 1, and the parity of all five costs exactly 2, since a single step reads at most four bits and the parity depends on all five. Reading the width as the number of arguments itself would let width 0 derive nothing beyond A and the constants.

### 1.2 Composition and union

By 1.1, the laws of BooleanCircuitsAndBitArithmetic §1.5 over B_r read: if A ⊢ₖ E and E ⊢ₗ F, then A derives F at cost k + l; if A ⊢ₖ E and A ⊢ₗ F, then A derives E ∪ F at cost k + l. In the circuit reading these are the composition and juxtaposition of BooleanCircuitsAndBitArithmetic §§1.3 and 1.4, the costs being numbers of gates.

Prove: if A ⊢ₖ E_i for every i in a finite set I, then A derives ⋃_i E_i at cost #I·k. In particular, if c presents Y and g : Σ → Y is easy at cost k, all the bits σ ↦ c(g(σ))_i together cost len c·k.

Proved in OAI26lib at D/DSL.lean (Makes.trans, Makes.union) and D/DSLLogic.lean (Makes.iUnion, Makes.range, Codec.Easy.make).

*Needs:* 1.1; BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5.

Route: the first two rules follow from the laws of BooleanCircuitsAndBitArithmetic §1.5, E ⊢ₗ F giving A ∪ E ⊢ₗ F by 1.1(b); for the union, derive E, keep it, then derive F. The finite union is induction on I, one union per element, and is the empty set at cost 0 for I empty. Route detail: in full.

### 1.3 One gate and the connectives

Prove: if A ⊢ₖ E, a_1, …, a_n ∈ E, n ≤ r and f : {0, 1}^n → {0, 1}, then f(a_1, …, a_n) costs k + 1. Hence:

- (i) for bits a_i (i ∈ I, #I ≤ r) of cost k, f((a_i)_i) costs #I·k + 1;
- (ii) the negation of a bit or predicate of cost k costs k + 1;
- (iii) ∧, ∨, =, →, ↔ of two bits or predicates of costs k and l cost k + l + 1;
- (iv) the selector "a if P, else b", with P of cost k, a of cost l and b of cost m, costs k + l + m + 1, for bits, predicates, integer functions (digit by digit) and easy maps (code bit by code bit) alike.

Proved in OAI26lib at D/DSLLogic.lean (Makes.gateFin, Bit.gate, Bit.map, Bit.map₂, Bit.map₃, Bit.not, Bit.and, Bit.or, Bit.eq, Test.map, Test.map₂, Test.not, Test.and, Test.or, Test.imp, Test.iff, Bit.ite, Test.ite, Digits.ite, Codec.Easy.ite).

*Needs:* 1.1, 1.2.

Route: one step after the union of 1.2; (i) by the finite union, (ii)–(iv) with one, two and three arguments. Route detail: in full.

**Checks.**

- *(i) needs #I ≤ r.* At width 0 the five coordinates of {0, 1}⁵ cost 0 each, but their parity costs 2 (1.1, Checks), not 5·0 + 1.

### 1.4 Quantifiers over finite sets

Prove: if each R_i, i in a finite set I, costs k, then ∀i R_i and ∃i R_i cost #I·(k + 1).

Proved in OAI26lib at D/DSLLogic.lean (Test.ball, Test.bex, Test.all, Test.ex).

*Needs:* 1.3.

Route: induction on I, one ∧ or ∨ of 1.3(iii) per element. Route detail: in full.

**Checks.**

- *The empty set.* For I empty the rule gives "true" and "false" at cost 0: they are the constant bits.

### 1.5 Pullback and composition with easy maps

By 1.1, the pullback law of BooleanCircuitsAndBitArithmetic §1.5 reads: for f : Σ′ → Σ, A ⊢ₖ E gives {a∘f : a ∈ A} ⊢ₖ {e∘f : e ∈ E}.

Prove:

- (a) If a bit b on Y costs k from the code bits of a presentation c of Y and g : Σ → Y is easy at cost l, then b∘g costs len c·l + k; the same holds for predicates, integer functions and maps easy into another presented set.
- (b) For a finite set I, a predicate P on {0, 1}^I of cost k from the coordinate bits and u : Σ → {0, 1}^I with coordinates of cost l, P∘u costs #I·l + k; in particular P∘u costs k when every coordinate of u is a bit of A.

Proved in OAI26lib at D/DSLLogic.lean (Makes.pull, Bit.pull, Test.pull, Digits.pull, Codec.Easy.pull, Bit.comp, Test.comp, Digits.comp, Codec.Easy.comp, Bit.comp_word, Test.comp_word, Test.rewire).

*Needs:* 1.1, 1.2; BooleanCircuitsAndBitArithmetic §1.5; NoPatchRuleByDiagonalization §1.4.

Route: (a) Pull the derivation of b back along g: its inputs become the bits σ ↦ c(g(σ))_i, which together cost len c·l by 1.2, and compose by 1.2. (b) is (a) for the presentation of {0, 1}^I by itself (NoPatchRuleByDiagonalization §1.4). Route detail: in full.

**Checks.**

- *The factor len c.* At width 0 on {0, 1}⁸ with A the coordinates, let g = (p₁, p₂) : Σ → {0, 1}² with p₁, p₂ the parities of the first and last four coordinates, each of cost 1, and b = the parity of the two code bits, of cost 1. Then b∘g is the parity of all eight coordinates, which (a) gives at cost 2·1 + 1 = 3; it does not cost k + l = 2, since two steps read at most 4 + 3 = 7 of the eight coordinates.

### 1.6 Promises

Prove: let f : Σ → Σ′ and A′ be a set of bits on Σ′ such that every bit of A is a′∘f for some a′ ∈ A′. If A ⊢ₖ E, there is a set E′ of bits on Σ′ with A′ ⊢ₖ E′ such that every bit of E is e′∘f for some e′ ∈ E′. So a bit on Y of cost k from the code bits of a presentation c is the restriction to the codes of a bit on all words {0, 1}^I of cost k from the coordinate bits; the same holds for predicates.

Proved in OAI26lib at D/DSLLogic.lean (Makes.extend, Bit.extend, Test.extend, Bit.extend_src, Test.extend_src).

*Needs:* 1.1.

Route: induction on the derivation. Each argument of a step is a bit of A, a constant or an earlier step, each of which is e′∘f for a lift e′ at hand on Σ′; the same Boolean function applied to the lifts gives a lift of the new bit. For the codes, take f = c and A′ the coordinate bits. Route detail: in full.

**Checks.**

- *A lift is no test.* Present Y = {0, 1, 2} by its two binary digits. The bit that is 1 everywhere on Y costs 0, and the constant 1 on {0, 1}² is a lift of it, which accepts the word 11 that is no code. A promise extends a derivation; it does not recognise codes, which is what fastness adds (2.4).

### 1.7 Case analysis

Prove:

- (a) If P costs k, the restriction of a to {P} costs l from the restrictions of the bits of A, and the restriction of a to {¬P} costs m from them, then a costs k + l + m + 1; for bits, predicates, integer functions and easy maps alike.
- (b) If predicates P_i, i in a finite set I, of cost k cover Σ and the restriction of a to each {P_i} costs l from the restrictions of the bits of A, then a costs #I·(k + l + 2).

Proved in OAI26lib at D/DSLLogic.lean (Bit.by_cases, Test.by_cases, Digits.by_cases, Codec.Easy.by_cases, Bit.cover, Test.cover, Digits.cover, Codec.Easy.cover).

*Needs:* 1.3, 1.4, 1.6.

Route: (a) extend each branch to Σ by 1.6, applied to the inclusion of {P}, resp. {¬P}, into Σ, and select by 1.3(iv). (b) a is ∃i (P_i ∧ ã_i), with ã_i the extension of the branch i by 1.6, by 1.3(iii) and 1.4. Route detail: in full.

**Checks.**

- *The empty cover.* For I empty, predicates indexed by I cover Σ only when Σ is empty; then every bit is constant and (b) gives cost 0, as it should.

### 1.8 Presented values and lookup

Let c present Y. Prove:

- (a) For g, g′ : Σ → Y easy at costs k and l, the predicate g = g′ costs len c·(k + l + 2), and g = y₀ costs len c·(k + 2) for a fixed y₀ ∈ Y.
- (b) If len c ≤ r and g : Σ → Y is easy at cost k, then h∘g costs len c·k + 1 for every bit or predicate h on Y, every integer function h on Y and every map h from Y to a presented set (easy at that cost).
- (c) *Lookup.* If c presents a finite set I, i : Σ → I is easy at cost k and the bits a_j (j ∈ I) cost l, then σ ↦ a_(i(σ))(σ) costs #I·(len c·(k + 2) + l + 2); the same holds for predicates, integer functions and easy maps.

Proved in OAI26lib at D/DSLLogic.lean (Codec.Easy.eq, Codec.Easy.eq_const, Codec.Easy.gate, Codec.Easy.gate_test, Codec.Easy.gate_digits, Codec.Easy.gate_easy, Bit.lookup, Test.lookup, Digits.lookup, Codec.Easy.lookup).

*Needs:* 1.3, 1.4, 1.7.

Route: (a) ∀ over the code bits of the equalities of 1.3(iii), by 1.4, with the injectivity of c. (b) One gate applies to the at most r code bits the function equal to h∘c⁻¹ on codes and arbitrary elsewhere (1.3(i)). (c) The cover of 1.7(b) by the predicates i = j, each of cost len c·(k + 2) by (a). Route detail: in full.

Comparison. For I = {0, …, 2^n − 1} presented by binary digits, the function of (c) is the table lookup of BooleanCircuitsAndBitArithmetic §7.1, computed there by a tree of selectors on words; the cost here is that of the cover.

**Checks.**

- *A one-point set.* If len c = 0, then Y has at most one element and g = g′ is the constant "true": (a) gives cost 0.
- *(b) needs len c ≤ r.* For the presentation of {0, 1}⁵ by itself at width 0 and g the identity on {0, 1}⁵ (cost 0), the parity h∘g costs 2, not 5·0 + 1.

### Examples

Cost 0 and one gate on {0, 1}² (1.1); parities of four, five and eight bits at width 0 (1.1, 1.3, 1.5); the constant lift on the codes of {0, 1, 2} (1.6); the empty set of quantifiers and the empty cover (1.4, 1.7); the one-point set and the parity of five code bits (1.8).

### Dependencies

1.1 uses NoPatchRuleByDiagonalization §1.4 and BooleanCircuitsAndBitArithmetic §1.5. 1.2 uses 1.1 and BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5. 1.3 uses 1.1 and 1.2. 1.4 uses 1.3. 1.5 uses 1.1, 1.2, BooleanCircuitsAndBitArithmetic §1.5 and NoPatchRuleByDiagonalization §1.4. 1.6 uses 1.1. 1.7 uses 1.3, 1.4 and 1.6. 1.8 uses 1.3, 1.4 and 1.7.

## Layer 2: Presentations

The presentations of the argument, their lengths, the costs of their tests and the easy maps into them. The test of a presentation built from others is assembled from the tests of its parts; images and subsets are tested through 2.4, which the fastness of 2.2 uses.

### 2.1 Constructions

Define the following presentations, with their lengths:

- a word set {0, 1}^I, I finite, by itself (#I), and {0, 1} by one bit (1), both as in NoPatchRuleByDiagonalization §1.4;
- a set with at most one element by no bit (0);
- a set Y′ with an injective map f : Y′ → Y, Y being presented by c, by c∘f (len c); this covers a subset of Y and a set equivalent to Y;
- Y × Y′ by juxtaposition (len c + len d), and ∏_(i∈I) Y_i over a finite set I by juxtaposition (Σ_i len c_i), as in NoPatchRuleByDiagonalization §1.4;
- the *option* Y ∪ {⊥} by a flag followed by the code: y ↦ (1, c(y)) and ⊥ ↦ (0, 0, …, 0) (1 + len c);
- the *sum* Y ⊔ Y′ by the pairs (y, ⊥) and (⊥, y′) of the product of the two options (2 + len c + len d);
- {0, …, m − 1} by its ⌈log₂ m⌉ binary digits, as in NoPatchRuleByDiagonalization §1.4;
- a finite set Y through a fixed bijection with {0, …, #Y − 1} (⌈log₂ #Y⌉);
- {z ∈ ℤ : |z| ≤ 2^n} by the digits z_0, …, z_(n+1) (n + 2).

Prove that each of these is injective with the length stated. For the last, n + 2 two's-complement digits suffice for |z| ≤ 2^n, the higher digits repeating z_(n+1) (BooleanCircuitsAndBitArithmetic §4.2).

Proved in OAI26lib at D/DSL.lean (Codec.word, Codec.bool, Codec.trivial, Codec.restrict, Codec.equiv, Codec.subtype, Codec.prod, Codec.pi, Codec.option, Codec.sum, Codec.fin, Codec.tiny, Codec.signed), D/DSLLogic.lean (Codec.len_word, Codec.len_bool, Codec.len_trivial, Codec.len_restrict, Codec.len_prod, Codec.len_pi, Codec.len_option, Codec.len_sum) and D/DSLArithmetic.lean (Codec.len_fin, Codec.len_tiny, Codec.len_signed).

*Needs:* NoPatchRuleByDiagonalization §1.4; BooleanCircuitsAndBitArithmetic §4.2.

Route: each code is injective because its parts are, the flags telling the cases of options and sums apart; the signed code by BooleanCircuitsAndBitArithmetic §4.2. Route detail: in full.

Comparison. The numerals, products, options and sums are the fixed-width encodings of BooleanCircuitsAndBitArithmetic §§7.2 and 7.3 (its option code and disjoint-union code), whose options and sums have payloads of at least one bit; here len c = 0 is allowed. The last presentation is the two's-complement encoding of {z : |z| ≤ 2^n} on n + 2 bits of BooleanCircuitsAndBitArithmetic §§4.2 and 7.2: the restriction to {z : |z| ≤ 2^n} of its two's-complement encoding of [−2^(n+1), 2^(n+1)) on n + 2 bits, which uses every word.

**Checks.**

- *Options and sums of a point.* The option of a one-point set has the codes (0), for ⊥, and (1); the sum of two one-point sets has length 2 and the codes (1, 0) and (0, 1).
- *Signed codes.* For n = 0 the codes of 0, 1 and −1 are the words 00, 10 and 11.

### 2.2 Fastness of the constructions

Prove, for constituents fast with width w at costs k and l:

- a word set {0, 1}^I is fast at #I (NoPatchRuleByDiagonalization §1.4); {0, 1} by one bit at 1; a set with at most one element at 0;
- an equivalent set at k; a set Y′ presented through an injective f, or a subset, at k + l + 1 when membership in f(Y′), resp. in the subset, costs l from the code bits of c;
- a product at k + l + 1; a family over a finite set I, each member fast at k, at #I·(k + 1);
- an option at 3k + 1; a sum at 3(k + l) + 5;
- any presentation with len c ≤ r at len c + 1.

The costs for {0, …, m − 1}, finite sets and integers are in 3.4.

Proved in OAI26lib at D/DSLLogic.lean (Codec.fast_word, Codec.fast_bool, Codec.fast_trivial, Codec.Fast.equiv, Codec.Fast.restrict, Codec.Fast.subtype, Codec.Fast.prod, Codec.Fast.pi, Codec.Fast.option, Codec.Fast.sum, Codec.fast_short).

*Needs:* 1.3, 1.4, 1.5, 1.8, 2.1, 2.4; NoPatchRuleByDiagonalization §1.4.

Route: a product's test is the ∧ of the tests of its two blocks (1.3, 1.5(b) with l = 0); a family's is ∀ over I (1.4); an option's is "the payload is a code" if the flag is 1, else "all payload bits are 0" (1.3(iv), 1.4, with len c ≤ k); a sum's is that of the product of the two options with "the two flags differ", an injective image; images and subsets by 2.4(a); a short presentation by one gate (1.8(b)). Route detail: in full.

**Checks.**

- *The sum of two points.* For two one-point sets (fast at k = l = 0) the sum is fast at 3(0 + 0) + 5 = 5.
- *The zero payload at ⊥.* For {0, 1} presented by one bit, the option test accepts the words (flag, payload) = (0, 0), (1, 0), (1, 1) and rejects (0, 1); a test that ignored the payload when the flag is 0 would accept a fourth word coding nothing.

### 2.3 Easy maps into the constructions

Prove:

- the identity of Y is easy at cost 0 from the code bits of c;
- a map into a presentation c∘f of 2.1 is easy at cost k if and only if its composite with f is easy into Y at cost k;
- a map into a product or a family is easy at cost k if and only if its components are;
- the inclusions into options and sums keep the cost, and so do the flag of an option-valued map, the side of a sum-valued map, and the value of a map that is everywhere present (on one side).

The first three hold by unfolding the definitions: the code bits of the identity are the inputs, which cost 0, those of a map into c∘f are those of its composite with f into c, and those of a map into a product or a family are those of its components. The content of 2.3 lies in the fourth, on options and sums.

Proved in OAI26lib at D/DSL.lean (Codec.Easy.id) and D/DSLLogic.lean (Codec.easy_restrict_iff, Codec.easy_equiv_iff, Codec.easy_subtype_iff, Codec.easy_prod_iff, Codec.Easy.fst, Codec.Easy.snd, Codec.Easy.prod, Codec.easy_pi_iff, Codec.Easy.apply, Codec.Easy.pi, Codec.Easy.some, Codec.Easy.isSome, Codec.Easy.of_some, Codec.Easy.get, Codec.Easy.inl, Codec.Easy.inr, Codec.Easy.getLeft?, Codec.Easy.getRight?, Codec.Easy.isLeft, Codec.Easy.isRight, Codec.Easy.getLeft, Codec.Easy.getRight).

*Needs:* 2.1; NoPatchRuleByDiagonalization §1.4.

Route: bit by bit; the bits of the flag and of ⊥ are constants. Route detail: in full.

### 2.4 Tests of codes

Prove, for a presentation c of Y fast at cost k:

- (a) If R on Y costs l from the code bits of c, then "u = c(y) for some y with R(y)" costs k + l + 1 from the coordinate bits of words u.
- (b) If u : Σ → {0, 1}^I has coordinates of cost l, then "u(σ) is a code of c" costs len c·l + k.

Proved in OAI26lib at D/DSLLogic.lean (Codec.Fast.test_exists, Codec.Fast.check, Codec.Fast.check_input).

*Needs:* 1.3, 1.5, 1.6; NoPatchRuleByDiagonalization §1.4.

Route: (a) extend R to all words (1.6) and take ∧ with the test of c (1.3). (b) compose the test with u (1.5(b)). Route detail: in full.

**Checks.**

- *The test is needed.* For {0, 1, 2} by its two binary digits and R true on it, (a) rejects the word 11, which the lift of 1.6, Checks, accepts.

### Examples

The option and the sum of one-point sets, and the signed codes for n = 0 (2.1); the sum of two points fast at 5, and the option of one bit (2.2); the word 11 against the codes of {0, 1, 2} (2.4).

### Dependencies

2.1 uses NoPatchRuleByDiagonalization §1.4 and BooleanCircuitsAndBitArithmetic §4.2. 2.2 uses 1.3, 1.4, 1.5, 1.8, 2.1, 2.4 and NoPatchRuleByDiagonalization §1.4; it comes before 2.4 in the order of the lettered numbering, and 2.4 does not use it. 2.3 uses 2.1 and NoPatchRuleByDiagonalization §1.4. 2.4 uses 1.3, 1.5, 1.6 and NoPatchRuleByDiagonalization §1.4.

## Layer 3: Arithmetic on two's-complement digits

Integer-valued functions on Σ are read through their two's-complement digits. Sums, differences and products are exact modulo 2^n, so the rules of 3.2 compute on z|n and ask nothing about the size of the integers involved; a bound enters only where all the digits of a result are recovered from its lowest n + 2 (3.1), as in 3.3.

### 3.1 Low digits

Prove:

- If z_0, …, z_(n−1) each cost k, then z|n costs n·k; in particular when z costs k.
- If A ⊢ₖ z|(n + 2) and |z| ≤ 2^n everywhere, then z costs k.
- If A ⊢ₖ z|n and a bit a costs l, then (2z + a)|(n + 1) costs l + k, and the function equal to z where a = 1 and to 0 elsewhere has its n digits at cost k + l + n.
- z|0 costs 0, and a constant integer function costs 0 on any number of digits.

Proved in OAI26lib at D/DSLArithmetic.lean (Low, Low.empty, Low.const, Low.of_bit, Digits.low, Digits.of_small, Digits.of_low, Low.cons, Low.mask).

*Needs:* 1.1, 1.2, 1.3; BooleanCircuitsAndBitArithmetic §4.2.

Route: 1.2 and 1.3. The digits of 2z + a are a, z_0, z_1, …; masking is one gate per digit; an integer with |z| ≤ 2^n is fixed by z_0, …, z_(n+1), the higher digits repeating z_(n+1) (BooleanCircuitsAndBitArithmetic §4.2). Route detail: in full.

**Checks.**

- *n + 2 digits, not n + 1.* For n = 0, the integers 1 and −1 both satisfy |z| ≤ 2^0 and both have z_0 = 1; their second digits are 0 and 1. One digit does not determine z, two do.

### 3.2 Arithmetic on n digits

Prove, for A ⊢ₖ x|n, A ⊢ₗ y|n and a bit c of cost m, on n digits:

- x + y + c costs k + l + m + 2n, and x + y costs k + l + 2n;
- −x − 1 costs k + n;
- x − y costs k + l + 3n;
- x·y costs k + l + 3n².

For a finite set t with A ⊢ₖ z_i|n for i ∈ t: Σ_i z_i costs #t·(k + 2n) and Π_i z_i costs #t·(k + 3n²), on n digits.

Proved in OAI26lib at D/DSLArithmetic.lean (Low.add_carry, Low.add, Low.lnot, Low.sub, Low.mul, Low.sum, Low.prod).

*Needs:* 1.1, 1.2, 1.3, 3.1; BooleanCircuitsAndBitArithmetic §5.1.

Route: Over B_r with r ≥ 3, two n-bit numerals and a carry bit are added with 2n gates, a parity and a majority gate per position (BooleanCircuitsAndBitArithmetic §5.1). The n low digits of x + y + c are those of the sum of the numerals of x_0 … x_(n−1), y_0 … y_(n−1) and c, so with r ≥ 4 they cost 2n steps after the inputs (1.1, 1.2). −x − 1 is the digitwise complement, n gates, and x − y = x + (−y − 1) + 1 costs 3n, the complement-and-add route behind the negation and the addition of BooleanCircuitsAndBitArithmetic §5.5. x·y ≡ 2·(x·⌊y/2⌋) + y_0·x modulo 2^n; by induction on n, one masked copy (n gates, 3.1) and one addition (2n gates) per level give at most Σ_(j≤n) 3j ≤ 3n². This is the schoolbook multiplication of BooleanCircuitsAndBitArithmetic §6.1 with the adder over B_r; that section counts over B₂ (6n² − 8n + 3 gates for two n-bit words, and BooleanCircuitsAndBitArithmetic §6.3 the same count for the n low bits), so the bound 3n² over B_r is derived here. Sums and products: iterate. Route detail: in full.

**Checks.**

- *Low digits.* For all |x|, |y| < 20, c ∈ {0, 1} and n ≤ 4, the n low digits of x + y + c depend only on those of x and y (computed exhaustively); so do the n low digits of x·y.
- *For n = 0* every rule costs the inputs only: there is no digit to derive.
- *The bound 3n².* Σ_(j≤n) 3j = 0, 3, 9, 18, 30 for n = 0, …, 4, against 3n² = 0, 3, 12, 27, 48.

### 3.3 Bounded results

Let x and y cost k and l, and n ≥ 0. Prove:

- under |x + y| ≤ 2^n, x + y costs (n + 2)(k + l + 2); under |x − y| ≤ 2^n, x − y costs (n + 2)(k + l + 3); under |xy| ≤ 2^n, xy costs (n + 2)(k + l + 3(n + 2));
- under |x| ≤ 2^n, −x costs (n + 2)(k + 3), the predicate x < 0 costs k, max(x, 0) costs 2k + 1 and |x| costs 2k + 1 + (n + 2)(k + 3);
- under |x|, |y| ≤ 2^n, x < y costs (n + 3)(k + l + 3), x ≤ y costs (n + 3)(k + l + 3) + 1, and x = y costs (n + 2)(k + l + 2);
- for z_i (i in a finite set t) of cost k: under |Σ_i z_i| ≤ 2^n the sum costs #t·(n + 2)(k + 2); under |Π_i z_i| ≤ 2^n the product costs #t·(n + 2)(k + 3(n + 2)); if every |z_i| ≤ 1, the product costs #t·2(k + 6);
- for natural-valued x, y the same costs hold under x + y ≤ 2^n, xy ≤ 2^n, resp. x, y ≤ 2^n, and for sums and products of natural-valued functions under the same bounds; and max(x − y, 0) costs 2(n + 2)(k + l + 3) + 1 under x, y ≤ 2^n.

Proved in OAI26lib at D/DSLArithmetic.lean (Digits.add, Digits.sub, Digits.mul, Digits.neg, Digits.sign_test, Digits.toNat, Digits.natAbs, Digits.lt, Digits.le, Digits.eq, Digits.sum, Digits.prod, Digits.prod_sign, NDigits.add, NDigits.mul, NDigits.sum, NDigits.prod, NDigits.lt, NDigits.le, NDigits.eq, NDigits.sub).

*Needs:* 1.3, 1.4, 2.1, 3.1, 3.2.

Route: take n + 2 digits of each input ((n + 2)·k, by 3.1), apply 3.2 on n + 2 digits and return by 3.1. x < 0 is the digit x_(n+1); x < y is the sign of x − y, computed on n + 3 digits since |x − y| ≤ 2^(n+1); x = y is ∀ over the n + 2 digits, which determine an integer of absolute value at most 2^n (2.1), of the equalities of 1.3(iii), by 1.4; x ≤ y is ¬(y < x); max(x, 0) and |x| are selectors on the sign; for factors in {−1, 0, 1} take n = 0. Route detail: in full.

Comparison. On words, x < y and x ≤ y are the comparisons of BooleanCircuitsAndBitArithmetic §5.3 (numerals) and §5.5 (two's complement, where only the strict one is stated), and x = y is the equality of BooleanCircuitsAndBitArithmetic §5.4. That roadmap counts them over B₂; the costs here are those of the rules of Layer 1 and of 3.2.

**Checks.**

- *n + 3 digits for the order.* For n = 0, x = 1 and y = −1, x − y = 2 exceeds 2^0, and its two low digits 01 would read as −2, of the wrong sign; on n + 3 = 3 digits it reads 010, whose sign digit 0 says that x < y is false.

### 3.4 Recognition of numerals and signed integers

Prove:

- A map into {0, …, m − 1} (presented by binary digits) is easy at cost k if and only if its value, as a natural-valued function, costs k. That presentation is fast at cost 3(⌈log₂ m⌉ + 3), and the presentation of a finite set Y of 2.1 at 3(⌈log₂ #Y⌉ + 3). For g, g′ easy into {0, …, m − 1} at costs k and l, g < g′ costs (⌈log₂ m⌉ + 3)(k + l + 3) and g ≤ g′ costs (⌈log₂ m⌉ + 3)(k + l + 3) + 1.
- A map into {z : |z| ≤ 2^n} is easy at cost k if and only if its value costs k, and that presentation is fast at cost 7n + 37.
- The natural-valued function Σ_(i<n) a_i·2^i (Batteries' `Nat.ofBits`) costs k if and only if every bit a_i costs k.

Proved in OAI26lib at D/DSLArithmetic.lean (Codec.easy_fin_iff, NDigits.fin, Codec.range_fin, Codec.fast_fin, Codec.fast_tiny, Codec.Easy.fin_lt, Codec.Easy.fin_le, Codec.easy_signed_iff, Digits.signed, Codec.range_signed, Codec.fast_signed, NDigits.ofBits_iff).

*Needs:* 1.3, 2.1, 2.2, 3.1, 3.3.

Route: a word u of ⌈log₂ m⌉ bits is a code if and only if Σ u_i·2^i < m: one comparison of 3.3 with a constant. A word u of n + 2 bits codes an integer of absolute value at most 2^n if and only if Σ u_i·2^i ≤ 2^n or Σ (1 − u_i)·2^i < 2^n: two comparisons of 3.3 with n + 2 in place of n, both numbers being below 2^(n+2), at costs 3(n + 5) + 1 and, the complemented bits costing 1 each, 4(n + 5), and one ∨: 7n + 37 in all. Route detail: in full.

Comparison. The test for {0, …, m − 1} is the validity test of the numeral encoding of BooleanCircuitsAndBitArithmetic §7.2. The signed test is the validity test of its two's-complement encoding of {z : |z| ≤ 2^n} on n + 2 bits, which accepts 2^(n+1) + 1 of the 2^(n+2) words; its two's-complement encoding of [−2^(n+1), 2^(n+1)) on the same n + 2 bits uses every word, and its test is the constant 1. Both tests are counted there over B₂.

**Checks.**

- *The signed test.* For every n ≤ 5, the words of n + 2 bits passing the test are exactly the 2^(n+1) + 1 codes (computed exhaustively: 3, 5, 9, 17, 33, 65). For n = 0 they are 00, 10 and 11 (z = 0, 1, −1), and 01, the word of −2, fails.

### 3.5 Orders of codes

Let c present Y. Number the index set of c by {0, …, len c − 1} and put ν(y) = Σ_i c(y)_i·2^i (i in that numbering), an injection of Y into {0, …, 2^(len c) − 1}; ≺_c is the linear order it induces on Y. Prove:

- for g, g′ easy into Y at costs k and l, g ≺_c g′ costs (len c + 3)(k + l + 3), and g ⪯_c g′ costs one more;
- for m ≥ 2^(len c), ν∘g, presented by binary digits in {0, …, m − 1}, is easy at cost k if and only if g is;
- if c is fast at cost k, membership in the image of ν costs 3(⌈log₂ m⌉ + 3) + k + 1 from the binary digits of {0, …, m − 1}.

Proved in OAI26lib at D/DSLArithmetic.lean (Codec.pos, Codec.encNat, Codec.embedFin, Codec.order, Codec.testBit_encNat, Codec.easy_encNat_iff, Codec.easy_embedFin_iff, Codec.Easy.order_lt, Codec.Easy.order_le, Codec.range_embedFin, Codec.Fast.range_embedFin).

*Needs:* 1.3, 2.4, 3.3, 3.4.

Route: the digits of ν(g) are the code bits of g, so 3.3 with n = len c compares, ⌈log₂ 2^(len c)⌉ being len c; the image is "below 2^(len c), and the digits form a code", by 3.3, 2.4(b) and one ∧ of 1.3(iii). Route detail: in full.

**Checks.**

- *The numbering matters.* For {0, 1}² presented by itself with its index set numbered (0, 1), ν(10) = 1 < ν(01) = 2; with the numbering reversed the order of the two words is reversed. The costs hold for every numbering.

### Examples

The integers ±1 at n = 0 (3.1); low digits of sums and products, and the bound 3n² for n ≤ 4 (3.2); the order of 1 and −1 on three digits (3.3); the signed test for n ≤ 5 (3.4); two numberings of {0, 1}² (3.5).

### Dependencies

3.1 uses 1.1, 1.2, 1.3 and BooleanCircuitsAndBitArithmetic §4.2. 3.2 uses 1.1, 1.2, 1.3, 3.1 and BooleanCircuitsAndBitArithmetic §5.1. 3.3 uses 1.3, 1.4, 2.1, 3.1 and 3.2. 3.4 uses 1.3, 2.1, 2.2, 3.1 and 3.3. 3.5 uses 1.3, 2.4, 3.3 and 3.4.

## Layer 4: Emissions and fast soups

Fix a presentation c of a set C of coordinates. "q is emitted at cost k" says that q : Σ → ℤ^C is emitted from A with width w and cost k (NoPatchRuleByDiagonalization §1.4): there are at most k slots, each with a destination Σ → C easy at cost k and an amount Σ → ℤ of cost k and absolute value at most 2^k, and q(σ) is the sum of the amounts placed at the destinations. The *load* of v ∈ ℤ^C is the number of coordinates at which v is not 0.

### 4.1 Monotonicity, pullback and padding

Emission is monotone in k, w and A (NoPatchRuleByDiagonalization §1.4). Prove:

- if A′ ⊢ₜ A, emission at cost k from A is emission at cost t + k from A′;
- emission pulls back along f : Σ′ → Σ at the same cost;
- if q on Y is emitted at cost k from the code bits of a presentation d of Y and g : Σ → Y is easy at cost l, then q∘g is emitted at cost len d·l + k;
- if C is not empty, a q emitted at cost k is emitted with exactly k slots: slots of amount 0 at any fixed destination fill the list.

Proved in OAI26lib at D/SoupFast.lean (Codec.Emissions, Codec.Emits, Codec.Emits.mono, Codec.Emits.widen, Codec.Emits.more, Codec.Emits.after, Codec.Emits.pad, Codec.Emissions.idle) and D/SoupCalculus.lean (Codec.Emits.pull, Codec.Emits.comp).

*Needs:* 1.2, 1.5; NoPatchRuleByDiagonalization §1.4.

Route: slot by slot through 1.2 and 1.5, concatenating the lists of slots. Route detail: in full.

**Checks.**

- *Cost 0.* With k = 0 there is no slot, and only q = 0 is emitted.
- *Padding needs a coordinate.* For C empty and Σ a single situation, ℤ^C has one element, emitted at cost 1 with no slot but not with exactly one slot: a destination is a map Σ → C, and there are 0 such maps. For Σ empty as well there is exactly 1 map Σ → C, and one slot with it as destination emits the vector; the hypothesis that C is not empty is needed only when Σ is not empty.

### 4.2 Formation and transport

The zero vector is emitted at cost 0 (NoPatchRuleByDiagonalization §1.4). Prove:

- the vector with the single entry z(σ) at g(σ) is emitted at cost k if g is easy at cost k, z costs k, |z| ≤ 2^k and k ≥ 1;
- any q with #C ≤ k whose entries cost k and have absolute value at most 2^k is emitted at cost k;
- q + q′ at k + k′; Σ_(i∈s) q_i at Σ_(i∈s) k_i for a finite set s; and #I·k for a finite set I with each q_i at cost k;
- *Transport.* Let q be emitted at cost k, d present D, and let send_σ : C → D be injective for every σ and send maps easy into C at cost k to maps easy into D at cost k. If q′(σ) agrees with q(σ) along send_σ and vanishes off its image, then q′ is emitted at cost k.
- *Instances.* q on C and 0 on D, into the sum C ⊔ D, at cost k; (q, q′) into C ⊔ D at k + k′; for u : Σ → D easy at cost k, the vector on D × C equal to q(σ) on {u(σ)} × C and to 0 elsewhere, at cost k; relabelling along a bijection, at cost k.

Proved in OAI26lib at D/SoupFast.lean (Codec.Emits.zero, Codec.Emits.single, Codec.Emits.dense, Codec.Emits.add, Codec.Emits.finset_sum, Codec.Emits.sum, Codec.Emits.embed, Codec.Emits.inl, Codec.Emits.inr, Codec.Emits.sumElim, Codec.Emits.tag, Codec.Emits.equiv).

*Needs:* 2.1, 2.3, 4.1; NoPatchRuleByDiagonalization §1.4.

Route: slot by slot, concatenating the lists of slots; a dense vector has one slot per coordinate, with a constant destination; transport keeps the amounts and moves the destinations, the instances by 2.3. Route detail: in full.

**Checks.**

- *k ≥ 1 for one slot.* At k = 0 only q = 0 is emitted (4.1), although the single entry 1 at a fixed coordinate has a destination and an amount of cost 0 with |1| ≤ 2^0.

### 4.3 Case analysis, negation, options and sums

Prove:

- If P costs k and q is emitted on {P} at cost l and on {¬P} at cost m (from the restrictions of the bits of A), then q is emitted at cost k + l + m + 1; so is "q if P, else q′" for q, q′ emitted at costs l and m.
- If q is emitted at cost k, then −q is emitted at cost (k + 2)(k + 3).
- For a presentation a of α and its option presentation of α ∪ {⊥}: a vector emitted at cost k from the code bits of a, extended by 0 at ⊥, is emitted at cost k + 1 from those of the option; an integer function of cost k extended by a constant at ⊥ costs k + 1; a map easy at cost k extended by ⊥ ↦ ⊥ is easy at cost k + 1, into the option of its target. Bits on α and on β of costs k and l, from presentations a and b, combine on α ⊔ β at cost k + l + 1 from the sum presentation.

Proved in OAI26lib at D/SoupCalculus.lean (Codec.Emits.by_cases, Codec.Emits.ite, Codec.Emits.neg, Digits.optionElim, Codec.Emits.optionElim, Codec.Easy.optionMap, Bit.sumElim).

*Needs:* 1.5, 1.7, 2.3, 3.3, 4.1.

Route: if C is empty, q = 0. Otherwise pad both branches by slots of amount 0, as in 4.1, to l + m slots, and choose each slot's destination and amount by 1.7(a), the amounts staying at most 2^(k+l+m+1). Negation negates each amount, by 3.3 with n = k. Options and sums: case analysis on the flag or the side (2.3), the branch present composed with the value (1.5). Route detail: in full.

**Checks.**

- *Negation is loose at k = 0.* The rule gives cost 6 for −q at k = 0, where q = 0 and −q = 0 cost 0: costs are upper bounds.

### 4.4 Bounds

Prove: if q is emitted at cost k, every q(σ) has load at most k and entries of absolute value at most k·2^k ≤ 2^(2k).

Proved in OAI26lib at D/SoupFast.lean (Codec.Emits.support_bound, Codec.Emits.bound) and D/SoupCalculus.lean (Codec.Emits.bound_two).

*Needs:* NoPatchRuleByDiagonalization §1.4.

Route: at most k slots, each of amount at most 2^k; and k ≤ 2^k. Route detail: in full.

**Checks.**

- *The entry bound is attained.* At k = 2, two slots at one fixed coordinate with the constant amount 4 (destination and amount of cost 0) emit the vector with the single entry 8 = 2·2², of load 1. The values k·2^k = 0, 2, 8, 24 against 2^(2k) = 1, 4, 16, 64 for k = 0, …, 3.

### 4.5 Reading emitted vectors

Prove: if q is emitted at cost k and g : Σ → C is easy at cost l, then σ ↦ q(σ)(g(σ)) costs E(len c, k, l) = k·((2k + 2)·(len c·(l + k + 2) + k + 3)), and the predicate q(σ) = 0 costs k·((2k + 2)·(E(len c, k, k) + 2) + 1). Neither cost depends on #C.

Proved in OAI26lib at D/SoupCalculus.lean (Codec.Emits.evalCost, Codec.Emits.eval, Codec.Emits.zeroCost, Codec.Emits.test_zero).

*Needs:* 1.3, 1.4, 1.8, 3.3, 4.4.

Route: q(σ)(g(σ)) is the sum over the slots of the amount where g equals the destination: per slot an equality test (1.8(a), cost len c·(l + k + 2)) and a selector (1.3(iv)), then the sum of 3.3 with n = 2k, by 4.4, over at most k slots. q(σ) = 0 if and only if q(σ) vanishes at the destination of every slot, its support lying among them: read there, compare with 0 (3.3) and take ∀ (1.4). Route detail: in full.

**Checks.**

- *Computed values.* E(len c, 0, l) = 0: with no slot the value is 0. E(1, 1, 0) = 1·(4·(1·3 + 4)) = 28, and the zero test at len c = 1, k = 1 costs 1·(4·(E(1, 1, 1) + 2) + 1) = 4·34 + 1 = 137, with E(1, 1, 1) = 32.

### 4.6 Fast soups and loads

Prove:

- A soup (NoPatchRuleByDiagonalization §3.1) fast with width w and cost k, in the sense of ArithmeticTensorPricesPartII §8.1, is fast with every width w′ ≥ w and cost k′ ≥ k.
- For such a soup and a finite multiset μ of rows, the total charge Σ_(ρ∈μ) q(ρ, ·) has load at most #μ·k and entries of absolute value at most #μ·k·2^k, and the exponent sum satisfies |e(μ)| ≤ #μ·2^k.
- Loads, for finite sets C and D: load(v + v′) ≤ load v + load v′, and so for finite sums and for sums over a multiset; a single entry has load at most 1; load(−v) = load v; load v ≤ #C and load 0 = 0; on C ⊔ D loads add; on D × C the load is the sum over D of the loads of the slices.

Proved in OAI26lib at D/SoupFast.lean (Soup.FastData, Soup.FastData.mono, load, load_add_le, load_finset_sum_le, load_multiset_sum_le, load_postAt_le, load_neg, load_le_card, load_zero, load_sum_elim, load_prod, Soup.FastData.load_charges, Soup.FastData.charges_bound, Soup.FastData.exponent_bound).

*Needs:* 4.4; NoPatchRuleByDiagonalization §§1.4 and 3.1; ArithmeticTensorPricesPartII §8.1; Mathlib `Multiset`.

Route: monotonicity clause by clause, by NoPatchRuleByDiagonalization §1.4; the bounds by induction on μ with 4.4 and the bound 2^k on every exponent. Route detail: in full.

**Checks.**

- *Loads cancel.* For v the single entry 1 at a coordinate and v′ the single entry −1 at the same coordinate, load(v + v′) = 0 < 2 = load v + load v′.

### Examples

The empty set of slots and the empty set of coordinates (4.1); the single entry at cost 0 (4.2); the attained entry bound at k = 2 (4.4); the reading costs at small parameters (4.5); cancelling loads (4.6).

### Dependencies

4.1 uses 1.2, 1.5 and NoPatchRuleByDiagonalization §1.4. 4.2 uses 2.1, 2.3, 4.1 and NoPatchRuleByDiagonalization §1.4. 4.3 uses 1.5, 1.7, 2.3, 3.3 and 4.1. 4.4 uses NoPatchRuleByDiagonalization §1.4. 4.5 uses 1.3, 1.4, 1.8, 3.3 and 4.4. 4.6 uses 4.4, NoPatchRuleByDiagonalization §§1.4 and 3.1, ArithmeticTensorPricesPartII §8.1 and Mathlib.

## Layer 5: Derivations as equation systems

Each step of a derivation of cost k sets one of k unknowns equal to a Boolean function of earlier unknowns, inputs and constants, the unknowns a shorter derivation leaves over being set to 0; at every input the run of the derivation, followed by these zeros, is then the only solution (5.2). In an equation system (5.1) the unknowns may refer to one another in any way; uniqueness is part of the definition.

### 5.1 Equation systems

Define an *equation system* with inputs I, outputs J, width w and k unknowns: for each unknown j < k a Boolean function op_j of r arguments and r argument references, and for each output an output reference, every reference being a constant, an input i ∈ I or an unknown (any unknown); and a map τ : {0, 1}^I → {0, 1}^k such that for all u ∈ {0, 1}^I and t ∈ {0, 1}^k, t = τ(u) if and only if t_j = op_j(its arguments read at (u, t)) for every j. Its *value* at u reads the outputs at (u, τ(u)). So at every u the k equations have exactly one solution, τ(u).

Defined in OAI26lib at D/DSLRealize.lean (WirePlan, WirePlan.Ref, WirePlan.read, WirePlan.trace_iff, WirePlan.eval). Lean: `EquationSystem`, with the references `EquationSystem.Ref` (a constant, an input or an unknown), their reading `EquationSystem.read` at (u, t) and the value `EquationSystem.value`.

*Needs:* nothing beyond Mathlib.

Route detail: a definition.

**Checks.**

- *Uniqueness is part of the definition.* One equation t₀ = ¬t₀ has no solution and t₀ = t₀ has two, so neither is an equation system (as in BooleanCircuitsAndBitArithmetic §3.1, Checks); the systems of 5.2 refer only to earlier unknowns.

### 5.2 Derivations give equation systems

Prove:

- If the bits y_j (j ∈ J) on {0, 1}^I together cost k from the coordinate bits, some equation system with inputs I, outputs J and k unknowns has value y.
- More generally, let x : Σ → {0, 1}^I be such that every bit of A is a coordinate σ ↦ x(σ)_i, and let y : Σ → {0, 1}^J have every coordinate in E, where A ⊢ₖ E. Then some equation system with inputs I, outputs J and k unknowns has value y(σ) at x(σ) for every σ.

Proved in OAI26lib at D/DSLRealize.lean (Makes.realize_from, Makes.realize). Lean: `EquationSystem.exists_of_derivable`, the second form; the first is its case Σ = {0, 1}^I with x the identity.

*Needs:* 1.1, 5.1; BooleanCircuitsAndBitArithmetic §3.1.

Route: the derivation is a circuit over B_r with at most k gates (1.1); induction on it. If it stops, every unknown gets the equation t_j = 0, and the outputs are constants or inputs. A step f(a_1, …, a_n), n ≤ r, becomes unknown 0 with op f, missing arguments being constants (a step without arguments is a gate of one argument, the constant 0, returning its constant); the system of the rest, built for the inputs extended by the new bit, follows with its unknowns shifted by one, the new bit read as unknown 0. Every unknown refers only to inputs, constants and earlier unknowns, so the equations are the gate equations of the circuit and have, at every word u, exactly one solution, its run (BooleanCircuitsAndBitArithmetic §3.1). Route detail: in full.

### 5.3 Fast presentations give equation systems with a test

Prove: let c present α with index set I and be fast at cost k, let the bits of y : α → {0, 1}^J together cost l from the code bits of c, and k + l ≤ m. Then some equation system with inputs I, outputs J ⊔ {∗}, width w and m unknowns has, at every word u, value 1 at ∗ if and only if u is a code of c, and value y(a)_j at c(a) and j. In particular, if y is easy into a set presented by d at cost l and k + len d·l ≤ m, some system with outputs the index set of d and ∗ has value d(y(a)) at c(a).

Proved in OAI26lib at D/DSLRealize.lean (Codec.Fast.realize, Codec.Fast.realize_easy).

*Needs:* 1.1, 1.2, 1.6, 5.2; NoPatchRuleByDiagonalization §1.4.

Route: extend the derivation of y to all words (1.6), join the test of c (1.2, at cost k + l ≤ m by 1.1(b)), and apply 5.2 on {0, 1}^I, the output ∗ reading the test; the variant through 1.2. Route detail: in full.

### Examples

The two self-referential equations (5.1).

### Dependencies

5.1 uses Mathlib only. 5.2 uses 1.1, 5.1 and BooleanCircuitsAndBitArithmetic §3.1. 5.3 uses 1.1, 1.2, 1.6, 5.2 and NoPatchRuleByDiagonalization §1.4.

## Layer 6: Grid realisations and the slab theorem

A fast weighted enumeration (λ, γ) of α is turned into a grid realisation (6.2): each a ∈ α is given a bit ρ_a(i) at every row i and a word κ_a(j) at every column j, the sets C_ij of consistent pairs are the only conditions, and the assignments that meet all of them are exactly those of the elements of α. Installed on the rectangular grid map, which is a panel by NoPatchRuleByDiagonalizationPartII §5.2, it becomes a slab whose value is the enumeration.

### 6.1 Grid realisations

Let λ : α → {0, 1}^b and γ : α → ℤ. Define a *grid realisation* of (λ, γ) with n + 1 rows and m + 1 columns: b ≤ m + 1; a finite set W of words; for every row i and column j a set C_ij ⊆ {0, 1} × W of *consistent pairs*; maps ℓ : W → {0, 1} and s : W → ℤ with |s| ≤ 1; and for every a ∈ α a row assignment ρ_a ∈ {0, 1}^(n+1) and a column assignment κ_a ∈ W^(m+1); such that a ↦ ρ_a is injective; (ρ_a(i), κ_a(j)) ∈ C_ij for all a, i, j; every (u, v) ∈ {0, 1}^(n+1) × W^(m+1) with (u_i, v_j) ∈ C_ij for all i, j equals (ρ_a, κ_a) for some a; s(κ_a(j)) = γ(a) for every column j; and ℓ(κ_a(j)) = λ(a)_j for j < b.

Defined in OAI26lib at D/DSLRealize.lean (RealizationLoom).

*Needs:* nothing beyond Mathlib.

Route detail: a definition.

Comparison. What grid realisations use of circuits is the uniqueness of BooleanCircuitsAndBitArithmetic §3.1, through 5.1. The cell-by-cell check of BooleanCircuitsAndBitArithmetic §3.4 tests each cell of a run together with the d cells it reads; here a condition C_ij concerns the bit of the single row i and the word of the single column j. They are not the looms of NoPatchRuleByDiagonalization §3.5.

**Checks.**

- *A realisation forces |γ| ≤ 1 and α finite.* s(κ_a(0)) = γ(a) and |s| ≤ 1, and a ↦ ρ_a injects α into {0, 1}^(n+1).

### 6.2 Grid realisations of fast enumerations

Prove: let c present α and be fast at cost k, let every bit of λ and the integer function γ cost k from the code bits of c, |γ| ≤ 1, b ≤ m + 1 and k + (2 + b)·k ≤ m + 1. Then (λ, γ) has a grid realisation with 3 + len c + m rows and m + 1 columns whose words number at most 2^(r+5).

Proved in OAI26lib at D/DSLRealize.lean (Codec.Fast.loom, with the construction WirePlan.query, WirePlan.rows, WirePlan.cols, WirePlan.ok, WirePlan.valid, WirePlan.onto, WirePlan.rows_inj, WirePlan.score, WirePlan.card_word).

*Needs:* 1.2, 5.1, 5.3, 6.1.

Route: apply 5.3 with J the two digits γ_0, γ_1 and the b bits of λ, l = (2 + b)·k (1.2) and m + 1 unknowns. Rows are the references: 2 constants, len c inputs and m + 1 unknowns; ρ_a(i) is the value of the reference i at c(a). Column j is the unknown j; its word has r + 5 bits: the outputs ∗, γ_0 and γ_1, the output λ_j (for j ≥ b, a bit whose reference is the constant 0), the value of the unknown j and its r arguments; κ_a(j) is that word at c(a). Put (h, v) ∈ C_ij when h is the constant if the row i is a constant, h equals every bit of v whose reference is the row i, the bit ∗ of v is 1, and the value bit of v is op_j of its argument bits. s(v) is −1 if the bit γ_1 of v is 1, and otherwise the bit γ_0 (γ = −1, 0, 1 has the digits 11, 00, 10); ℓ(v) is its bit λ_j. The conditions on (ρ_a, κ_a) hold by construction. If (u_i, v_j) ∈ C_ij for all i, j, read the inputs and the unknowns t on their rows: each v_j is the read-out of the references of column j, so t solves the equations, t = τ by uniqueness (5.1), the bit ∗ = 1 makes the inputs a code c(a), and (u, v) = (ρ_a, κ_a); injectivity comes from the input rows. Route detail: in full.

**Checks.**

- *A computed realisation.* Take α = {0, 1, 2} presented by two binary digits, test "not both digits 1", λ(a) = [a = 2] (b = 1) and γ = (1, −1, 1), with a system of three gates on the digits d₀, d₁ of a word (the test ¬(d₀ ∧ d₁), the digit γ_1 = d₀ ∧ ¬d₁ and λ = d₁ ∧ ¬d₀, which are [a = 1] and [a = 2] on the codes, the digit γ_0 being the constant 1) padded to 8 unknowns, and the 12 rows of the route. Of the 2^12 row assignments exactly three are consistent, those of the codes 00, 10 and 01, each with exactly one column assignment; the values at x = 0 and x = 1 are 1 − 1 = 0 and 1 (computed exhaustively).
- *The condition on ∗.* In that example the word 11 is no code. Dropping from the consistent pairs the condition that the bit ∗ of v is 1 admits a fourth consistent row assignment, the run at 11, where γ_1 = λ = 0 and γ_0 = 1, and the value at x = 0 becomes 1 − 1 + 1 = 1 instead of 0 (computed). With the gates d₀ and d₁ for γ_1 and λ, equal to them on the codes, the fourth assignment would instead add −1 at x = 1.

### 6.3 Installation on the grid

For a grid realisation with n + 1 rows and m + 1 columns, take the grid G(n, m) of NoPatchRuleByDiagonalizationPartII §5.2, on the vertices (i, j), 0 ≤ i ≤ n and 0 ≤ j ≤ m, with the ports 0 up, 1 right, 2 down and 3 left, and with the terminals (0, j), j < b, a panel with b terminals by that section, and at the vertex (i, j) the local rule (NoPatchRuleByDiagonalization §3.2) whose states are the pairs in C_ij, whose message at a state (h, v) is (η(v), η(v)) at the vertical ports 0 and 2 and (η′(h), η′(h)) at the horizontal ports 1 and 3, for fixed numberings η of W and η′ of {0, 1}, and whose weight is s(v) at the vertex (0, 0) and 1 elsewhere, the bit of the state being ℓ(v).

Prove: this is a slab with b terminals (NoPatchRuleByDiagonalization §3.4) whose value at every x ∈ {0, 1}^b is Σ_(a : λ(a) = x) γ(a). If #W ≤ 2^(w′), it is within size (n + 1)(m + 1) and width w′ + 1.

Proved in OAI26lib at D/DSLGrid.lean (LoomGrid.State, LoomGrid.label, LoomGrid.rule, LoomGrid.slab, LoomGrid.run, LoomGrid.run_inj, LoomGrid.valid_run, LoomGrid.range_of_valid, LoomGrid.term_run, LoomGrid.weight_run, LoomGrid.value, LoomGrid.small).

*Needs:* 6.1; NoPatchRuleByDiagonalizationPartII §5.2; NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4; Mathlib `finsum`, `finprod`.

Route: equal messages along a row force one h, along a column one v; so a matched choice of states is (u_i, v_j) at (i, j), consistent everywhere, which is (ρ_a, κ_a) for exactly one a by 6.1; every such choice is matched. The terminal condition says ℓ(κ_a(j)) = x_j, that is λ(a) = x; the product of the weights is s(κ_a(0)) = γ(a). The states number at most 2·#W, every message is below #W or 2, and every weight lies in {−1, 0, 1}. Route detail: in full.

**Checks.**

- *Degenerate enumerations.* For b = 0 the value is Σ_a γ(a); for α empty it is 0.
- *The weight sits at one vertex.* Putting s(v) at every vertex would give each a the weight γ(a)^((n+1)(m+1)), which is 1, not −1, for γ(a) = −1 when (n + 1)(m + 1) is even.
- *The order of the terminals.* The terminal j sits at (0, j), from left to right along the top row. For m = 2 and b = 3 the right-to-left numbering gives no panel: the flows along the three top stubs that vanish below the top row have top values u₀, u₁ and u₂ = −u₀ − u₁ and total area wedge(u₀, u₁), while the reversed list of top values has area −wedge(u₀, u₁), which differs for u₀ = (1, 0), u₁ = (0, 1). For b = 2 both numberings give panels: the two top values sum to 0 (NoPatchRuleByDiagonalization §2.1), and area(p, −p) = 0 = area(−p, p).

### 6.4 The slab theorem

Prove: let c present α and be fast with width w and cost k, let every bit of λ : α → {0, 1}^b cost k from the code bits of c, and let γ : α → ℤ cost k from them with |γ| ≤ 1. Then some slab with b terminals, within size (b + k + 6)⁴ and width w + 10, has value Σ_(a : λ(a) = x) γ(a) at every x ∈ {0, 1}^b.

Proved in OAI26lib at D/DSLGrid.lean (Codec.Fast.slab). Lean: `exists_slab`.

*Needs:* 6.2, 6.3; NoPatchRuleByDiagonalization §3.4.

Route: take m = (3 + b)(k + 1): then b ≤ m + 1 and k + (2 + b)k ≤ m + 1. 6.2 and 6.3 give a slab within width r + 6 ≤ w + 10 and size (3 + len c + m)(m + 1), where len c ≤ k, 3 + len c + m ≤ (b + 4)(k + 2) ≤ (b + k + 6)² and m + 1 ≤ (b + k + 6)². Route detail: in full.

**Checks.**

- *The inequalities.* For all b, k ≤ 60 and len c ≤ k, with m = (3 + b)(k + 1), the inequalities of the route hold (computed exhaustively), and r + 6 ≤ w + 10 for every w.
- *Weights beyond 1.* The construction reads γ(a) as the weight s(κ_a(0)) of one state, which lies in {−1, 0, 1} (6.1, and NoPatchRuleByDiagonalization §3.2 for small rules), and without a bound on γ the statement fails: for a one-point α presented by no bit, b = 0, k = 0 and γ the constant M = 2^((w+10)·1296) + 1 (of cost 0), a slab within size 6⁴ = 1296 and width w + 10 has at most 2^((w+10)·1296) choices of states, each contributing −1, 0 or 1, so its value is not M. Larger weights are reached by enumerating more elements: a weight 2 at the one point of a one-point α is reached by enumerating α × {0, 1}, presented by one bit and fast at 1, with b = 0 and weight 1 at both elements; the value at the empty word is 2.

### Examples

The realisation of the codes of {0, 1, 2} with three consistent row assignments, and the fourth one when the condition on ∗ is dropped (6.2); the enumeration with no terminal, the empty enumeration and the two numberings of three terminals (6.3); the inequalities for b, k ≤ 60, a constant weight too large for any slab of the size, and the weight 2 by enumeration (6.4).

### Dependencies

6.1 uses Mathlib only. 6.2 uses 1.2, 5.1, 5.3 and 6.1. 6.3 uses 6.1, NoPatchRuleByDiagonalizationPartII §5.2, NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4 and Mathlib. 6.4 uses 6.2, 6.3 and NoPatchRuleByDiagonalization §3.4.

## Layer 7: Pairwise lifting and permissions

Let a predicate R on a presented set Ξ be derived in k steps, and give each t ∈ Ξ the row made of its code and k helper words, the j-th holding the values at t of the arguments of step j. A row made of the code of some x ∈ Ξ and any k words that agrees, on each pair of its columns, with the row of some t satisfying R, t depending on the pair, is then the row of x, and R(x) holds (7.2, for words of length q ≥ r and at least one column); for k ≥ 1 a single table of permissions on short words, each naming a pair of columns and the two entries there, decides this (7.3).

### 7.1 Pairwise agreement

Let R be a predicate on a set Ξ, K a set of columns and t ↦ r_t a table with one row r_t = (r_t(i))_(i∈K) for each t ∈ Ξ. Define: a row x = (x_i)_(i∈K) *agrees pairwise* with R when for all columns i, j (i = j allowed) some t with R(t) has r_t(i) = x_i and r_t(j) = x_j. Every accepted row r_t, R(t), agrees pairwise with R.

Proved in OAI26lib at D/DSLLift.lean (JointPairs, JointPairs.of_mem). Lean: `AgreesPairwise`.

*Needs:* nothing beyond Mathlib.

Route detail: a definition, and its one property by taking t itself.

**Checks.**

- *Pairs do not force acceptance without helpers.* On {0, 1}³ with the coordinates as columns and R the parity x_0 ⊕ x_1 ⊕ x_2, the row 000 agrees pairwise with R, through the accepted rows 001, 010 and 100, although R(000) is false.

### 7.2 Pairwise lifting

Prove: let c present Ξ with index set I, let R cost k from the code bits of c, let q ≥ r, and let K = I ⊔ {0, …, k − 1} be nonempty. For x ∈ Ξ and y ∈ ({0, 1}^q)^k let V(x, y) be the row with the bit c(x)_i repeated q times at the column i ∈ I and the word y_l at the column l. There is H : Ξ → ({0, 1}^q)^k (helper words) such that, for the table r_t = V(t, H(t)), for all x ∈ Ξ and y ∈ ({0, 1}^q)^k: V(x, y) agrees pairwise with R if and only if R(x) and H(x) = y.

Proved in OAI26lib at D/DSLLift.lean (JointPairs.Script, JointPairs.view, JointPairs.lift). Lean: the row V(x, y) is `Presentation.row`, and the statement is `Presentation.exists_helpers_agreesPairwise_iff`.

*Needs:* 1.1, 1.6, 7.1; BooleanCircuitsAndBitArithmetic §3.5.

Route: by the pairwise form of the gate equations, BooleanCircuitsAndBitArithmetic §3.5. Extend the derivation of the indicator of R to all words by 1.6; by 1.1 it is a circuit over B_r on the inputs I. Replace each step without arguments, and each of the k steps that is absent, by a gate of one argument, the constant 0, returning the step's constant (any constant for an absent step), so that the circuit has exactly k gates, each of fan-in at most r ≤ q, its column holding the zero word. Put H(x)_l = the values at c(x) of the arguments of the gate l, padded with zeros to q bits. Reading the q repeated bits of an input column as one bit, the table of 7.2 is part of the table of that circuit, its rows over the codes of the accepted t. So a row V(x, y) that agrees pairwise with R gives a row (c(x), y) that agrees, in every pair of columns, with a row of the table of the circuit; as #I + k ≥ 1, that section puts (c(x), y) in the table, which says R(x) and y = H(x). Conversely x itself witnesses every pair. The formal library proves the statement directly. For a column i let E_i be the set of the accepted t whose row agrees with V(x, y) at i; pairwise agreement says that any two of these sets meet. By induction on the derivation: if every bit at hand takes, on all of some E_i, its value at x, and for every l some E_i has H(t)_l = y_l throughout, then H(x) = y and every derived bit takes, on all of some E_i, its value at x; the column of a step holds the values of its arguments, each of which is constant on a set meeting that column's set. Input bits are constant on their own columns and constants on any column, which exists as K ≠ ∅. Applied to the indicator of R, which is 1 on every accepted t, this gives R(x). Route detail: in full.

Comparison. BooleanCircuitsAndBitArithmetic §3.3 writes the gate equations of a circuit of fan-in at most r as clauses of at most r + 1 literals each, so that every condition involves at most r + 1 bits. In the pairwise form of BooleanCircuitsAndBitArithmetic §3.5 one column per gate holds the values of its arguments, every condition involves at most two columns, and the table of the accepted rows is the set of the rows all of whose pairs of columns occur in it. The hypothesis there that the circuit has at least one input or gate is K ≠ ∅ here. The rows offered here are over codes too: a word that is not a code can agree pairwise with the table.

**Checks.**

- *Exhaustive cases.* For Ξ = {0, 1}³ presented by itself with R = (x_0 ⊕ x_1) ∧ x_2 and with R = maj(x_0, x_1, 1) ⊕ x_2 (two steps each), and for Ξ = {0, 1}² with the three steps s_0 = x_0 ⊕ x_1, s_1 = ¬x_0, R = s_0 ∧ s_1, at q = 4, for all x and all y (2048, 2048 and 16384 pairs), V(x, y) agrees pairwise with R exactly when R(x) and H(x) = y (computed).
- *K ≠ ∅ is needed.* For a one-point Ξ presented by no bit, k = 0 and R false, the rows have no column, and every row agrees pairwise vacuously, although R fails.
- *Rows over codes.* Present Ξ = {0, 1}³ ∖ {000} by the inclusion, with R true (cost 0, k = 0). The word 000, which is no code, agrees in every pair of columns with some code: for any two columns, a code with a 1 in the third column agrees there.

### 7.3 Permissions at short addresses

Let, in 7.2, moreover k ≥ 1 and n ≥ ⌈log₂((len c + k)²)⌉ + 2q, and number the (len c + k)² ordered pairs of columns. For i < (len c + k)² let Q_i(x, y) ∈ {0, 1}^n hold, at fixed positions, the binary digits of i and the two words of V(x, y) at the pair numbered i, and 0 elsewhere; the formal library takes the positions from a numbering it does not specify, and the statement holds for every choice. Prove:

- there are P : {0, 1}^n → {0, 1} (a table of permissions) and H : Ξ → ({0, 1}^q)^k such that for all x and y, P(Q_i(x, y)) = 1 for every i if and only if R(x) and H(x) = y;
- if x(·) and y(·) are easy at cost k′, y by its bits, then every Q_i(x(·), y(·)) is easy at cost k′.

Proved in OAI26lib at D/DSLLift.lean (JointPairs.count, JointPairs.count_eq, JointPairs.width, JointPairs.request, JointPairs.easy_request, JointPairs.realize). Lean: the word Q_i(x, y) is `Presentation.request`, for a numbering of the ordered pairs of columns and an injection of the ⌈log₂((len c + k)²)⌉ + 2q positions of an address into {0, …, n − 1}, which exists exactly when n is at least that number; the first bullet, for every such choice, is `Presentation.exists_permissions`. The second bullet is not stated there.

*Needs:* 2.1, 2.3, 7.2, 7.4.

Route: P(z) = 1 if and only if z = Q_i(t, H(t)) for some t with R(t) and some i. Padding is injective (7.4), so P(Q_i(x, y)) = 1 forces i and the two words to be those of an accepted t at the pair numbered i: that is pairwise agreement, and 7.2 applies, K being nonempty as k ≥ 1. The bits of Q_i are constants or bits of x and y (2.1, 2.3, and 7.4 for the padding). Route detail: in full. The short addresses are the formal library's form.

**Checks.**

- *A length.* For len c = 3, k = 2 and q = 4 there are 25 ordered pairs of columns, ⌈log₂ 25⌉ = 5, and the addresses need n ≥ 5 + 8 = 13 bits.

### 7.4 Images and padding

Prove: let c present α and be fast at cost k, let d present β, let f : α → β be easy at cost p from the code bits of c, and let every code bit of x cost q′ from the bits d(f(x))_j (so f is injective). If R on α costs s from the code bits of c, then:

- "y = f(x) for some x with R(x)" costs len c·q′ + k + s + len d·(p + 2) + 2 from the code bits of d;
- membership in f(α) costs len c·q′ + k + len d·(p + 2) + 2;
- an integer function on α of cost s, extended by 0 off f(α), costs len c·q′ + k + s + len d·(p + 2) + 2.

*Padding.* Along an injection e of the index set of c into a finite set I′, the word equal to c(y) along e and to 0 elsewhere is injective in y, and a map into α is easy at a cost if and only if its padded word is easy at that cost.

Proved in OAI26lib at D/DSLLift.lean (Codec.Easy.decoder, Codec.Easy.injective, Codec.Fast.test_image_exists, Codec.Fast.test_image, Codec.Fast.digits_extend, Codec.patch, Codec.patch_apply, Codec.patch_outside, Codec.patch_injective, Codec.intoFin, Codec.Easy.patch, Codec.Easy.of_patch).

*Needs:* 1.2, 1.3, 1.4, 1.5, 1.6, 2.4.

Route: the bits of x from d(f(x)) extend to a decoder g on all of β, of cost q′ from the code bits of d (1.6). Test "g(y) is a code with R" (2.4(a), composed by 1.5(b)) and "f(g(y)) = y" bit by bit (1.3, 1.4, 1.5, 1.6, at cost len d·(p + 2)), the decoder's bits being derived first (1.2, len c·q′). Digit i of the extension is the first test with R = "digit i of the function is 1". Padding: the padded word holds the code bits along e and constants elsewhere. Route detail: in full.

**Checks.**

- *A computed bound.* For α = {0, 1} presented by one bit (fast at 1), β = {0, 1, 2, 3} by two binary digits and f(a) = 2a (its digits are the constant 0 and a, so p = 0, and a is the second digit of f(a), so q′ = 0), membership in f(α) = {0, 2} costs at most 1·0 + 1 + 2·2 + 2 = 7 by the rule; it is the predicate "the first digit is 0", of cost 1.

### Examples

The parity of three bits without helpers (7.1); three exhaustive liftings, the one-point set and the nonzero words of length 3 (7.2); the address length for len c = 3, k = 2, q = 4 (7.3); the doubling map on {0, 1} (7.4).

### Dependencies

7.1 uses Mathlib only. 7.2 uses 1.1, 1.6, 7.1 and BooleanCircuitsAndBitArithmetic §3.5. 7.3 uses 2.1, 2.3, 7.2 and 7.4; it comes before 7.4 in the order of the lettered numbering, and 7.4 does not use it. 7.4 uses 1.2, 1.3, 1.4, 1.5, 1.6 and 2.4.

## Layer 8: Grades and the order of monomials

The budget inequalities of the later parts compare natural numbers built from the scale quantities. A grade names a monomial in them, and the order of monomials compares two grades.

### 8.1 The order of monomials

Define a *grade* as g = (n, b, t, e) ∈ ℕ⁴, and its *value* for natural numbers T, B, N as v(g) = e·T^t·B^b·N^n. At a scale (NoPatchRuleByDiagonalization §1.3: natural numbers T, f with 10^5000 ≤ f < T and T^f < 2^T, B(i) = 2^(iT), N = 2^(B(10⁶))) its value is v(g) = e·T^t·B(b)·N^n, the value for B = B(1), since B(b) = B(1)^b. For h ∈ ℕ and grades g = (n, b, t, e) and g′ = (n′, b′, t′, e′), say that g *precedes g′ below h* when e′ ≥ 1 and: e = 0; or n < n′ with b < h, t < h and e ≤ h; or n = n′ and b < b′ with t < h and e ≤ h; or n = n′, b = b′ and t < t′ with e ≤ h; or n = n′, b = b′, t = t′ and e < e′.

Prove:

- (a) *In a tower.* Let h, T, B, N be natural numbers with h < T, T^h ≤ B and B^h ≤ N. If g precedes g′ below h, then v(g) < v(g′).
- (b) *At a scale.* If g precedes g′ below h = 10^5000, then v(g) < v(g′) at every scale. This follows from (a) with B = B(1), as h ≤ f < T, T^h ≤ T^f < B(1) and B(1)^h = B(h) ≤ B(f) < N.

Proved in OAI26lib at D/BoundCore.lean (BoundCore.G, BoundCore.dom, BoundCore.v, BoundCore.v_eq, BoundCore.lt_of_dom) and D/Scale.lean (horizon, Scale, Scale.horizon_lt_T, Scale.B_far_lt_N). The formal library states (b). Lean: `Grade`, with the value `Grade.value` and the relation `Grade.Precedes`; (a) is `Grade.value_lt_value`; the value at a scale is `Grade.scaleValue`, and (b) is `Grade.scaleValue_lt_scaleValue`.

*Needs:* NoPatchRuleByDiagonalization §1.3.

Route: (a) Since e ≤ h < T and t < h: e·T^t < T^(t+1) ≤ T^h ≤ B. Then for b < h: e·T^t·B^b < B^(b+1) ≤ B^h ≤ N. With "x < z and i < j give x·z^i < y·z^j for y ≥ 1", for z = N, B and T, the five cases follow after cancelling the common factors; T, B and N are positive as h < T. (b) At a scale, e ≤ h ≤ f < T and t < h ≤ f give e·T^t < T^(t+1) ≤ T^f < B(1); and B(f) = 2^(fT) < N because fT < T² < B(1)² = B(2) ≤ B(10⁶). Route detail: in full.

**Checks.**

- *A toy scale.* With 10^5000 replaced by 2 (f = 2, T = 5, N = 2^(B(2))), all 12,768 ordered pairs of grades with n ≤ 2, b, t ≤ 3 and e ≤ 4 that satisfy the hypothesis satisfy the conclusion (computed exactly, among the 57,600 ordered pairs). e = h is allowed where e is compared with a power of T; at equal (n, b, t) the coefficients are compared exactly.
- *T^h ≤ B is needed in (a).* For h = 2, T = 3, B = 2 and N = 4 the grades (0, 0, 0, 2) and (0, 1, 0, 1) satisfy the third alternative (n = n′, b < b′, with t = 0 < h and e = 2 ≤ h), but both have value 2.
- *e ≤ h is needed.* For h = 2, T = 3, B = 9 and N = 81, the grades (0, 0, 1, 3) and (0, 1, 0, 1), with e = 3 > h, both have value 9.
- *Small towers.* For (h, T) = (1, 2), (2, 3), (3, 4), B = T^h and N = B^h, every ordered pair of grades with n ≤ 2, b, t ≤ h + 1 and e ≤ h + 2 satisfying the hypothesis satisfies the conclusion (computed).

### 8.2 Grade arithmetic and budget inequalities

For grades g = (n, b, t, e) and g′ = (n′, b′, t′, e′) and j ∈ ℕ, put g·g′ = (n + n′, b + b′, t + t′, e·e′) and g^j = (jn, jb, jt, e^j). Prove, for all natural numbers T, B, N:

- v(g·g′) = v(g)·v(g′) and v(g^j) = v(g)^j;
- for grades that differ only in their coefficients e and e′, the value of the grade with coefficient e + e′ is v(g) + v(g′);
- every constant e is v(0, 0, 0, e), T = v(0, 0, 1, 1), B^i = v(0, i, 0, 1) and N = v(1, 0, 0, 1);
- at a scale, B(i) = 2^(v(0, 0, 1, i)) and N = 2^(v(0, 10⁶, 0, 1)), the values taken with B = B(1).

Proved in OAI26lib at D/BoundCore.lean (BoundCore.G.mul, BoundCore.v_mul, BoundCore.G.pow, BoundCore.v_pow, BoundCore.G.coef, BoundCore.v_add, BoundCore.v_lit, BoundCore.v_T, BoundCore.v_B, BoundCore.v_N, BoundCore.L_B, BoundCore.L_N).

*Needs:* 8.1; NoPatchRuleByDiagonalization §1.3.

Route: exponents add under products and multiply under powers; B(i) = 2^(i·T) and N = 2^(B(10⁶)). Route detail: in full.

Remark. A budget inequality x < y of the later parts V, IX and X compares two natural numbers formed from constants, T, N and the B(i) with i a constant by +, ·, max, powers, truncated subtraction and integer division. It follows from 8.1 when there are grades g and g′, g preceding g′ below 10^5000, with x ≤ v(g) and v(g′) ≤ y, and also when there are such grades with x ≤ 2^(v(g)) and 2^(v(g′)) ≤ y. Grades of either kind are found by recursion on the two expressions, from the identities of this section, elementary bounds for each operation and inequalities already proved. The formal library proves those budget inequalities in this way, by a tactic (OAI26lib, D/Bound.lean); the tactic is a means of proof, and this roadmap states no target for it.

**Checks.**

- *Coefficients multiply.* For g = g′ = (0, 0, 0, 3), v(g·g′) = 9 = v(g)·v(g′); adding the coefficients instead would give 6.

### Examples

The toy scale with 12,768 ordered pairs and the two negative controls (8.1); the product of two constant grades (8.2).

### Dependencies

8.1 uses NoPatchRuleByDiagonalization §1.3. 8.2 uses 8.1 and NoPatchRuleByDiagonalization §1.3. Layer 8 uses no other layer.

## Downstream consumers

- *The later parts of NoPatchRuleByDiagonalization*, planned as roadmaps of their own. NoPatchRuleByDiagonalizationPartV is to apply the rules of derivation, presentations and arithmetic (Layers 1–3), emissions with exactly k slots (4.1), the permissions and image tests of pairwise lifting (7.3, 7.4) and the order of monomials (8.1): through 7.3 the input of one fixed host permits exactly what a given small fast soup makes legal. NoPatchRuleByDiagonalizationPartIX is to apply 2.2, 3.3, 3.5, Layer 4, the slab theorem 6.4 and Layer 8, for the slab that computes the table of a fast host and for the graded arithmetic of the separator tests. NoPatchRuleByDiagonalizationPartX is to apply 1.8, 2.1, 2.2, 3.3, 3.4, 4.2, 4.5, 4.6, the slab theorem 6.4 for the slabs of phase B, 7.4 and 8.2.
- *The end goals* of the Summary, through the failure of the patch rule of NoPatchRuleByDiagonalization, whose named inputs the later parts are to prove.

## Scope and ownership

This roadmap owns:

- the calculus of the bit language of NoPatchRuleByDiagonalization §1.4 with its costs: the circuit reading of derivability and weakening (1.1), the finite union (1.2), one gate, quantifiers, composition with easy maps, promises, case analysis, presented values and lookup (1.3–1.8);
- the presentations beyond the standard ones, their fastness, the easy maps into them and the tests of codes (Layer 2);
- arithmetic on two's-complement digits with its costs, the recognition of numerals and signed integers, and the orders of codes (Layer 3);
- the calculus of emissions and the bounds of fast soups and of loads (Layer 4);
- equation systems and their construction from derivations and from fast presentations (Layer 5);
- grid realisations, their construction, their installation on the grid and the slab theorem (Layer 6);
- pairwise agreement, pairwise lifting, permissions at short addresses, and the image tests and padding used with them (Layer 7);
- grades, the order of monomials in a tower and at a scale, and grade arithmetic (Layer 8).

Stated by other roadmaps and not restated here:

- NoPatchRuleByDiagonalization §1.3: scales; §1.4: derivability, two's-complement digits as derivable functions, presentations and their fastness, easy maps, emissions, the word, bit, numeral, product and family presentations, their monotonicity in width, cost and inputs, the cost 0 of the inputs and constants, the zero emission and the word presentation fast at #I; §2.1: port maps, areas, disks along lists and panels with b terminals for every b; §3.1: soups; §3.2: local rules with integer weights and their smallness; §3.4: slabs, their size, width and value; §3.5: looms, which grid realisations are not; §4.1: the class (GA) of graded arithmetic, whose route NoPatchRuleByDiagonalizationPartIX, a later part, is to write on the arithmetic of Layer 3. `Suggested.lean` restates the definitions of §§1.3, 1.4, 2.1, 3.2 and 3.4 that its statements use (Conventions); they remain that roadmap's.
- NoPatchRuleByDiagonalizationPartII §5.2: the rectangular grid G(n, m), its connectedness, its area identity along the up stubs of its first b top vertices and its panel with b terminals, proved there with the identities of the area form of its §1.1; 6.3 installs grid realisations on it.
- ArithmeticTensorPricesPartII §8.1: fastness of soups.
- BooleanCircuitsAndBitArithmetic §§1.3–1.5: composition, juxtaposition, derivations over a basis and their laws, used through 1.1; §3.1: the unique solution of gate equations; §3.5: the pairwise form of the gate equations, from which 7.2 follows; §4.2: two's complement on n + 2 bits; §5.1: the adder over B_r. Its §§3.3, 3.4, 5.3–5.5, 6.1, 6.3, 7.1, 7.2 and 7.3 (the clauses of the gate equations, cell-by-cell checking, comparison, equality, two's-complement arithmetic, schoolbook multiplication and its low bits, lookup and the fixed-width encodings) are comparisons only, stated in prose above; the gate counts there are over B₂, the costs here are those of the language.
- Sorting on the cube is planned for NoPatchRuleByDiagonalizationPartV, a later part, and the stable sorting of records is BooleanCircuitsAndBitArithmetic Layer 9; this part has no sorting.
- The budgets of hosts and phases are stated where they are used, by the later parts.
- The ten parts planned for NoPatchRuleByDiagonalization are: formats, readings and the conditional assembly (NoPatchRuleByDiagonalization itself); discs; local certificates and separators; this part; sorting on the cube and the host diagonal; patches; grammars; one step of compression and its schedule; phase A and the mesoscopic separator; phase B and the final statements. What the other parts own is theirs; this part owns what is listed above.

## Exact supplier contracts

### From Mathlib

- `Int.testBit` (Batteries, `Batteries/Data/Int.lean`, imported by Mathlib): the digits z_i = ⌊z/2^i⌋ mod 2 in two's complement (Conventions, Layer 3).
- `Nat.ofBits` (Batteries, `Batteries/Data/Nat/Basic.lean`): the numeral Σ_(i<n) a_i·2^i, least significant bit first (3.4, 3.5).
- `Nat.clog` (`Mathlib/Data/Nat/Log.lean`): ⌈log₂ m⌉, 0 for m ≤ 1 (2.1, 3.4, 3.5, 7.3).
- `Multiset`, `finsum` and `finprod`: multisets of rows (4.6) and the sums and products of slab values (6.3, 6.4).
- For `Suggested.lean`: `Int.testBit` through `Mathlib.Data.Int.Bitwise`, `Nat.testBit` (the binary digits of an address, 7.3), `Relation.ReflTransGen` (connectedness), `Function.extend` and `Function.Embedding` (the positions of an address, 7.3), `Equiv` (the numbering of the pairs of columns, 7.3), and `Fintype.card`.

### From Tau Ceti

- Nothing at the pin: Tau Ceti has comparator networks and algebraic circuits, but no Boolean derivations, presentations, emissions, port maps or slabs.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §1.3: scales, with B(i) = 2^(iT), L = B(10⁶) and N = 2^L (Layer 8).
- §1.4: derivability with width w and cost k, integer-valued functions read through their digits, presentations of finite sets, easy maps, fastness, emissions, the standard presentations, and the monotonicity and cost-0 facts listed under Scope (Layers 1–5).
- §2.1: port maps on finite sets, connectedness, flows, area and the area identity along a list of darts, and panels with b terminals for every b, b = 0 included (6.3).
- Its definitions of §§1.3, 1.4, 2.1, 3.2 and 3.4 are restated in `Suggested.lean`, as the Conventions say, with the same content.
- §3.1: soups and their rows, charges and exponents (4.6).
- §3.2: local rules with integer weights, and their smallness at a width, which bounds states and messages by 2^w and the weights by 1 (6.3, 6.4).
- §3.4: slabs with b terminals, their size and width, and their value at x ∈ {0, 1}^b (6.3, 6.4).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

- §5.2: for n, m ∈ ℕ and b ≤ m + 1, the grid G(n, m) on the vertices (i, j), 0 ≤ i ≤ n and 0 ≤ j ≤ m, with the ports 0 up, 1 right, 2 down and 3 left and the stubs pointing out of the rectangle, carrying the terminal j at (0, j) for j < b, is connected, a disk along ((0, 0), 0), …, ((0, b − 1), 0), and a panel with b terminals in the sense of NoPatchRuleByDiagonalization §2.1 (6.3).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.1: soups fast with width w and cost k: presentations of rows, keys and coordinates fast at (w, k), the key, weight and exponent of a row derivable from its code bits with exponents bounded by 2^k, the threshold derivable from the code bits of the coordinate, and the charges of a row and of a processor with its bit emitted at (w, k) (4.6).

### From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

- §§1.3 and 1.4: composition and juxtaposition of circuits with exact gate counts (1.2).
- §1.5: derivations from signals on an arbitrary set over a basis, their circuit form, the laws (monotonicity, transitivity from S ∪ T, union) and pullback (1.1, 1.2, 1.5).
- §3.1: for each input, the gate equations of a circuit have exactly one solution (5.2).
- §3.5: for a circuit with one output, fan-in at most r and q ≥ r, with n inputs and s gates, n + s ≥ 1, a row of inputs and gate-argument words lies in the table of accepted rows if and only if it agrees with an accepted row in every pair of columns (7.2).
- §4.2: every z with |z| ≤ 2^n is the two's-complement value of a word of length n + 2, and the value is kept by repeating the top bit (2.1, 3.1).
- §5.1: over B_r with r ≥ 3, n-bit addition with a carry bit has a circuit with at most 2n gates (3.2).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI (Lean 4 with Mathlib), commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files of lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal cited by declaration: DSL.lean, DSLLogic.lean, DSLArithmetic.lean, SoupFast.lean, SoupCalculus.lean, DSLRealize.lean, DSLGrid.lean, DSLLift.lean, BoundCore.lean, Bound.lean and Scale.lean.
