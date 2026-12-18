# Progress log: MacdonaldPolynomials

An append-only record of what landed on the MacdonaldPolynomials roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"be6a6dddf53e9632b6744242fa857dae65b38d31","prs":[59797],"roadmap":"MacdonaldPolynomials","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
## MacdonaldPolynomials: 2026-12-17 to 2026-12-17 (`be6a6dd` to `b31dc62`)

The roadmap's first piece has landed: Macdonald's finite difference operators and the theorem that they [preserve symmetric polynomials](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.difference_preserves), so that for symmetric `f` the rational function `D_N^r f` has its apparent poles on the diagonals cancel and is again a symmetric polynomial (TauCeti#59797). The [operator](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.difference) is built exactly as the README prescribes, from the [q-shifts](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.shift) `τ_I` and the [cross-subset coefficients](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.coefficient) `∏ (t x_i − x_j)/(x_i − x_j)` in the fraction field, together with the boundary cases: `D_N^0` is the inclusion, `D_N^r` vanishes for `r > N`, and `D_N^N` is `t^{N(N−1)/2}` times the full shift. The pole cancellation goes through the alternant, using a new lemma that [each difference of two variables divides the Vandermonde product](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Alternant.html#MvPolynomial.X_sub_X_dvd_vandermonde) and the way renaming variables permutes shifts and coefficients.

The rest of §1.1 has not landed yet: preservation of degree, the dominance-triangular expansion on monomial symmetric functions with its diagonal eigenvalues, and integrality of the coefficients over ℤ[q,t]. Commutation, the Macdonald polynomials themselves, and everything in Layers 2 and 3 are still ahead.
