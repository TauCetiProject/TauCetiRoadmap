# Progress log: CurvesOverFiniteFields

An append-only record of what landed on the CurvesOverFiniteFields roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5b5227869761c990458f98cf733a5647b370db83","prs":[54159],"roadmap":"CurvesOverFiniteFields","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
## CurvesOverFiniteFields: 2026-12-05 to 2026-12-06 (`5b52278` to `c84fe6f`)

The roadmap's first piece has landed: the predicate it is built around. A [Weil `q`-polynomial](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial) is a monic integer polynomial all of whose complex roots have absolute value `√q`, with no symmetry or degree condition built in, exactly as the roadmap's conventions ask (TauCeti#54159). Alongside it come the first entries of the basic API from §1.1: every root is an [algebraic integer](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial.isIntegral_of_mem_aroots), and every root is [nonzero once `1 ≤ q`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.IsWeilPolynomial.ne_zero_of_mem_aroots). The most substantive result is the [comparison with Weil numbers](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Basic.html#TauCeti.isWeilPolynomial_iff_isWeilNumber_of_one_lt): for `q > 1`, a polynomial is a Weil `q`-polynomial exactly when it is monic and all its roots are Weil numbers of weight one in the sense of the Deligne-weights library.

The rest of §1.1 is still open, including the root count over `ℂ`, the `q = 1` case (Kronecker's description as products of cyclotomic polynomials) and the fact that the constant term determines `q`. Nothing beyond Layer 1 has started.
