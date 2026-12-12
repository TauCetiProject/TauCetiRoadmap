# Roadmap: NEXP is not contained in P/poly

**Target.** Prove that some language in nondeterministic exponential time has no polynomial-size family of Boolean circuits. In standard notation, prove `NEXP ⊄ P/poly`. This roadmap develops the definitions and implications needed to pursue that theorem. It does not claim the separation has been proved.

## Conventions

- A language is a set of finite Boolean strings, `Language Bool = Set (List Bool)`.
- A Boolean circuit is a finite acyclic circuit with a designated output. Its size is its number of gates.
- `P/poly` consists of languages decided at every input length by a circuit whose size is bounded by one polynomial. The circuit family need not be computable.
- `NEXP` uses a deterministic polynomial-time verifier and witnesses of length at most `2^{p(n)}` for some polynomial `p`.
- Witness circuits return one witness bit from its address. They are succinct descriptions of witnesses, not circuits that output the full exponentially long witness at once.

## Layer 1: Boolean circuits and P/poly

Define and check finite Boolean circuits, their evaluation, size, and the language slice decided at each input length.

Define polynomially bounded circuit families and `P/poly`. Prove the basic closure and representation properties needed by later layers, including that the circuit bound applies at every input length and that no uniform method for selecting circuits is assumed.

**Checks.**

- The identity on one input needs no gates; negation needs a gate.
- Constants are representable, including on zero inputs.
- Shared gate outputs may feed multiple later gates.
- A circuit that refers to a later gate is malformed.
- Hardness at finitely many lengths does not refute membership in `P/poly`.

*Needs:* Mathlib lists, finite types and Boolean functions.

## Layer 2: NEXP and the easy-witness implication

Define NEXP using the verifier presentation and a polynomially bounded witness-length exponent. State the encoding and length conventions explicitly.

Formalize the easy-witness implication: if `NEXP ⊆ P/poly`, then every accepted input of an NEXP verifier has an accepted witness whose bits are computed by a polynomial-size circuit. Pin the quantifiers and polynomial bound to the verifier being considered.

This is a conditional implication toward the target. It does not establish or refute `NEXP ⊆ P/poly`.

**Checks.**

- The verifier runs in time polynomial in the combined input and witness length.
- The witness circuit takes an address and returns one bit.
- The circuit family and the witness verifier are different objects.
- The implication assumes the class inclusion; it does not prove it.

*Sources:* Arora–Barak, §2.6.2; Impagliazzo–Kabanets–Wigderson, *In Search of an Easy Witness*; Williams, *Non-Uniform ACC Circuit Lower Bounds*, Theorem 5.3 and §5.

## Layer 3: A fixed-verifier route to the separation

Formalize a sufficient condition for the main target. A single NEXP verifier would need accepted inputs of unbounded lengths such that, for every polynomial circuit-size bound, at some sufficiently large accepted input **every** accepted witness has greater circuit complexity than that bound.

Prove that this condition contradicts the easy-witness implication under `NEXP ⊆ P/poly`. Then pursue the condition by constructing such a verifier and proving its witness lower bounds, or state a different explicit route to the same target.

The fixed-verifier witness lower bound is the main open milestone of this roadmap. The definitions and conditional implications above do not supply it.

**Checks.**

- The verifier must be fixed; changing verifiers with the input length does not establish the stated condition.
- Accepted input lengths must be unbounded.
- The lower bound must apply to every accepted witness at the selected input.
- The witness-length cap, address length, padding, and circuit-size bound must agree.
- Bounds for restricted circuit classes do not by themselves prove a lower bound against unrestricted Boolean circuits.

## Layer 4: Main target

Define the separation with its exact quantifiers and prove

`∃ L, L ∈ NEXP ∧ L ∉ P/poly`.

Equivalently, exhibit one NEXP language for which no single polynomial bounds circuits deciding all of its length slices. Infinitely many hard lengths for each polynomial bound suffice; an almost-everywhere lower bound is stronger than required.

No declaration stating the separation is to be treated as proved until its proof is complete.

## Scope and dependencies

Use the language, polynomial-time, and pairing conventions specified by `SatisfiabilityComplexity` §§4.1–4.3. Since roadmap modules cannot be imported, copy any needed declarations verbatim into this roadmap's `Suggested.lean`. Use Mathlib's finite Boolean types, lists, polynomial evaluation, and Turing-machine interfaces where applicable.

## References

- S. Arora and B. Barak, *Computational Complexity: A Modern Approach*, §2.6.2 and Chapter 6.
- R. Impagliazzo, V. Kabanets, and A. Wigderson, “In Search of an Easy Witness: Exponential Time vs. Probabilistic Polynomial Time,” *JCSS* 65(4), 2002, [doi:10.1016/S0022-0000(02)00024-7](https://doi.org/10.1016/S0022-0000(02)00024-7).
- R. Williams, “Non-Uniform ACC Circuit Lower Bounds,” *JACM* 61(1), 2014, [doi:10.1145/2559903](https://doi.org/10.1145/2559903).
