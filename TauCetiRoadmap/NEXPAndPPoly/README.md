# Roadmap: Boolean circuits, P/poly, and exponential-time witnesses

**Summary.** This roadmap develops finite Boolean circuits, polynomially bounded nonuniform
families, P/poly, and the verifier presentation of NEXP. Under the hypothesis NEXP ⊆ P/poly, every
accepted input of an NEXP verifier has an accepted witness encoded by a polynomial-size circuit;
the hypothesis is explicit, and the separation NEXP ⊄ P/poly remains open. The roadmap uses the
language, polynomial-time machine, pairing, and reduction interfaces specified by
`SatisfiabilityComplexity` §§4.1–4.3. `AlgebraicCircuitsAndValiantsClasses` develops arithmetic
circuits over semirings, while this roadmap develops Boolean circuits over bit strings; the two
provide neighboring circuit models.

Layer 1 defines and checks the finite circuit model and develops circuit families and P/poly.
Layer 2 defines NEXP through exponential witnesses and states the conditional easy-witness
theorem. Layer 3 fixes the quantifiers at the unrestricted circuit-separation frontier.

## Conventions

- A language is a set of finite Boolean lists, using Mathlib's `Language Bool` (`Set (List Bool)`).
  Input length is list length. A fixed-length input is equivalently a function `Fin n → Bool`,
  with the conversion to lists stated explicitly where needed.
- A Boolean circuit has `n` input wires and a finite ordered list of gates. Each gate is a
  constant, NOT, AND, or OR gate; every gate input is an input wire or an earlier gate output.
  Gates may feed any number of later gates. One designated wire is the output. Circuit size is
  the number of gates; input wires and the designated output are free. This fixes a fan-in-two
  basis with constants. Equivalent fixed finite bases are related by a constant-factor size
  translation, proved in Layer 1.
- `C_L(n)` is the least gate count of a circuit that agrees with membership in `L` on every
  string of length `n`. Define it as an `Option ℕ` or as an infimum with an explicit existence
  theorem; do not use an uninhabited minimum. `P/poly` consists of languages with a circuit for
  every length, all bounded by one polynomial with natural coefficients. No algorithm for
  choosing those circuits is required.
- `InNEXP L` is the verifier presentation: a deterministic polynomial-time predicate and
  witnesses of length at most `2^{p(n)}` for some polynomial `p`. It uses `InP` and the bit-string
  pairing specified in SatisfiabilityComplexity §§4.1–4.2. This is the standard
  `NTIME(2^{n^{O(1)}})` class; state the convention and cite Arora–Barak §2.6.2 for the
  verifier characterization rather than suggesting that Mathlib already defines a nondeterministic
  time class.
- A universal witness circuit for verifier `V` and input `x` takes an index of a witness bit and
  outputs that bit. It has polynomial size in `|x|`, and its full truth table is a witness accepted
  by `V`. The circuit is a succinct encoding of an exponentially long witness; it is not itself
  checked by running in polynomial time on the whole witness.
- All polynomials bounding sizes or time have coefficients in `ℕ`, as in
  `Turing.TM2ComputableInPolyTime`. Handle small input lengths by one polynomial bound valid at
  every `n`, not by suppressing finitely many lengths.

## Layer 1: finite Boolean circuits

### 1.1 Circuit syntax, semantics, and size

Define the wire, gate, and circuit structures in `Suggested.lean`. Define well-formedness by
requiring every reference to a gate in position `i` to have index less than `i`, and the output
wire to refer to an existing gate when it is a gate wire. Evaluate gates in order, extending the
list of already computed values. Prove existence and uniqueness of gate values and prove that
well-formedness makes the total lookup defaults unreachable. The circuit computes a function
`(Fin n → Bool) → Bool` when its evaluated output agrees with that function on every input.

Prove:

- every Boolean function on `Fin n → Bool` has a well-formed circuit;
- circuit size is monotone under appending unused gates and is invariant under a renaming of
  input wires by an equivalence;
