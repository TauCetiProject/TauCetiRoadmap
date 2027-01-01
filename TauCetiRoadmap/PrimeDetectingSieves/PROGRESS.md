# Progress log: PrimeDetectingSieves

An append-only record of what landed on the PrimeDetectingSieves roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"2f7812a9bb944c2df457caf4630cb55df90137aa","prs":[69629],"roadmap":"PrimeDetectingSieves","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
## PrimeDetectingSieves: 2026-12-26 to 2026-12-26 (`2f7812a` to `7e5df54`)

The first work on this roadmap proves [Heath-Brown's identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/HeathBrown.html#ArithmeticFunction.heathBrown_identity): for `n ≤ z^K`, the von Mangoldt function `Λ(n)` is the alternating binomial sum over `j ≤ K` of convolutions `μ_z^{*j} * ζ^{*(j−1)} * log`, where `μ_z` is the Möbius function cut off above `z` (TauCeti#69629). This is §0.3 of the roadmap in the form it asks for. It comes with the [companion identity for the Möbius function](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/HeathBrown.html#ArithmeticFunction.moebius_eq_sum_truncMoebius), which holds over any ring and on the slightly longer range `n < (z + 1)^K`. Both come from a [binomial truncation identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/HeathBrown.html#ArithmeticFunction.apply_eq_sum_truncMoebius) that holds for every arithmetic function.

The supporting work defines the [truncated Möbius function](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/TruncatedMoebius.html#ArithmeticFunction.truncMoebius) with its basic evaluations, and proves the vanishing lemma the argument turns on: a [convolution power of a function vanishing below `N`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/Defs.html#ArithmeticFunction.pow_apply_eq_zero_of_lt_pow) vanishes below `N^K`. The rest of Layer 0 has not been started: weighted sifted sums and Buchstab's identity. Nothing has landed yet for the Buchstab function, Harman's fundamental theorem or the comparison theorem.
