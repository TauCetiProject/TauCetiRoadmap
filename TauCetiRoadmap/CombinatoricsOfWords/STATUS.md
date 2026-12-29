<!--tauceti-status:v1 {"roadmap":"CombinatoricsOfWords","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"659cbe25f42033cc41f7425bc9308b18a5880de5a2e61cf0add99241905a4e59","roadmap":"CombinatoricsOfWords","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: CombinatoricsOfWords

This file documents the status of the CombinatoricsOfWords roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are proved, which completes the roadmap: borders and the failure function, the characterizations of Lyndon words, the Chen–Fox–Lyndon theorem, the count of Lyndon words, and the Fredricksen–Maiorana de Bruijn word. The only thing not stated separately is the Möbius-inverted form of the Lyndon count, which the roadmap deliberately does not make a target.

### Named results

- **The Fredricksen–Maiorana theorem** — for `n ≥ 1`, the Lyndon words on `k` letters whose length divides `n`, concatenated in increasing order, form a de Bruijn sequence of order `n` ([`isDeBruijn_fkmWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/FredricksenMaiorana.html#TauCeti.isDeBruijn_fkmWord)).
- **The Chen–Fox–Lyndon theorem** — every word is, in exactly one way, a product of Lyndon words in nonincreasing lexicographic order ([`existsUnique_isCFLFactorization`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/CFLFactorization.html#List.existsUnique_isCFLFactorization)).
- **The count of Lyndon words** — for `n ≥ 1`, the numbers `L(d)` of Lyndon words of length `d` satisfy `∑_{d ∣ n} d · L(d) = |α|ⁿ`, over any finite linearly ordered alphabet, so the roadmap's `{0, …, k − 1}` is a special case ([`sum_divisors_mul_card_isLyndon`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Count.html#List.sum_divisors_mul_card_isLyndon)).
- **Borders of borders** — the borders of a nonempty word are exactly the prefixes whose lengths are positive iterates of the failure function from the word's length ([`take_suffix_iff_exists_iterate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/FailureFunction.html#List.take_suffix_iff_exists_iterate)); the companion recurrence for appending a letter is [`borderLength_append_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/FailureFunction.html#List.borderLength_append_singleton).
- **The characterizations of Lyndon words** — a nonempty word is Lyndon exactly when it is strictly smaller than all its nontrivial rotations ([`isLyndon_iff_lt_rotate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Basic.html#List.isLyndon_iff_lt_rotate)), and equivalently when `u < v` for every splitting into two nonempty words `uv` ([`isLyndon_iff_take_lt_drop`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Basic.html#List.isLyndon_iff_take_lt_drop)).

### Notable definitions and infrastructure

- **De Bruijn sequences.** [`IsDeBruijn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/DeBruijn.html#TauCeti.IsDeBruijn) comes with the counting criterion [`isDeBruijn_of_forall_exists`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/DeBruijn.html#TauCeti.isDeBruijn_of_forall_exists): a word of length `kⁿ` containing every word of length `n` cyclically is already de Bruijn. This reduces the Fredricksen–Maiorana theorem to showing that every word occurs.
- **Primitive words and primitive roots.** [`primitiveRoot`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Primitive.html#List.primitiveRoot) writes every nonempty word uniquely as a power of a primitive word. Both the Lyndon count and the identification of Lyndon words with minimal primitive rotations run through it.
- **Rotations of powers of Lyndon words.** [`lyndonRotationEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Count.html#List.lyndonRotationEquiv) identifies the words of length `n` with pairs of a Lyndon word whose length divides `n` and a rotation offset. Counting both sides gives the Lyndon count, and also the length `kⁿ` of the Fredricksen–Maiorana word.

### Roadmap coverage

All five layers are done. Layer 1 has the failure function [`borderLength`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/FailureFunction.html#List.borderLength) with both 1.1 and 1.2; the iteration theorem appears as `take_suffix_iff_exists_iterate` rather than the README's `take_isSuffix_iff_exists_iterate`. Layer 2 has the definition, both characterizations, the product rule [`IsLyndon.append`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Factorization.html#List.IsLyndon.append) and the [standard factorization](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Factorization.html#List.IsLyndon.standard_factorization). Layers 3 and 4 are proved, Layer 4 over a general finite alphabet. Layer 5 is proved along a route that differs from the README's necklace-successor analysis: an occurrence argument shows that every word of length `n` appears, and the counting criterion supplies uniqueness.

## The frontier

- **No targets remain.** Every milestone the README states is in the library.
- **The Möbius form of the Lyndon count (optional).** A search of the library finds no separate statement of `n · L(k, n) = ∑_{d ∣ n} μ(d) k^(n/d)`. The roadmap treats it as a few lines from `sum_divisors_mul_card_isLyndon` via Mathlib's Möbius inversion and so does not make it a target; stating it would make the link the README draws with Witt's dimension formula easy to use.