- NOT/AND/OR with constants and fan-in two can simulate each fixed finite Boolean gate basis
  with a constant number of gates, preserving the input length and output function;
- restricting inputs to constants or to other input wires gives a circuit of no greater size,
  after renaming the remaining inputs and deleting unreachable gates.

**Checks.**

- The identity on one input has size zero (output is the input wire); negation needs one gate.
- Constant true and constant false functions each have a size-zero circuit using a constant wire.
- A wire to a gate at its own or a later position is rejected as malformed. Changing the
  well-formedness check to `j ≤ i` admits a circular circuit and breaks the gate evaluation
  recursion.
- Reusing the output of one gate twice is allowed. Replacing the DAG with a formula tree changes
  the model and may duplicate shared subcomputations.
- On zero inputs, both constant functions exist. A model whose only wires are `Fin n` inputs
  would have no output wire at `n = 0` and is incomplete.

*Needs:* Mathlib `List`, `Fin`, `Bool`, finite function extensionality.

### 1.2 Circuit families and P/poly

Define a circuit family as one function `n ↦ c_n`, with `c_n` a well-formed circuit on exactly
`n` inputs. Define `PPoly L` by existence of a polynomial `p : Polynomial ℕ` such that for every
`n` there is a family member of size at most `p.eval n` computing membership in `L` on the
length-`n` slice. No computability condition is imposed on the choice of circuits.

Prove:

- `PPoly L` iff there is a polynomially bounded circuit family deciding each length slice;
- closure of P/poly under complement, input padding by ignored bits, and restrictions fixing or
  identifying input coordinates;
- closure under polynomial-time many-one reductions: if `L` is in P/poly and
  `PolyTimeReducible K L`, then `K` is in P/poly. The reduction's output length is polynomially
  bounded by the existing Mathlib machine semantics; compile the fixed polynomial-time
  reduction to polynomial-size circuits and compose the families;
- every language in P (the existing `InP`) is in P/poly, by compiling its fixed polynomial-time
  machine at each input length to one circuit of polynomial size.

The output-length bound and machine composition are consumed from
`SatisfiabilityComplexity` §4.1; polynomial-time reductions are its §4.3. The time-to-circuit
construction is a target of this roadmap, not a Mathlib supplier.

**Checks.**

- Every finite-support language (one with no members above some length) is in P/poly: use the truth-table
  circuit on those lengths and a constant circuit elsewhere, with one polynomial enlarged to
  cover the finite cases.
- For any set `A ⊆ ℕ`, the unary language `{1^n : n ∈ A}` is in P/poly: at length `n`, use a
  circuit accepting just `1^n` when `n ∈ A` and rejecting every string otherwise. In particular,
  P/poly contains undecidable languages; do not add a uniformity condition.
- `PPoly` bounds circuit size, not the number of circuits or the time needed to find them.
- The condition “for infinitely many lengths `L` has small circuits” does not imply `L ∈ P/poly`;
  P/poly requires a circuit at every length, with a single polynomial bound.
- Polynomial-time reductions are required for the closure statement. An arbitrary computable
  reduction may have output lengths too large for polynomial-size circuit composition.

*Needs:* §1.1; SatisfiabilityComplexity §§4.1–4.3 (`InP`, `IsPolyTime`, `PolyTimeReducible`,
polynomial-time machine composition and output length); Mathlib `Polynomial.eval` and
`Polynomial.comp`.

## Layer 2: NEXP and exponential witnesses

### 2.1 Machine and verifier definitions

Define `InNEXP L` as in `Suggested.lean`: a language `R ∈ InP`, a polynomial `p`, and a
certificate `w` of length at most `2 ^ (p.eval |x|)` such that `pair x w ∈ R` exactly when
`x ∈ L`. The definition uses the `InP`, `IsPolyTime`, and `pair` interfaces specified by
SatisfiabilityComplexity §§4.1–4.2. The declarations copied into `Suggested.lean` are interface
prototypes because roadmap modules are not importable Lean modules. Cite the standard verifier
characterization of `NTIME(2^{n^{O(1)}})` and state the encoding and time overhead explicitly. Do
not suggest that
Mathlib's deterministic `TM2` already models nondeterministic machines.

