<!--tauceti-status:v1 {"roadmap":"CombinatoricsOfWords","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"take_isSuffix_iff_exists_iterate and borderLength_append_singleton; status not established by the available evidence","state":"unassessed"},{"id":"Layer 2","remaining":"the 2.1 characterizations isLyndon_iff_lt_rotate and isLyndon_iff_take_lt_drop are not in the evidence","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"define fkmWord and prove isDeBruijn_fkmWord; route steps (a) power ordering and (b) extension lemma are proved","state":"partial"}],"readme_sha":"659cbe25f42033cc41f7425bc9308b18a5880de5a2e61cf0add99241905a4e59","roadmap":"CombinatoricsOfWords","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: CombinatoricsOfWords

This file documents the status of the CombinatoricsOfWords roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Chen–Fox–Lyndon theorem (Layer 3) and the count of Lyndon words (Layer 4) are proved. Layer 2 has its product rule and standard factorization, but the evidence here doesn't establish its two characterizations of Lyndon words. The Fredricksen–Maiorana theorem (Layer 5) is not proved yet, though some steps of its proof are in place. This evidence doesn't show where borders and the failure function (Layer 1) stand.

### Named results

- **The Chen–Fox–Lyndon theorem** — every word is, in exactly one way, a product of Lyndon words in nonincreasing lexicographic order ([`existsUnique_isCFLFactorization`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/CFLFactorization.html#List.existsUnique_isCFLFactorization)).
- **The count of Lyndon words** — for `n ≥ 1`, the numbers `L(d)` of Lyndon words of length `d` satisfy `∑_{d ∣ n} d · L(d) = |α|ⁿ` over any finite linearly ordered alphabet. The roadmap's alphabet `{0, …, k − 1}` is a special case ([`sum_divisors_mul_card_isLyndon`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Count.html#List.sum_divisors_mul_card_isLyndon)).
- **The standard factorization** — a Lyndon word of length at least two splits uniquely as `uv`, with `v` its least nonempty proper suffix; `u` and `v` are Lyndon and `u < uv < v` ([`IsLyndon.existsUnique_standard_factorization`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Factorization.html#List.IsLyndon.existsUnique_standard_factorization)).
- **Lyndon words as minimal primitive rotations** — the Lyndon words are exactly the primitive words that are least among their rotations, and each primitive rotation class contains exactly one ([`isLyndon_iff_not_exists_eq_flatten_replicate_and_le_rotate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Necklace.html#List.isLyndon_iff_not_exists_eq_flatten_replicate_and_le_rotate), [`existsUnique_isLyndon_isRotated_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Necklace.html#List.existsUnique_isLyndon_isRotated_iff)).
- **The Lyndon–Schützenberger lemma** — two primitive words whose powers share a prefix of length at least the sum of their lengths are equal. It is the Fine–Wilf-type step behind the uniqueness of primitive roots ([`eq_of_prefix_flatten_replicate`](https://taucetiproject.org/docs/TauCeti/Data/List/Commutation.html#List.eq_of_prefix_flatten_replicate)).

### Notable definitions and infrastructure

- **Primitive words and primitive roots.** [`IsPrimitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Primitive.html#List.IsPrimitive) and [`primitiveRoot`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Primitive.html#List.primitiveRoot) write every nonempty word uniquely as a power of a primitive word, compatibly with rotation. The Layer 4 counting argument and the necklace steps of Layer 5 both run through this.
- **Rotations of powers of Lyndon words.** [`lyndonRotationEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Count.html#List.lyndonRotationEquiv) identifies the words of length `n` with pairs of a Lyndon word whose length divides `n` and a rotation offset. Counting both sides gives the Lyndon count.
- **Comparing powers of Lyndon words.** [`IsLyndon.flatten_replicate_div_length_lt_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Power.html#List.IsLyndon.flatten_replicate_div_length_lt_iff) shows that extending two Lyndon words to a common length preserves and reflects their order. This is step (a) of the Fredricksen–Maiorana route: the increasing order of necklaces is the increasing order of their aperiodic prefixes.

### Roadmap coverage

Layers 3 and 4 are done. Layer 4 is stated over a general finite alphabet, and the Möbius form is not stated separately, as the roadmap intends.

Layer 2 is partial. The product rule (2.2) and the standard factorization (2.3) are proved, and the definition of Lyndon words exists. The strict-rotation and splitting characterizations of 2.1 (`isLyndon_iff_lt_rotate`, `isLyndon_iff_take_lt_drop`) do not appear in the evidence. The primitive-and-minimal-rotation characterization above is a related but different statement.

Layer 5 is partial only in its route. The ordering of Lyndon powers (step (a)) and the extension lemma (step (b), [`IsLyndon.flatten_replicate_append_take_append_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Extension.html#List.IsLyndon.flatten_replicate_append_take_append_singleton)) are proved. The Fredricksen–Maiorana word and theorem are not.

Layer 1 is unassessed. A failure-function module exists in the library, but none of its declarations are in the material available here.

## The frontier

- **The Fredricksen–Maiorana theorem.** Remaining: define the Fredricksen–Maiorana word and prove `isDeBruijn_fkmWord`. That means the concatenation over necklaces in step (a), the necklace-successor analysis (c1)–(c5) and the occurrence argument (d). The extension lemma, the power ordering, primitive roots and the length count `∑ d · L(d) = kⁿ` are all in place. The definition `IsDeBruijn` is to be copied verbatim from DirectedMatrixTreeAndBEST 5.2.
- **The characterizations of Lyndon words (2.1).** Remaining: confirm or prove `isLyndon_iff_lt_rotate` and `isLyndon_iff_take_lt_drop`. Given the necklace results, the rotation form should follow from primitivity and the distinctness of rotations of a primitive word.
- **Borders of borders and the failure-function recurrence (Layer 1).** Remaining: confirm or prove `take_isSuffix_iff_exists_iterate` and `borderLength_append_singleton`. Their status cannot be read off the evidence here.
