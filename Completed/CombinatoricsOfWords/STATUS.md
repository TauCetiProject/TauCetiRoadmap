<!--tauceti-status:v1 {"roadmap":"CombinatoricsOfWords","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"659cbe25f42033cc41f7425bc9308b18a5880de5a2e61cf0add99241905a4e59","roadmap":"CombinatoricsOfWords","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: CombinatoricsOfWords

This file documents the status of the CombinatoricsOfWords roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are proved, which completes the roadmap: the theory of borders and the failure function, the characterizations of Lyndon words, the Chen–Fox–Lyndon theorem, the count of Lyndon words, and the Fredricksen–Maiorana de Bruijn word. The only thing not stated separately is the Möbius-inverted form of the Lyndon count, which the roadmap deliberately leaves out as a target.

### Named results

- **The Fredricksen–Maiorana theorem.** For `n ≥ 1`, the Lyndon words on `k` letters whose length divides `n`, concatenated in increasing order, form a de Bruijn sequence of order `n` ([`isDeBruijn_fkmWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/FredricksenMaiorana.html#TauCeti.isDeBruijn_fkmWord)).
- **The Chen–Fox–Lyndon theorem.** Every word is, in exactly one way, a product of Lyndon words in nonincreasing lexicographic order ([`existsUnique_isCFLFactorization`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/CFLFactorization.html#List.existsUnique_isCFLFactorization)).
- **The count of Lyndon words.** For `n ≥ 1`, the numbers `L(d)` of Lyndon words of length `d` satisfy `∑_{d ∣ n} d · L(d) = |α|ⁿ`. This holds over any finite linearly ordered alphabet, so the roadmap's `{0, …, k − 1}` is a special case ([`sum_divisors_mul_card_isLyndon`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Count.html#List.sum_divisors_mul_card_isLyndon)).
- **Borders of borders.** The borders of a nonempty word are exactly the prefixes whose lengths are obtained by iterating the failure function from the word's length ([`take_suffix_iff_exists_iterate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/FailureFunction.html#List.take_suffix_iff_exists_iterate)). The companion recurrence for appending a letter is [`borderLength_append_singleton`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/FailureFunction.html#List.borderLength_append_singleton).
- **The characterizations of Lyndon words.** A nonempty word is Lyndon exactly when it is strictly smaller than all its nontrivial rotations ([`isLyndon_iff_lt_rotate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Basic.html#List.isLyndon_iff_lt_rotate)). Equivalently, `u < v` for every splitting into two nonempty words `uv` ([`isLyndon_iff_take_lt_drop`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Basic.html#List.isLyndon_iff_take_lt_drop)).

### Notable definitions and infrastructure

- **De Bruijn sequences.** [`IsDeBruijn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/DeBruijn.html#TauCeti.IsDeBruijn) comes with the counting criterion [`isDeBruijn_of_forall_exists`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/DeBruijn.html#TauCeti.isDeBruijn_of_forall_exists): a word of length `kⁿ` that contains every word of length `n` cyclically is already de Bruijn. That reduces the Fredricksen–Maiorana theorem to showing that every word occurs.
- **Primitive words and primitive roots.** [`primitiveRoot`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Primitive.html#List.primitiveRoot) writes every nonempty word uniquely as a power of a primitive word. Both the Lyndon count and the identification of Lyndon words with minimal primitive rotations run through it.
- **Rotations of powers of Lyndon words.** [`lyndonRotationEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Count.html#List.lyndonRotationEquiv) identifies the words of length `n` with pairs made of a Lyndon word whose length divides `n` and a rotation offset. Counting both sides gives the Lyndon count, and it also gives the length `kⁿ` of the Fredricksen–Maiorana word.

### Roadmap coverage

All five layers are done.

- **Layer 1.** Both 1.1 and 1.2 are proved. The iteration theorem appears as `take_suffix_iff_exists_iterate`, not under the README's `take_isSuffix_iff_exists_iterate`.
- **Layer 2.** The definition, both characterizations in 2.1, the product rule [`IsLyndon.append`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Factorization.html#List.IsLyndon.append) and the [standard factorization](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Lyndon/Factorization.html#List.IsLyndon.standard_factorization) are all proved.
- **Layers 3 and 4.** Both are proved. Layer 4 is stated over a general finite alphabet, and the Möbius form is not stated separately, as the roadmap intends.
- **Layer 5.** The Fredricksen–Maiorana word and theorem are proved, along a route that differs from the README's necklace-successor analysis. An occurrence argument shows that every word of length `n` appears, and a counting argument supplies uniqueness.

## The frontier

- **No targets remain.** Every milestone the README states is in the library.
- **The Möbius form of the Lyndon count (optional).** `n · L(k, n) = ∑_{d ∣ n} μ(d) k^(n/d)` is not stated as its own theorem. The roadmap calls it a few lines from `sum_divisors_mul_card_isLyndon` via Mathlib's Möbius inversion, and so does not make it a target. Stating it would make the link the README draws with Witt's dimension formula easy to use.