Prove closure of NEXP under polynomial-time many-one reductions. Prove that composing the
polynomial-time reduction with the verifier or machine only changes the exponent polynomial.
State separately the padding lemma: a language decidable in time `2^{n^k}` has a padded version
decidable in time `2^{O(n)}`, with the padding map and length accounting explicit.

**Checks.**

- `∅` and the universal language are in NEXP using constant-time verifiers and the empty
  certificate.
- A polynomial witness bound defines NP, not NEXP; the exponential witness bound is essential.
- The verifier must be polynomial time in the combined input and witness length. Calling a
  `2^{poly(n)}`-time computation polynomial-time in `n` would not give this verifier definition.
- The two machine models' bit order and encoding conventions affect the pairing and witness
  bounds; use the existing `Computability.encodeNat` convention rather than an implicit binary
  encoding.

*Needs:* SatisfiabilityComplexity §§4.1–4.2 (`Language`, `IsPolyTime`, `InP`, `pair`); Mathlib
`Polynomial.eval`, `Polynomial.comp`, and `Computability.encodeNat` for explicit
certificate/index encodings.

### 2.2 Exponentially long witnesses represented by circuits

For a verifier `V` and an accepted input `x`, define a universal witness circuit to be a
well-formed Boolean circuit `W` with `k` index inputs, where `k` is large enough to address every
bit of the allowed witness. Its output on each index is the corresponding witness bit. Define
`HasEasyWitnesses L` to assert that for each fixed NEXP verifier for `L`, there is a polynomial
bound on `size(W)` such that every accepted `x` has such a circuit encoding a certificate accepted
by `V`.

Formalize the easy-witness theorem: if `NEXP ⊆ P/poly`, then every NEXP language has universal
witness circuits of polynomial size ([Impagliazzo, Kabanets, and Wigderson, Theorem 1.1 and
Section 4](https://doi.org/10.1016/S0022-0000(02)00024-7); also [Williams, Theorem 5.3 and
Section 5](https://people.csail.mit.edu/rrw/acc-lbs-journal-final.pdf)). Pin the statement to the
verifier convention of 2.1 and spell out the polynomial bound's dependence on the verifier. Do
not strengthen this to one witness circuit that works uniformly for all inputs unless that
stronger quantifier order is proved.

**Checks.**

- The implication assumes the class inclusion `NEXP ⊆ P/poly`; it does not establish that
  inclusion or its negation.
- The circuit encodes one accepted witness chosen for the particular input `x`; a circuit
  deciding the verifier language is a different object.
- Witness circuits have logarithmically many address inputs for an exponentially long witness.
  The output bit on an address is not the whole witness.
- At a rejected input there is no requirement to output an accepted witness.

*Needs:* §§1.1–1.2, §2.1; the universal-witness statement of Williams 5.3, with the original result
of Impagliazzo–Kabanets–Wigderson as cited above.

## Layer 3: the separation frontier

### 3.1 Statement of the open problem

Define `NEXP ⊆ P/poly` and its negation using the class definitions of Layer 1 and 2. Prove the
elementary reformulation: `NEXP ⊄ P/poly` iff some language in NEXP has, for every polynomial
bound, circuit complexity exceeding that bound at some input length. Carefully distinguish this
from an almost-everywhere lower bound, which requires a hard input length beyond every threshold.

Record `NEXP ⊄ P/poly` as an open problem and motivation only. No `sorry` theorem declaration
should present the separation as an established result. Conditional consequences from local
research or the literature must carry all hypotheses in their statement; a fixed verifier having
unbounded YES lengths at its full certificate cap is not supplied by the definitions.

**Checks.**

- `NEXP ⊆ P/poly` is not contradicted by a finite list of hard lengths.
- Infinitely many hard lengths and all sufficiently large hard lengths are different
  quantifiers.
- The known NEXP lower bounds against restricted classes such as ACC do not establish a lower
  bound against unrestricted Boolean circuits; do not cite them as proving `NEXP ⊄ P/poly`.
- A conditional contradiction whose hard accepted widths are unbounded only below a fixed
  fraction of a verifier's certificate cap does not establish hardness at the full cap.

*Needs:* §§1.1–1.2, §§2.1–2.2; Mathlib `Polynomial.eval` and `Nat` order properties.

### Future work (not a target of this roadmap)

Proof-system lower bounds, including Polynomial Calculus, belong in a separate roadmap. Extending
this scope to prove `NEXP ⊄ P/poly` itself requires a distinct roadmap: the statement is recorded
as the open frontier, not as a proof route in this one.

## Scope and ownership

This roadmap owns Boolean circuit syntax and semantics, nonuniform Boolean circuit families,
P/poly, the exponential-witness verifier convention for NEXP, and the conditional easy-witness
implication. `SatisfiabilityComplexity` owns `IsPolyTime`, `InP`, bit-string pairing, and
polynomial-time many-one reductions; this roadmap consumes those interfaces. The
`AlgebraicCircuitsAndValiantsClasses` roadmap owns arithmetic circuits over semirings and remains a
neighboring model, not a prerequisite. Polynomial Calculus and other proof systems are outside
this roadmap's scope.

## Exact supplier contracts

### From SatisfiabilityComplexity

- §4.1: `IsPolyTime f` means `Nonempty (Turing.TM2ComputableInPolyTime id id f)`. It supplies the
  identity, closure under composition, and a polynomial output-length bound for every
  `IsPolyTime` function.
- §4.2: `delim` and `pair x w = delim x ++ w`, with polynomial-time projections and the exact
  length equation `|pair x w| = 2 |x| + 1 + |w|`.
- §4.3: `InP L` is witnessed by an `IsPolyTime` Boolean-string function `f` such that
  `x ∈ L ↔ f x = [true]`; `PolyTimeReducible L M` is witnessed by an `IsPolyTime` function
  preserving membership; reduction is transitive; `Language Bool` is `Set (List Bool)`.

These are roadmap interfaces and are not importable Lean modules. `Suggested.lean` copies the
needed declarations only to make the proposed signatures elaborate; an implementation follows
the supplier's names and statements when its declarations are available in Tau Ceti.

### From Mathlib

- `Language Bool` is a set of Boolean lists; circuit inputs use `Fin n → Bool` and
  `List.ofFn` to connect fixed-length strings to that language representation.
- `Turing.TM2ComputableInPolyTime`, its output/time semantics, and `Turing.idComputableInPolyTime`
  are the deterministic stack-machine interfaces used by `SatisfiabilityComplexity` §4.1.
- `Polynomial.eval` and `Polynomial.comp` express natural-coefficient polynomial bounds;
  `Computability.encodeNat` supplies the natural-number encoding for witness addresses.
- `List`, `Fin`, `Bool`, and function extensionality support the finite circuit definitions and
  their evaluation.

## References

- S. Arora and B. Barak, *Computational Complexity: A Modern Approach*, Cambridge University
  Press, 2009, §2.6.2 for EXP and NEXP and Chapter 6, especially §6.1 for Boolean circuits and
  P/poly. The authors' [book page and draft](https://theory.cs.princeton.edu/complexity/) give the
  same definitions.
- R. Impagliazzo, V. Kabanets, and A. Wigderson, “In Search of an Easy Witness: Exponential Time
  vs. Probabilistic Polynomial Time,” *Journal of Computer and System Sciences* 65(4) (2002),
  672–694, [doi:10.1016/S0022-0000(02)00024-7](https://doi.org/10.1016/S0022-0000(02)00024-7).
- R. Williams, “Non-Uniform ACC Circuit Lower Bounds,” *Journal of the ACM* 61(1) (2014),
  Article 2:1–2:32, especially Theorems 5.2–5.3 and §5 for the universal-witness statement and its
  application ([doi:10.1145/2559903](https://doi.org/10.1145/2559903); [author
  manuscript](https://people.csail.mit.edu/rrw/acc-lbs-journal-final.pdf)).
